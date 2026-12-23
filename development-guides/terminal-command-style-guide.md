# Terminal command style guide

## Purpose and scope

Many terminal commands can be written in multiple, functionally equivalent ways. To minimise unnecessary variation and reduce the cognitive load on readers, the tutorial follows a consistent set of conventions for writing terminal commands. These conventions are intended to improve readability and pedagogical consistency rather than prescribe universally correct ways of writing commands.

This style guide applies to Git commands, Git Bash commands, GitHub CLI commands, and other terminal commands used throughout the tutorial. It applies to commands in prose, syntax descriptions, examples, exercises, and solutions. The formatting and colouring of terminal output are covered by a separate style guide.

## General conventions

### Inline commands and terminal blocks

Use inline code when explaining what a command does or describing what someone could do in a hypothetical situation. For example, when revisiting an earlier example, we might explain how `git tag feature-backup` would preserve access to the original history without expecting readers to recreate the repository or run the command.

Use a terminal block when presenting commands for readers to run as they follow a worked example, complete an exercise, or work through a solution. This distinction helps readers recognise when to follow along in their own terminal.

See the [terminal output formatting style guide](terminal-output-formatting-style-guide.md) for prompts, command output, and output-only excerpts.

### Spacing

Use a single space to separate command names, subcommands, options, option values, and positional arguments, except where the syntax requires otherwise or where one of the conventions below specifies a different form.

For short options that take a value, separate the option from its value by a space. For long options that take a value, prefer the `--option=value` form when both forms are supported.

| Preferred | Avoid |
| --- | --- |
| `git commit -m "Add file"` | `git commit -m"Add file"` |
| `git log -n 2` | `git log -n2` |
| `git log --max-count=2` | `git log --max-count 2` |

### Placement of options

Place options before positional arguments whenever the command syntax permits it. Respect the distinction between options belonging to a command and options belonging to a subcommand.

| Preferred | Avoid |
| --- | --- |
| `git log --oneline master` | `git log master --oneline` |
| `git diff --staged file.txt` | `git diff file.txt --staged` |
| `git rm -r directory` | `git rm directory -r` |

Preserve any ordering required by the command's syntax or semantics, including the use of `--` to separate options or revisions from paths where appropriate.

### Ordering of options

Use a consistent ordering of options for recurring command invocations. There is no universal ordering convention (such as alphabetical ordering). Instead, follow the preferred invocations documented in the table at the end of this guide.

When using only a subset of the options in a preferred invocation, preserve their relative ordering where applicable. When adding other options, preserve the established ordering where possible.

### Short and long options

Prefer familiar short options for commonly used commands, particularly when these options have already been introduced in the tutorial. Use long options when they are more recognisable, improve readability, or are the forms introduced in the tutorial.

Use the same form of an option consistently throughout the tutorial. Do not alternate between short and long forms merely for variation. Alternative forms may be mentioned explicitly when doing so serves a pedagogical purpose.

For example, use `git commit -m "Add file"` rather than `git commit --message="Add file"`, and use `git log --oneline` rather than an alternative way of requesting the same output.

### Combining short options

Combine short options that do not take values when the command supports it and the resulting combination is familiar and easy to read. Prefer established combinations such as `rm -rf` and `ls -la` over writing each option separately.

Common combinations that end with an option taking a value, such as `git commit -am`, may also be used. Keep a space between the combined options and the value.

| Preferred | Avoid |
| --- | --- |
| `rm -rf directory` | `rm -r -f directory` |
| `ls -la` | `ls -l -a` |
| `git commit -am "Update file"` | `git commit -a -m "Update file"` |

Avoid combining short options when the combination would be difficult for a beginner to interpret. Options may be written separately when introducing or explaining them individually.

Combine only the options needed for the intended operation. For example, the preference for `rm -rf` does not mean that `-f` should be added whenever `rm -r` is sufficient.

### Quotation marks

