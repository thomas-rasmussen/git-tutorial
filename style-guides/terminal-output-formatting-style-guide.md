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

When `git show` or `git log -p` includes a diff, apply the diff formatting conventions to the diff portion of the output.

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

All these classes use normal font weight. The last five classes extend the conventions for less commonly illustrated forms of status output. Their precise application should be verified against representative Git output before expanding automatic formatting to these cases.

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

Use `fmt-git-status-unmerged` for entries in the `Unmerged paths` section and `fmt-git-status-ignored` for entries in the `Ignored files` section. Keep section headings, instructions, the ordinary `On branch` line, and summary messages unformatted.

For detached HEAD or operation-in-progress messages, format only the status text intended to receive emphasis, not the entire surrounding message. For example, the existing interactive rebase illustration highlights `interactive rebase in progress; onto` but not the following commit ID. Verify additional variants before establishing a more general rule.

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
- In short status output that includes branch information, such as `git status -sb`, format the local and upstream branch names with the respective status branch classes. Leave the leading `##`, separators, and ahead/behind information unformatted. Treat detached HEAD and other exceptional branch headers according to their verified output structure.
- Do not apply these conventions to porcelain output merely because it resembles the short status format. Such output is intended for machine consumption and should be left unformatted unless specifically illustrated otherwise.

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

#### Diff statistics

In diff statistics displayed by commands such as `git diff --stat`, `git merge`, and `git pull`, format the addition and deletion indicators using the corresponding diff classes.

```text
 file.txt | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
```

In this example, colour `+++` green and `--` red on the first line. Leave filenames, counts, separators, and the summary line unformatted. Do not format `+` or `-` characters merely because they occur elsewhere in the output.

### 3.4 Branch listings

Apply these conventions to branch listings produced by `git branch`, including listings of remote-tracking branches and verbose listings when relevant.

| Element | CSS class | Colour |
| --- | --- | --- |
| Current branch or current detached HEAD entry | `fmt-git-branch-current` | Green |
| Remote-tracking branch entry | `fmt-git-branch-remote` | Red |
| Upstream branch information in a verbose listing | `fmt-git-branch-upstream` | Blue (directory-specific shade) |

All three classes use normal font weight. The upstream class is provided for future examples; verify the precise boundaries of the highlighted text before implementing its automatic formatting.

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

Format the prompt up to and including the final question mark using `fmt-git-interactive-prompt`. Leave the separating space and the response `s` unformatted. Leave ordinary feedback such as `Split into 2 hunks.` in the default style.

Apply the diff rules to subsequent hunks even when their file headers are not repeated. The formatting of interactive headers, help, and errors applies only to portions of the output intended to receive emphasis, not to all headings, help text, or error messages in Git output. Verify the exact forms of such output as they are introduced into the tutorial.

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
| Issue identifier in an issue listing | `fmt-gh-issue-id` | Bright green | None |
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

For `gh issue list`, format the column headings with `fmt-gh-table-header`, issue identifiers with `fmt-gh-issue-id`, issue titles with `fmt-gh-value`, and relative update times with `fmt-gh-muted`.

```text
$ gh issue list
ID  TITLE                LABELS  UPDATED
#1  Implement feature A          about 1 minute ago
```

Preserve column alignment. Do not apply these classes to arbitrary tables or to every number preceded by `#`. Authentication credentials must be redacted before including output in the tutorial; the formatting process is not responsible for redaction.

These conventions are based on the output currently illustrated in the GitHub chapter. Do not assume that all GitHub CLI commands, versions, or configurations use identical formatting. Leave other output in the default style unless a specific convention is established or manual formatting is justified.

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

Write the transcript as literal text. Do not insert HTML tags, HTML entities, or ANSI escape sequences into these blocks to represent formatting. For example, write `<file>` rather than `&lt;file&gt;` when the intended displayed text is `<file>`. Preserve meaningful indentation, internal blank lines, tabs, and other whitespace. Do not add blank lines merely to create padding; the stylesheet controls spacing.

Do not use a fenced div with the `terminal` class containing an ordinary code block. The `terminal` class belongs to the fenced code block itself. Ordinary code blocks, inline code, and other illustrations are not terminal transcripts.

### Commands and prompts

