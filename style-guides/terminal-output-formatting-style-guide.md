# Terminal output formatting style guide

## Purpose and scope

This guide defines how terminal output is presented throughout the Git tutorial. It is intended for authors and maintainers and serves as the specification for both automatic and manual formatting of terminal output.

The purpose of formatting is to reproduce the meaningful visual distinctions made by Git, Git Bash, and the GitHub CLI, while maintaining a consistent and readable presentation throughout the tutorial. The tutorial does not aim to reproduce the precise appearance of every terminal emulator or configuration.

The guide applies to terminal blocks in the main text, examples, exercises, hints, and solutions, including excerpts of terminal output shown without the corresponding command. Formatting of commands in prose and conventions for writing commands are covered by the [terminal command style guide](terminal-command-style-guide.md). Text editor illustrations, directory structure illustrations, and diagrams are outside the scope of this guide.

## 1. General principles

- Use formatting to convey meaning, not for decoration or emphasis unrelated to the output of the command.
- Base formatting on the command and the structure of its output. Do not assign colours solely according to the position of words or the presence of particular strings.
- Preserve the contents of terminal blocks, including commands, output, indentation, spaces, tabs, line breaks, and special characters. Formatting must not change the meaning or contents of the transcript.
- Leave text in the default terminal style unless a formatting convention applies. In particular, do not introduce general syntax highlighting for shell commands.
- Apply equivalent formatting to equivalent output, regardless of the chapter or whether the output occurs in an example or an exercise solution.
- Use semantic CSS classes for ordinary terminal output, including manually formatted output. Use general-purpose classes only when no appropriate semantic class exists or when a deliberate exception is needed.
- Prefer automatic formatting where it can be applied reliably. Retain manual formatting where the information required to determine the correct formatting is not available in the transcript or where automatic formatting would be disproportionately complex.
- Technical correctness and the learning objectives of the tutorial take precedence over visual fidelity to a particular terminal.

## 2. Terminal appearance and formatting classes

Terminal blocks use the `.terminal` class defined in [`styles.css`](../styles.css). The stylesheet controls the background, default foreground colour, monospace font, font size, line spacing, padding, margins, tab stops, and horizontal scrolling. Preserve the layout of the output rather than wrapping long lines automatically.

The stylesheet also defines the terminal colour palette and the formatting classes used throughout this guide. The classes are organised as follows:

| Prefix | Purpose |
| --- | --- |
| `fmt-git-` | Semantic formatting of Git output. |
| `fmt-bash-` | Semantic formatting of Git Bash prompts and output from shell utilities. |
| `fmt-gh-` | Semantic formatting of GitHub CLI output. |
| `col-ansi-` | General-purpose foreground colours for manual exceptions. |
| `fmt-` (without a tool-specific prefix) | General-purpose text attributes for manual exceptions. |

A semantic class defines the complete intended formatting of an element, including colour, font weight, and any other applicable text attributes. Do not add a separate colour or bold class to an element whose semantic class already provides the required formatting.

Use the CSS custom properties defined in `styles.css` to control the actual colours. Do not specify hexadecimal colour values, inline CSS, or ad hoc HTML formatting in individual transcripts. If a colour needs to be changed across the tutorial, change its definition in the stylesheet instead.

The colour descriptions in the tables below refer to the current stylesheet. Some colours are intentionally different from the general-purpose ANSI palette. The exact RGB values are maintained in the stylesheet, not duplicated in this guide. Bold and bright colours are independent attributes. A bold element is not necessarily displayed in a bright colour.

The current palette is based on the appearance of Git Bash for Windows using Mintty. The palette may be adjusted to improve readability while preserving the semantic distinctions in the output. The guide specifies the intended formatting, not the exact ANSI escape sequences emitted by a particular application version.

