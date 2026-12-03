local common = ...
local escape_html = common.escape_html
local split_lines = common.split_lines
local format_span = common.format_span

-- Recognise the human-readable GitHub CLI displays used in the tutorial.
local function gh_display(command)
  if not command then return nil end
  local group, subcommand, options = command:match("^gh[ \t]+([a-z]+)[ \t]+([a-z]+)(.*)$")
  local auth = group == "auth" and subcommand == "status"
  local issues = group == "issue" and subcommand == "list"
  if not auth and not issues then return nil end
  if options ~= "" and not options:match("^[ \t]") then return nil end

  local state, argument = "open", nil
  for option in options:gmatch("[^ \t]+") do
    local value
    if argument then
      value, option = option, argument
      argument = nil
    else
      local flag, attached = option:match("^(%-%-[a-z%-]+)=(.+)$")
      if flag then option, value = flag, attached end
    end
    if auth and (option == "--active" or option == "-a") and not value then
      -- Active-account filtering retains the ordinary format.
    elseif (auth and (option == "--hostname" or option == "-h"))
        or (issues and (option == "--state" or option == "-s"
          or option == "--limit" or option == "-L"
          or option == "--repo" or option == "-R")) then
      if not value then
        argument = option
      elseif option == "--state" or option == "-s" then
        if value ~= "open" and value ~= "closed" and value ~= "all" then return nil end
        state = value
      elseif option == "--limit" or option == "-L" then
        if not value:match("^%d+$") or tonumber(value) < 1 then return nil end
      elseif not value:match("^[%w_./%-]+$") or value:match("^%-") then
        return nil
      end
    else
      -- Includes JSON/templates, token exposure, browser mode and shell syntax.
      return nil
    end
  end
  if argument then return nil end
  return {auth = auth, state = state}
end

-- Parse an account status line, keeping the explanatory text and source plain.
local function gh_auth_account(line)
  local indent, icon, rest = line:match("^( +)(%S+)( .*)$")
  if not indent then return nil end
  local phrase, class
  if icon == "✓" then
    phrase, class = " Logged in to ", "fmt-gh-success"
  elseif icon == "X" then
    if rest:match("^ Failed to log in to ") then
      phrase = " Failed to log in to "
    elseif rest:match("^ Timeout trying to log in to ") then
      phrase = " Timeout trying to log in to "
    end
    class = "fmt-gh-error"
  end
  if not phrase or rest:sub(1, #phrase) ~= phrase then return nil end
  local host, account, source = rest:sub(#phrase + 1):match(
    "^([%w.%-]+) account ([%w_%-]+)( %(.+%))$"
  )
  local html = escape_html(indent) .. format_span(icon, class)
  if host then
    return html .. escape_html(phrase .. host .. " account ") ..
      format_span(account, "fmt-gh-value") .. escape_html(source), host
  end
  if icon == "X" then
    host = rest:sub(#phrase + 1):match("^([%w.%-]+) using token %(.+%)$")
    if host then return html .. escape_html(rest), host end
  end
  return nil
end

local function gh_auth_scopes(value)
  if value == "none" then return true end
  while true do
    local tail = value:match("^'[%w_:%-]+'(.*)$")
    if not tail then return false end
    if tail == "" then return true end
    if tail:sub(1, 2) ~= ", " then return false end
    value = tail:sub(3)
  end
end

local function gh_auth_field(line)
  local prefix, field, value = line:match("^( +%- ([^:]+): )(.+)$")
  if not prefix then return nil end
  local valid = (field == "Active account" and (value == "true" or value == "false"))
    or (field == "Git operations protocol" and (value == "https" or value == "ssh"))
    or (field == "Token" and value:match("^[%w_]*%*+$"))
    or (field == "Token scopes" and gh_auth_scopes(value))
  if valid then return escape_html(prefix) .. format_span(value, "fmt-gh-value") end
  return nil
end

local function format_gh_auth(text)
  local lines, html = split_lines(text), {}
  local host, account = nil, false
  for i, line in ipairs(lines) do
    local formatted, entry_host = gh_auth_account(line)
    if formatted and entry_host == host then
      account = true
    else
      formatted = nil
      local _, next_host = gh_auth_account(lines[i + 1] or "")
      if line:match("^[%w.%-]+$") and line == next_host then
        host, account = line, false
        formatted = format_span(line, "fmt-gh-value")
      elseif account then
        formatted = gh_auth_field(line)
        if not line:match("^ +%- ") then account = false end
      end
    end
    html[#html + 1] = formatted or escape_html(line)
  end
  return table.concat(html, "\n")
end

-- Locate columns from the recognised TTY table header. Two separating spaces
-- are not part of the fields. Preserve their original alignment.
local function gh_issue_header(line)
  local title, labels, updated = line:match("^ID  +()TITLE  +()LABELS  +()UPDATED *$")
  if not title then return nil end
  local positions = {1, title, labels, updated}
  local html = {}
  for i = 1, 4 do
    local last = positions[i + 1] and positions[i + 1] - 3 or #line
    html[#html + 1] = format_span(line:sub(positions[i], last), "fmt-gh-table-header")
  end
  return table.concat(html, "  "), positions
end

local function gh_relative_time(value)
  if value == "just now" or value == "less than a minute ago" then return true end
  value = value:gsub("^about ", ""):gsub("^over ", ""):gsub("^almost ", "")
  local count, unit = value:match("^(%d+) (%a+) ago$")
  if not count then return false end
  unit = unit:gsub("s$", "")
  return unit == "second" or unit == "minute" or unit == "hour" or unit == "day"
    or unit == "week" or unit == "month" or unit == "year"
end

local function gh_issue_row(line, positions, state)
  -- Byte offsets are safe only for ASCII. Unicode display widths vary.
  if line:find("[^ -~]") then return nil end
  local id = line:sub(1, positions[2] - 1)
  local title = line:sub(positions[2], positions[3] - 1)
  local labels = line:sub(positions[3], positions[4] - 1)
  local updated = line:sub(positions[4])
  local number, id_padding = id:match("^(#%d+)(  +)$")
  local subject, title_padding = title:match("^(%S.-)(  +)$")
  local time, time_padding = updated:match("^(.-)( *)$")
  if not number or not subject or not labels:match("  $")
      or not gh_relative_time(time) then return nil end
  local identifier = state == "open" and format_span(number, "fmt-gh-issue-id")
    or escape_html(number)
  return identifier .. id_padding .. format_span(subject, "fmt-gh-value") ..
    title_padding .. escape_html(labels) .. format_span(time, "fmt-gh-muted") .. time_padding
end

local function format_gh_issues(text, display)
  local html, positions = {}, nil
  for _, line in ipairs(split_lines(text)) do
    local formatted, header = gh_issue_header(line)
    if header then
      positions = header
    elseif positions and line:match("^#%d+") then
      formatted = gh_issue_row(line, positions, display.state)
    else
      positions = nil
    end
    html[#html + 1] = formatted or escape_html(line)
  end
  return table.concat(html, "\n")
end

local function format(text, command)
  local display = gh_display(command)
  if not display then return nil end
  if display.auth then return format_gh_auth(text) end
  return format_gh_issues(text, display)
end

return {
  format = format
}