As a general rule, include the command used to produce the displayed output. Begin each shell command with the `# Terminal output formatting style guide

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

When `git show` or `git log -p` includes a diff, apply the diff formatting conventions to the diff portion of the output.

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

All these classes use normal font weight. The last five classes extend the conventions for less commonly illustrated forms of status output. Their precise application should be verified against representative Git output before expanding automatic formatting to these cases.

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

Use `fmt-git-status-unmerged` for entries in the `Unmerged paths` section and `fmt-git-status-ignored` for entries in the `Ignored files` section. Keep section headings, instructions, the ordinary `On branch` line, and summary messages unformatted.

For detached HEAD or operation-in-progress messages, format only the status text intended to receive emphasis, not the entire surrounding message. For example, the existing interactive rebase illustration highlights `interactive rebase in progress; onto` but not the following commit ID. Verify additional variants before establishing a more general rule.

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
- In short status output that includes branch information, such as `git status -sb`, format the local and upstream branch names with the respective status branch classes. Leave the leading `##`, separators, and ahead/behind information unformatted. Treat detached HEAD and other exceptional branch headers according to their verified output structure.
- Do not apply these conventions to porcelain output merely because it resembles the short status format. Such output is intended for machine consumption and should be left unformatted unless specifically illustrated otherwise.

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

#### Diff statistics

In diff statistics displayed by commands such as `git diff --stat`, `git merge`, and `git pull`, format the addition and deletion indicators using the corresponding diff classes.

```text
 file.txt | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
```

In this example, colour `+++` green and `--` red on the first line. Leave filenames, counts, separators, and the summary line unformatted. Do not format `+` or `-` characters merely because they occur elsewhere in the output.

### 3.4 Branch listings

Apply these conventions to branch listings produced by `git branch`, including listings of remote-tracking branches and verbose listings when relevant.

| Element | CSS class | Colour |
| --- | --- | --- |
| Current branch or current detached HEAD entry | `fmt-git-branch-current` | Green |
| Remote-tracking branch entry | `fmt-git-branch-remote` | Red |
| Upstream branch information in a verbose listing | `fmt-git-branch-upstream` | Blue (directory-specific shade) |

All three classes use normal font weight. The upstream class is provided for future examples; verify the precise boundaries of the highlighted text before implementing its automatic formatting.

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

Format the prompt up to and including the final question mark using `fmt-git-interactive-prompt`. Leave the separating space and the response `s` unformatted. Leave ordinary feedback such as `Split into 2 hunks.` in the default style.

Apply the diff rules to subsequent hunks even when their file headers are not repeated. The formatting of interactive headers, help, and errors applies only to portions of the output intended to receive emphasis, not to all headings, help text, or error messages in Git output. Verify the exact forms of such output as they are introduced into the tutorial.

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
| Issue identifier in an issue listing | `fmt-gh-issue-id` | Bright green | None |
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

For `gh issue list`, format the column headings with `fmt-gh-table-header`, issue identifiers with `fmt-gh-issue-id`, issue titles with `fmt-gh-value`, and relative update times with `fmt-gh-muted`.

```text
$ gh issue list
ID  TITLE                LABELS  UPDATED
#1  Implement feature A          about 1 minute ago
```

Preserve column alignment. Do not apply these classes to arbitrary tables or to every number preceded by `#`. Authentication credentials must be redacted before including output in the tutorial; the formatting process is not responsible for redaction.

These conventions are based on the output currently illustrated in the GitHub chapter. Do not assume that all GitHub CLI commands, versions, or configurations use identical formatting. Leave other output in the default style unless a specific convention is established or manual formatting is justified.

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

 prompt followed by a space. When illustrating a full Git Bash prompt, put the user, hostname, environment, working directory, and any branch information on the preceding line, as described in Section 4.1. A prompt displayed without an entered command may consist of `# Terminal output formatting style guide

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

When `git show` or `git log -p` includes a diff, apply the diff formatting conventions to the diff portion of the output.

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

All these classes use normal font weight. The last five classes extend the conventions for less commonly illustrated forms of status output. Their precise application should be verified against representative Git output before expanding automatic formatting to these cases.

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

Use `fmt-git-status-unmerged` for entries in the `Unmerged paths` section and `fmt-git-status-ignored` for entries in the `Ignored files` section. Keep section headings, instructions, the ordinary `On branch` line, and summary messages unformatted.

For detached HEAD or operation-in-progress messages, format only the status text intended to receive emphasis, not the entire surrounding message. For example, the existing interactive rebase illustration highlights `interactive rebase in progress; onto` but not the following commit ID. Verify additional variants before establishing a more general rule.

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
- In short status output that includes branch information, such as `git status -sb`, format the local and upstream branch names with the respective status branch classes. Leave the leading `##`, separators, and ahead/behind information unformatted. Treat detached HEAD and other exceptional branch headers according to their verified output structure.
- Do not apply these conventions to porcelain output merely because it resembles the short status format. Such output is intended for machine consumption and should be left unformatted unless specifically illustrated otherwise.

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

