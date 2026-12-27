# Git tutorial

A tutorial for beginners with no prior experience with Git. The aim is to teach readers how to use Git from the terminal while also developing a basic understanding of how Git works.

Part I covers the fundamentals of Git. Part II contains standalone chapters on additional topics, and the appendices provide supplementary material. The chapters include examples and exercises designed to help readers develop practical skills.

The rendered tutorial is available at [https://thomas-rasmussen.github.io/git-tutorial/](https://thomas-rasmussen.github.io/git-tutorial/).

## Presentations

- [DCE Git seminar slides](https://thomas-rasmussen.github.io/git-tutorial/presentations/dce-git-seminar.html)

## Prerequisites for following the tutorial

The tutorial assumes the following setup:

- [Git for Windows](https://gitforwindows.org/), including Git Bash, with Git version 2.46.0 or newer. Readers using macOS or Linux should also be able to follow the tutorial using Git 2.46.0 or newer, with appropriate adjustments to their environment.
- Default Git configuration unless otherwise stated, with `master` as the initial branch name for locally initialized repositories. Readers using a different initial branch name can adapt the local examples without changing their Git configuration.

Git for Windows 2.51.0 is the reference version for examples and terminal output. Readers with a suitable existing installation do not need to install a different version to follow the tutorial. Minor differences in terminal output between versions are expected. For new installations, we recommend the latest stable release of Git for Windows.

See the [installation and setup instructions](https://thomas-rasmussen.github.io/git-tutorial/app-git-bash.html#sec-git-bash-installation) for instructions on installing Git for Windows, opening Git Bash, and checking your Git version.

A GitHub account and the [GitHub CLI](https://cli.github.com/) are also required to follow the chapter on GitHub. We recommend the latest stable release of the GitHub CLI. Neither is required for the rest of the tutorial.

See the [Preface](https://thomas-rasmussen.github.io/git-tutorial/) and the [Git Bash appendix](https://thomas-rasmussen.github.io/git-tutorial/app-git-bash.html) for further details.

## Development tools and dependencies

The tutorial is written in [Quarto](https://quarto.org/) Markdown (`.qmd`) and rendered as an HTML book. It uses Quarto's Lumen theme, with custom styling defined in [`styles.css`](styles.css). HTML is also used within the source files where needed.

You can edit the source files in any text editor. Use the Quarto CLI from the command line to preview and render the tutorial.

| Tool | Purpose | Required to render the tutorial? |
|---|---|---|
| [Quarto CLI 1.11.10](https://github.com/quarto-dev/quarto-cli/releases/tag/v1.11.10) | Rendering the tutorial and presentations | Yes |
| Git for Windows (including Git Bash) | Version control, developing and testing examples and exercises, and running maintenance scripts | No |
| [draw.io Desktop 32.7.4](https://github.com/jgraph/drawio-desktop/releases/tag/v32.7.4) | Creating, editing and exporting diagrams | No |
| GitHub CLI | Developing and testing examples involving GitHub | No |

The source files do not contain executable R, Python or other computational code cells. No R or Python installation, additional language packages or LaTeX installation is required to render the HTML tutorial. The Git commands presented in the tutorial are examples, not commands executed during rendering.

The diagrams are maintained in draw.io and included in the tutorial as SVG files. Both the editable diagram sources and the generated SVGs are tracked in the repository. This makes it possible to render the tutorial without installing draw.io or regenerating the diagrams.

The tutorial was initially developed without the use of generative AI. During subsequent development, ChatGPT has been used extensively to assist with language, technical and pedagogical review, drafting and revising content, developing diagrams, and creating maintenance scripts and supporting documentation. All material is reviewed by the author, who retains responsibility for the content and the pedagogical and technical decisions made throughout the development of the tutorial.

### Git versions for development

Routine editing and repository maintenance have no project-wide minimum Git version. The reader minimum reflects the commands used in the tutorial. Rendering does not run those commands, and the diagram export script uses Bash without invoking Git.

Use Git 2.46.0 or newer to check examples and exercises in a supported environment. Use Git for Windows 2.51.0 when you need to reproduce the reference terminal output. If you have a different version, see the [technical verification guide](development-guides/technical-verification-guide.md#4-verification-environments) for guidance on interpreting test results.

## Line endings

The repository uses LF line endings for text files. [`.gitattributes`](.gitattributes) tells Git to normalize text files to LF when you stage them and to use LF when checking them out. This keeps checkouts consistent with the files generated by Quarto and draw.io. You can keep your existing Git and editor settings.

If your editor saves a file with CRLF line endings, Git may warn that CRLF will be replaced by LF. For ordinary text files, you can stage and commit your changes as usual. `git add` normalizes the staged copy and leaves the file in your working tree unchanged.

## Rendering the tutorial

Use the exact versions listed above on each computer where you generate files. Git tracks the rendered book, presentations and exported diagrams, so switching tool versions can produce changes even when the sources are identical.

On Windows, install Quarto using the MSI installer linked from the release page above. Open a new Git Bash terminal and check the versions before previewing or rendering, especially after an update or when switching computers.

```bash
quarto --version
quarto pandoc --version
```

Expect Quarto 1.11.10 and its bundled Pandoc 3.10 (Lua 5.4). If you need several Quarto versions, extract the Windows ZIP for each release to a separate directory. To select a version for the current Git Bash session, put the directory containing its `quarto.exe` first on `PATH`. For example, if that directory is `C:\Tools\quarto-1.11.10\bin`, run the following command and repeat the version checks.

```bash
export PATH="/c/Tools/quarto-1.11.10/bin:$PATH"
```

Obtain a local copy of the repository, for example by cloning it:

```bash
git clone https://github.com/thomas-rasmussen/git-tutorial.git
cd git-tutorial
```

**Check the version before rendering.** [`_quarto.yml`](_quarto.yml) specifies the required Quarto version. A full render can clear `docs/` before Quarto reports a version mismatch. If that happens, inspect `git status`. If `docs/` was clean beforehand and the only changes are the resulting deletions, run `git restore docs/` from the repository root to recover the tracked files.

During development, prefer the following command from the root of the repository for iterative reading and visual review:

```bash
quarto preview
```

This opens a local preview in the browser and updates it when source files change. Leave the preview running while reviewing or adjusting the tutorial, and stop it using `Ctrl+C` when finished.

When complete build verification is required, or when preparing to commit the regenerated tutorial, stop any running preview and perform a full render from the repository root:

```bash
quarto render
```

The rendered tutorial is written to the `docs/` directory, as specified in [`_quarto.yml`](_quarto.yml). Open `docs/index.html` to view the rendered tutorial locally. The rendered files in `docs/` are tracked in Git and used to publish the tutorial on GitHub Pages.

Previewing can also modify generated files in `docs/`. Do not commit these intermediate changes. Before committing the regenerated tutorial, perform a full render, verify the result and review the generated changes with Git.

## Rendering and publishing presentations

The [DCE Git seminar slides](https://thomas-rasmussen.github.io/git-tutorial/presentations/dce-git-seminar.html) are a standalone Reveal.js presentation. The [source](presentations/dce-git-seminar.qmd) and the self-contained HTML file are both tracked in `presentations/`.

### Updating a presentation

From the repository root, render the presentation you changed, then render the book:

```bash
quarto render presentations/dce-git-seminar.qmd
quarto render
```

The first command writes `presentations/dce-git-seminar.html`. For a local review of the slides alone, you can stop here.

The second command copies the existing HTML file into `docs/presentations/` using `project.resources` in [`_quarto.yml`](_quarto.yml). Rendering the book alone leaves the slides as last rendered, even if a shared diagram has changed. Rerender the presentation when you want it to reflect those changes.

Open the copy in `docs/presentations/` to check it. Review and commit the source changes and both HTML files together. GitHub Pages serves the copy in `docs/` once the changes are published from `main`.

### Adding a presentation

1. Create a descriptively named `.qmd` file in `presentations/`. Use the seminar's YAML header as a starting point, change the title and keep `embed-resources: true` under `format.revealjs`.
2. Refer to shared assets relative to the presentation source. For example, use `![The Git index](../diagrams/app-git-index01.drawio.svg)` to reuse an existing diagram.
3. Render the new presentation individually. Add its HTML path (for example, `presentations/my-talk.html`) to the existing `project.resources` list in `_quarto.yml`. Leave the book's chapter and appendix lists unchanged so the presentation stays out of the tutorial navigation.
4. Render the book, check the copy and commit the configuration, source and both HTML files. Use the published HTML filename in the link you share with participants.

## Maintaining diagrams

The editable `.drawio` files and the generated SVG files are stored in [`diagrams/`](diagrams/). When creating or modifying a diagram, edit its `.drawio` source and regenerate the corresponding SVGs using [`scripts/export-diagrams.sh`](scripts/export-diagrams.sh).

Use the draw.io Desktop release listed above for editing and exporting diagrams. Run the export script in Git Bash. It checks the exact version before exporting and stops on a mismatch without replacing any SVGs. The `--help` and `--dry-run` options work without draw.io.

By default, the script uses `/c/Program Files/draw.io/draw.io.exe`. To select a different installation, set `DRAWIO` to the path of its executable. Check the selected version in Git Bash with the following command.

```bash
"${DRAWIO:-/c/Program Files/draw.io/draw.io.exe}" --version
```

Run the following commands in Git Bash from the root of the repository:

```bash
# Export all diagrams
bash scripts/export-diagrams.sh

# Export diagrams for a specific chapter or appendix
bash scripts/export-diagrams.sh part1-ch06

# Preview the planned exports without modifying any files
bash scripts/export-diagrams.sh --dry-run part1-ch06

# Display usage information
bash scripts/export-diagrams.sh --help
```

The script exports transparent SVGs with Light appearance, zero border and no embedded copy of the editable diagram. It uses `--embed-svg-fonts false` to keep native SVG text as a fallback for HTML labels. This avoids embedding PNGs that can differ between computers. In viewers that use the fallback, some formatting such as bold text within a label may be lost.

The export script is run manually and is independent of Quarto rendering. When diagrams are modified, review the regenerated SVGs and commit them together with their editable sources. See the [diagram style guide](development-guides/diagram-style-guide.md) for the naming conventions, visual conventions and detailed export procedure.

## Terminal output formatting

Terminal transcripts can be formatted automatically during HTML rendering by the Lua filter in [`filters/format-terminal-output.lua`](filters/format-terminal-output.lua). The filter uses Pandoc and Lua bundled with Quarto, so no additional dependencies are required. The source conventions and semantic formatting rules are documented in the [terminal output formatting style guide](development-guides/terminal-output-formatting-style-guide.md).

Use fenced terminal code blocks for ordinary transcripts. Write the commands and output as literal text, including the `$` prompt before each command:

````markdown
```{.terminal}
$ git status
On branch master
nothing to commit, working tree clean
```
````

For justified output-only excerpts, the optional `command` attribute supplies formatting context. Add `.no-format` to disable semantic formatting while retaining the terminal appearance. Use raw HTML with semantic CSS classes only when manual formatting is needed, for example for coloured graph lines, directory listings or ambiguous reference decorations. The filter leaves raw HTML and ordinary code blocks unchanged. See the [source conventions](development-guides/terminal-output-formatting-style-guide.md#7-terminal-block-source-structure) for examples.

The HTML format configuration in [`_quarto.yml`](_quarto.yml) registers the filter and enables `preserve-tabs: true`. Keep this setting to preserve transcript alignment. The filter loads its internal modules relative to its own file path; keep the directory [`filters/terminal-output/`](filters/terminal-output/) together with the entry point. The implementation and module responsibilities are documented in the [automatic formatting section](development-guides/terminal-output-formatting-style-guide.md#8-automatic-formatting).

Run the regression tests before and after changing the formatter. See [the terminal output regression test instructions](tests/terminal-output/README.md) for the command, coverage and guidance on maintaining the tests. The tests are independent of normal book rendering and compare generated HTML, not the appearance of the final page. Render and visually inspect the affected chapters when changing formatting rules or CSS.

## Other visual elements

Text editor illustrations and directory trees use semantic HTML and the corresponding classes in `styles.css`, independently of the terminal Lua filter. Preserve literal text, indentation and meaningful line breaks. See the [preformatted illustrations style guide](development-guides/preformatted-illustrations-style-guide.md) for source examples and maintenance conventions.

Use semantic HTML tables inside a `tutorial-table-container`, with class `tutorial-table` on the table itself. See the [table style guide](development-guides/table-style-guide.md) for the standard structure and presentation.

Embed tutorial diagrams using a `figure` with class `tutorial-figure`, an image with descriptive alternative text and a caption where appropriate. Shared figure styling is defined in `styles.css`. See the [visual design guide](development-guides/visual-design-guide.md#6-figures-in-the-tutorial) for embedding conventions and the diagram style guide for design and export procedures.

The shared visual framework uses a neutral slate palette, component-specific styling and native Quarto callouts. Consult the visual design guide when introducing or revising visual conventions. Render and review representative examples before applying shared styling changes across the book.

## Repository structure

| File or directory | Purpose |
|---|---|
| `README.md` | Overview and development instructions |
| `_quarto.yml` | Quarto project configuration and book structure |
| `index.qmd` | Preface |
| `part1-*.qmd` | Part I chapters |
| `part2-*.qmd` | Part II chapters |
| `app-*.qmd` | Appendices |
| `styles.css` | Custom CSS for the rendered tutorial |
| `diagrams/` | Editable diagrams and generated SVG files |
| `scripts/` | Maintenance scripts |
| `filters/` | Lua filters used during rendering |
| `tests/` | Regression tests for automatic terminal output formatting |
| `development-guides/` | Authoring, maintenance and collaboration guidelines |
| `docs/` | Rendered tutorial and presentation copies published on GitHub Pages |
| `presentations/` | Presentation sources and self-contained HTML files |

## Development guides

The repository contains guides that establish conventions for authoring, maintaining and reviewing the tutorial, as well as principles and procedures for collaboration between the author and the AI assistant:

- [AI collaboration guide](development-guides/ai-collaboration-guide.md): principles for critical collaboration, review procedures, communication and authorization to modify the repository.
- [Chapter structure style guide](development-guides/chapter-structure-style-guide.md): pedagogical principles, chapter scope and progression, instructional examples, summaries and structural conventions.
- [Diagram style guide](development-guides/diagram-style-guide.md): visual conventions, source file organization and SVG export procedures.
- [Exercise style guide](development-guides/exercise-style-guide.md): principles for designing and reviewing exercises and their progression throughout the tutorial.
- [Language and terminology style guide](development-guides/language-and-terminology-style-guide.md): editorial conventions, preferred Git terminology and technically precise, accessible explanations.
- [Preformatted illustrations style guide](development-guides/preformatted-illustrations-style-guide.md): source structure and presentation of terminal transcripts, text editor illustrations and directory trees.
- [Table style guide](development-guides/table-style-guide.md): semantic HTML table structure, formatting and responsive presentation.
- [Technical verification guide](development-guides/technical-verification-guide.md): principles and procedures for verifying technical material and supporting implementation, including verification environments and reporting.
- [Terminal command style guide](development-guides/terminal-command-style-guide.md): consistent syntax and presentation of terminal commands.
- [Terminal output formatting style guide](development-guides/terminal-output-formatting-style-guide.md): source conventions, semantic formatting rules and automatic formatting.
- [Visual design guide](development-guides/visual-design-guide.md): shared visual principles, neutral palette, representation choices, figure presentation and maintainability.

When revising the tutorial, edit the source files rather than the generated files in `docs/`. Regenerate any affected diagrams in `diagrams/`, render the tutorial, review the resulting changes, and commit the updated sources and rendered files as appropriate. Do not copy changes from `docs/` into the source files as part of the ordinary authoring workflow; the source files and source assets are authoritative.

## Development planning

Planned development work, outstanding tasks and questions requiring further consideration are tracked using [GitHub Issues](https://github.com/thomas-rasmussen/git-tutorial/issues).

Inline TODO comments in source files may be used for localized development notes, particularly while drafting or revising material. Broader development tasks and tasks deferred to future development should be recorded as GitHub issues.

## License

The tutorial is made available under the [CC0 1.0 Universal](LICENSE) public domain dedication. Third-party material referenced or reproduced in the tutorial may be subject to its own terms.
