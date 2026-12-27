# Visual design guide

## 1. Purpose and scope

This guide establishes the shared visual conventions of the HTML Git tutorial. Its aim is visual coherence, not uniformity: different representations should look as though they belong to the same tutorial while retaining the appearance appropriate to their purpose.

Use this guide together with the [AI collaboration guide](ai-collaboration-guide.md) and the specialised guides:

- [Diagram style guide](diagram-style-guide.md): graphical vocabulary, diagram construction, editable sources and SVG exports.
- [Preformatted illustrations style guide](preformatted-illustrations-style-guide.md): terminal transcripts, text editor illustrations and directory trees.
- [Table style guide](table-style-guide.md): semantic HTML tables and their presentation.
- [Terminal output formatting style guide](terminal-output-formatting-style-guide.md): terminal-specific semantic formatting and automation.
- [Terminal command style guide](terminal-command-style-guide.md) and [exercise style guide](exercise-style-guide.md): command conventions and exercise structure.

For the pedagogical role and placement of visual elements within instructional material, consult the [chapter structure style guide](chapter-structure-style-guide.md). Follow the [language and terminology style guide](language-and-terminology-style-guide.md) for the wording of captions, labels and explanatory text.

The specialised guides govern their own subject matter. The stylesheet in [`styles.css`](../styles.css) defines the implemented appearance of HTML elements. The diagram guide defines the corresponding design values used in editable draw.io sources. The guides apply to the book. Presentations and development documentation may use their own visual conventions.

## 2. General principles

- Select a representation for its pedagogical purpose. Prefer the simplest one that conveys the necessary information accurately.
- Use consistent typography, spacing, neutral colours and graphical conventions where they serve the same purpose.
- Make visual elements recognisable without requiring the reader to search for their boundaries. Subtlety should not come at the expense of clarity.
- Do not require every element to have a border or a different background from the page. A table is already recognisable through its header, alignment and row structure; a preformatted directory illustration benefits from a defined boundary.
- Use colour to communicate meaning or establish a clear visual hierarchy, not merely for decoration. Do not rely on colour alone.
- Preserve the distinctive appearance of terminal output. Its colours represent meaningful distinctions made by software and need not match the explanatory colours in diagrams.
- Prefer readable, selectable text and semantic HTML over images of textual material.
- Avoid unnecessary ornament, local overrides and implementation complexity. Extend the conventions when a recurring or substantive need has been demonstrated.
- Do not change technically accurate content merely to fit a particular visual style.

## 3. Choosing a representation

| Content | Preferred representation |
| --- | --- |
| Commands entered in a terminal and the resulting output | Terminal transcript |
| Literal contents of a file shown in an editor | Text editor illustration |
| Hierarchy of directories and files | Preformatted directory tree |
| Small literal excerpt not presented as terminal or editor output | Ordinary inline or fenced code, as appropriate |
| Commit histories, references, relationships, processes or changes in state | Diagram |
| Repository organisation, interactions between repositories or relationships between the working tree, staging area and Git directory | Diagram when conceptual relationships are the focus; a directory tree when the focus is file hierarchy |
| Structured comparison or reference information | HTML table |
| Hint, solution, note or other supplementary material | Native Quarto callout, as appropriate |

A diagram may include file contents or a table-like arrangement when it is necessary to illustrate relationships within that diagram. Do not convert an ordinary table, directory tree or text editor illustration into an SVG simply to control its appearance.

## 4. Colour

The neutral palette originates in the diagram style guide. Use the following shared values for explanatory visual elements.

| Role | Hex value | CSS custom property where applicable |
| --- | --- | --- |
| White content surface | `#FFFFFF` | `--visual-surface` |
| Very light slate panel | `#F8FAFC` | — |
| Light slate header or directory background | `#F1F5F9` | `--visual-header` |
| Subtle separator | `#E2E8F0` | `--visual-divider` |
| Visible neutral border | `#CBD5E1` | `--visual-border` |
| Primary explanatory text | `#1E293B` | `--visual-text` |
| Secondary text, captions and parent arrows | `#475569` | — |
| Muted diagram annotation or transition arrow | `#64748B` | — |

The exact CSS values are maintained in the stylesheet; the palette above documents their intended relationship to the diagram palette. Draw.io diagrams use literal colour values because an external SVG does not inherit the book's CSS custom properties.

The semantic reference colours (central branch, development branch and HEAD) remain governed by the diagram guide. Do not use them as general decorative accent colours. The ANSI and semantic terminal palettes are separate and remain governed by the terminal output formatting guide.

## 5. Typography and spacing

Use the Lumen theme's ordinary prose typography for explanatory text. Use monospace for commands, references, filenames, literal file contents and directory trees. The shared HTML monospace stack is defined by `--font-monospace` (Consolas, Liberation Mono, Menlo, monospace). Diagram-specific font sizes and geometry are defined in the diagram guide.

Use shared preformatted illustration properties for font size, line height, padding, corner radius, margins and tab size. The current baseline is 0.9em text, 1.5 line height, 0.8em padding, 5px corner radius, 1em vertical margin and tab size 8. Individual components may have a justified different header or body arrangement. Do not force prose, tables and diagrams to use identical font sizes or geometry.