#### Diff statistics

In diff statistics displayed by commands such as `git diff --stat`, `git merge`, and `git pull`, format the addition and deletion indicators using the corresponding diff classes.

```text
 file.txt | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
```

In this example, colour `+++` green and `--` red on the first line. Leave filenames, counts, separators, and the summary line unformatted. Do not format `+` or `-` characters merely because they occur elsewhere in the output.

### 3.4 Branch listings

Apply these conventions to branch listings produced by `git branch`, including listings of remote-tracking branches and verbose listings when relevant.

| Element | CSS class | Colour |
| --- | --- | --- |
| Current branch or current detached HEAD entry | `fmt-git-branch-current` | Green |
| Remote-tracking branch entry | `fmt-git-branch-remote` | Red |
| Upstream branch information in a verbose listing | `fmt-git-branch-upstream` | Blue (directory-specific shade) |

All three classes use normal font weight. The upstream class is provided for future examples; verify the precise boundaries of the highlighted text before implementing its automatic formatting.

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

Format the prompt up to and including the final question mark using `fmt-git-interactive-prompt`. Leave the separating space and the response `s` unformatted. Leave ordinary feedback such as `Split into 2 hunks.` in the default style.

Apply the diff rules to subsequent hunks even when their file headers are not repeated. The formatting of interactive headers, help, and errors applies only to portions of the output intended to receive emphasis, not to all headings, help text, or error messages in Git output. Verify the exact forms of such output as they are introduced into the tutorial.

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
| Issue identifier in an issue listing | `fmt-gh-issue-id` | Bright green | None |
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

For `gh issue list`, format the column headings with `fmt-gh-table-header`, issue identifiers with `fmt-gh-issue-id`, issue titles with `fmt-gh-value`, and relative update times with `fmt-gh-muted`.

```text
$ gh issue list
ID  TITLE                LABELS  UPDATED
#1  Implement feature A          about 1 minute ago
```

Preserve column alignment. Do not apply these classes to arbitrary tables or to every number preceded by `#`. Authentication credentials must be redacted before including output in the tutorial; the formatting process is not responsible for redaction.

These conventions are based on the output currently illustrated in the GitHub chapter. Do not assume that all GitHub CLI commands, versions, or configurations use identical formatting. Leave other output in the default style unless a specific convention is established or manual formatting is justified.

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

 alone.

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

The formatter uses the commands in the transcript to establish context for their corresponding output. Do not omit prompts from command lines, add prompts to lines of output, or alter the transcript merely to help the formatter recognise a pattern. Continuation prompts and interactive responses are distinct from new shell commands. If command boundaries are ambiguous (for example, file contents displayed by `cat` resemble shell commands), prefer leaving the affected block unformatted or treating it as a manual exception.

### Output excerpts without a command

Exceptions to including the command are appropriate when explaining individual components of previously displayed output or when a transcript is interrupted by another illustration, such as a text editor. Do not omit the command from an ordinary example or solution merely to shorten it.

When automatic formatting requires command context that is absent from an output-only excerpt, supply the optional `command` attribute. Include the relevant command and any options needed to identify the output format, but omit the `# Terminal output formatting style guide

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

When `git show` or `git log -p` includes a diff, apply the diff formatting conventions to the diff portion of the output.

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

All these classes use normal font weight. The last five classes extend the conventions for less commonly illustrated forms of status output. Their precise application should be verified against representative Git output before expanding automatic formatting to these cases.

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

Use `fmt-git-status-unmerged` for entries in the `Unmerged paths` section and `fmt-git-status-ignored` for entries in the `Ignored files` section. Keep section headings, instructions, the ordinary `On branch` line, and summary messages unformatted.

For detached HEAD or operation-in-progress messages, format only the status text intended to receive emphasis, not the entire surrounding message. For example, the existing interactive rebase illustration highlights `interactive rebase in progress; onto` but not the following commit ID. Verify additional variants before establishing a more general rule.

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
- In short status output that includes branch information, such as `git status -sb`, format the local and upstream branch names with the respective status branch classes. Leave the leading `##`, separators, and ahead/behind information unformatted. Treat detached HEAD and other exceptional branch headers according to their verified output structure.
- Do not apply these conventions to porcelain output merely because it resembles the short status format. Such output is intended for machine consumption and should be left unformatted unless specifically illustrated otherwise.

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