Prefer double quotation marks over single quotation marks when both forms have the same meaning in Git Bash. This applies, for example, to commit messages and text passed to `echo`.

| Preferred | Avoid when equivalent |
| --- | --- |
| `git commit -m "Add file"` | `git commit -m 'Add file'` |
| `echo "Hello world"` | `echo 'Hello world'` |

Do not add unnecessary quotation marks around simple filenames, branch names, or other arguments. Quote arguments when required to preserve their intended interpretation, for example when a path contains spaces.

The preference for double quotation marks applies only when the two forms are functionally equivalent. Use single quotation marks or appropriate escaping when necessary to prevent unwanted shell expansion or otherwise preserve literal text.

### Paths

Avoid redundant path prefixes. For example, prefer `git add file.txt` over `git add ./file.txt` when the two invocations are equivalent.

Use explicit path prefixes when required for correctness or when the path notation itself is being introduced or illustrated.

### Staging files

When staging a single file, specify its name explicitly, as in `git add file1.txt`. When staging several files, list their names if the selection matters. Use `git add .` when the example calls for staging all changes in the current directory and its subdirectories or specifically illustrates the scope of the command.

### Command simplicity

Prefer simple, readable commands over more compact or technically advanced alternatives. In particular:

- Write separate commands on separate lines rather than chaining them with operators such as `&&` or `;` merely to shorten an example.
- Avoid introducing advanced Bash syntax or auxiliary commands solely to make examples or exercises more concise.
- Prefer commands and syntax that have already been introduced in the tutorial, particularly in exercises and their solutions. Exceptions may be made when independent exploration is an explicit learning objective.
- Do not use aliases or shortcuts that depend on the reader's personal configuration unless they are the subject of the example.

### Placeholders and concrete arguments

Use descriptive placeholders enclosed in angle brackets when presenting general command syntax, for example `git switch <branch>` or `git reset <commit>`.

Use concrete values in commands intended to be executed by the reader. Clearly distinguish general syntax descriptions from executable commands so that readers do not mistake angle brackets for characters they should type literally.

### Commit messages

Use concise, descriptive commit messages in the imperative mood, beginning with a capital letter and generally without a trailing period. Follow the guidance on writing commit messages provided in the tutorial.

For example:

```bash
git commit -m "Add configuration file"
```

Exceptions may be made when illustrating poor commit messages or when a particular message is required for an example.

## Pedagogical and technical exceptions

The conventions in this guide are subordinate to technical correctness and the learning objectives of the tutorial. Deviations are appropriate when:

- the command requires a different syntax or ordering;
- an alternative form is being introduced or compared explicitly;
- separating options or using a more explicit form makes an explanation easier to understand; or
- a specific invocation is needed to demonstrate particular behaviour.

Avoid deviations that serve no technical or pedagogical purpose.

## Preferred command invocations

The following table supplements the general conventions by establishing preferred forms of recurring command invocations. Angle brackets indicate placeholders. Use appropriate concrete values in executable examples.

| Preferred invocation | Convention |
| --- | --- |
| `git log --oneline --all --graph` | Order the options as `--oneline`, `--all`, `--graph`. |
| `git log --oneline --all` | Preserve the relative ordering of the options above. |
| `git log --oneline --graph` | Preserve the relative ordering of the options above. |
| `git commit -m "<message>"` | Use the short option, a separating space, and double quotation marks where appropriate. |
| `git commit -am "<message>"` | Use the established short-option combination, followed by a space and the message. |
| `git commit --amend --no-edit` | Place `--amend` before `--no-edit`. |
| `rm -rf <directory>` | Combine the short options in the order `r`, `f` when both are needed. |
| `ls -la` | Combine the short options in the order `l`, `a` when both are needed. |

This table should be expanded as new recurring command invocations are identified during the development and review of the tutorial. If a preferred form is established or changed, check existing examples, exercises, solutions, and corresponding terminal transcripts for consistency.
