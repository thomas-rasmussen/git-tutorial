local common = ...
local escape_html = common.escape_html
local split_lines = common.split_lines
local format_span = common.format_span
local is_ref_name = common.is_ref_name
local is_commit_id = common.is_commit_id

-- Recognise branch listing commands, not branch creation or modification.
local function branch_display(command)
  if not command then return nil end
  local options = command:match("^git[ \t]+branch(.*)$")
  if not options or (options ~= "" and not options:match("^[ \t]")) then
    return nil
  end

  local all, remote, list, verbose = false, false, false, 0
  local operands = {}
  for option in options:gmatch("[^ \t]+") do
    if option == "--all" then all = true
    elseif option == "--remotes" then remote = true
    elseif option == "--list" then list = true
    elseif option == "--verbose" then verbose = verbose + 1
    elseif option == "--no-color" or option == "--color=never" then
      -- Plain-text captures retain the ordinary listing structure.
    elseif option:match("^%-[arv]+$") then
      for flag in option:sub(2):gmatch(".") do
        if flag == "a" then all = true
        elseif flag == "r" then remote = true
        else verbose = verbose + 1 end
      end
    elseif option:match("^[%w_./%-]+$") and is_ref_name(option) then
      operands[#operands + 1] = option
    else
      return nil
    end
  end
  if (all and remote) or (#operands > 0 and not list) then return nil end
  return {all = all, remote = remote, verbose = verbose}
end

-- A bracketed subject can resemble an upstream annotation. Require a
-- recognised tracking suffix or a known/qualified remote reference.
local function format_branch_tracking(text)
  local body, suffix = text:match("^ %[(.-)%](.*)$")
  if not body or (suffix ~= "" and suffix:sub(1, 1) ~= " ") then
    return escape_html(text)
  end
  local name, tracking = body:match("^(.-): (.+)$")
  if not name then name = body end
  if not is_ref_name(name) or name:find("[,%]]") then
    return escape_html(text)
  end
  if tracking then
    if tracking ~= "gone" and not tracking:match("^ahead %d+$")
        and not tracking:match("^behind %d+$")
        and not tracking:match("^ahead %d+, behind %d+$") then
      return escape_html(text)
    end
  elseif not (name:match("^origin/.") or name:match("^upstream/.")
      or name:match("^refs/remotes/[^/]+/.")) then
    return escape_html(text)
  end
  return " [" .. format_span(name, "fmt-git-branch-upstream") ..
    (tracking and ": " .. escape_html(tracking) or "") .. "]" .. escape_html(suffix)
end

local function format_branch_line(line, display)
  local marker, body = line:match("^([* ]) (.+)$")
  if not marker or (marker == "*" and display.remote) then
    return escape_html(line)
  end

  local name, rest
  if marker == "*" and body:sub(1, 1) == "(" then
    name, rest = body:match("^(%([^()]+%))(.*)$")
    if not name or not (name:match("^%(HEAD detached at %S+%)$")
        or name:match("^%(HEAD detached from %S+%)$") or name == "(no branch)") then
      return escape_html(line)
    end
  else
    name, rest = body:match("^(%S+)(.*)$")
    if not is_ref_name(name) then return escape_html(line) end
  end

  local remote = marker ~= "*" and (display.remote
    or (display.all and name:match("^remotes/[^/]+/.")))
  if remote and not name:find("/", 1, true) then return escape_html(line) end
  local class = marker == "*" and "fmt-git-branch-current"
    or (remote and "fmt-git-branch-remote" or nil)

  local suffix
  if remote then
    local target = rest:match("^ +%-> (%S+)$")
    if target and is_ref_name(target) then suffix = escape_html(rest) end
  end
  if not suffix then
    if display.verbose > 0 then
      local padding, id, subject = rest:match("^( +)(%x+)(.*)$")
      if not is_commit_id(id) or (subject ~= "" and subject:sub(1, 1) ~= " ") then
        return escape_html(line)
      end
      suffix = escape_html(padding .. id)
      if display.verbose >= 2 and not remote then
        suffix = suffix .. format_branch_tracking(subject)
      else
        suffix = suffix .. escape_html(subject)
      end
    elseif rest == "" then
      suffix = ""
    else
      return escape_html(line)
    end
  end

  return marker .. " " .. (class and format_span(name, class) or escape_html(name)) .. suffix
end

local function format_branch_output(text, display)
  local html = {}
  for _, line in ipairs(split_lines(text)) do
    html[#html + 1] = format_branch_line(line, display)
  end
  return table.concat(html, "\n")
end

local function format(text, command)
  local display = branch_display(command)
  if display then return format_branch_output(text, display) end
end

return {
  format = format
}