Tables use normal body text size and open sides. Figures have a 1.5em vertical margin and captions have a distinct, subordinate appearance. Rely on these component styles rather than adding arbitrary margins, blank lines, or inline styles to create spacing.

## 6. Figures in the tutorial

Use semantic HTML figures for tutorial diagrams rather than Markdown image syntax. Place the image and its caption together in a `figure` with class `tutorial-figure`. Use a raw HTML block in ordinary standalone cases.

````markdown
```{=html}
<figure class="tutorial-figure">
  <img src="diagrams/part1-ch06-02.drawio.svg"
       alt="A linear history of three commits with the master reference pointing to C3.">
  <figcaption>The branch reference <code>master</code> points to commit C3.</figcaption>
</figure>
```
````

The stylesheet centres the figure and image, uses the intrinsic image width by default, limits the width to the available content area, and preserves the aspect ratio. Captions are left-aligned within the centred figure, rather than at the left edge of the page. They use 0.9em text, dark slate, a line height of 1.4 and a 0.5em top margin. A minimum figure width of 18rem, limited by the available space, prevents an especially narrow image from forcing its caption into an excessively narrow column.

### Individual sizing

Do not assign a fixed width to every diagram. The diagram must be readable at its displayed size. When the intended size differs from the intrinsic width, specify a local width only for that figure or image. For example, an image may use `style="width: 464px;"`; a figure intended to occupy half the available width may use `style="width: 50%;"` on the figure and `style="width: 100%;"` on the image. Shared CSS still constrains the figure and image to the available width. The minimum figure width can take precedence over a smaller specified width.

Do not repeat shared alignment, margins, maximum width or aspect-ratio styling in chapter sources. Do not add a flex wrapper simply to centre a standalone figure. Preserve special multi-column layouts only where they are pedagogically justified; verify narrow-screen behaviour. The older side-by-side layouts in remotes and rebasing are retained pending those chapter reviews, not templates for new layouts.

### Captions and alternative text

- Use captions to identify the figure or explain its main pedagogical point. Avoid merely repeating adjacent prose or labels already present in the figure.
- Use `alt` text to convey the important contents and relationships to a reader who cannot see the image. Do not merely repeat a caption or describe colours and shapes without their meaning.
- For an exercise, provide the same information as the diagram in the alternative text, without adding reasoning or worked solutions not present in the image.
- Omit the caption where it would be redundant or is intentionally unnecessary; still supply meaningful alternative text for an informative diagram.
- Use HTML inline markup such as `<code>master</code>` within captions, not Markdown backticks. Escape literal HTML-sensitive characters.

For the design and export of the diagram itself, follow the diagram style guide. Existing older diagrams may retain their original graphical design until the relevant chapter or appendix review; the shared embedding convention is independent of that migration.

## 7. Callouts

Retain native Quarto callouts. Use them for their intended pedagogical roles rather than as generic decorative containers. Hints and solutions follow the exercise style guide, including its conventions for collapse behaviour, titles and icons. Do not restyle callouts to resemble tables or preformatted illustrations merely for visual uniformity.

## 8. Accessibility and responsive behaviour

Preserve semantic structure, meaningful text, reading order and adequate contrast. Adopt at least 4.5:1 foreground/background contrast for ordinary text. Check that graphical distinctions remain understandable without colour alone.

Allow prose and table cells to wrap naturally. Preserve meaningful line breaks, indentation and tabs in literal content, using horizontal scrolling instead of forced wrapping where necessary. Check figures at narrow and ordinary desktop widths and ensure labels remain legible. Review both expanded and collapsed callouts where relevant. Check that SVG exports preserve their intended appearance.

Contrast calculations and source inspection are useful but do not replace checking the rendered tutorial.

## 9. Implementation and maintenance

Keep shared presentation rules in `styles.css`, scoped to the relevant component classes. Reuse shared properties when they express genuinely common design decisions. Avoid a separate CSS framework, duplicated per-chapter styling or new rendering filters solely for visual standardisation. The terminal formatter remains responsible for semantic terminal markup, not general visual styling.

When changing a convention, identify representative examples, implement the smallest useful change, and render and review the result before migrating the remaining material. Check adjacent components for unintended effects. Update the relevant specialised guide and this guide where necessary. Preserve authoritative sources; do not repair generated HTML or SVGs by hand.

## 10. Review checklist

- [ ] The chosen representation serves the learning objective and conveys technically accurate information.
- [ ] The visual element is recognisable and readable without unnecessary visual weight.
- [ ] The shared and specialised conventions are followed, or a justified exception is documented.
- [ ] Meaning is not conveyed by colour alone; text has adequate contrast.
- [ ] Semantic HTML, meaningful alternative text and literal content are preserved as applicable.
- [ ] The element remains usable at narrow and ordinary desktop widths.
- [ ] The rendered tutorial has been reviewed; relevant regression tests have been run when required.
- [ ] The source, stylesheet, guides and generated assets remain consistent.

Recognise diminishing returns. Once a design works well and the remaining differences are merely aesthetic preferences, prefer concluding the review to introducing further variants.
