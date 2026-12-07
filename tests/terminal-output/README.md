# Terminal output regression tests

These tests verify the automatic terminal output formatter in [`filters/format-terminal-output.lua`](../../filters/format-terminal-output.lua). The conventions being tested are described in the [terminal output formatting style guide](../../development-guides/terminal-output-formatting-style-guide.md).

## Running the tests

Quarto provides the required Pandoc and Lua environment. No separate installation of Pandoc, Lua or a testing library is required.

Run the following command in Git Bash from the root of the repository:

```bash
quarto pandoc \
  --from=markdown \
  --to=html \
  --preserve-tabs \
  --lua-filter=filters/format-terminal-output.lua \
  --lua-filter=tests/terminal-output/run-tests.lua \
  tests/terminal-output/test-cases.md > /dev/null
```

The Markdown reader parses the test cases, the production Lua filter processes them, and the test runner checks the resulting Pandoc document. The `--preserve-tabs` option is required so that literal tabs reach the formatter unchanged, as in the book's HTML configuration.

The generated HTML is discarded through shell redirection; test results are written to standard error and remain visible in the terminal. The test transcripts are static examples: none of their shell or Git commands are executed.

## Interpreting the results

A successful run reports each test as `PASS` and ends with a summary of the number of tests passed. It exits with status zero. On failure, the runner stops at the first discrepancy, identifies the test and the property that failed, and reports the expected and actual values where applicable. Pandoc exits with a nonzero status. Use `echo $?` immediately after the test command to inspect its exit status in Git Bash.

Expected and actual strings are quoted in failure messages to help expose differences in whitespace and special characters. The representation of a tab, for example, may appear as `\9` rather than as visible indentation.

## Test files and coverage

- [`test-cases.md`](test-cases.md) contains the input Markdown, including ordinary terminal blocks, explicit command context, disabled automatic formatting, manual HTML and ordinary code blocks.
- [`run-tests.lua`](run-tests.lua) contains the corresponding independently specified expected results and the assertion runner.

The runner compares the resulting block type, relevant classes and wrapper attributes, and complete raw HTML or code text. The suite covers long and short Git status, commit information and reference decorations, unified diffs and diff statistics, branch listings, full Git Bash prompts, interactive patch staging, GitHub CLI authentication status and issue listings, command boundaries, whitespace, escaping and source-level controls. It includes both tutorial transcripts and constructed positive and negative cases.

The filter entry point loads internal modules from `filters/terminal-output/`. The command above tests the entire implementation through that entry point, so no additional filter arguments or dependencies are required. See the filter organisation section of the style guide for the module responsibilities.

These tests exercise Pandoc's parsing and filter pipeline, not the complete Quarto book rendering process or the appearance of the final HTML. They do not compare colour values or execute the commands in the transcripts. Render the tutorial separately with `quarto render` when checking project integration, visual appearance or changes to the stylesheet. For palette changes, also verify foreground/background contrast as specified in the style guide.

The development baseline was 173 tests, verified using Quarto 1.11.9 with its bundled Pandoc 3.10 and Lua 5.4. This records a tested environment, not a minimum-version requirement or a fixed target for the number of cases. Run the suite in the environment used to render the tutorial, particularly after upgrading Quarto or Pandoc.

## Adding and updating tests

Each test consists of a level-two Markdown heading followed by exactly one block (which may be a supported wrapper containing one block). Add a matching entry to the `cases` table in `run-tests.lua`, in the same order as the headings in `test-cases.md`. The `name` must match the heading, `kind` specifies the expected block type, and `expected` contains the exact expected block text. The optional `wrapper` field identifies the supported enclosing div; extend the runner explicitly if more complex structures are needed.

Specify the expected result according to the style guide rather than copying the formatter's output without review. Include both positive cases (formatting that should be applied) and negative cases (text that should remain unformatted). Preserve literal tabs, spaces and newlines in the input. When constructing expected Lua strings, use `\t` and `\n` where appropriate.

Run the entire suite whenever the formatter changes. Update existing expectations only when the intended behavior changes, for example when adding support for a previously unsupported command. A failure caused by unintended behavior should be fixed in the formatter, not hidden by changing the expected result.

During the initial development, four deliberate defects in a temporary copy of the filter were tested: an incorrect CSS class, disabled HTML escaping, ignored `.no-format` and removed indentation. All were detected and returned a nonzero exit status. Never introduce such mutations into the committed production filter.
