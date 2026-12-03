local common = ...
local escape_html = common.escape_html
local split_lines = common.split_lines
local format_span = common.format_span

-- Recognise the ordinary unified diff and diffstat invocations used here.
local function diff_display(command)
  if not command then return nil end
  local name, options = command:match("^git[ \t]+([a-z]+)(.*)$")
  if name ~= "diff" and name ~= "merge" and name ~= "pull" then return nil end
  if options ~= "" and not options:match("^[ \t]") then return nil end

  local patch, stat, pathspec = false, false, false
  for option in options:gmatch("[^ \t]+") do
    if name == "diff" and option == "--" and not pathspec then
      pathspec = true
    elseif not pathspec and option == "--stat" then
      stat = true
    elseif name == "diff" and not pathspec and (option == "-p"
        or option == "--patch" or option == "--patch-with-stat") then
      patch = true
      if option == "--patch-with-stat" then stat = true end
    elseif not pathspec and name == "diff" and (option == "--staged"
        or option == "--cached" or option == "--no-index"
        or option == "--no-ext-diff" or option == "--no-color"
        or option:match("^%-U%d+$") or option:match("^%-%-unified=%d+$")) then
      -- These options retain the standard unified format.
    elseif not pathspec and name ~= "diff" and (option == "--ff-only"
        or option == "--ff" or option == "--no-ff" or option == "--no-edit"
        or option == "--no-commit" or option == "--rebase"
        or option == "--no-rebase") then
      -- These operations can display ordinary diff statistics.
    elseif option:match("^[%w_./@{}~^%-]+$") and not option:match("^%-") then
      -- Simple revision and path operands, not arbitrary shell syntax.
    else
      return nil
    end
  end

  if name ~= "diff" then return {stat = true} end
  return {patch = patch or not stat, stat = stat}
end

local function format_diffstat_line(line)
  local prefix, signs = line:match("^( .+ | +%d+ +)(%+*%-*)$")
  if not prefix or signs == "" then return nil end
  local added, deleted = signs:match("^(%+*)(%-*)$")
  local html = escape_html(prefix)
  if added ~= "" then html = html .. format_span(added, "fmt-git-diff-addition") end
  if deleted ~= "" then html = html .. format_span(deleted, "fmt-git-diff-deletion") end
  return html
end

local function is_diff_metadata(line)
  return line:match("^index %x+%.%.%x+$")
    or line:match("^index %x+%.%.%x+ [0-7][0-7][0-7][0-7][0-7][0-7]$")
    or line:match("^old mode [0-7]+$") or line:match("^new mode [0-7]+$")
    or line:match("^new file mode [0-7]+$") or line:match("^deleted file mode [0-7]+$")
    or line:match("^similarity index %d+%%$") or line:match("^dissimilarity index %d+%%$")
    or line:match("^rename from .+$") or line:match("^rename to .+$")
    or line:match("^copy from .+$") or line:match("^copy to .+$")
end

local function diff_range_count(range)
  if range:match("^%d+$") then return 1 end
  return tonumber(range:match("^%d+,(%d+)$"))
end

-- A hunk's old and new line counts distinguish its content from metadata.
local function start_diff_hunk(line, state)
  local header, old_range, new_range, context =
    line:match("^(@@ %-([%d,]+) %+([%d,]+) @@)(.*)$")
  if not header or (context ~= "" and context:sub(1, 1) ~= " ") then return nil end
  local old, new = diff_range_count(old_range), diff_range_count(new_range)
  if not old or not new then return nil end
  state.phase, state.old, state.new = "body", old, new
  return format_span(header, "fmt-git-diff-hunk-header") .. escape_html(context)
end

-- Return nil for a line outside a recognised diff element. Preserve unsupported
-- combined and binary patches until a new ordinary file header is encountered.
local function format_diff_line(line, next_line, state, excerpt)
  if state.old and (state.old > 0 or state.new > 0) then
    local first = line:sub(1, 1)
    if line == "\\ No newline at end of file" then
      return escape_html(line)
    elseif first == " " and state.old > 0 and state.new > 0 then
      state.old, state.new = state.old - 1, state.new - 1
      return escape_html(line)
    elseif first == "+" and state.new > 0 then
      state.new = state.new - 1
      return format_span(line, "fmt-git-diff-addition")
    elseif first == "-" and state.old > 0 then
      state.old = state.old - 1
      return format_span(line, "fmt-git-diff-deletion")
    end
    -- Malformed or truncated hunk: do not infer further content.
    state.phase, state.old, state.new = nil, nil, nil
  end

  if line:match("^diff %-%-git %S.+$") then
    state.phase, state.old, state.new = "header", nil, nil
    return format_span(line, "fmt-git-diff-file-header")
  elseif line:match("^diff %-%-cc ") or line:match("^diff %-%-combined ")
      or line:match("^@@@") or line == "GIT binary patch" then
    state.phase = "unsupported"
    return escape_html(line)
  elseif state.phase == "unsupported" then
    return escape_html(line)
  end

  if (state.phase == "header" or (excerpt and not state.phase))
      and is_diff_metadata(line) then
    return format_span(line, "fmt-git-diff-metadata")
  end
  if (state.phase == "header" or (excerpt and not state.phase))
      and line:match("^%-%-%- .+$") and next_line:match("^%+%+%+ .+$") then
    state.phase = "old-marker"
    return format_span(line, "fmt-git-diff-markers")
  elseif state.phase == "old-marker" and line:match("^%+%+%+ .+$") then
    state.phase = "body"
    return format_span(line, "fmt-git-diff-markers")
  end
  if state.phase == "body" or state.phase == "header" or (excerpt and not state.phase) then
    local hunk = start_diff_hunk(line, state)
    if hunk then return hunk end
  end
  if state.phase == "body" and line == "\\ No newline at end of file" then
    return escape_html(line)
  end
  state.phase, state.old, state.new = nil, nil, nil
  return nil
end

-- Content-only excerpts need a context line as well as a changed line.
-- An isolated ---/+++ pair is instead interpreted as version markers.
local function is_diff_content_excerpt(lines)
  local context, change = false, false
  for _, line in ipairs(lines) do
    local first = line:sub(1, 1)
    if first == " " then context = true
    elseif first == "+" or first == "-" then change = true
    elseif line ~= "\\ No newline at end of file" then return false end
  end
  return context and change
end

local function format_diff_output(text, display, excerpt)
  local lines, html, state = split_lines(text), {}, {}
  local content_only = excerpt and display.patch and is_diff_content_excerpt(lines)
  for i, line in ipairs(lines) do
    local formatted
    if content_only then
      if line:sub(1, 1) == "+" then
        formatted = format_span(line, "fmt-git-diff-addition")
      elseif line:sub(1, 1) == "-" then
        formatted = format_span(line, "fmt-git-diff-deletion")
      end
    elseif display.patch then
      formatted = format_diff_line(line, lines[i + 1] or "", state, excerpt)
    end
    if not formatted and display.stat and not state.phase then
      formatted = format_diffstat_line(line)
    end
    html[#html + 1] = formatted or escape_html(line)
  end
  return table.concat(html, "\n")
end

local function format(text, command, excerpt)
  local display = diff_display(command)
  if display then return format_diff_output(text, display, excerpt) end
end

return {
  format = format,
  format_diff_line = format_diff_line,
  format_diffstat_line = format_diffstat_line
}
