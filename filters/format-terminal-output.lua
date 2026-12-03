-- Escape literal text for inclusion in HTML.
local function escape_html(text)
  text = text:gsub("&", "&amp;")
  text = text:gsub("<", "&lt;")
  text = text:gsub(">", "&gt;")
  return text
end

-- Split a transcript into lines without discarding empty lines.
local function split_lines(text)
  local lines = {}

  for line in (text .. "\n"):gmatch("(.-)\n") do
    lines[#lines + 1] = line
  end

  return lines
end

-- Divide a transcript into command and output segments.
local function split_transcript(text, command)
  local lines = split_lines(text)
  local segments = {}
  local current = nil

  -- Explicit command context is only used for output-only blocks.
  for _, line in ipairs(lines) do
    if line == "$" or line:match("^%$[ \t]+") then
      command = nil
      break
    end
  end

  for _, line in ipairs(lines) do
    local detected_command = line:match("^%$[ \t]+(.*)$")

    if detected_command or line == "$" then
      current = {
        command = detected_command,
        prompt = line,
        output = {}
      }

      segments[#segments + 1] = current
    else
      if not current then
        current = {
          command = command,
          prompt = nil,
          output = {}
        }

        segments[#segments + 1] = current
      end

      current.output[#current.output + 1] = line
    end
  end

  return segments
end


-- Wrap literal text in a semantic formatting span.
local function format_span(text, class)
  return '<span class="' .. class .. '">' ..
    escape_html(text) .. '</span>'
end

-- Map long status section headings to formatting classes.
local status_sections = {
  ["Changes to be committed:"] = "fmt-git-status-staged",
  ["Changes not staged for commit:"] = "fmt-git-status-unstaged",
  ["Untracked files:"] = "fmt-git-status-untracked",
  ["Unmerged paths:"] = "fmt-git-status-unmerged",
  ["Ignored files:"] = "fmt-git-status-ignored"
}

-- Recognised descriptions of tracked-file changes.
local status_labels = {
  ["new file"] = true,
  ["modified"] = true,
  ["deleted"] = true,
  ["renamed"] = true,
  ["copied"] = true,
  ["typechange"] = true
}

-- Recognised descriptions of unmerged file changes.
local unmerged_labels = {
  ["both deleted"] = true,
  ["added by us"] = true,
  ["deleted by them"] = true,
  ["added by them"] = true,
  ["deleted by us"] = true,
  ["both added"] = true,
  ["both modified"] = true
}

-- Recognise file entries according to their current section.
local function is_status_entry(entry, class)
  if class == "fmt-git-status-untracked"
      or class == "fmt-git-status-ignored" then
    -- These sections contain paths rather than change descriptions.
    return entry:find("%S") ~= nil
  end

  local label = entry:match("^([a-z ]+):[ \t]+%S")

  if class == "fmt-git-status-unmerged" then
    return unmerged_labels[label]
  end

  return status_labels[label]
end

-- Only these verified message prefixes receive status formatting.
-- The separating space is part of each prefix.
local status_message_prefixes = {
  ["HEAD detached at "] = "fmt-git-status-detached",
  ["HEAD detached from "] = "fmt-git-status-detached",
  ["interactive rebase in progress; onto "] = "fmt-git-status-operation",
  ["rebase in progress; onto "] = "fmt-git-status-operation"
}

local function format_status_message(line)
  for prefix, class in pairs(status_message_prefixes) do
    if line:sub(1, #prefix) == prefix then
      local remainder = line:sub(#prefix + 1)

      if remainder:match("^%S") then
        return format_span(prefix, class) .. escape_html(remainder)
      end
    end
  end

  return escape_html(line)
end

-- Format long git status output.
local function format_long_status(text)
  local lines = split_lines(text)
  local html = {}
  local current_class = nil

  for _, line in ipairs(lines) do
    local formatted = escape_html(line)

    if status_sections[line] then
      -- Enter a recognised status section.
      current_class = status_sections[line]

    elseif line:match("^[ \t]*$") then
      -- A blank line ends the current section.
      current_class = nil

    elseif current_class then
      -- File entries are indented by a tab or eight spaces.
      local indent, entry = line:match("^(\t)(.+)$")

      if not indent then
        indent, entry = line:match("^(        )(.+)$")
      end

      if entry then
        if is_status_entry(entry, current_class) then
          formatted = escape_html(indent) ..
            format_span(entry, current_class)
        else
          current_class = nil
        end

      elseif not line:match("^  %(") then
        -- Unrecognised non-entry lines end the section.
        current_class = nil
      end

    else
      -- Status message prefixes occur outside file-entry sections.
      formatted = format_status_message(line)
    end

    html[#html + 1] = formatted
  end

  return table.concat(html, "\n")
end

-- Recognised unmerged status pairs.
local unmerged_statuses = {
  ["DD"] = true,
  ["AU"] = true,
  ["UD"] = true,
  ["UA"] = true,
  ["DU"] = true,
  ["AA"] = true,
  ["UU"] = true
}

-- Recognise branch names conservatively without executing Git.
local function is_status_branch_name(name)
  if not name or name == "" or name == "@" or name:match("^[%-/]")
      or name:match("[./]$") or name:find("[%c%s~%^:%?%*%[\\]")
      or name:find("..", 1, true) or name:find("@{", 1, true)
      or name:find("//", 1, true) then
    return false
  end

  for part in name:gmatch("[^/]+") do
    if part:match("^%.") or part:match("%.lock$") then
      return false
    end
  end

  return true
end

-- Format the verified tracking suffixes, or reject an unfamiliar suffix.
local function format_status_tracking(suffix)
  if suffix == "" or suffix == " [gone]" then
    return suffix
  end

  local ahead, behind = suffix:match("^ %[ahead (%d+), behind (%d+)%]$")

  if ahead then
    return " [ahead " .. format_span(ahead, "fmt-git-status-ahead") ..
      ", behind " .. format_span(behind, "fmt-git-status-behind") .. "]"
  end

  ahead = suffix:match("^ %[ahead (%d+)%]$")
  behind = suffix:match("^ %[behind (%d+)%]$")

  if ahead then
    return " [ahead " .. format_span(ahead, "fmt-git-status-ahead") .. "]"
  elseif behind then
    return " [behind " .. format_span(behind, "fmt-git-status-behind") .. "]"
  end

  return nil
end

-- Format short status branch information only when the full header matches.
local function format_short_status_header(line)
  local body = line:sub(4)

  if body == "HEAD (no branch)" then
    return "## " .. format_span(body, "fmt-git-status-detached")
  end

  local unborn = body:match("^No commits yet on (.+)$")
  if unborn and is_status_branch_name(unborn) then
    return "## No commits yet on " ..
      format_span(unborn, "fmt-git-status-local-branch")
  end

  local branch, upstream, suffix = body:match("^(.-)%.%.%.([^ \t]+)(.*)$")
  if is_status_branch_name(branch) and is_status_branch_name(upstream) then
    local tracking = format_status_tracking(suffix)
    if tracking then
      return "## " .. format_span(branch, "fmt-git-status-local-branch") ..
        "..." .. format_span(upstream, "fmt-git-status-remote-branch") .. tracking
    end
  elseif is_status_branch_name(body) then
    return "## " .. format_span(body, "fmt-git-status-local-branch")
  end

  return escape_html(line)
end

-- Format an individual line of short status output.
local function format_short_status_line(line)
  if line:sub(1, 3) == "## " then
    return format_short_status_header(line)
  end

  local x, y, path = line:match("^(.)(.) (.+)$")

  if not x or not path:find("%S") then
    return escape_html(line)
  end

  local status = x .. y
  local html

  if status == "??" then
    html = format_span(
      status,
      "fmt-git-status-untracked"
    )

  elseif status == "!!" then
    html = format_span(
      status,
      "fmt-git-status-ignored"
    )

  elseif unmerged_statuses[status] then
    html = format_span(
      status,
      "fmt-git-status-unmerged"
    )

  elseif x:match("^[ MTADRC]$")
      and y:match("^[ MTADRC]$")
      and status ~= "  " then

    if x == " " then
      html = x
    else
      html = format_span(
        x,
        "fmt-git-status-staged"
      )
    end

    if y == " " then
      html = html .. y
    else
      html = html .. format_span(
        y,
        "fmt-git-status-unstaged"
      )
    end

  else
    return escape_html(line)
  end

  return html .. " " .. escape_html(path)
end

-- Format short git status output.
local function format_short_status(text)
  local lines = split_lines(text)
  local html = {}

  for _, line in ipairs(lines) do
    html[#html + 1] = format_short_status_line(line)
  end

  return table.concat(html, "\n")
end

-- Recognised values of optional status option arguments.
local untracked_modes = {
  ["no"] = true,
  ["normal"] = true,
  ["all"] = true
}

local ignored_modes = {
  ["traditional"] = true,
  ["matching"] = true,
  ["no"] = true
}

-- Determine the status format for a supported command invocation.
-- Reject unknown options, pathspecs and ambiguous format selections.
local function status_format(command)
  if not command then
    return nil
  end

  local options = command:match("^git[ \t]+status(.*)$")

  if not options or (options ~= "" and not options:match("^[ \t]")) then
    return nil
  end

  local short = false
  local long = false

  for option in options:gmatch("[^ \t]+") do
    if option == "--short" then
      short = true
    elseif option == "--long" then
      long = true
    elseif option == "--branch" or option == "--untracked-files"
        or option == "--ignored" then
      -- These options do not change the selected output format.
    elseif untracked_modes[option:match("^%-%-untracked%-files=(.+)$")]
        or ignored_modes[option:match("^%-%-ignored=(.+)$")] then
      -- Supported optional arguments to long options.
    elseif option:match("^%-[^%-]") then
      -- Process combined short options from left to right.
      local remaining = option:sub(2)

      while remaining ~= "" do
        local flag = remaining:sub(1, 1)
        remaining = remaining:sub(2)

        if flag == "s" then
          short = true
        elseif flag == "b" then
          -- Branch information alone does not select short format.
        elseif flag == "u" then
          -- -u consumes the rest of the token as its optional mode.
          if remaining ~= "" and not untracked_modes[remaining] then
            return nil
          end
          remaining = ""
        else
          return nil
        end
      end
    else
      -- Includes porcelain, NUL-delimited and verbose output.
      return nil
    end
  end

  if short and long then
    return nil
  end

  return short and "short" or "long"
end

-- Format the output associated with an individual command.
local function format_output(text, command)
  local format = status_format(command)

  if format == "long" then
    return format_long_status(text)
  elseif format == "short" then
    return format_short_status(text)
  end

  return escape_html(text)
end

-- Apply automatic formatting to a terminal transcript.
local function format_transcript(text, command)
  local segments = split_transcript(text, command)
  local html = {}

  for _, segment in ipairs(segments) do
    -- Preserve the original command line.
    if segment.prompt then
      html[#html + 1] = escape_html(segment.prompt)
    end

    -- Format the associated output.
    if #segment.output > 0 then
      html[#html + 1] = format_output(
        table.concat(segment.output, "\n"),
        segment.command
      )
    end
  end

  return table.concat(html, "\n")
end

-- Process terminal code blocks.
function CodeBlock(el)
  if not el.classes:includes("terminal") then
    return nil
  end

  local html

  if el.classes:includes("no-format") then
    html = escape_html(el.text)
  else
    html = format_transcript(
      el.text,
      el.attributes["command"]
    )
  end

  return pandoc.RawBlock(
    "html",
    '<pre class="terminal">' .. html .. '</pre>'
  )
end
