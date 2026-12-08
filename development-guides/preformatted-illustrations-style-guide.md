# Preformatted illustrations style guide

## 1. Purpose and scope

This guide defines the presentation and source conventions for preformatted illustrations in the HTML Git tutorial: terminal transcripts, text editor illustrations and directory trees. It complements the [visual design guide](visual-design-guide.md), [terminal output formatting style guide](terminal-output-formatting-style-guide.md) and [terminal command style guide](terminal-command-style-guide.md).

These elements represent literal text and should remain selectable. Do not use screenshots or draw.io diagrams merely to show terminal output, file contents or a directory hierarchy. Use a conceptual diagram when relationships or changes in state are the primary subject.

## 2. Shared presentation

The appearance is defined in [`styles.css`](../styles.css), not by local formatting in chapter sources.

| Property | Convention |
| --- | --- |
| Font | Shared monospace stack |
| Font size | 0.9em |
| Line height | 1.5 |
| Padding | 0.8em, with a separate compact editor header |
| Corner radius | 5px |
| Vertical margin | 1em |
| Tab size | 8 |
| Overflow | Preserve literal lines; allow horizontal scrolling |

These properties are defined by the shared CSS custom properties. Different illustration types retain distinct appearances: terminals use a black background and software-related colours; editors use a light header and white body; directory trees use a light slate background and visible border.

The boundary of a preformatted illustration should be apparent without the reader having to look for it. Avoid adding decorative interface elements such as window controls, toolbars, artificial scrollbars or line numbers unless they communicate necessary information.

## 3. Terminal transcripts

Use fenced terminal code blocks for ordinary transcripts.

````markdown
```{.terminal}
$ git status
On branch master
nothing to commit, working tree clean
```
````

Follow the terminal output formatting guide for semantic colours, output-only excerpts, manual HTML exceptions, `.no-format` and the automatic Lua formatter. Follow the terminal command style guide for command syntax. Do not introduce the terminal class for material that is not terminal output merely to obtain a particular visual style.

Use ordinary code blocks for literal commands or text that are not presented as a terminal session, where appropriate. Preserve prompts, commands, output, meaningful spacing and alignment. The automatic formatter must not modify the displayed text.

## 4. Text editor illustrations

Use a text editor illustration to represent the literal contents of a file when the editor or the file itself is relevant to an explanation, example or exercise.

### Source structure

````markdown
```{=html}
<div class="text-editor">
  <div class="text-editor-header">.gitignore</div>
  <div class="text-editor-body">
<pre>data/large-dataset.rds
output/*.pdf</pre>
  </div>
</div>
```
````

The filename in the header identifies the displayed file. Use the actual filename or an appropriate path if needed to distinguish it. Do not include an invented filename or change the file contents to improve the visual appearance.

### Appearance

- Neutral visible border (`--visual-border`, #CBD5E1) and rounded corners.
- Light slate header (`--visual-header`, #F1F5F9) and a subtle separator (`--visual-divider`).
- Filename in semibold monospace text.
- White body (`--visual-surface`) and dark slate text (`--visual-text`).
- Shared monospace typography, padding and whitespace preservation; horizontal scrolling in the file contents.

Do not apply terminal-specific formatting or general syntax highlighting to file contents. Where it is essential to draw attention to particular lines, explain the distinction in accompanying prose or use a conceptual comparison diagram. Keep the existing HTML structure unless a substantive reason for a change arises.

## 5. Directory structure illustrations

Use a preformatted directory tree when the purpose is to show the hierarchy of directories and files. A terminal listing is appropriate instead when the purpose is to show the output of a command such as `ls`. Use a diagram for conceptual relationships that cannot be conveyed clearly by a tree.

### Source structure

````markdown
```{=html}
<pre class="directory-structure">project/
├── README.txt
├── data/
│   └── large-dataset.rds
└── scripts/</pre>
```
````

The existing direct HTML form with the same `pre` element is also supported. Prefer the raw HTML block for new illustrations to make the treatment of literal content explicit.

### Tree construction

- Identify the root using the directory name or path used in the example. Prefer a short relative or home-relative path when sufficient; use an absolute path only when relevant.
- End directory names with `/`, including the root. Do not append a slash to ordinary filenames.
- Use `├──` for entries with following siblings and `└──` for the final entry at a given level.
- Use `│   ` to continue a branch at a deeper level, and four spaces where no branch continues. Use spaces rather than tabs for the tree structure.
- Include hidden files and directories when relevant; do not omit a meaningful leading dot.
- Use a logical and consistent ordering. Alphabetical order is a reasonable default, but preserve an ordering required by the explanation or corresponding example.
- Show a relevant empty directory by its name and trailing slash, without fictitious contents.
- Include only the level of detail needed for the learning objective. If omitted contents could otherwise be mistaken for an empty directory or a complete listing, indicate the omission in the tree or accompanying prose. Do not imply that omitted entries do not exist.
- Keep the tree consistent with the actual repository or directory state being described.

The appearance uses a light slate background (`--visual-header`, #F1F5F9), dark slate text and a visible neutral border (`--visual-border`, #CBD5E1). Use the same plain text style for directory and file names; the tree structure and trailing slashes communicate the distinction. Do not rely on colour.

## 6. Literal text and HTML escaping

Preserve meaningful indentation, spaces, tabs, internal blank lines, punctuation and special characters. Place the opening and closing `pre` tags immediately adjacent to the intended contents to avoid accidental blank lines or indentation introduced by HTML markup. Do not nest a `code` element inside these `pre` elements or insert explicit HTML line breaks to reproduce literal newlines.

Escape HTML-sensitive literal characters in raw HTML, including `&` as `&amp;`, `<` as `&lt;` and `>` as `&gt;` where appropriate. In attributes, escape quotation marks when necessary. Do not escape ordinary literal text in a fenced terminal block in advance; the terminal formatter handles HTML escaping.

Keep `preserve-tabs: true` in the Quarto HTML configuration. Remember that HTML parsing has special handling of a newline immediately after an opening `pre` tag; if an example genuinely needs a leading blank line, verify it in the rendered output rather than assuming it survives.

## 7. Captions and layout

Ordinary transcripts, editor illustrations and trees usually need no separate caption: surrounding prose and, for editors, the filename header provide context. Introduce the illustration in the prose where necessary. Use the shared component classes, not one-off sizing or spacing. Avoid placing literal text in narrow columns if this makes it difficult to read or requires excessive scrolling.

## 8. Review and maintenance

- [ ] The illustration type matches its purpose.
- [ ] The displayed text, paths and filenames are accurate and consistent with the example.
- [ ] Whitespace, indentation, line breaks and special characters are preserved.
- [ ] Directory branches, trailing slashes and omitted contents are unambiguous.
- [ ] The standard source structure and CSS classes are used.
- [ ] The illustration is clearly distinguished from surrounding prose and remains readable.
- [ ] Long lines scroll without wrapping or clipping meaningful text.
- [ ] The affected examples have been rendered and checked; terminal regression tests are run if terminal formatting rules or shared behaviour are affected.

Update the stylesheet for shared visual changes and this guide for changes to authoring conventions. Consult the visual design guide before introducing a new representation or altering shared design properties.