#### Diff statistics

In diff statistics displayed by commands such as `git diff --stat`, `git merge`, and `git pull`, format the addition and deletion indicators using the corresponding diff classes.

```text
 file.txt | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
```

In this example, colour `+++` green and `--` red on the first line. Leave filenames, counts, separators, and the summary line unformatted. Do not format `+` or `-` characters merely because they occur elsewhere in the output.

### 3.4 Branch listings

Apply these conventions to branch listings produced by `git branch`, including listings of remote-tracking branches and verbose listings when relevant.

| Element | CSS class | Colour |
| --- | --- | --- |
| Current branch or current detached HEAD entry | `fmt-git-branch-current` | Green |
| Remote-tracking branch entry | `fmt-git-branch-remote` | Red |
| Upstream branch information in a verbose listing | `fmt-git-branch-upstream` | Blue (directory-specific shade) |

All three classes use normal font weight. The upstream class is provided for future examples; verify the precise boundaries of the highlighted text before implementing its automatic formatting.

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

Format the prompt up to and including the final question mark using `fmt-git-interactive-prompt`. Leave the separating space and the response `s` unformatted. Leave ordinary feedback such as `Split into 2 hunks.` in the default style.

Apply the diff rules to subsequent hunks even when their file headers are not repeated. The formatting of interactive headers, help, and errors applies only to portions of the output intended to receive emphasis, not to all headings, help text, or error messages in Git output. Verify the exact forms of such output as they are introduced into the tutorial.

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
| Issue identifier in an issue listing | `fmt-gh-issue-id` | Bright green | None |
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

For `gh issue list`, format the column headings with `fmt-gh-table-header`, issue identifiers with `fmt-gh-issue-id`, issue titles with `fmt-gh-value`, and relative update times with `fmt-gh-muted`.

```text
$ gh issue list
ID  TITLE                LABELS  UPDATED
#1  Implement feature A          about 1 minute ago
```

Preserve column alignment. Do not apply these classes to arbitrary tables or to every number preceded by `#`. Authentication credentials must be redacted before including output in the tutorial; the formatting process is not responsible for redaction.

These conventions are based on the output currently illustrated in the GitHub chapter. Do not assume that all GitHub CLI commands, versions, or configurations use identical formatting. Leave other output in the default style unless a specific convention is established or manual formatting is justified.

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

 prompt:

````markdown
```{.terminal command="git diff"}
@@ -1 +1 @@
-Old content
+New content
```
````

For example, use `command="git status -s"` rather than `command="git status"` for an excerpt of short status output. The attribute provides context to the formatter; it is not displayed and does not cause the command to be executed.

Omit the attribute when the command is already included in the transcript. Do not use a placeholder value such as `command="..."`. Do not use the attribute to override the commands in a multi-command transcript. If neither a command nor an explicit command context is available, leave command-specific output unformatted rather than guessing its origin. Even with explicit context, format only the elements that can be identified reliably.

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

The Lua filter leaves raw HTML blocks untouched. Initially, use either automatic formatting or manual formatting for the whole block; do not introduce a hybrid markup syntax. In particular, graphs or directory listings that require manual formatting may be represented as raw HTML. Reconsider mixed formatting only when a concrete need justifies it.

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

Develop and test automatic formatting incrementally. The first implementation should focus on a small, well-defined output format, such as ordinary `git status` output. The existence of a class in `styles.css` or a rule in this guide does not mean that the first implementation must support it.

## 9. Review checklist

When developing or reviewing terminal output, check the following:

