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
  ["Untracked files:"] = "fmt-git-status-untracked"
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

-- Format ordinary long git status output.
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
        local label = entry:match("^([a-z ]+):[ \t]+%S")

        if current_class == "fmt-git-status-untracked"
            or status_labels[label] then
          formatted = escape_html(indent) ..
            format_span(entry, current_class)
        else
          current_class = nil
        end

      elseif not line:match("^  %(") then
        -- Unrecognised non-entry lines end the section.
        current_class = nil
      end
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

-- Format an individual line of short status output.
local function format_short_status_line(line)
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

-- Format the output associated with an individual command.
local function format_output(text, command)
  if not command then
    return escape_html(text)
  end

  if command:match("^git[ \t]+status[ \t]*$") then
    return format_long_status(text)
  end

  local option = command:match(
    "^git[ \t]+status[ \t]+([^ \t]+)[ \t]*$"
  )

  if option == "-s" or option == "--short" then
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
