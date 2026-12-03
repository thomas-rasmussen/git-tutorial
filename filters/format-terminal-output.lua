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

-- Recognise the standard commit displays used in the tutorial.
-- Custom formats, complex shell syntax and unsupported options are excluded.
local function commit_display(command)
  if not command then return nil end
  local name, options = command:match("^git[ \t]+([a-z]+)(.*)$")
  if name ~= "log" and name ~= "show" and name ~= "reflog" then
    return nil
  end
  if options ~= "" and not options:match("^[ \t]") then return nil end

  local mode = name == "reflog" and "reflog" or "full"
  local decorate, graph, patch, no_patch = true, false, false, false
  local count_argument = false
  for option in options:gmatch("[^ \t]+") do
    if count_argument then
      if not option:match("^%d+$") then return nil end
      count_argument = false
    elseif option == "--oneline" and name ~= "show" then
      if name == "log" then mode = "oneline" end
    elseif option == "--graph" and name == "log" then
      graph = true
    elseif option == "--no-decorate" or option == "--decorate=no" then
      decorate = false
    elseif option == "--decorate" or option == "--decorate=short"
        or option == "--decorate=full" then
      decorate = true
    elseif option == "-p" or option == "--patch" then
      patch = true
    elseif option == "-s" or option == "--no-patch" then
      no_patch = true
    elseif option == "-n" or option == "--max-count" then
      count_argument = true
    elseif option:match("^%-n?%d+$") or option:match("^%-%-max%-count=%d+$")
        or option == "--abbrev-commit" or option == "--no-abbrev-commit"
        or (option == "--all" and name == "log") then
      -- These options retain the standard commit display.
    elseif name ~= "reflog" and option:match("^[%w_./@{}~^%-]+$")
        and not option:match("^%-") then
      -- Simple revision operands. No shell expansion or object:path syntax.
    else
      return nil
    end
  end
  if count_argument or (patch and no_patch) or (graph and mode ~= "oneline")
      or (patch and mode ~= "full") then return nil end
  return {mode = mode, decorate = decorate, graph = graph, show = name == "show"}
end

local function is_commit_id(id)
  return id and #id >= 4 and #id <= 64
end

-- A short ref name alone does not reveal its namespace. Use the remote names
-- used in the tutorial, or fully qualified refs; otherwise avoid guessing.
local function commit_ref(name, force_local)
  local tag = name:match("^tag: (.+)$")
  if tag and is_status_branch_name(tag) and not tag:find("[,()]") then
    return format_span(name, "fmt-git-ref-tag"), true
  elseif name == "HEAD" then
    return format_span(name, "fmt-git-ref-head"), true
  elseif not is_status_branch_name(name) or name:find("[,()]") then
    return nil
  elseif name:match("^refs/heads/.") or force_local then
    return format_span(name, "fmt-git-ref-local"), force_local == true
        or name:match("^refs/heads/.") ~= nil
  elseif name:match("^refs/remotes/[^/]+/.")
      or name:match("^origin/.") or name:match("^upstream/.") then
    return format_span(name, "fmt-git-ref-remote"), true
  elseif not name:find("/", 1, true) then
    return format_span(name, "fmt-git-ref-local"), false
  end
  return nil
end

-- Parse an entire decoration group before adding any formatting spans.
local function commit_decoration(body)
  local parts = {}
  local explicit = false
  local rest = body
  while rest ~= "" do
    local item, tail = rest:match("^(.-), (.*)$")
    if not item then item, tail = rest, nil end
    local from, to = item:match("^(.-) %-> (.+)$")
    local rendered, strong
    if from then
      local left, left_explicit = commit_ref(from)
      local right, right_explicit = commit_ref(to, from == "HEAD")
      if not left or not right or (from ~= "HEAD" and not left_explicit) then
        return nil
      end
      rendered = left .. " " .. format_span("->", "fmt-git-ref-punctuation") ..
        " " .. right
      strong = left_explicit or right_explicit
    else
      rendered, strong = commit_ref(item)
    end
    if not rendered then return nil end
    parts[#parts + 1] = rendered
    explicit = explicit or strong
    if tail == "" then return nil end
    rest = tail or ""
  end
  if #parts == 0 then return nil end
  return format_span("(", "fmt-git-ref-punctuation") ..
    table.concat(parts, format_span(",", "fmt-git-ref-punctuation") .. " ") ..
    format_span(")", "fmt-git-ref-punctuation"), explicit
end

local function reflog_selector(text)
  return text:match("^ [^%s]+@{%d+}:") ~= nil
end

local function format_commit_line(line, display, lines, index)
  local prefix, content = "", line
  if display.graph then
    prefix, content = line:match("^([*|/\\ _%.%-]+)(%x.*)$")
    if not prefix or not prefix:find("*", 1, true) or prefix:sub(-1) ~= " " then
      return escape_html(line)
    end
  end

  local id, rest, heading
  if display.mode == "full" then
    id, rest = content:match("^commit (%x+)(.*)$")
    heading = id and "commit " .. id
    -- git show can also display arbitrary blob contents. Require the
    -- surrounding standard commit header structure in that command.
    if display.show then
      local next_line = lines[index + 1] or ""
      if next_line:match("^Merge: ") then next_line = lines[index + 2] or "" end
      if not next_line:match("^Author: ") then return escape_html(line) end
    end
  else
    id, rest = content:match("^(%x+)(.*)$")
    heading = id
  end
  if not is_commit_id(id) or (rest ~= "" and rest:sub(1,1) ~= " ") then
    return escape_html(line)
  end

  local body, suffix = rest:match("^ %(([^()]*)%)(.*)$")
  local decoration, explicit
  if body and (suffix == "" or suffix:sub(1,1) == " ") then
    decoration, explicit = commit_decoration(body)
  end
  if display.mode == "full" and rest ~= "" and (not body or suffix ~= "") then
    return escape_html(line)
  elseif display.mode == "reflog" and not reflog_selector(rest)
      and not (body and reflog_selector(suffix)) then
    return escape_html(line)
  end

  local html = escape_html(prefix) .. format_span(heading, "fmt-git-commit-id")
  -- In one-line logs, a bare parenthesised branch-like word or list can be
  -- the subject itself. Only format groups with an explicit reference cue.
  if display.decorate and decoration and (display.mode ~= "oneline" or explicit) then
    return html .. " " .. decoration .. escape_html(suffix)
  end
  return html .. escape_html(rest)
end

local function format_commit_output(text, display)
  local lines, html = split_lines(text), {}
  for index, line in ipairs(lines) do
    html[#html + 1] = format_commit_line(line, display, lines, index)
  end
  return table.concat(html, "\n")
end

-- Format the output associated with an individual command.
local function format_output(text, command)
  local format = status_format(command)

  if format == "long" then
    return format_long_status(text)
  elseif format == "short" then
    return format_short_status(text)
  end

  local display = commit_display(command)
  if display then return format_commit_output(text, display) end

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