- [ ] The output is technically correct and consistent with the commands and repository state illustrated in the surrounding text.
- [ ] Ordinary transcripts use fenced code blocks with `.terminal`; command lines include the `# Terminal output formatting style guide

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

When `git show` or `git log -p` includes a diff, apply the diff formatting conventions to the diff portion of the output.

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

All these classes use normal font weight. The last five classes extend the conventions for less commonly illustrated forms of status output. Their precise application should be verified against representative Git output before expanding automatic formatting to these cases.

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

Use `fmt-git-status-unmerged` for entries in the `Unmerged paths` section and `fmt-git-status-ignored` for entries in the `Ignored files` section. Keep section headings, instructions, the ordinary `On branch` line, and summary messages unformatted.

For detached HEAD or operation-in-progress messages, format only the status text intended to receive emphasis, not the entire surrounding message. For example, the existing interactive rebase illustration highlights `interactive rebase in progress; onto` but not the following commit ID. Verify additional variants before establishing a more general rule.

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
- In short status output that includes branch information, such as `git status -sb`, format the local and upstream branch names with the respective status branch classes. Leave the leading `##`, separators, and ahead/behind information unformatted. Treat detached HEAD and other exceptional branch headers according to their verified output structure.
- Do not apply these conventions to porcelain output merely because it resembles the short status format. Such output is intended for machine consumption and should be left unformatted unless specifically illustrated otherwise.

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

#### Diff statistics

In diff statistics displayed by commands such as `git diff --stat`, `git merge`, and `git pull`, format the addition and deletion indicators using the corresponding diff classes.

```text
 file.txt | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
```

In this example, colour `+++` green and `--` red on the first line. Leave filenames, counts, separators, and the summary line unformatted. Do not format `+` or `-` characters merely because they occur elsewhere in the output.

### 3.4 Branch listings

Apply these conventions to branch listings produced by `git branch`, including listings of remote-tracking branches and verbose listings when relevant.

| Element | CSS class | Colour |
| --- | --- | --- |
| Current branch or current detached HEAD entry | `fmt-git-branch-current` | Green |
| Remote-tracking branch entry | `fmt-git-branch-remote` | Red |
| Upstream branch information in a verbose listing | `fmt-git-branch-upstream` | Blue (directory-specific shade) |

All three classes use normal font weight. The upstream class is provided for future examples; verify the precise boundaries of the highlighted text before implementing its automatic formatting.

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

Format the prompt up to and including the final question mark using `fmt-git-interactive-prompt`. Leave the separating space and the response `s` unformatted. Leave ordinary feedback such as `Split into 2 hunks.` in the default style.

Apply the diff rules to subsequent hunks even when their file headers are not repeated. The formatting of interactive headers, help, and errors applies only to portions of the output intended to receive emphasis, not to all headings, help text, or error messages in Git output. Verify the exact forms of such output as they are introduced into the tutorial.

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
| Issue identifier in an issue listing | `fmt-gh-issue-id` | Bright green | None |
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

For `gh issue list`, format the column headings with `fmt-gh-table-header`, issue identifiers with `fmt-gh-issue-id`, issue titles with `fmt-gh-value`, and relative update times with `fmt-gh-muted`.

```text
$ gh issue list
ID  TITLE                LABELS  UPDATED
#1  Implement feature A          about 1 minute ago
```

Preserve column alignment. Do not apply these classes to arbitrary tables or to every number preceded by `#`. Authentication credentials must be redacted before including output in the tutorial; the formatting process is not responsible for redaction.

These conventions are based on the output currently illustrated in the GitHub chapter. Do not assume that all GitHub CLI commands, versions, or configurations use identical formatting. Leave other output in the default style unless a specific convention is established or manual formatting is justified.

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

Write the transcript as literal text. Do not insert HTML tags, HTML entities, or ANSI escape sequences into these blocks to represent formatting. For example, write `<file>` rather than `&lt;file&gt;` when the intended displayed text is `<file>`. Preserve meaningful indentation, internal blank lines, tabs, and other whitespace. Do not add blank lines merely to create padding; the stylesheet controls spacing.

Do not use a fenced div with the `terminal` class containing an ordinary code block. The `terminal` class belongs to the fenced code block itself. Ordinary code blocks, inline code, and other illustrations are not terminal transcripts.

### Commands and prompts

