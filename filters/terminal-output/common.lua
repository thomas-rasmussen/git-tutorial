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

-- Wrap literal text in a semantic formatting span.
local function format_span(text, class)
  return '<span class="' .. class .. '">' ..
    escape_html(text) .. '</span>'
end

-- Recognise branch names conservatively without executing Git.
local function is_ref_name(name)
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

local function is_commit_id(id)
  return id and #id >= 4 and #id <= 64
end

return {
  escape_html = escape_html,
  split_lines = split_lines,
  format_span = format_span,
  is_ref_name = is_ref_name,
  is_commit_id = is_commit_id
}
