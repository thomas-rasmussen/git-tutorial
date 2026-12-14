# Git tutorial

A tutorial for beginners with no prior experience with Git. The aim is to teach readers how to use Git from the terminal while also developing a basic understanding of how Git works.

The rendered tutorial is available at [https://thomas-rasmussen.github.io/git-tutorial/](https://thomas-rasmussen.github.io/git-tutorial/).

Part I covers the fundamentals of Git. Part II contains standalone chapters on additional topics, and the appendices provide supplementary material. The chapters include examples and exercises designed to help readers develop practical skills.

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

The tutorial has been developed using the following tools:

| Tool | Purpose | Required to render the tutorial? |
|---|---|---|
| [Quarto CLI](https://quarto.org/docs/get-started/) | Rendering the tutorial and seminar slides | Yes |
| [RStudio](https://posit.co/products/open-source/rstudio/) | Editing source files and working with the Quarto project | No |
| Git for Windows (including Git Bash) | Version control, developing and testing examples and exercises, and running maintenance scripts | No |
| [draw.io Desktop](https://github.com/jgraph/drawio-desktop) | Creating, editing and exporting diagrams | No |
| GitHub CLI | Developing and testing examples involving GitHub | No |

The source files do not contain executable R, Python or other computational code cells. No R or Python installation, additional language packages or LaTeX installation is required to render the HTML tutorial. The Git commands presented in the tutorial are examples, not commands executed during rendering.

The diagrams are maintained in draw.io and included in the tutorial as SVG files. Both the editable diagram sources and the generated SVGs are tracked in the repository. This makes it possible to render the tutorial without installing draw.io or regenerating the diagrams.

The tutorial was initially developed without the use of generative AI. During subsequent development, ChatGPT has been used extensively to assist with language, technical and pedagogical review, drafting and revising content, developing diagrams, and creating maintenance scripts and supporting documentation. All material is reviewed by the author, who retains responsibility for the content and the pedagogical and technical decisions made throughout the development of the tutorial.

## Rendering the tutorial

Install Quarto and obtain a local copy of the repository, for example by cloning it:

```bash
git clone https://github.com/thomas-rasmussen/git-tutorial.git
cd git-tutorial
```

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

RStudio can also be used to render or preview the project, but is not required.

## Rendering the seminar slides

The repository also contains slides for a seminar based on the tutorial. The slides are written in [`slides.qmd`](slides.qmd) and use Quarto's Reveal.js format.

Render the slides separately from the book by running:

```bash
quarto render slides.qmd
```

The rendered presentation is written to `slides.html` in the root of the repository. The slides are not part of the book and are not published on GitHub Pages.

## Maintaining diagrams

The editable `.drawio` files and the generated SVG files are stored in [`diagrams/`](diagrams/). When creating or modifying a diagram, edit its `.drawio` source and regenerate the corresponding SVGs using [`scripts/export-diagrams.sh`](scripts/export-diagrams.sh).

The script requires Git Bash and draw.io Desktop with a command-line interface supporting the specified SVG export options. By default, it expects draw.io to be installed at `/c/Program Files/draw.io/draw.io.exe`. If it is installed elsewhere, the executable path can be specified using the `DRAWIO` environment variable.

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

The intended export settings are SVG format, a transparent background, Light appearance, zero export border and no embedded copy of the editable diagram.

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
| `docs/` | Rendered HTML tutorial published on GitHub Pages |
| `slides.qmd` / `slides.html` | Seminar slide source and rendered presentation |
| `git-tutorial.Rproj` | RStudio project file |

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