As a general rule, include the command used to produce the displayed output. Begin each shell command with the `# Terminal output formatting style guide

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

When `git show` or `git log -p` includes a diff, apply the diff formatting conventions to the diff portion of the output.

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

All these classes use normal font weight. The last five classes extend the conventions for less commonly illustrated forms of status output. Their precise application should be verified against representative Git output before expanding automatic formatting to these cases.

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

Use `fmt-git-status-unmerged` for entries in the `Unmerged paths` section and `fmt-git-status-ignored` for entries in the `Ignored files` section. Keep section headings, instructions, the ordinary `On branch` line, and summary messages unformatted.

For detached HEAD or operation-in-progress messages, format only the status text intended to receive emphasis, not the entire surrounding message. For example, the existing interactive rebase illustration highlights `interactive rebase in progress; onto` but not the following commit ID. Verify additional variants before establishing a more general rule.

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
- In short status output that includes branch information, such as `git status -sb`, format the local and upstream branch names with the respective status branch classes. Leave the leading `##`, separators, and ahead/behind information unformatted. Treat detached HEAD and other exceptional branch headers according to their verified output structure.
- Do not apply these conventions to porcelain output merely because it resembles the short status format. Such output is intended for machine consumption and should be left unformatted unless specifically illustrated otherwise.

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

#### Diff statistics

In diff statistics displayed by commands such as `git diff --stat`, `git merge`, and `git pull`, format the addition and deletion indicators using the corresponding diff classes.

```text
 file.txt | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
```

In this example, colour `+++` green and `--` red on the first line. Leave filenames, counts, separators, and the summary line unformatted. Do not format `+` or `-` characters merely because they occur elsewhere in the output.

### 3.4 Branch listings

Apply these conventions to branch listings produced by `git branch`, including listings of remote-tracking branches and verbose listings when relevant.

| Element | CSS class | Colour |
| --- | --- | --- |
| Current branch or current detached HEAD entry | `fmt-git-branch-current` | Green |
| Remote-tracking branch entry | `fmt-git-branch-remote` | Red |
| Upstream branch information in a verbose listing | `fmt-git-branch-upstream` | Blue (directory-specific shade) |

All three classes use normal font weight. The upstream class is provided for future examples; verify the precise boundaries of the highlighted text before implementing its automatic formatting.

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

Format the prompt up to and including the final question mark using `fmt-git-interactive-prompt`. Leave the separating space and the response `s` unformatted. Leave ordinary feedback such as `Split into 2 hunks.` in the default style.

Apply the diff rules to subsequent hunks even when their file headers are not repeated. The formatting of interactive headers, help, and errors applies only to portions of the output intended to receive emphasis, not to all headings, help text, or error messages in Git output. Verify the exact forms of such output as they are introduced into the tutorial.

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
| Issue identifier in an issue listing | `fmt-gh-issue-id` | Bright green | None |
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

For `gh issue list`, format the column headings with `fmt-gh-table-header`, issue identifiers with `fmt-gh-issue-id`, issue titles with `fmt-gh-value`, and relative update times with `fmt-gh-muted`.

```text
$ gh issue list
ID  TITLE                LABELS  UPDATED
#1  Implement feature A          about 1 minute ago
```

Preserve column alignment. Do not apply these classes to arbitrary tables or to every number preceded by `#`. Authentication credentials must be redacted before including output in the tutorial; the formatting process is not responsible for redaction.

These conventions are based on the output currently illustrated in the GitHub chapter. Do not assume that all GitHub CLI commands, versions, or configurations use identical formatting. Leave other output in the default style unless a specific convention is established or manual formatting is justified.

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

 prompt followed by a space. When illustrating a full Git Bash prompt, put the user, hostname, environment, working directory, and any branch information on the preceding line, as described in Section 4.1. A prompt displayed without an entered command may consist of `# Terminal output formatting style guide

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

When `git show` or `git log -p` includes a diff, apply the diff formatting conventions to the diff portion of the output.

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

All these classes use normal font weight. The last five classes extend the conventions for less commonly illustrated forms of status output. Their precise application should be verified against representative Git output before expanding automatic formatting to these cases.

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

Use `fmt-git-status-unmerged` for entries in the `Unmerged paths` section and `fmt-git-status-ignored` for entries in the `Ignored files` section. Keep section headings, instructions, the ordinary `On branch` line, and summary messages unformatted.

For detached HEAD or operation-in-progress messages, format only the status text intended to receive emphasis, not the entire surrounding message. For example, the existing interactive rebase illustration highlights `interactive rebase in progress; onto` but not the following commit ID. Verify additional variants before establishing a more general rule.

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
- In short status output that includes branch information, such as `git status -sb`, format the local and upstream branch names with the respective status branch classes. Leave the leading `##`, separators, and ahead/behind information unformatted. Treat detached HEAD and other exceptional branch headers according to their verified output structure.
- Do not apply these conventions to porcelain output merely because it resembles the short status format. Such output is intended for machine consumption and should be left unformatted unless specifically illustrated otherwise.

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