Use a minimum foreground/background contrast ratio of 4.5:1 for ordinary terminal text and all semantic foreground colours, following the [WCAG 2.2 contrast (minimum) criterion](https://www.w3.org/TR/WCAG22/#contrast-minimum). Prefer a margin above this minimum where practical. The palette retains the meaningful colour distinctions of Git Bash while improving the readability of red, the prompt environment colour, and bright blue. General-purpose ANSI utility colours are retained for deliberate exceptions; their availability does not imply that they are suitable for ordinary text. Recheck contrast against the terminal background when adjusting the palette. Contrast alone does not establish accessibility: preserve textual indicators and structural distinctions so that colour is not the sole means of communicating meaning.

### Commands, prompts, and output

Leave the following elements in the default terminal style unless specified otherwise:

- The `$` shell prompt and `>` continuation prompt.
- Command names, options, arguments, paths, quotation marks, redirections, and shell operators entered by the user.
- Bash comments entered or displayed as part of a command sequence.
- Responses entered by the user at interactive prompts.
- Ordinary command output, explanations, hints, and error messages for which no specific formatting convention is defined.
- Blank lines and separating whitespace.

The coloured components of a full Git Bash prompt are an exception, as described in Section 4.

## 3. Git output

### 3.1 Commit information and reference decorations

Apply the following conventions to commit information displayed by `git log`, `git show`, `git reflog`, and other commands that display commit information in an equivalent format.

| Element | CSS class | Colour | Font weight |
| --- | --- | --- | --- |
| Commit ID or `commit <id>` header | `fmt-git-commit-id` | Yellow | Normal |
| `HEAD` in a reference decoration | `fmt-git-ref-head` | Cyan | Bold |
| Local branch decoration | `fmt-git-ref-local` | Green (reference-specific shade) | Bold |
| Remote-tracking branch decoration | `fmt-git-ref-remote` | Red | Bold |
| Tag decoration | `fmt-git-ref-tag` | Yellow (tag-specific shade) | Bold |
| Reference decoration punctuation | `fmt-git-ref-punctuation` | Yellow | Normal |

For example:

```text
$ git log --oneline --all
3a91b24 (HEAD -> main, origin/main) Update file.txt
7c82d13 (tag: v1.0, feature) Add file.txt
```

Format the abbreviated commit IDs in yellow. Format `HEAD` in bold cyan, `main` and `feature` in bold green, `origin/main` in bold red, and `tag: v1.0` in bold yellow. Format the parentheses, commas, and arrows in yellow using `fmt-git-ref-punctuation`. Leave the commit messages and separating spaces unformatted.

Additional conventions:

- In the standard multi-line format, apply `fmt-git-commit-id` to the entire `commit <id>` portion of the header, including the word `commit`. In the one-line format, apply it only to the commit ID.
- Apply the same formatting to full and abbreviated commit IDs in these formats.
- Colour only the actual `HEAD` decoration in cyan. The arrow following `HEAD` is always yellow and is not bold. This also applies to arrows between remote-tracking references, such as `origin/HEAD -> origin/main`, when displayed as a reference decoration.
- A detached HEAD decoration, `(HEAD)`, follows the same rules without an arrow or branch name.
- A remote-tracking reference such as `origin/HEAD` is formatted as a remote-tracking reference, not as the local `HEAD` decoration.
- Include the `tag:` prefix and the tag name in the tag class; the surrounding punctuation uses the punctuation class.
- Leave author information, dates, commit messages, and reflog selectors such as `HEAD@{0}` in the default style. Leave references mentioned in descriptions of reflog operations unformatted.
- Do not interpret parentheses in commit messages as reference decorations, or colour hexadecimal strings in commit messages or other arbitrary text.
- Leave commit IDs unformatted when the command does not use this type of commit display, for example in `git show-ref`, `git rev-parse`, ordinary command summaries, and file contents.

#### Automatic recognition and ambiguous reference decorations

Plain text does not retain Git's reference namespace information or the boundary between a decoration and a commit subject. A group such as `(feature)` immediately after a commit ID in one-line output may be a branch decoration or part of the subject itself. Do not infer the meaning solely from its position.

For standard multi-line commit headers and numeric reflog entries, the surrounding structure identifies the decoration group. In one-line logs, automatically format a complete recognised decoration group only if it includes a stronger reference cue (such as `HEAD`, a tag prefix, a qualified reference, or a recognised remote-tracking reference). Leave a group consisting only of ordinary short branch names unformatted. These cues are still heuristics, not proof: a subject can contain identical text. Respect explicit decoration-disabling options. Use manual HTML when the intended formatting is ambiguous or these recognition rules do not reproduce the intended output.

Fully qualified `refs/heads/` and `refs/remotes/` names identify their respective namespaces. For shortened decorations, the formatter recognises `origin/` and `upstream/` as remote prefixes in the tutorial's examples, and treats the target of an ordinary `HEAD ->` decoration as a local branch. Do not classify all names containing a slash as remote-tracking branches. Other ambiguous shortened names, unfamiliar decoration syntax, and names containing ambiguous delimiters require manual formatting if their intended semantics cannot be determined.

The initial implementation supports standard `git log` (including `--oneline`), standard multi-line commit displays from `git show`, and ordinary numeric `git reflog` entries. Custom formats, unfamiliar options, and object-path expressions remain unformatted. Commit IDs and recognisable decorations can be formatted in one-line graph output, but graph line colouring remains manual. When `git show` or `git log -p` includes a diff, apply the shared diff formatting conventions to the diff portion of the output.

### 3.2 Status output

Apply the following conventions to `git status` output. The same semantic classes are used in both the long and short status formats.

| Element | CSS class | Colour |
| --- | --- | --- |
| Staged changes | `fmt-git-status-staged` | Green |
| Unstaged changes | `fmt-git-status-unstaged` | Red |
| Untracked files | `fmt-git-status-untracked` | Red |
| Unmerged paths | `fmt-git-status-unmerged` | Red |
| Ignored files, when explicitly listed | `fmt-git-status-ignored` | Red |
| Detached HEAD status information | `fmt-git-status-detached` | Red |
| Highlighted operation-in-progress information | `fmt-git-status-operation` | Red |
| Local branch in short status branch information | `fmt-git-status-local-branch` | Green |
| Upstream branch in short status branch information | `fmt-git-status-remote-branch` | Red |
| Number of commits ahead in short status branch information | `fmt-git-status-ahead` | Green |
| Number of commits behind in short status branch information | `fmt-git-status-behind` | Red |

All these classes use normal font weight. The conventions below are based on representative English-language output from Git 2.47.3 with default status colours enabled. Verify additional variants before extending these rules.

#### Long status format

```text
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   file1.txt
        new file:   file2.txt

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
        modified:   file3.txt

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        file4.txt
```

Format the file entries in `Changes to be committed` using `fmt-git-status-staged`, the entries in `Changes not staged for commit` using `fmt-git-status-unstaged`, and the entries in `Untracked files` using `fmt-git-status-untracked`.

For each file entry, format the status description (if present) and the associated path or paths, including internal separating spaces. Leave leading indentation outside the formatted span. Determine the class from the section in which the entry occurs, not from the type of change (e.g. `new file`, `modified`, `deleted`, or `renamed`).

Use `fmt-git-status-unmerged` for entries in the `Unmerged paths` section and `fmt-git-status-ignored` for entries in the `Ignored files` section. Recognise the following descriptions specifically within the `Unmerged paths` section:

| Short status pair | Long status description |
| --- | --- |
| `DD` | `both deleted` |
| `AU` | `added by us` |
| `UD` | `deleted by them` |
| `UA` | `added by them` |
| `DU` | `deleted by us` |
| `AA` | `both added` |
| `UU` | `both modified` |

Keep section headings, instructions, the ordinary `On branch` line, upstream tracking information, and summary messages unformatted.

For detached HEAD messages, use `fmt-git-status-detached` for the prefix `HEAD detached at` or `HEAD detached from`, including the following separating space, but not the subsequent commit ID, tag or branch name.

For operation-in-progress messages, use `fmt-git-status-operation` for the prefix `interactive rebase in progress; onto` or `rebase in progress; onto`, including the following separating space, but not the subsequent commit ID. Leave other operation-related messages unformatted, including merge conflict notices, messages about a merge awaiting its final commit, and cherry-pick or revert status messages. Verify additional variants before extending these rules.

#### Short status format

```text
$ git status -s
A  file1.txt
 M file2.txt
MM file3.txt
?? file4.txt
```

For ordinary tracked-file entries, colour a non-space character in the first status column using `fmt-git-status-staged` and a non-space character in the second status column using `fmt-git-status-unstaged`. For `MM`, therefore, format the first `M` in green and the second `M` in red.

- Format both characters of `??` using `fmt-git-status-untracked`.
- Format both characters of `!!` using `fmt-git-status-ignored`.
- For an unmerged status pair (`DD`, `AU`, `UD`, `UA`, `DU`, `AA`, or `UU`), use `fmt-git-status-unmerged` for both characters. Do not interpret these as ordinary staged and unstaged status indicators.
- Leave all spaces and filenames unformatted, including the old and new names in rename entries and the arrow between them.
- Do not apply these conventions to porcelain output merely because it resembles the short status format. Such output is intended for machine consumption and should be left unformatted unless specifically illustrated otherwise.

#### Short status branch information

When short status output includes branch information (e.g. `git status -sb`), recognise the following header forms:

| Example header | Formatting |
| --- | --- |
| `## main` | Local branch name only |
| `## main...origin/main` | Local and upstream branch names |
| `## main...origin/main [ahead 2]` | Branch names and ahead count |
| `## main...origin/main [behind 3]` | Branch names and behind count |
| `## main...origin/main [ahead 2, behind 3]` | Branch names and both counts |
| `## main...origin/main [gone]` | Branch names only |
| `## No commits yet on main` | Local branch name only |
| `## HEAD (no branch)` | Entire `HEAD (no branch)` expression |

Use `fmt-git-status-local-branch` for the local branch name and `fmt-git-status-remote-branch` for the upstream branch name. Use `fmt-git-status-ahead` and `fmt-git-status-behind` for the respective numeric commit counts, not the words `ahead` and `behind`. Use `fmt-git-status-detached` for `HEAD (no branch)`.

Leave the leading `##`, spaces, separators, brackets, tracking labels, `gone`, and the introductory text `No commits yet on` unformatted. Leave unrecognised branch header forms unformatted. These rules do not apply to porcelain output.

### 3.3 Diff output

Apply the following conventions to the unified diff format displayed by `git diff`, `git show`, `git log -p`, `git add -p`, and equivalent commands.

| Element | CSS class | Colour |
| --- | --- | --- |
| File header (`diff --git ...`) | `fmt-git-diff-file-header` | Bright white |
| File metadata (`index ...`, `new file mode ...`, etc.) | `fmt-git-diff-metadata` | Bright white |
| File version markers (`--- ...`, `+++ ...`) | `fmt-git-diff-markers` | Bright white |
| Hunk header (`@@ ... @@`) | `fmt-git-diff-hunk-header` | Cyan |
| Added line, including the leading `+` | `fmt-git-diff-addition` | Green |
| Deleted line, including the leading `-` | `fmt-git-diff-deletion` | Red |

All these classes use normal font weight. Bright white is a deliberate approximation of the emphasis used by Git for file headers and metadata.

```text
$ git diff
diff --git a/file.txt b/file.txt
index 24710b0..ce44375 100644
--- a/file.txt
+++ b/file.txt
@@ -1,3 +1,3 @@
 First line
-Old content
+New content
 Last line
```

Apply the corresponding class to each complete file header, metadata line, file version marker, added line, and deleted line. Format the hunk range including the opening and closing `@@` in cyan; leave an optional trailing context description in the default style. Leave unchanged context lines, including their leading space, unformatted.

Distinguish the structural parts of a diff from its contents. In particular, do not interpret a line beginning with `+++` or `---` as a file version marker when it occurs as an added or deleted line inside a hunk. A file's contents may themselves resemble diff headers or Git output.

Treat `\ No newline at end of file` as a diff annotation, not an added or deleted line; leave it unformatted. Unusual diff formats, such as combined diffs and custom word-diff output, should be left unchanged or formatted manually until specific conventions are established.

The same rules apply to isolated diff excerpts used to explain the structure of a diff, even when the command or surrounding lines are omitted. An excerpt must have enough context to identify its elements reliably; otherwise retain manual formatting.

#### Automatic recognition

The formatter tracks the old and new line counts from each unified hunk header. Within the hunk, a leading space consumes one line from each version, a leading `-` consumes one old line, and a leading `+` consumes one new line. Newline annotations consume neither. Do not interpret `---` and `+++` as file version markers within a hunk. After the counts are exhausted, recognise only subsequent structural elements, not arbitrary lines beginning with `+` or `-`. Stop interpreting hunk content if its structure is inconsistent.

Ordinary `git diff` invocations, including `--staged`, `--cached`, simple revision and path operands, and supported unified-diff options, use the same parser as standard commit patches in `git show` and `git log -p`. In commit output, require a recognised commit header before interpreting patch content. Unfamiliar options, custom formats, combined diffs and binary patch payloads remain unformatted. Recognised ordinary file headers and metadata preceding a binary payload may still receive formatting. Interactive patch prompts are handled separately.

For an output-only excerpt, supply explicit command context (for example, `command="git diff"`). Standalone metadata, a paired set of version markers, or a hunk header can then be recognised. A content-only excerpt requires at least one context line and one changed line; an isolated set of changed lines without structural context is ambiguous. Use manual formatting for ambiguous excerpts, particularly where a pair of lines could represent either markers or file content.

#### Diff statistics

In diff statistics displayed by commands such as `git diff --stat`, `git merge`, and `git pull`, format the addition and deletion indicators using the corresponding diff classes.

```text
 file.txt | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
```

In this example, colour `+++` green and `--` red on the first line. Leave filenames, counts, separators, and the summary line unformatted. Do not format `+` or `-` characters merely because they occur elsewhere in the output. Recognise ordinary numeric diffstat rows in supported `git diff --stat`, `git show --stat`, `git log --stat`, `git merge`, and `git pull` output. Preserve binary-size information and summary lines. The numbers of visible signs need not equal the displayed change count, because Git may scale the graph to fit the terminal width.

### 3.4 Branch listings

Apply these conventions to branch listings produced by `git branch`, including listings of remote-tracking branches and verbose listings when relevant.

| Element | CSS class | Colour |
| --- | --- | --- |
| Current branch or current detached HEAD entry | `fmt-git-branch-current` | Green |
| Remote-tracking branch entry | `fmt-git-branch-remote` | Red |
| Upstream branch information in a verbose listing | `fmt-git-branch-upstream` | Blue (directory-specific shade) |

All three classes use normal font weight. The rules below are based on representative English-language output from Git 2.47.3 with default branch colours enabled. Leave alignment padding outside formatting spans.

```text
$ git branch -a
  feature
* main
  remotes/origin/feature
  remotes/origin/main
```

Format `main` in green, the remote-tracking branch names in red, and leave the inactive local branch, current-branch marker `*`, and indentation unformatted. If a remote symbolic reference is displayed as `remotes/origin/HEAD -> origin/main`, format the reference name in red and leave the separator and target unformatted unless the target is independently highlighted in the illustrated output.

Do not use the reference decoration classes from Section 3.1 for branch listings. A local branch name in a commit history decoration is bold green, whereas an inactive local branch in an ordinary branch listing is unformatted.

Leave branch creation, switching, and deletion messages unformatted. Do not colour branch names in arbitrary Git output just because they match the name of a branch.

#### Automatic recognition and verbose listings

Support ordinary `git branch`, `--list`, `-a`/`--all`, `-r`/`--remotes`, and `-v`/`--verbose` (including double verbose and combinations of listing options). In a remote-only listing, remote-tracking branch names lack the `remotes/` prefix. In an all-branches listing, use that prefix to identify remote-tracking entries; a current-branch marker takes precedence. An inactive local branch with an identical prefix is ambiguous in plain text and may require manual formatting. In a local-only listing, a slash in a name is not evidence that the branch is remote-tracking.

The current detached HEAD entry, for example `(HEAD detached at v1.0)` or `(HEAD detached from v1.0)`, uses the current-branch class for the entire parenthesised expression. In verbose listings, leave the alignment padding, commit IDs, tracking counts and commit subjects unformatted. Git's `-vv` output can include an upstream name within square brackets: for example `[origin/main: ahead 2, behind 1]`. Use `fmt-git-branch-upstream` for the upstream name only, leaving brackets, colon, separating space and tracking information in the default style. The remote symbolic-reference target also remains unformatted.

A bracketed commit subject can resemble an upstream annotation. In double-verbose local entries, recognise the verified tracking suffixes (`ahead`, `behind`, both counts, or `gone`) or a known remote prefix (`origin/`, `upstream/`, or `refs/remotes/`). Without these cues, leave bracketed text unformatted. These are conservative heuristics, not proof of the underlying branch relationships. Do not interpret bracketed subjects in remote entries or single-verbose listings as upstream information.

Linked-worktree entries (marked `+`) and worktree paths, custom formats, unfamiliar options, and shell patterns are outside the current automatic formatting scope. Literal branch filters after `--list` are supported. Use manual formatting if the intended result cannot be obtained from these rules.

### 3.5 Commit history graphs

Use the normal commit and reference formatting conventions from Section 3.1 for commit information in `git log --oneline --all --graph` output.

The graph itself requires separate formatting:

| Element | CSS class | Colour |
| --- | --- | --- |
| Graph lines assigned the first colour | `fmt-git-graph-line-1` | Red |
| Graph lines assigned the second colour | `fmt-git-graph-line-2` | Green |

Both classes use normal font weight. Leave commit markers (`*`) and separating spaces unformatted.

```text
$ git log --oneline --all --graph
*   29ecaa1 Merge branch 'feature'
|\
| * f1efd73 Feature content
* | 5cea921 Fix bug
|/
* 61fb409 Initial commit
```

For this example, colour the left `|` in red on the two lines immediately below the merge commit. Colour the `\` on the first of those lines, the `|` beside `5cea921`, and the closing `|/` in green.

Graph colours must follow the actual graph segments, including transitions between columns. Do not assign colours merely according to the horizontal position of a character, the branch name, or a presumed association between a colour and a particular branch. Graph colours are unrelated to the semantic branch colours used in reference decorations or the colours used in Draw.io diagrams.

Initially, format graph lines manually, using the original coloured output as the reference where available. If additional graph colours are required, extend the semantic graph class inventory. Avoid guessing missing colour assignments. Until a reliable automatic or hybrid approach is established, a complete graph transcript may be treated as a manual exception. Preserve the possibility of automatically formatting the commit IDs and decorations while retaining manually formatted graph lines.

### 3.6 Interactive output

Interactive Git commands, particularly `git add -p`, use the ordinary diff classes for displayed patches and the following classes for interactive elements:

| Element | CSS class | Colour | Font weight |
| --- | --- | --- | --- |
| Interactive prompt | `fmt-git-interactive-prompt` | Bright blue | Bold |
| Highlighted interactive header | `fmt-git-interactive-header` | Bright white | Bold |
| Highlighted interactive help | `fmt-git-interactive-help` | Red | Bold |
| Highlighted interactive error | `fmt-git-interactive-error` | Red | Bold |

```text
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s
Split into 2 hunks.
```

Format the prompt up to and including the final question mark using `fmt-git-interactive-prompt`. Leave the separating space and the response `s` unformatted. Format `Split into 2 hunks.` (and the equivalent message with another numeric count) using `fmt-git-interactive-header`. Git 2.47.3 highlights this message in bold by default. Leave other unrecognised feedback in the default style.

Apply the diff rules to subsequent hunks even when their file headers are not repeated. The formatting of interactive headers, help, and errors applies only to portions of the output intended to receive emphasis, not to all headings, help text, or error messages in Git output. Verify the exact forms of such output as they are introduced into the tutorial.

#### Automatic recognition

Support `git add -p` and `git add --patch` with simple literal path arguments, including an optional `--` separator. Reuse the unified diff parser and its hunk line counts. A recognised staging prompt after a patch establishes a dialogue boundary: subsequent split or reprinted hunks may begin with a hunk header rather than a new file header. Mode-change metadata may appear after the file version markers in patch staging. The four verified question forms are `Stage this hunk`, `Stage addition`, `Stage deletion`, and `Stage mode change`. Require a valid numeric hunk index and recognised option list. An isolated prompt excerpt requires explicit command context.

Use the interactive-help class for verified help lines following a help request, and the interactive-error class for verified dialogue errors (unknown command, invalid multiple-letter response, no other hunks, invalid hunk number, or no matching hunk). Preserve the responses, secondary selection and search prompts, and hunk selection lists without formatting. The general `git add -i` menu, external editor interaction, unrecognised dialogue variants and unfamiliar options are not automatically formatted. These rules are based on representative English-language output from Git 2.47.3. Use manual formatting for other variants when needed.

Interactive rebase instructions displayed in a text editor are not terminal output and are not covered by these rules.

## 4. Git Bash prompts and shell utility output

### 4.1 Full Git Bash prompts

When illustrating the full Git Bash prompt, apply the following conventions:

| Element | CSS class | Colour |
| --- | --- | --- |
| User and hostname | `fmt-bash-prompt-user-host` | Green (prompt-specific shade) |
| Shell environment (e.g. `MINGW64`) | `fmt-bash-prompt-environment` | Magenta (prompt-specific shade) |
| Current working directory | `fmt-bash-prompt-cwd` | Yellow |
| Branch information in the prompt | `fmt-bash-prompt-branch` | Cyan |

All four classes use normal font weight.

```text
username@computer-id MINGW64 ~/my-project (main)
$ git status
```

Format the user and hostname as a single element, the environment as a single element, the entire current working directory, and the branch information including its parentheses. Leave separating spaces and the `$` prompt unformatted. Apply the same rules when a full prompt is displayed without an accompanying command, or when several full prompts appear in the same transcript.

Most examples use an abbreviated `$` prompt without the preceding information. Do not add the full prompt merely to make use of these formatting conventions. Do not colour a path, username, or branch name appearing elsewhere as though it were part of the prompt.

#### Automatic recognition

Recognise the standard `user@host MINGW64 directory (branch)` information line (also accepting `MINGW32`), with or without the branch suffix. In a transcript, require that the next line be a `$` shell prompt, with or without an entered command. A standalone information line is also supported when it is the only nonblank line in the block and no explicit command context is supplied. Treat a recognised information line as a new prompt boundary, independent of the preceding command's output. Preserve the separators and the original command line without formatting them. Directory paths may contain spaces.

The simple parenthesised branch suffix is interpreted according to the tutorial's prompt convention. A directory name ending in a space and a parenthesised word can be indistinguishable from a branch suffix in plain text. Use manual formatting for such ambiguous directory names and for custom prompts, unfamiliar environment identifiers or more elaborate branch and operation indicators. The command should be placed on its own `$` line, not appended to the information line. Correct the existing same-line prompt example in the Getting Started chapter during source migration.

Output containing a prompt-like information line without a following `$` line is not normally treated as a new prompt. Literal file contents can nevertheless imitate a complete two-line prompt, and the formatter cannot reliably distinguish that text from a genuine command boundary. Use `.no-format` or manual HTML for such transcripts, as described in Section 7.

### 4.2 Directory listings

In output from `ls` and its variants, use `fmt-bash-ls-directory` for directory names. The class uses a directory-specific blue shade and normal font weight.

```text
$ ls
file1.txt  file2.txt  subdir/
```

Format `subdir` in blue. Leave ordinary filenames, the trailing classification slash, and separating whitespace unformatted. In recursive or long listings, leave headings, permissions, dates, sizes, and other metadata unformatted unless a separate convention is established.

Initially, format directory listings manually. A plain listing may not contain enough information to determine whether an entry is a directory. Do not infer this from filename extensions or naming conventions. An explicit trailing slash, file type indicator, or known directory structure can provide evidence for manual formatting and may allow reliable automatic formatting in the future.

Do not introduce a trailing slash or change the output solely to make automatic formatting possible. A directory structure illustration that is not terminal output uses `.directory-structure` instead and is outside this guide.

### 4.3 Other shell output

Leave ordinary output from commands such as `pwd`, `cat`, `echo`, `touch`, `mkdir`, `mv`, and `rm` in the default style. In particular, the contents of a file displayed with `cat` must not be interpreted as Git output even if they contain commit IDs, diff markers, status indicators, or apparent shell prompts.

## 5. GitHub CLI output

The GitHub CLI has its own formatting conventions. Use the following classes when the relevant elements occur in illustrated output:

| Element | CSS class | Colour | Other formatting |
| --- | --- | --- | --- |
| Success indicator | `fmt-gh-success` | Green | None |
| Error indicator | `fmt-gh-error` | Red | None |
| Highlighted value or title | `fmt-gh-value` | Bright white | None |
| Open issue identifier in an issue listing | `fmt-gh-issue-id` | Bright green | None |
| Table column heading | `fmt-gh-table-header` | Grey (muted) | Underline |
| Secondary information | `fmt-gh-muted` | Grey (muted) | None |

All six classes use normal font weight.

For `gh auth status`, use `fmt-gh-success` for the successful authentication indicator (`✓`), and `fmt-gh-value` for the highlighted host, account name, active account value, protocol, redacted token, and token scopes. Leave the explanatory text and labels unformatted. Apply `fmt-gh-error` to a corresponding failure indicator when shown.

For example:

```text
$ gh auth status
github.com
  ✓ Logged in to github.com account your-user-name (keyring)
  - Active account: true
  - Git operations protocol: https
  - Token: gho_************************************
  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'
```

For `gh issue list`, format the column headings with `fmt-gh-table-header`, open issue identifiers with `fmt-gh-issue-id`, issue titles with `fmt-gh-value`, and relative update times with `fmt-gh-muted`.

```text
$ gh issue list
ID  TITLE                LABELS  UPDATED
#1  Implement feature A          about 1 minute ago
```

Preserve column alignment. Do not apply these classes to arbitrary tables or to every number preceded by `#`. Authentication credentials must be redacted before including output in the tutorial; the formatting process is not responsible for redaction.

#### Automatic recognition

The authentication formatter recognises ordinary `gh auth status`, including `--active` and simple hostname filters. Recognise host headings only when followed by a matching account-status line. Apply the success or error class to the indicator alone (`✓` or `X`); the verified failure and timeout forms can identify either an account or a token source. Apply the value class to recognised account names and fields, including boolean active-account values, HTTPS or SSH protocols, masked token strings, and scope lists. Leave unfamiliar messages and fields in the default style. The bright-white value class is a deliberate approximation of the emphasis in the CLI's output. A token must already be redacted: unmasked values are not automatically formatted, but remain in the output as literal text. Never rely on the formatter to remove secrets.

The issue-list formatter recognises the terminal table with the four columns `ID`, `TITLE`, `LABELS`, and `UPDATED`. Derive the column boundaries from the header and preserve all spaces, including padding. Format only recognised rows with a numeric issue identifier and a recognised relative update time. The current column parser requires ASCII rows because byte positions do not reliably represent display widths for Unicode text. Leave other rows, alternate column layouts, and non-terminal tab-separated output unformatted. Labels can carry arbitrary repository-defined colours that cannot be reconstructed from their names; leave labels unformatted.

GitHub CLI colours issue identifiers according to issue state and, for closed issues, the state reason. Its terminal issue list does not expose that reason. Use the existing green identifier class only for the default open-issue listing or an explicit open-state filter. Leave identifiers unformatted for `--state closed` and `--state all`; retain other supported table formatting. Support simple state, limit, and repository options. Do not infer state from issue titles.

These conventions are based on the output currently illustrated in the GitHub chapter and checked against the GitHub CLI v2.80.0 [authentication status implementation](https://github.com/cli/cli/blob/v2.80.0/pkg/cmd/auth/status/status.go), [issue display implementation](https://github.com/cli/cli/blob/v2.80.0/pkg/cmd/issue/shared/display.go), and [issue state colours](https://github.com/cli/cli/blob/v2.80.0/pkg/cmd/pr/shared/display.go). They do not imply identical formatting across versions and configurations. JSON, templates, search queries, token exposure options, other GitHub CLI commands, and unrecognised options are outside the current automatic scope. Use manual formatting for other illustrated output when necessary.

## 6. General-purpose formatting and manual exceptions

### General-purpose colours

The following 16 general-purpose classes are available to reproduce the standard ANSI foreground colour categories when no semantic class is appropriate:

| Colour | Normal | Bright |
| --- | --- | --- |
| Black | `col-ansi-black` | `col-ansi-bright-black` |
| Red | `col-ansi-red` | `col-ansi-bright-red` |
| Green | `col-ansi-green` | `col-ansi-bright-green` |
| Yellow | `col-ansi-yellow` | `col-ansi-bright-yellow` |
| Blue | `col-ansi-blue` | `col-ansi-bright-blue` |
| Magenta | `col-ansi-magenta` | `col-ansi-bright-magenta` |
| Cyan | `col-ansi-cyan` | `col-ansi-bright-cyan` |
| White | `col-ansi-white` | `col-ansi-bright-white` |

The normal white class corresponds to the light grey default foreground colour in the current palette. Bright white corresponds to pure white. The availability of a class does not imply that the colour is readable on the default terminal background; avoid using low-contrast or invisible text in ordinary examples.

### General-purpose text attributes

| Attribute | CSS class |
| --- | --- |
| Bold | `fmt-bold` |
| Italic | `fmt-italic` |
| Underline | `fmt-underline` |
| Strikethrough | `fmt-strikethrough` |
| Dimmed text | `fmt-dim` |

The dim class approximates the ANSI faint attribute using reduced opacity. The general-purpose text attributes can be combined with a general-purpose colour where appropriate. For example, bold green text without an applicable semantic class can be represented by the classes `col-ansi-green` and `fmt-bold`.

Use no more than one general-purpose foreground colour class on the same element. Use combined text attributes only when the intended formatting requires them. Do not use manual formatting to override semantic classes merely to introduce visual variation.

### Manual exceptions

Manual formatting is appropriate when:

- a graph line or directory entry cannot be identified reliably from plain output;
- an excerpt omits the context required for automatic formatting;
- a command uses an unusual format or a variant that is not yet supported; or
- a deliberate pedagogical distinction requires formatting that differs from the ordinary convention.

Use existing semantic classes wherever possible, even for manual exceptions. Use the general-purpose colour and text attribute classes only when needed. Do not use inline styles or reintroduce superseded classes. Make deliberate departures from the conventions identifiable in the source and document the reason when it is not obvious.

Use raw HTML terminal blocks for manual exceptions, as specified in Section 7. The automatic formatter must leave these blocks untouched and must not remove or overwrite their intended formatting. Initially, do not combine manual and automatic formatting within a single block.

## 7. Terminal block source structure

### Default representation

Use fenced code blocks with the `terminal` class for ordinary terminal transcripts, regardless of whether the output requires formatting or the command is currently supported by the formatter.

````markdown
```{.terminal}
$ git status
On branch main
nothing to commit, working tree clean
```
````

Write the transcript as literal text. Do not insert HTML tags, HTML entities, or ANSI escape sequences to represent formatting. For example, write `<file>` rather than `&lt;file&gt;` when the intended displayed text is `<file>`. Preserve meaningful indentation, internal blank lines, tabs, and other whitespace. Do not add blank lines merely to create padding; the stylesheet controls spacing.

The `terminal` class belongs to the fenced code block itself, not to an enclosing fenced div. Ordinary code blocks, inline code, and other illustrations are not terminal transcripts.

### Commands and prompts

As a general rule, include the command used to produce the displayed output. Begin each shell command with the `$` prompt followed by a space. When illustrating a full Git Bash prompt, put the user, hostname, environment, working directory, and any branch information on the preceding line, as described in Section 4.1. A prompt displayed without an entered command may consist of `$` alone.

A terminal block may contain multiple commands and their corresponding output:

````markdown
```{.terminal}
$ git status -s
 M file1.txt
$ git add file1.txt
$ git status -s
M  file1.txt
```
````

The formatter uses each command to establish context for its corresponding output. Do not omit prompts from command lines or add prompts to lines of output. Continuation prompts and interactive responses are distinct from new shell commands. If command boundaries are ambiguous (for example, file contents displayed by `cat` resemble shell commands), prefer leaving the affected block unformatted or treating it as a manual exception.

### Output excerpts without a command

Exceptions to including the command are appropriate when explaining individual components of previously displayed output or when a transcript is interrupted by another illustration, such as a text editor. Do not omit the command from an ordinary example or solution merely to shorten it.

When automatic formatting requires command context absent from an output-only excerpt, supply the optional `command` attribute. Include the relevant command and any options needed to identify the output format, but omit the `$` prompt:

````markdown
```{.terminal command="git diff"}
@@ -1 +1 @@
-Old content
+New content
```
````

For example, use `command="git status -s"` rather than `command="git status"` for short status output. The attribute provides context to the formatter; it is not displayed and does not cause the command to be executed.

Omit the attribute when the command is already included in the transcript. Do not use a placeholder value such as `command="..."`, or use the attribute to override commands in a multi-command transcript. If neither a command nor an explicit command context is available, leave command-specific output unformatted rather than guessing its origin. Even with explicit context, format only elements that can be identified reliably.

### Disabling automatic formatting

Add the `.no-format` class when a terminal block should remain entirely unformatted apart from the standard terminal appearance:

````markdown
```{.terminal .no-format}
$ git status -s
 M file1.txt
A  file2.txt
```
````

The formatter still transforms the block into terminal HTML and escapes special characters, but does not apply any semantic formatting (including prompt formatting). The `.no-format` class takes precedence over any supplied command context. Use it for deliberate uncoloured output or when automatic formatting cannot safely interpret a transcript. It is not necessary for ordinary commands with unsupported output; the formatter leaves such output in the default style automatically.

### Manually formatted blocks

Retain raw HTML for terminal transcripts that require manual formatting:

```html
<pre class="terminal">$ ls
file1.txt  <span class="fmt-bash-ls-directory">data</span>/</pre>
```

Use semantic classes according to the conventions in this guide. Escape literal HTML-sensitive characters in the transcript (in particular `&` and `<`) as necessary, without escaping the actual formatting markup. Avoid incidental leading or trailing blank lines.

The Lua filter leaves raw HTML blocks untouched. Use either automatic formatting or manual formatting for the whole block; do not introduce hybrid markup. Retain raw HTML when preserving intended graph-line colours, directory colours, or ambiguous reference decorations requires information that is absent from the plain transcript. If a block needs no semantic formatting, use the ordinary fenced representation instead. Keep all semantic classes in a manual block consistent with this guide, including elements that the filter could otherwise format automatically. Do not retain obsolete classes or reproduce incidental inconsistencies in earlier manual formatting. The review below records the rationale and migration candidates.

### Generated HTML

All four source forms use the same basic rendered terminal structure:

```html
<pre class="terminal">...</pre>
```

For fenced terminal code blocks, the Lua filter receives a Pandoc `CodeBlock` with the transcript in its text field and the classes and attributes available separately. It replaces that element with a raw HTML block containing the terminal `pre` element and, where appropriate, semantic `span` elements. The filter escapes literal transcript text before inserting it into HTML and does not introduce an additional `code` element, wrapper, or incidental newline. The `command` attribute and `.no-format` class are source-level controls, not visual styles. Raw HTML terminal blocks already use the target structure.

This transformation was verified in an isolated Quarto 1.11.9 / Pandoc 3.10 (Lua 5.4) experiment, including terminal blocks inside collapsible callouts, tested indentation and blank lines, and literal angle brackets. Further whitespace edge cases and actual command-specific formatting must be covered by subsequent tests.

## 8. Automatic formatting

Implement automatic formatting in `filters/format-terminal-output.lua`, integrated into Quarto rendering. Store ordinary terminal transcripts without formatting markup and add formatting to the rendered document rather than writing it back to the source files. The structural experiments established that the Lua approach is viable without additional dependencies; a separate JavaScript implementation is not planned.

The formatting rules in this guide remain independent of the internal parsing algorithms. Follow the source conventions and transformation described in Section 7.

Apply these implementation principles:

- Identify terminal blocks explicitly; do not interpret ordinary prose, code examples, text editor illustrations, or diagrams as terminal output.
- Associate each command with its own output. A terminal block may contain multiple commands, suppressed or omitted output, continuation prompts, and interactive responses.
- Use command-specific formatting rules, sharing them for equivalent output formats. For example, use the same diff rules for `git diff` and the diff portion of `git show`.
- Recognise supported option variants by their meaning rather than relying solely on one exact command string. Do not treat an unsupported output format as equivalent simply because the command name is the same.
- Use the optional `command` attribute to establish command context for output-only excerpts; do not infer the command from otherwise unrecognised output. Respect `.no-format` and leave raw HTML blocks untouched.
- Preserve all displayed text and whitespace, and escape special characters as required for the output format. Do not execute commands to recreate transcripts, insert ANSI escape sequences into ordinary source files, or change example data.
- Leave unfamiliar or ambiguous output unformatted rather than guessing. Any diagnostic messages should be directed to maintainers, not inserted into the reader-facing transcript.
- Apply the same rules consistently on repeated renders. Do not add duplicate formatting or overwrite existing deliberate manual formatting.
- Keep colour values and text attributes in `styles.css`; the formatter selects semantic classes rather than specifying their visual appearance directly.

### Filter organisation

The registered filter remains `filters/format-terminal-output.lua`. Its entry point handles the Pandoc code block, dispatches command-specific formatting, and constructs the final terminal HTML. The internal implementation is divided into modules under `filters/terminal-output/`:

| Module | Responsibility |
| --- | --- |
| `common.lua` | HTML escaping, semantic spans, line splitting, and shared reference and commit ID recognition |
| `transcript.lua` | Command boundaries and full Git Bash prompts |
| `status.lua` | Long and short Git status |
| `diff.lua` | Unified diffs and diff statistics |
| `commit.lua` | Commit information, reference decorations, and reflog entries |
| `branch.lua` | Branch listings |
| `patch-staging.lua` | Interactive patch staging |
| `github-cli.lua` | Authentication status and issue listings |

The entry point loads these modules relative to its own file path using Pandoc's `PANDOC_SCRIPT_FILE` and Lua's `loadfile`. No changes to the working directory, global module search path, Quarto configuration, or external dependencies are required. The modules receive their dependencies explicitly. Commit and patch-staging formatting reuse the shared diff parser. State associated with an individual command or transcript remains local to that invocation.

Each command-specific module exposes `format(text, command, excerpt)` (unused arguments may be omitted in its declaration). Return `nil` for an unsupported command; return the formatted, HTML-escaped text for a recognised command, even if it is empty or receives no semantic spans. The dispatcher tries each registered formatter in order and falls back to escaping the original text. Do not have a command-specific module process unrelated commands, write global filter handlers, or execute the displayed commands. Keep helper functions local unless they are needed by another module. Add or extend a module only when its responsibility warrants the separation.

The Stage 9.9 refactoring intentionally retains the existing formatting rules. The full regression suite and byte-for-byte comparison of its generated HTML verify behavioural equivalence. Continue to run the same regression command after modifying any module.

### Tab preservation

Enable `preserve-tabs: true` in the HTML format configuration in `_quarto.yml`. Pandoc otherwise expands tabs within literal code blocks before the Lua filter receives their text, using a default tab stop of four spaces. This can change alignment and prevent recognition of tab-indented Git status entries. Preserve literal tabs so that `styles.css` controls their displayed width (currently eight spaces). The requirement was verified with representative tutorial transcripts using Quarto 1.11.9 and Pandoc 3.10. Apply the same option when rendering isolated test documents, and include tab-indented entries in regression tests. This setting applies to literal code generally, not just terminal blocks.

### Regression tests

The regression tests in [`tests/terminal-output/`](../tests/terminal-output/) compare the output of the production filter against independently specified expected results. Run the suite before and after modifying automatic formatting. Add cases for new rules and relevant edge cases, including output that should remain unformatted. Update existing expectations only for intentional changes in behavior. See the [regression test instructions](../tests/terminal-output/README.md) for the command and maintenance procedure. These tests complement, rather than replace, Quarto rendering and visual review.

### Initial automation scope

| Output type | Intended approach |
| --- | --- |
| Ordinary long and short `git status` output | Automatic |
| `git log`, `git show`, and `git reflog` commit information | Automatic |
| Unified diffs and diff statistics | Automatic |
| Ordinary `git branch` listings | Automatic |
| `git add -p` patches and interactive prompts | Automatic where supported |
| Full Git Bash prompts | Automatic |
| Recognised GitHub CLI output | Automatic where practical |
| Commit history graph lines | Initially manual |
| `ls` directory listings | Initially manual |
| Unusual output and pedagogical exceptions | Manual or unformatted |

Develop and test automatic formatting incrementally. The existence of a class in `styles.css` or a rule in this guide does not mean that the implementation must support it automatically.

### Review of unsupported output and manual exceptions

The Stage 9.8 review inspected the existing terminal transcripts at commit [`a933a6f`](https://github.com/thomas-rasmussen/git-tutorial/commit/a933a6f2b1b815130d0b0aa9740b391e57635105), before source migration. Of the 385 raw terminal blocks matched in the 19 `.qmd` files, 31 contain existing markup for at least one of the following categories. This is a static inventory of migration candidates, not a rendered comparison or a guarantee that every other block can be migrated without review.

| Category | Blocks | Decision |
| --- | ---: | --- |
| Existing coloured graph segments | 16 | Retain manual graph formatting where required. Preserve known segment colours; do not guess missing assignments. |
| Existing directory colour markup | 5 | Retain manual directory formatting. A trailing slash can provide evidence of a directory, but plain listings need not include type indicators. |
| Local-only reference decorations without a stronger reference cue | 24 | Preserve genuine decorations manually where the existing parser cannot distinguish them from subjects. |
| Distinct blocks across these categories | 31 | About 8% of the matched raw terminal blocks; 14 blocks overlap the graph and reference categories. |

Do not extend the parser to guess graph colours, branch namespaces, directory types, or arbitrary label colours. Do not add a hybrid markup or reference-context attribute merely to eliminate the remaining manual blocks. The relatively small inventory does not currently justify a second source syntax, positional annotations, or additional parsing and regression-test maintenance. Revisit this decision if migration or future examples demonstrate a substantial recurring burden.

Use the following order when migrating a block:

1. Correct source-level command boundaries and other demonstrable transcript errors, checking the surrounding example. These are not reasons to extend the formatter.
2. Use `.terminal` for supported output and for ordinary output that does not require colour. Supply `command` for justified output-only excerpts.
3. If automatic formatting omits an intended colour that cannot be reliably recovered, retain raw HTML and use the new semantic classes for the entire block. Do not rewrite an accurate command or output just to trigger the parser.
4. Use `.no-format` for intentionally uncoloured examples or misleading literal output that would otherwise be interpreted as a transcript. It is not a substitute for manual formatting when colours are required.
5. Check the displayed text, spacing, and semantic formatting during migration. The existing markup is evidence of intended formatting, not proof that every original colour is correct.

Uncoloured graph segments in existing transcripts are not evidence of their original ANSI colours. They may remain plain unless verified coloured output is available. Linear graphs without coloured connecting segments can be migrated automatically when their reference decorations are supported. Output such as `git show-ref`, `git rev-parse`, ordinary command summaries, and file contents is intentionally unformatted. Unsupported machine-readable formats, custom options, unusual interactive messages, ambiguous references, and Unicode issue-list rows should remain plain or use justified manual formatting. No additional automation is planned for these cases before source migration.

## 9. Review checklist

When developing or reviewing terminal output, check the following:

- [ ] The output is technically correct and consistent with the commands and repository state illustrated in the surrounding text.
- [ ] Ordinary transcripts use fenced code blocks with `.terminal`; command lines include the `$` prompt.
- [ ] Command-free excerpts are justified and provide explicit command context when needed; `.no-format` and raw HTML are reserved for appropriate exceptions.
- [ ] Formatting is consistent with the command and output format, rather than based on isolated words or character patterns.
- [ ] Equivalent output receives equivalent formatting across chapters, exercises, and solutions.
- [ ] Commands, output, indentation, alignment, blank lines, and special characters are preserved.
- [ ] Only the intended elements are formatted; ordinary text and separating whitespace remain in the default style.
- [ ] The correct semantic classes are used, including the intended font weight and other attributes.
- [ ] Manual exceptions are justified and use existing classes where appropriate.
- [ ] Graph lines and directory entries are not assigned colours based on unsupported assumptions.
- [ ] The rendered output is readable and long lines can be viewed without altering the layout of the transcript.
- [ ] Changes to automatic formatting have been tested against representative examples, including output that should remain unformatted.

## 10. Maintaining this guide

Treat this guide as a living specification for terminal output formatting. Extend it when new types of output or formatting requirements arise. Before introducing a new semantic class, determine whether an existing class already represents the same element in the same context. Retain separate classes when elements have different meanings, even if they currently have identical formatting.

When extending automatic formatting, establish the intended rule in this guide, update `styles.css` if required, and add representative regression tests. Include both ordinary examples and relevant edge cases, and verify that the displayed text remains unchanged. Review the rendered result using Quarto, particularly when changing typography, colours, or whitespace handling.

Changes to the colour palette should normally require changes only to the CSS custom properties in `styles.css`, not to the source transcripts or formatting algorithm. Update this guide if a change affects the semantic colour conventions or other formatting attributes.

Use this guide together with the terminal command style guide when creating or reviewing chapters. During migration, existing manually formatted output may not conform to the new conventions; use the conventions in this guide as the intended standard rather than reproducing incidental inconsistencies in older examples.

### Initial migration notes

The following findings from the audit of commit [`ccf36a1`](https://github.com/thomas-rasmussen/git-tutorial/commit/ccf36a11605a871e5c2728eeae89541ae59538bd) on `develop-automatic-coloring` should be addressed when migrating the existing terminal blocks, not while establishing the source conventions. Line references refer to that snapshot.

| File | Line(s) | Migration action |
| --- | --- | --- |
| [`part1-ch02-getting-started.qmd`](../part1-ch02-getting-started.qmd) | 180 | Retain the output after the commit message editor illustration; supply command context if formatting requires it. |
| [`part1-ch03-inspecting-the-commit-history.qmd`](../part1-ch03-inspecting-the-commit-history.qmd) | 12, 18 | Reconsider whether the SHA-1 checksum illustrations should be terminal blocks. |
| [`part1-ch04-git-diff.qmd`](../part1-ch04-git-diff.qmd) | 62, 77, 88, 100, 119 | Retain the five explanatory excerpts; use `command="git diff"` where automatic formatting is reliable. |
| [`part1-ch04-git-diff.qmd`](../part1-ch04-git-diff.qmd) | 781 | Include the command that produced the commit history (`git log --oneline`). |
| [`part1-ch07-remotes.qmd`](../part1-ch07-remotes.qmd) | 217, 477 | Add missing `$` prompts to command lines. |
| [`part2-git-rebase.qmd`](../part2-git-rebase.qmd) | 78, 328 | Add missing `$` prompts to command lines; follow the terminal command style guide when correcting the invocations. |
| [`part2-git-rebase.qmd`](../part2-git-rebase.qmd) | 1035 | Include the `git reflog` command in the solution. |

Review the surrounding examples when making these changes and confirm that the commands reproduce the intended output. Also review existing HTML entities, literal angle brackets, manual formatting, and incidental blank lines as part of the migration. The initial migration actions were addressed in Step 10; the output following `git commit` remains intentionally uncoloured, and the two checksum illustrations are now ordinary `text` code blocks. The other actions were implemented as recorded above.

### Stage 9.8 migration inventory

Line numbers below refer to commit [`a933a6f`](https://github.com/thomas-rasmussen/git-tutorial/commit/a933a6f2b1b815130d0b0aa9740b391e57635105) and identify the opening `pre` tag. The categories overlap. Inspect each block before deciding whether it must remain manual.

| File | Graph colour candidates | Directory colour candidates | Ambiguous local-reference candidates |
| --- | --- | --- | --- |
| `app-git-bash.qmd` | — | 198, 487, 691 | — |
| `app-git-references.qmd` | 577 | — | 522, 577 |
| `part1-ch02-getting-started.qmd` | — | 48 | — |
| `part1-ch06-branching-and-merging.qmd` | 325, 348, 396, 566, 593, 800, 843, 915, 954, 980, 1142, 1188 | — | 226, 237, 325, 348, 396, 566, 771, 800, 843, 915, 954, 1142, 1188 |
| `part1-ch07-remotes.qmd` | — | 37 | — |
| `part2-git-rebase.qmd` | 42, 263, 585 | — | 42, 78, 99, 242, 263, 328, 585, 743 |
| `part2-git-reflog.qmd` | — | — | 64 |

The review also identified the following additional source issues and candidates that are not included in the 31-block count solely on the basis of existing markup:

| File | Line(s) | Migration action |
| --- | --- | --- |
| `app-git-bash.qmd` | 817–822 | Review the uncoloured `.git/` entry in the `ls -1A` example. The slash is evidence of a directory; apply the directory class if consistent with the surrounding examples. |
| `part1-ch02-getting-started.qmd` | 279 | Put the `$ git log` command on its own line after the full prompt information. |
| `part1-ch07-remotes.qmd` | 285–316 | Check the stray `git log --oneline` text appended to a commit subject against the surrounding example. |
| `part1-ch07-remotes.qmd` | 373–378 | The output is a commit listing, not merge output. Verify and restore the missing command boundary rather than treating `git merge` as a commit display command. |
| `part1-ch07-remotes.qmd` | 435–460 | Graph lines lack recorded colours; verify before adding manual graph colours. The `git show origin/main` output lacks the standard commit header. Verify the original output before restoring the header or retaining an explicitly justified excerpt; do not invent a full commit ID. |
| `part1-ch07-remotes.qmd` | 465–482 | Correct `$git` to `$ git` and add missing prompts. |
| `part2-git-rebase.qmd` | 328–335 | Correct the missing prompt and repeated `--oneline` option using the terminal command style guide. |

### Step 10 migration outcome

The source migration is complete at commit [`b3e665d`](https://github.com/thomas-rasmussen/git-tutorial/commit/b3e665db25b888a26563fcdfcaa7af09b02e9810). The final audit of all 19 `.qmd` files found:

| Representation | Blocks |
| --- | ---: |
| Fenced terminal blocks | 352 |
| Manually formatted terminal blocks | 32 |
| Former terminal blocks reclassified as ordinary text code blocks | 2 |
| Original blocks addressed | 386 |

The original Stage 9.8 inventory counted 385 blocks because it missed an opening tag with unusual whitespace in the configuration appendix. The revised total includes this block. Of the 384 blocks that remain terminal illustrations, 352 (91.7%) use the fenced representation. The 32 raw HTML blocks are justified directory, graph, or reference-decoration exceptions; all their span classes are current semantic classes defined in `styles.css`. The final audit found no obsolete terminal span classes or inline styling in these raw terminal blocks. The GitHub and workflows chapters required no additional manual exceptions.

The source corrections identified above have been addressed, with one deliberate deferral: the old remotes draft still contains an incomplete `git show origin/main` transcript and graph segments without recorded colours. These remain uncoloured where their context is insufficient; resolve them during the chapter's substantive review rather than inventing a commit ID or colour assignment. Other incomplete examples in that draft remain outside this formatting migration.

The regression suite remains unchanged at 173 tests. The intermediate Windows/Quarto visual review was successful; the final complete book render and visual review remain to be performed before moving on. Text editor and directory-structure illustrations, the legacy diff schematic, and the final colour palette remain separate development steps. The historical inventories above record the pre-migration snapshots and are not outstanding work lists.
