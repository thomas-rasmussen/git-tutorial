local common, diff = ...
local escape_html = common.escape_html
local split_lines = common.split_lines
local format_span = common.format_span
local is_ref_name = common.is_ref_name
local is_commit_id = common.is_commit_id

local format_diff_line = diff.format_diff_line
local format_diffstat_line = diff.format_diffstat_line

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
  local decorate, graph, patch, no_patch, stat = true, false, false, false, false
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
    elseif option == "--stat" and name ~= "reflog" then
      stat = true
    elseif option == "-p" or option == "--patch" or option == "--patch-with-stat" then
      patch = true
      if option == "--patch-with-stat" then stat = true end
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
  return {mode = mode, decorate = decorate, graph = graph, show = name == "show",
    patch = patch or (name == "show" and not no_patch and not stat), stat = stat}
end

-- A short ref name alone does not reveal its namespace. Use the remote names
-- used in the tutorial, or fully qualified refs; otherwise avoid guessing.
local function commit_ref(name, force_local)
  local tag = name:match("^tag: (.+)$")
  if tag and is_ref_name(tag) and not tag:find("[,()]") then
    return format_span(name, "fmt-git-ref-tag"), true
  elseif name == "HEAD" then
    return format_span(name, "fmt-git-ref-head"), true
  elseif not is_ref_name(name) or name:find("[,()]") then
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
  local lines, html, state = split_lines(text), {}, {}
  local seen_commit = false
  for index, line in ipairs(lines) do
    local formatted
    -- A new recognised commit header ends the previous patch, including an
    -- unsupported combined diff. Blob contents without a header stay literal.
    local commit = format_commit_line(line, display, lines, index)
    if commit ~= escape_html(line) then
      seen_commit, state = true, {}
      formatted = commit
    elseif seen_commit and display.patch then
      formatted = format_diff_line(line, lines[index + 1] or "", state, false)
    end
    if not formatted and seen_commit and display.stat and not state.phase then
      formatted = format_diffstat_line(line)
    end
    html[#html + 1] = formatted or escape_html(line)
  end
  return table.concat(html, "\n")
end

local function format(text, command)
  local display = commit_display(command)
  if display then return format_commit_output(text, display) end
end

return {
  format = format
}
