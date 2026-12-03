-- Load internal modules relative to this filter, not the working directory.
-- Keep the public filter path stable for Quarto and the regression suite.
local directory = PANDOC_SCRIPT_FILE:match("^(.*[/\\])") or ""
local function load_module(name, ...)
  local chunk = assert(loadfile(directory .. "terminal-output/" .. name .. ".lua"))
  return chunk(...)
end

local common = load_module("common")
local transcript = load_module("transcript", common)
local diff = load_module("diff", common)
local formatters = {
  load_module("status", common),
  load_module("patch-staging", common, diff),
  diff,
  load_module("branch", common),
  load_module("github-cli", common),
  load_module("commit", common, diff)
}

local escape_html = common.escape_html
local split_transcript = transcript.split_transcript
local format_bash_prompt = transcript.format_bash_prompt

-- A formatter returns nil when it does not recognise the command.
-- Preserve the established dispatch order and literal fallback.
local function format_output(text, command, excerpt)
  for _, formatter in ipairs(formatters) do
    local html = formatter.format(text, command, excerpt)
    if html ~= nil then return html end
  end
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
