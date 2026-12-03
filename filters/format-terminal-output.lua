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


-- Wrap literal text in a semantic formatting span.
local function format_span(text, class)
  return '<span class="' .. class .. '">' ..
    escape_html(text) .. '</span>'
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
    elseif option:match("^[%w_./%-]+$") and is_status_branch_name(option) then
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
  if not is_status_branch_name(name) or name:find("[,%]]") then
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
    if not is_status_branch_name(name) then return escape_html(line) end
  end

  local remote = marker ~= "*" and (display.remote
    or (display.all and name:match("^remotes/[^/]+/.")))
  if remote and not name:find("/", 1, true) then return escape_html(line) end
  local class = marker == "*" and "fmt-git-branch-current"
    or (remote and "fmt-git-branch-remote" or nil)

  local suffix
  if remote then
    local target = rest:match("^ +%-> (%S+)$")
    if target and is_status_branch_name(target) then suffix = escape_html(rest) end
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

-- Format the output associated with an individual command.
local function format_output(text, command, excerpt)
  local format = status_format(command)

  if format == "long" then
    return format_long_status(text)
  elseif format == "short" then
    return format_short_status(text)
  end

  if patch_staging_command(command) then return format_patch_staging(text, excerpt) end

  local diff = diff_display(command)
  if diff then return format_diff_output(text, diff, excerpt) end

  local branch = branch_display(command)
  if branch then return format_branch_output(text, branch) end

  local gh = gh_display(command)
  if gh then
    if gh.auth then return format_gh_auth(text) end
    return format_gh_issues(text, gh)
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
    if segment.prompt_header then
      html[#html + 1] = format_bash_prompt(segment.prompt_header)
    end

    -- Preserve the original command line.
    if segment.prompt then
      html[#html + 1] = escape_html(segment.prompt)
    end

    -- Format the associated output.
    if #segment.output > 0 then
      html[#html + 1] = format_output(
        table.concat(segment.output, "\n"),
        segment.command,
        segment.prompt == nil and segment.command ~= nil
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