#### Diff statistics

In diff statistics displayed by commands such as `git diff --stat`, `git merge`, and `git pull`, format the addition and deletion indicators using the corresponding diff classes.

```text
 file.txt | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
```

In this example, colour `+++` green and `--` red on the first line. Leave filenames, counts, separators, and the summary line unformatted. Do not format `+` or `-` characters merely because they occur elsewhere in the output.

### 3.4 Branch listings

Apply these conventions to branch listings produced by `git branch`, including listings of remote-tracking branches and verbose listings when relevant.

| Element | CSS class | Colour |
| --- | --- | --- |
| Current branch or current detached HEAD entry | `fmt-git-branch-current` | Green |
| Remote-tracking branch entry | `fmt-git-branch-remote` | Red |
| Upstream branch information in a verbose listing | `fmt-git-branch-upstream` | Blue (directory-specific shade) |

All three classes use normal font weight. The upstream class is provided for future examples; verify the precise boundaries of the highlighted text before implementing its automatic formatting.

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

Format the prompt up to and including the final question mark using `fmt-git-interactive-prompt`. Leave the separating space and the response `s` unformatted. Leave ordinary feedback such as `Split into 2 hunks.` in the default style.

Apply the diff rules to subsequent hunks even when their file headers are not repeated. The formatting of interactive headers, help, and errors applies only to portions of the output intended to receive emphasis, not to all headings, help text, or error messages in Git output. Verify the exact forms of such output as they are introduced into the tutorial.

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
| Issue identifier in an issue listing | `fmt-gh-issue-id` | Bright green | None |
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

For `gh issue list`, format the column headings with `fmt-gh-table-header`, issue identifiers with `fmt-gh-issue-id`, issue titles with `fmt-gh-value`, and relative update times with `fmt-gh-muted`.

```text
$ gh issue list
ID  TITLE                LABELS  UPDATED
#1  Implement feature A          about 1 minute ago
```

Preserve column alignment. Do not apply these classes to arbitrary tables or to every number preceded by `#`. Authentication credentials must be redacted before including output in the tutorial; the formatting process is not responsible for redaction.

These conventions are based on the output currently illustrated in the GitHub chapter. Do not assume that all GitHub CLI commands, versions, or configurations use identical formatting. Leave other output in the default style unless a specific convention is established or manual formatting is justified.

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

 alone.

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

The formatter uses the commands in the transcript to establish context for their corresponding output. Do not omit prompts from command lines, add prompts to lines of output, or alter the transcript merely to help the formatter recognise a pattern. Continuation prompts and interactive responses are distinct from new shell commands. If command boundaries are ambiguous (for example, file contents displayed by `cat` resemble shell commands), prefer leaving the affected block unformatted or treating it as a manual exception.

### Output excerpts without a command

Exceptions to including the command are appropriate when explaining individual components of previously displayed output or when a transcript is interrupted by another illustration, such as a text editor. Do not omit the command from an ordinary example or solution merely to shorten it.

When automatic formatting requires command context that is absent from an output-only excerpt, supply the optional `command` attribute. Include the relevant command and any options needed to identify the output format, but omit the `# Terminal output formatting style guide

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

When `git show` or `git log -p` includes a diff, apply the diff formatting conventions to the diff portion of the output.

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

All these classes use normal font weight. The last five classes extend the conventions for less commonly illustrated forms of status output. Their precise application should be verified against representative Git output before expanding automatic formatting to these cases.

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

Use `fmt-git-status-unmerged` for entries in the `Unmerged paths` section and `fmt-git-status-ignored` for entries in the `Ignored files` section. Keep section headings, instructions, the ordinary `On branch` line, and summary messages unformatted.

For detached HEAD or operation-in-progress messages, format only the status text intended to receive emphasis, not the entire surrounding message. For example, the existing interactive rebase illustration highlights `interactive rebase in progress; onto` but not the following commit ID. Verify additional variants before establishing a more general rule.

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
- In short status output that includes branch information, such as `git status -sb`, format the local and upstream branch names with the respective status branch classes. Leave the leading `##`, separators, and ahead/behind information unformatted. Treat detached HEAD and other exceptional branch headers according to their verified output structure.
- Do not apply these conventions to porcelain output merely because it resembles the short status format. Such output is intended for machine consumption and should be left unformatted unless specifically illustrated otherwise.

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

