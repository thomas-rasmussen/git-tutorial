local common = ...
local escape_html = common.escape_html
local split_lines = common.split_lines
local format_span = common.format_span

-- Recognise the standard Git Bash information line, preserving separators.
local function parse_bash_prompt(line)
  local user_host, sep1, environment, sep2, tail = line:match(
    "^([^%s@]+@[^%s@]+)([ \t]+)(%S+)([ \t]+)(.+)$"
  )
  if not user_host or (environment ~= "MINGW64" and environment ~= "MINGW32")
      or not tail:find("%S") or tail:match("[ \t]%$[ \t]")
      or tail:match("[ \t]%$$") then
    return nil
  end

  local cwd, trailing = tail:match("^(.-)([ \t]*)$")
  local path, sep3, branch = cwd:match("^(.-)([ \t]+)(%([^%s()]+%))$")
  if path and path:find("%S") then
    cwd = path
  elseif cwd:match("[ \t]+%([^()]*%)$") then
    -- An unfamiliar parenthesised suffix is ambiguous.
    return nil
  end

  return {user_host = user_host, sep1 = sep1, environment = environment,
    sep2 = sep2, cwd = cwd, sep3 = sep3, branch = branch, trailing = trailing}
end

local function is_shell_prompt(line)
  return line and (line == "$" or line:match("^%$[ \t]+"))
end

-- Divide a transcript into command and output segments.
local function split_transcript(text, command)
  local lines = split_lines(text)
  local segments = {}
  local current = nil

  -- Explicit command context is only used for output-only blocks.
  local nonblank = 0
  for _, line in ipairs(lines) do
    if line:find("%S") then nonblank = nonblank + 1 end
    if is_shell_prompt(line) then command = nil end
  end

  for index, line in ipairs(lines) do
    local detected_command = line:match("^%$[ \t]+(.*)$")
    local header
    if is_shell_prompt(lines[index + 1]) or (nonblank == 1 and not command) then
      header = parse_bash_prompt(line)
    end

    if header then
      -- The information line belongs to the next prompt, not the preceding
      -- command's output. A standalone illustration is also supported.
      segments[#segments + 1] = {prompt_header = header, output = {}}
      current = nil
    elseif detected_command or line == "$" then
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

-- Format the information line independently of the command being entered.
local function format_bash_prompt(header)
  local html = format_span(header.user_host, "fmt-bash-prompt-user-host") ..
    escape_html(header.sep1) ..
    format_span(header.environment, "fmt-bash-prompt-environment") ..
    escape_html(header.sep2) .. format_span(header.cwd, "fmt-bash-prompt-cwd")
  if header.branch then
    html = html .. escape_html(header.sep3) ..
      format_span(header.branch, "fmt-bash-prompt-branch")
  end
  return html .. escape_html(header.trailing)
end

return {
  split_transcript = split_transcript,
  format_bash_prompt = format_bash_prompt
}
