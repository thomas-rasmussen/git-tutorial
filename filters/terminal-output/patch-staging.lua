local common, diff = ...
local escape_html = common.escape_html
local split_lines = common.split_lines
local format_span = common.format_span

local format_diff_line = diff.format_diff_line

-- Recognise patch staging, not the general interactive menu or ordinary add.
local function patch_staging_command(command)
  if not command then return false end
  local options = command:match("^git[ \t]+add[ \t]+(.+)$")
  if not options then return false end
  local patch, pathspec = false, false
  for option in options:gmatch("[^ \t]+") do
    if not pathspec and (option == "-p" or option == "--patch") then
      patch = true
    elseif not pathspec and option == "--" then
      pathspec = true
    elseif option:match("^[%w_./%-]+$") and not option:match("^%-") then
      -- Simple literal paths only.
    else
      return false
    end
  end
  return patch
end

local staging_questions = {
  ["Stage this hunk"] = true,
  ["Stage addition"] = true,
  ["Stage deletion"] = true,
  ["Stage mode change"] = true
}

-- Keep the separator following the question and the response literal.
local function staging_prompt(line)
  local prompt, current, total, question, choices, response = line:match(
    "^(%((%d+)/(%d+)%) ([a-zA-Z ]+) %[(.-)%]%?)(.*)$"
  )
  if not prompt or not staging_questions[question] or tonumber(current) < 1
      or tonumber(current) > tonumber(total)
      or (response ~= "" and not response:match("^[ \t]")) then
    return nil
  end
  if not choices:match("^y,n,q,a,d,") or not choices:match(",%?$") then return nil end
  for choice in choices:gmatch("[^,]+") do
    if not choice:match("^[ynqads epjJkKgP/?]$") or choice == " " then return nil end
  end
  if choices:find(",,", 1, true) then return nil end
  return format_span(prompt, "fmt-git-interactive-prompt") .. escape_html(response),
    response:match("^[ \t]*(.-)[ \t]*$")
end

-- Exact help lines observed in Git's patch-staging dialogue.
local staging_help = {
  ["y - stage this hunk"] = true,
  ["n - do not stage this hunk"] = true,
  ["q - quit; do not stage this hunk or any of the remaining ones"] = true,
  ["a - stage this hunk and all later hunks in the file"] = true,
  ["d - do not stage this hunk or any of the later hunks in the file"] = true,
  ["j - leave this hunk undecided, see next undecided hunk"] = true,
  ["J - leave this hunk undecided, see next hunk"] = true,
  ["K - leave this hunk undecided, see previous hunk"] = true,
  ["g - select a hunk to go to"] = true,
  ["/ - search for a hunk matching the given regex"] = true,
  ["s - split the current hunk into smaller hunks"] = true,
  ["e - manually edit the current hunk"] = true,
  ["p - print the current hunk, 'P' to use the pager"] = true,
  ["? - print help"] = true
}

local function staging_error(line)
  return line:match("^Unknown command '.+' %(use '%?' for help%)$")
    or line:match("^Only one letter is expected, got '.+'$")
    or line == "No other hunks to goto"
    or line:match("^Sorry, only %d+ hunks available%.$")
    or line == "No hunk matches the given pattern"
end

local function format_patch_staging(text, excerpt)
  local lines, html, state = split_lines(text), {}, {}
  local dialogue, help = false, false
  for i, line in ipairs(lines) do
    local formatted, response
    local active_hunk = state.old and (state.old > 0 or state.new > 0)
    if not active_hunk and state.phase ~= "unsupported" then
      if state.phase or dialogue or excerpt then
        formatted, response = staging_prompt(line)
      end
      if formatted then
        -- Subsequent hunks may be split or reprinted without a file header.
        state = {phase = "body"}
        dialogue, help = true, response == "?" or response == ""
      elseif dialogue and line:match("^Split into %d+ hunks%.$") then
        formatted = format_span(line, "fmt-git-interactive-header")
        help = false
      elseif dialogue and help and staging_help[line] then
        formatted = format_span(line, "fmt-git-interactive-help")
      elseif dialogue and staging_error(line) then
        formatted = format_span(line, "fmt-git-interactive-error")
        help = false
      elseif state.phase == "body" and (line:match("^old mode [0-7]+$")
          or line:match("^new mode [0-7]+$")) then
        -- Mode-change metadata can follow the version markers in add -p.
        formatted = format_span(line, "fmt-git-diff-metadata")
      end
    end
    if not formatted then
      if dialogue and not line:match("^@@ ") and not line:match("^diff %-%-") then
        -- Other feedback, selection lists, and secondary prompts stay plain.
        formatted = escape_html(line)
        help = false
      else
        dialogue, help = false, false
        formatted = format_diff_line(line, lines[i + 1] or "", state, excerpt)
      end
    end
    html[#html + 1] = formatted or escape_html(line)
  end
  return table.concat(html, "\n")
end

local function format(text, command, excerpt)
  if patch_staging_command(command) then return format_patch_staging(text, excerpt) end
end

return {
  format = format
}