#### Diff statistics

In diff statistics displayed by commands such as `git diff --stat`, `git merge`, and `git pull`, format the addition and deletion indicators using the corresponding diff classes.

```text
 file.txt | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
```

In this example, colour `+++` green and `--` red on the first line. Leave filenames, counts, separators, and the summary line unformatted. Do not format `+` or `-` characters merely because they occur elsewhere in the output.

### 3.4 Branch listings

Apply these conventions to branch listings produced by `git branch`, including listings of remote-tracking branches and verbose listings when relevant.

| Element | CSS class | Colour |
| --- | --- | --- |
| Current branch or current detached HEAD entry | `fmt-git-branch-current` | Green |
| Remote-tracking branch entry | `fmt-git-branch-remote` | Red |
| Upstream branch information in a verbose listing | `fmt-git-branch-upstream` | Blue (directory-specific shade) |

All three classes use normal font weight. The upstream class is provided for future examples; verify the precise boundaries of the highlighted text before implementing its automatic formatting.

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

Format the prompt up to and including the final question mark using `fmt-git-interactive-prompt`. Leave the separating space and the response `s` unformatted. Leave ordinary feedback such as `Split into 2 hunks.` in the default style.

Apply the diff rules to subsequent hunks even when their file headers are not repeated. The formatting of interactive headers, help, and errors applies only to portions of the output intended to receive emphasis, not to all headings, help text, or error messages in Git output. Verify the exact forms of such output as they are introduced into the tutorial.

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
| Issue identifier in an issue listing | `fmt-gh-issue-id` | Bright green | None |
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

For `gh issue list`, format the column headings with `fmt-gh-table-header`, issue identifiers with `fmt-gh-issue-id`, issue titles with `fmt-gh-value`, and relative update times with `fmt-gh-muted`.

```text
$ gh issue list
ID  TITLE                LABELS  UPDATED
#1  Implement feature A          about 1 minute ago
```

Preserve column alignment. Do not apply these classes to arbitrary tables or to every number preceded by `#`. Authentication credentials must be redacted before including output in the tutorial; the formatting process is not responsible for redaction.

These conventions are based on the output currently illustrated in the GitHub chapter. Do not assume that all GitHub CLI commands, versions, or configurations use identical formatting. Leave other output in the default style unless a specific convention is established or manual formatting is justified.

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

 prompt:

````markdown
```{.terminal command="git diff"}
@@ -1 +1 @@
-Old content
+New content
```
````

For example, use `command="git status -s"` rather than `command="git status"` for an excerpt of short status output. The attribute provides context to the formatter; it is not displayed and does not cause the command to be executed.

Omit the attribute when the command is already included in the transcript. Do not use a placeholder value such as `command="..."`. Do not use the attribute to override the commands in a multi-command transcript. If neither a command nor an explicit command context is available, leave command-specific output unformatted rather than guessing its origin. Even with explicit context, format only the elements that can be identified reliably.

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

The Lua filter leaves raw HTML blocks untouched. Initially, use either automatic formatting or manual formatting for the whole block; do not introduce a hybrid markup syntax. In particular, graphs or directory listings that require manual formatting may be represented as raw HTML. Reconsider mixed formatting only when a concrete need justifies it.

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

Develop and test automatic formatting incrementally. The first implementation should focus on a small, well-defined output format, such as ordinary `git status` output. The existence of a class in `styles.css` or a rule in this guide does not mean that the first implementation must support it.

## 9. Review checklist

When developing or reviewing terminal output, check the following:

 prompt.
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

Review the surrounding examples when making these changes and confirm that the commands reproduce the intended output. Also review the existing HTML entities, literal angle brackets, manual formatting, and incidental blank lines as part of the migration. Remove or mark these notes as resolved when the migration is complete.
