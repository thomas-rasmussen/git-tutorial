# Table style guide

## 1. Purpose and scope

This guide establishes conventions for constructing and presenting tables in the HTML Git tutorial. It complements the [visual design guide](visual-design-guide.md) and [terminal command style guide](terminal-command-style-guide.md).

Use tables to present structured comparisons, command summaries, reference information or other material where column and row relationships help the reader. Do not use tables for page layout or convert an ordinary table to an image.

This guide applies to the rendered tutorial, not to the Markdown tables used in the README and development guides.

## 2. Source format

Use semantic HTML tables in raw HTML blocks. HTML is the standard for this tutorial because the book is developed for HTML output, the existing tables use HTML, and the explicit structure is convenient to author and maintain. Markdown tables are not the standard in the tutorial.

````markdown
```{=html}
<div class="tutorial-table-container">
<table class="tutorial-table">
  <thead>
    <tr>
      <th scope="col">Command</th>
      <th scope="col">Description</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><code>git branch</code></td>
      <td>List local branches.</td>
    </tr>
    <tr>
      <td><code>git switch &lt;branch&gt;</code></td>
      <td>Switch to an existing branch.</td>
    </tr>
  </tbody>
</table>
</div>
```
````

The container controls external spacing and horizontal scrolling; the table class controls the table's presentation. Keep the table as an actual table rather than changing the display type of its rows or cells.

Use `thead`, `tbody`, `tr`, `th` and `td` according to their meanings. Use `scope="col"` for column headers and `scope="row"` for row headers where a table genuinely uses row headings. Do not use header cells simply to make ordinary data bold. Prefer simple, single-level headers and avoid merged cells unless needed for the information structure.

## 3. Content and organisation

Use clear, concise column headings and a logical row order. Group comparable information in columns. Keep terminology and command invocations consistent with the surrounding tutorial. Do not make a table so dense that a reader must repeatedly consult its headings to interpret individual cells.

Use tables when the structure helps the reader compare or locate information; prefer prose or a short list when the tabular arrangement offers no advantage. Avoid unnecessary columns and duplication of information already provided in the surrounding text.

## 4. Visual presentation

The standard appearance is defined by `.tutorial-table-container` and `.tutorial-table` in [`styles.css`](../styles.css).

| Property | Convention |
| --- | --- |
| Header background | Light slate, `--visual-header` (#F1F5F9) |
| Header text | Semibold, dark slate |
| Body background | White, `--visual-surface` |
| Body text | Dark slate, `--visual-text` |
| Header separator | Neutral border, `--visual-border` |
| Body row separators | Subtle horizontal lines, `--visual-divider` |
| Row striping | None |
| Vertical separators | None |
| Enclosing border | None |
| Cell padding | 0.6em vertically, 0.8em horizontally |
| External margin | 1em vertically |
| Table width | Available content width |
| Default horizontal alignment | Left |
| Vertical alignment | Top |

The open-sided design is intentional. Tables are recognisable from their headers, row structure, spacing and separators, and do not require a separate background boundary or enclosing frame. Do not use Bootstrap's `table-striped` class or introduce striped and bordered variants without an actual demonstrated need.

## 5. Formatting within cells

Use ordinary prose typography for explanations and semantic inline HTML for literal technical material.

| Content | HTML |
| --- | --- |
| Git or shell command | `<code>git status</code>` |
| Option | `<code>--staged</code>` |
| Reference | `<code>origin/master</code>` |
| Path or filename | `<code>.gitignore</code>` |
| Keyboard shortcut | `<kbd>Ctrl+p</kbd>` |

The stylesheet renders code and keyboard shortcuts in the shared monospace font. Keyboard shortcuts appear as literal labels, not simulated keycaps. Use appropriate HTML escaping in raw HTML, including escaped angle brackets for command placeholders. Do not use Markdown backticks or inline CSS to simulate code formatting.

Use emphasis only when it serves the content. Do not assign arbitrary colours to individual cells or use colours as the sole means of communicating a distinction. A terminal-style table printed by Git or GitHub CLI belongs in a terminal transcript, not in this table style.

## 6. Column widths, alignment and responsiveness

Allow the browser to calculate column widths from the contents by default. Allow ordinary wrapping, including wrapping at natural breaks in code where supported. Avoid forcing entire columns to stay on one line. Do not insert artificial line breaks or shorten accurate content merely to fit a table.

Keep the scrolling container, so wide tables can scroll horizontally on narrow screens without breaking the page layout. Check that long commands, paths and reference names remain readable and that header and data cells stay aligned.

Consider explicit column widths or a different alignment only when the default arrangement materially impairs readability. For example, a genuinely quantitative column may benefit from right alignment. Treat such changes as justified exceptions; do not introduce general variants in advance.

## 7. Captions and accessibility

Introduce tables in the surrounding prose where appropriate. Existing tutorial tables generally need no separate caption when their purpose is already clear. If a distinct caption is useful, use the semantic HTML `caption` element inside the table and review its rendered appearance. No separate caption styling convention has been established because the existing tables do not require one.

Use meaningful header labels and appropriate header scope. Ensure that the information remains available as text, retains its intended reading order and does not rely on colour alone. Check narrow-screen usability, including access to the full table and legibility of its contents.

## 8. Review and maintenance

- [ ] A table is an appropriate representation for the information.
- [ ] The standard HTML structure and both CSS classes are used.
- [ ] Headings, rows and columns are meaningful and technically accurate.
- [ ] Code, placeholders and keyboard shortcuts use semantic HTML and appropriate escaping.
- [ ] No redundant inline styling, striping or decorative borders have been introduced.
- [ ] Column widths, wrapping and alignment work for the contents.
- [ ] The table remains readable at narrow and ordinary desktop widths.
- [ ] The rendered result has been checked and the surrounding text remains consistent.

Make shared presentation changes in the stylesheet. When a new convention is needed, test it with representative tables before extending this guide or migrating other tables. Do not introduce changes merely to make tables resemble other visual elements.
