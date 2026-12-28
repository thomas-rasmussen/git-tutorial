# Diagram style guide

This guide defines the visual conventions for diagrams in the Git tutorial. It is intended for authors and maintainers, not as part of the tutorial itself. It complements the [visual design guide](visual-design-guide.md), which governs the choice of visual representation, shared design conventions and the presentation of figures in the rendered book.

The conventions were initially established during the revision of the diagrams in Part I, Chapter 6, *Branching and merging*, and extended during the Remote repositories chapter review. Apply them when creating new diagrams or revising existing ones, including diagrams in the appendices and the chapters on workflows, rebasing and the reflog. Adopt the revised commit representation in existing diagrams during their respective chapter or appendix reviews rather than undertaking an immediate tutorial-wide migration.

The principal aim is to make Git concepts and operations easy to understand for beginners. Prefer a simple, accurate diagram over a visually elaborate one. Use the same visual element to represent the same concept throughout the tutorial.

## 1. General design principles

- Give each diagram a clear pedagogical purpose. Include only elements relevant to that purpose.
- Represent commits, references, parent relationships and operations as distinct kinds of graphical elements.
- Use color to communicate meaning, not for decoration. In commit-history diagrams, color distinguishes references, not commits or their parent relationships.
- Prefer direct relationships and simple geometry. Avoid crossing arrows and unnecessary bends.
- Avoid repeating information already conveyed by the diagram or its accompanying prose or caption.
- Use the same visual conventions across related diagrams so that readers do not need to learn a new graphical language for each example.
- Ensure that the meaning remains understandable without relying on color alone. Labels, shapes, positions and arrow directions should communicate the relationships.

## 2. Color palette

Use the following colors as the standard palette. Hexadecimal values are intended to be reused in draw.io. The neutral colors are coordinated with the shared palette in the visual design guide; the semantic reference colors are specific to diagrams, not terminal output.

### Neutral elements

| Element | Color | Hex value |
|---|---|---|
| Canvas and commit/file backgrounds | White | `#FFFFFF` |
| Panel background | Very light slate | `#F8FAFC` |
| Panel border and file-header separator | Light slate | `#E2E8F0` |
| File borders | Slate | `#CBD5E1` |
| Primary text and commit labels | Dark slate | `#1E293B` |
| Parent arrows and secondary text | Dark gray | `#475569` |
| Commit borders, subtitles, annotations and transition arrows | Muted gray | `#64748B` |
| Conflict-marker background | Light grey | `#F1F5F9` |

### References

| Reference | Fill | Border | Text and arrow |
|---|---|---|---|
| Central branch, e.g. `master` | `#DBEAFE` | `#3B82F6` | `#1D4ED8` |
| Development branch, e.g. `feature` | `#CCFBF1` | `#0D9488` | `#0F766E` |
| `HEAD` | `#FEF3C7` | `#D97706` | `#92400E` |
| Remote-tracking branch, e.g. `origin/master` | `#EDE9FE` | `#8B5CF6` | `#6D28D9` |
| Tag, e.g. `tag: v1.0` | `#FCE7F3` | `#EC4899` | `#9D174D` |

Use the same reference color consistently within a diagram and across diagrams belonging to the same example. Use the branch name as the primary means of identifying a branch. Do not assign a different color to every development branch merely to distinguish its name.

Prefix tag names with `tag:` followed by a space so readers can distinguish tags from branches without relying on color. Apply the tag colors to the reference box and its outgoing arrow. When showing an annotated tag, keep the tag object and the arrow from that object to its target neutral.

## 3. Typography and geometry

The following are baseline design values in draw.io diagram units, not fixed page dimensions. Adjust spacing, commit shape dimensions and the canvas size to accommodate the content without changing the visual hierarchy. Preserve readable text and sufficient whitespace rather than forcing longer labels into dimensions designed for shorter ones.

| Element | Font | Typical size | Weight |
|---|---|---:|---|
| Main diagram heading | Arial | 20 | Bold |
| Panel heading | Arial | 18–20 | Bold |
| Panel subtitle / annotation | Arial | 12–14 | Regular |
| Commit identifier | Consolas | 17–18 | Bold |
| Commit message (subject line) | Arial | 12–14 | Regular |
| Reference label | Consolas | 15–16 | Bold |
| Git command above transition arrow | Consolas | 12–14 | Regular |
| Filename | Consolas | 16 | Bold |
| File contents | Consolas | 15 | Regular |

Use monospace fonts for Git commands, reference names, commit identifiers, filenames and file contents. Use a sans-serif font for explanatory prose. If Consolas is unavailable, use a comparable monospace font.

| Element | Baseline geometry / stroke |
|---|---|
| Commit box | Rounded rectangle; white fill, muted gray border 1.6; size to fit identifier and subject, with consistent padding and modest corner radius |
| Branch reference box | Approximately 100 × 32; border 1.3; corner radius 5 |
| `HEAD` box | Approximately 92 × 32; same border and corners as branch boxes |
| Longer branch name | Widen box to fit comfortably; do not reduce font excessively |
| State panel | Light background, border 1.3, rounded corners (radius approximately 12–14) |
| Parent/reference arrows | Stroke 1.6; filled triangular arrowhead |
| Transition arrow | Stroke approximately 2; open arrowhead |

### Spacing

Keep comparable elements the same size within a diagram. Use the following spacing recommendations as starting points in draw.io units.

- **Panel margins.** Leave about 16 units between the lowest element and the bottom edge of the panel. In panels without a heading, use the same margin above the uppermost element. In panels with a heading, leave about 16 units between the heading box and the uppermost diagram element.
- **Reference arrows.** Allow 25–30 units of unobstructed space between a reference box and its target commit box so that the arrow and its arrowhead are easy to recognize. A gap of 28 units worked well in the Remote repositories chapter.
- **Stacked references.** Leave about 23 units between vertically aligned reference boxes.

Adjust these distances for readability, visual balance and consistency across related diagrams. For example, panel margins of 14–17 units worked well in the Rebasing chapter. Remove unused space left by an empty row unless it helps readers compare corresponding elements across panels.

## 4. Commits and commit histories

### Commits

- Represent every commit by a white rounded rectangle with a bold, dark monospace identifier. Use muted gray (`#64748B`) for commit borders so that the darker parent arrows (`#475569`) stand out. Apply this convention to both concrete and conceptual commit-history diagrams.
- Use the same styling for initial commits, newly created commits, ordinary commits and merge commits.
- Do not color a commit according to the branch on which it was created. A commit can be part of the histories of multiple branches.
- Do not highlight a newly created commit merely because it is new; its appearance in the After panel conveys this information.
- In diagrams associated with concrete instructional examples, use the actual abbreviated commit IDs shown in the tutorial's terminal output. Use abstract identifiers such as `C1`, `C2` and `C3` in conceptual diagrams and hypothetical exercises that are not tied to particular example commits. A hypothetical state based on concrete example commits should retain their actual identifiers.
- Include commit messages by default in concrete example diagrams. Display the exact subject line (the first line of the commit message) in smaller, regular-weight sans-serif text below the identifier, inside the same commit box. Keep the identifier visually primary. Wrap the subject at suitable word boundaries if necessary, without changing its wording. Include messages in conceptual diagrams when they materially help explain the concept; otherwise use identifiers alone.
- Omit subject lines in concrete diagrams only when there is a pedagogical reason, such as when their repetition would make the relevant reference relationships difficult to read. Apply the choice consistently throughout a related sequence; prefer reorganizing the layout or omitting irrelevant earlier history to reducing text to an unreadable size.
- Keep comparable commit boxes consistent in size within a figure and across closely related states where practical. Allow sufficient room for subjects and reference arrows, and keep arrows attached to the box boundaries.
- Use consistent commit identifiers and subject lines throughout a sequence of diagrams and across repository panels. Match the terminal transcripts, surrounding text, captions and alternative text; the same identifier must represent the same commit. These are the example's recorded IDs, not values that a reader's independent execution must reproduce.

### Parent relationships

- Draw arrows **from a commit to its parent commit(s)**, not in the direction in which the commits were created.
- Arrange earlier ancestors on the left and descendants farther to the right wherever possible.
- Use straight horizontal arrows between commits on the same level and straight diagonal arrows between commits on different levels.
- Use the neutral parent-arrow color `#475569` and a filled arrowhead. Do not color parent arrows by branch.
- Connect arrows to the boundaries of commit boxes. Do not let arrows run through the boxes or text.
- Introduce bends only when needed to avoid crossing or obscuring elements.

### Unreachable commits

- When a diagram explains how a commit becomes unreachable, keep the original commit visible in the After panel. Use a dashed outline for its box and dashed arrows from that commit to its original parents. Change only the line style. Retain the usual border and arrow colors, shape, fill, identifier and subject. Keep the original commit in place where practical. Preserving the central branch’s first-parent history on the primary horizontal axis takes precedence. If a replacement commit occupies the original position, move the unreachable history to a lower row.
- Determine reachability by following parent arrows from every relevant reference, including branches and tags. A commit remains reachable if any such path leads to it, even when no reference points to it directly. Use solid outlines and arrows for reachable commits.
- Explain the dashed styling at its first appearance. State which references the diagram considers. A dashed commit still exists in the repository and may be recoverable through the reflog.
- When a rebase creates replacement commits, show their actual parents. Do not draw arrows between original commits and their replacements merely to indicate which changes were replayed.

### Divergent histories

- Represent the first-parent history of the central branch (e.g. `master`) along the primary horizontal axis.
- When a local central branch (e.g. `master`) and its remote-tracking branch (e.g. `origin/master`) have diverged, keep the local branch’s first-parent history on the primary horizontal axis. Place the divergent history of the remote-tracking branch below it. This keeps the first parent of a merge into the local branch on the same axis as the merge commit.
- Place divergent development histories on separate horizontal levels below that axis.
- Represent common ancestors only once. Connect divergent histories back to their common parent with direct diagonal arrows.
- Where practical, align sibling commits vertically, particularly when they share the same parent. The layout represents the topology of the commit graph, not a time scale. There is no need to encode the precise chronological order of independent commits.
- Keep an integrated side history on its existing level after merging or deleting its branch reference. Do not redraw it as a linear sequence on the central axis.

## 5. References

### Branch references

- Represent a branch reference by a rounded, colored rectangle containing its name in bold monospace text.
- Draw a direct arrow from the reference box to the commit it points to. The arrow uses the same dark color as the reference label.
- In ordinary commit-history diagrams without remote-tracking references, place the central branch reference above its commit and development branch references below their commits, wherever the layout permits. When remote-tracking references are present, prefer the arrangements described below.
- If two references point to the same commit, show both arrows terminating at the same commit box. For `master` and `feature`, use opposite sides of the commit box rather than placing both reference boxes above it with crossing or diagonal arrows.
- Center a single reference relative to its target where practical. When several references need to be displayed on the same side, use a balanced arrangement with clearly separated, comparable arrows. Adapt the placement to accommodate longer names without overlapping boxes or crossing arrows. Avoid asymmetry that does not serve a pedagogical purpose.

### Remote-tracking branches

- Use the dedicated purple style for all remote-tracking branch references, regardless of the name of the remote or of the corresponding branch. Use the purple text color for the reference arrow as well.
- Draw a remote-tracking branch inside the panel of the local repository that stores it, with its arrow pointing to a commit in that same repository. Never draw the arrow to a commit in the actual remote repository.
- Use the ordinary central or development branch style for the corresponding branch in the remote repository itself. The color distinguishes the kind of reference, not the repository in which it is stored.
- Where practical, place a local branch reference above its target commit and remote-tracking references below their targets. For a single local branch and a remote-tracking branch pointing to the same commit, center the references on opposite sides of the commit box.
- When several local branches and their corresponding remote-tracking branches point to the same commit, prefer grouping the local branches above and the remote-tracking branches below it. Vertically align corresponding pairs of references where practical, balancing the group around the commit and allowing for differences in label widths. Retain a separate, clearly identifiable arrow from each reference to the commit. Increase the available horizontal space if necessary instead of crowding the labels or arrows. Adapt the arrangement if the actual reference relationships require another layout.
- Show a stale remote-tracking branch at its actual local target until the relevant update or pruning operation occurs. Omit a deleted or pruned reference from the resulting state rather than treating it as a different kind of reference.
- Omit symbolic remote default-branch references such as `origin/HEAD` when they are not relevant to the explanation. If shown, use the remote-tracking reference style and point the symbolic reference to its target reference, not directly to a commit.
- These colors are specific to diagrams. Continue to follow the terminal output formatting guide for terminal transcripts.

### HEAD

- Represent `HEAD` as an amber reference box of consistent size and style.
- When `HEAD` is attached to a branch, draw its arrow to the branch reference box, not directly to the commit.
- Place `HEAD` immediately outside the current branch reference, aligned with its arrow to the commit. If the branch reference is above the commit, place `HEAD` above that reference; if it is below the commit, place `HEAD` below it.
- Use a short, straight vertical arrow where possible.
- When switching branches, move the `HEAD` box to the new current branch while leaving branch references and commits unchanged.
- When the current branch advances, move its reference box and the attached `HEAD` box together, preserving their relationship. This graphical movement does not mean that `HEAD` has started pointing to a different reference.
- In a detached HEAD illustration, draw `HEAD` directly to the commit it points to. This is a semantic exception to the attached-HEAD layout, not a new color convention.

Do not include `HEAD` in every diagram by default. Include it when the current branch or current commit is relevant to the concept being illustrated.

### Multiple repository diagrams

- Use a separate, clearly titled panel for each repository whose state is relevant to the explanation. A commit with the same identifier represents the same commit in each repository, but its references belong to that repository alone.
- In vertically stacked repository panels, maintain consistent widths, heading placement and internal padding. Size each panel's height according to the elements it actually contains. A repository with fewer reference boxes or a linear history need not occupy as much vertical space as a repository with more references or divergent histories. For comparisons of the same repository at different stages, follow the [Before/After conventions](#7-beforeafter-diagrams).
- Align the horizontal positions of corresponding commits across repository panels when practical. Use separate vertical levels to represent divergent histories within a repository; keep linear histories on a single horizontal axis. Do not reserve an unused vertical level merely to align different repository panels or distinguish independent commits that are in separate repositories. Commit identifiers and messages establish their identities. Preserve the topology of divergent histories and merges within each repository.
- Stack repository panels vertically when placing them side by side would make labels too small or histories too cramped.
- Keep parent and reference arrows within their own repository panels. When illustrating communication rather than a commit history, use neutral operation arrows between repository panels; distinguish them from parent and reference arrows. Place operation labels sufficiently close to the corresponding arrows to make the association clear without overlap.
- Show only the relevant repositories and references. When showing an excerpt of a longer commit graph, indicate in the caption or accompanying text that earlier commits or other references are omitted. Do not imply that omitted ancestors or references do not exist.
- Clearly label hypothetical repository states, especially those illustrating the consequences of a forced push that is not actually performed in the example.

## 6. Merge commits

- Use an ordinary white commit box for a merge commit. Its defining graphical characteristic is that multiple parent arrows originate from it.
- For a two-parent merge into the central branch, place the merge commit to the right of the previous tip on the primary horizontal axis.
- Draw a straight horizontal arrow to its first parent (the tip of the current branch before the merge) and a straight diagonal arrow to its second parent (the tip of the branch being merged), when using the standard two-level history layout.
- For a merge into another branch, place the merge commit on that branch's history level and adapt the parent arrows to the actual topology.
- Advance the current branch reference to the merge commit, leaving the other branch reference and all existing commits unchanged. `HEAD` continues to point to the current branch reference.
- Do not add a special fill, border, shape or redundant "Merge commit" label. Include the actual subject line in a concrete example under the same rules as for other commits, and introduce the term in the accompanying prose or caption instead.

A fast-forward merge is illustrated by advancing the current branch reference to an existing commit without adding a commit box or parent arrow.

## 7. Before/After diagrams

Use a Before/After diagram when comparing two repository states makes the effect of an operation easier to understand.

### State panels

- Use two light gray panels with identical styling and headings `Before` and `After`.
- Prefer side-by-side panels of equal height, with Before on the left and After on the right.
- When the states are too wide to remain readable side by side, stack panels of equal width with Before above After. Align corresponding elements relative to the top of each panel. The panels may have different heights to avoid unused space below the content.
- Add short subtitles only where they clarify the states (e.g. "Current branch: master", "Current branch: feature").
- Keep unchanged elements in the same relative positions in both panels. Commits that become unreachable may move to a lower row as described in [Unreachable commits](#unreachable-commits). Reserve space for elements that appear or disappear only where needed to keep unchanged elements aligned.
- Do not independently recenter or rearrange the commit history in either panel. Readers should be able to identify the effect of the command by comparing the two states.
- When a reference changes its target, reposition its box as needed to maintain the established alignment with its target. Preserve all unchanged reference relationships.

### Transition arrow

- Place a thin, neutral-grey transition arrow in the gap between the panels, pointing from left to right or from top to bottom according to the panel arrangement.
- Use `#64748B`, an open arrowhead and a stroke of approximately 2 units. Keep the arrow visually subordinate to the states.
- Introduce Git commands and options in the accompanying or preceding text before using them in a diagram. For a conceptual illustration, use a short descriptive label such as “Rebasing feature onto master”.
- Center the label above a horizontal transition arrow.
- Center a vertical transition arrow horizontally between the panels. Left-align its label about 12 draw.io units to the right of the arrow.
- Use regular monospace text for commands and regular sans-serif text for descriptions, both in `#475569`.
- Do not put the command in a box or add a terminal prompt (`$`) to the command label.
- Allow sufficient space for the entire label between the panels.
- The transition arrow represents an operation, not a Git reference or parent relationship. It points from Before to After, whereas parent arrows point from a commit towards its ancestors.

### Typical operations

| Command | Graphical change |
|---|---|
| `git branch feature` | Add a reference box and its arrow; leave the commit graph unchanged. |
| `git switch feature` | Reposition `HEAD` and change its target to `feature`; leave commits and branch references unchanged. |
| `git commit` | Add a new commit and parent arrow(s); advance the current branch reference. |
| `git merge feature` (fast-forward) | Advance the current branch reference to an existing commit; leave the commit graph unchanged. |
| `git merge update-file2` (three-way merge creating a merge commit) | Add a merge commit and its parent arrows; advance the current branch reference. |
| `git branch -d feature` (after merging) | Remove the branch reference box and its arrow; retain the commit graph and remaining references. |

These examples describe the specific scenarios in Chapter 6. Illustrate the actual effect of the command in each new example rather than assuming it always behaves the same way.

When deleting a merged branch, do not show a faded, crossed-out or dashed representation of its former reference in the After panel. Simply omit it. In this example, the commits remain reachable through the branch into which it was merged.

## 8. File contents and merge conflicts

Diagrams illustrating file contents use a related visual style but do not require a commit graph.

For the merge-conflict example in Chapter 6, use three panels arranged from left to right:

1. **Current branch** (`master`).
2. **Working tree**, with the subtitle "After the attempted merge".
3. **Branch being merged** (`feature`).

Use the established blue and teal styles for the branch-name badges. In this file illustration, the badges label the source snapshots; they need no reference arrows because the diagram does not depict a commit graph.

Represent each version of a file as a white, lightly bordered card with a monospace filename in the header, a subtle divider and left-aligned monospace file contents below. Keep file headers aligned across panels. Make the middle panel wide and tall enough to accommodate the entire conflict block without wrapping the lines.

Use continuous rectangular line backgrounds rather than separate rounded, bordered boxes around each line:

| Content | Background | Text |
|---|---|---|
| Unchanged file content | `#FFFFFF` | `#1E293B` |
| Conflicting content from `master` | `#DBEAFE` | `#1D4ED8` |
| Conflicting content from `feature` | `#CCFBF1` | `#0F766E` |
| Conflict markers | `#F1F5F9` | `#64748B` |

Retain the actual file contents and conflict markers verbatim, including `<<<<<<< HEAD`, `=======` and `>>>>>>> feature`. Match the output in the example. Do not use amber to highlight conflict markers; reserve that reference color for `HEAD`.

Using branch-associated colors for conflicting file contents is a deliberate exception to the reference-only coloring rule for commit-history diagrams. Here the colors help the reader trace the origin of particular lines. Matching colors are sufficient to connect the content across panels; additional connecting arrows are unnecessary in this example.

## 9. Headings, annotations and captions

- Use descriptive panel headings or a short title for a single-state diagram when useful.
- Avoid annotations that merely restate a visible arrow or relationship (e.g. "The branch points to C3").
- Use a concise annotation when it introduces a useful concept that is not otherwise obvious (e.g. "Common ancestor").
- Use figure captions to convey the main point of the diagram. Keep the diagram and the caption complementary rather than repetitive.
- Ensure alternative text describes the relevant relationships or state change, not just the colors and shapes. For example: "Before and after switching to feature. HEAD points to master before the switch and to feature afterwards. Both branches point to C2 in both states."
- Keep terminology, branch names, commit identifiers and commands consistent with the surrounding tutorial text.

### Lettering panels

- When comparing independent scenarios, use capital letters (A, B, C, …) to identify the panels in the text, caption and alternative text.
- Place each letter in the upper-left corner of its panel, separate from the centered heading. Use the same bold type, size and color as the heading. Omit punctuation and decorative borders around the letter.
- For successive states of the same scenario, use descriptive headings such as `Before` and `After` without letters.
- If a lettered panel contains a Before/After comparison, keep the light gray background of the outer panel. Place the two states in white subpanels with subtle borders. Put the transition arrow and its label in the gap between them, following the [Before/After conventions](#7-beforeafter-diagrams).

### Embedding diagrams in the tutorial

Use the semantic HTML figure structure documented in the [visual design guide](visual-design-guide.md#6-figures-in-the-tutorial): a `figure` with class `tutorial-figure`, an `img` with meaningful alternative text, and a `figcaption` where appropriate. Let `styles.css` control shared figure alignment, spacing, responsive sizing and caption presentation. Preserve individual image widths only when justified by readability or layout. Avoid Markdown image syntax and redundant inline presentation rules for tutorial diagrams.

## 10. Source files and exports

Follow the established file organization in `diagrams/`:

### Naming convention

Use one multi-page draw.io source file per chapter or appendix where practical. The source filename, page names and exported SVG filenames follow this pattern:

| Item | Naming pattern | Example |
|---|---|---|
| Editable source | `<chapter>.drawio` | `part1-ch06.drawio` |
| Page name | `<number>` (two digits) | `01` |
| Exported SVG | `<chapter>-<number>.drawio.svg` | `part1-ch06-01.drawio.svg` |

- Use a short chapter or appendix identifier as the source filename stem (e.g. `part1-ch06` or `app-git-index`). Do not append `-diagrams`.
- Use zero-padded numeric page names: `01`, `02`, `03`, etc. Do not repeat the chapter identifier in the page names. During the final individual chapter or appendix review, page names must follow the order of appearance in the rendered material, as described below.
- The export script combines the source filename stem and page name to produce the intended SVG filename. Filenames are based on page names, not page positions. During active development, keep existing names stable where practical, even if pages are inserted, removed or rearranged.
- Use the `.drawio.svg` extension for exported SVGs, and keep the exported filenames consistent with the figure references in the chapter source.

Examples:

| Editable source | Page name | Exported SVG |
|---|---|---|
| `part1-ch06.drawio` | `01` | `part1-ch06-01.drawio.svg` |
| `part1-ch06.drawio` | `10` | `part1-ch06-10.drawio.svg` |
| `part1-ch07.drawio` | `01` | `part1-ch07-01.drawio.svg` |
| `app-git-index.drawio` | `01` | `app-git-index-01.drawio.svg` |
| `app-git-references.drawio` | `01` | `app-git-references-01.drawio.svg` |

### Removing or replacing diagrams

Whenever you remove or replace a diagram, check the tutorial, all presentation sources in `presentations/` and other repository materials for uses of the old diagram. Embedded copies in rendered slides can still display correctly after a source path breaks. If it is no longer used, remove its obsolete SVG export and the corresponding page from the multi-page draw.io file or delete the obsolete standalone source. Preserve any source or export still needed by another diagram or by the replacement.

### Diagram ordering and numbering during final reviews

During the final review of each chapter or appendix, check every diagram against this guide. Bring the source file organization, page names, SVG filenames and visual design into line with the conventions above.

Stable page names and export filenames minimize unnecessary changes during active development. Temporary gaps or out-of-order numbers are acceptable at this stage, but should not become a permanent naming convention.

As part of the final individual review of each chapter or appendix, arrange chapter-specific diagram pages in the order in which the diagrams first appear in the chapter or appendix and rename them sequentially, starting at `01`. Apply the same convention when finalizing subsequent revisions that add, remove or reorder diagrams. Coordinate source filename stems with the general repository naming conventions. Shared diagrams or diagrams used only in other repository materials need not be renamed to fit the numbering of an individual chapter.

- Establish a mapping between the old and new page names before renaming. Ensure that the mapping preserves the identity of each diagram and avoids naming collisions.
- Reorder the editable draw.io pages and assign the sequential names.
- Update all affected references, including those in the chapter source, development guides, presentations and other repository materials. Do not assume that a chapter-specific diagram is used only in that chapter.
- Regenerate the SVG exports from the editable sources. Check for obsolete export filenames and remove them only after verifying that they are no longer used elsewhere. Do not remove a file merely because its previous diagram has been renumbered if that filename is now assigned to another diagram.
- Render the affected material and verify that each figure shows the intended diagram, not merely that the referenced SVG exists. Check the final page order, filenames, links, captions and alternative text.
- Review and commit the source, exports, reference updates and obsolete-file removals together.

This checkpoint is part of the final individual chapter and appendix reviews, rather than a requirement to renumber diagrams after every intermediate edit. Coordinate the conventions with #23 (tutorial structure, file naming and cross-references).

### Export settings

The export script uses the following settings for SVGs committed to the repository.

| Setting | Value | CLI option |
|---|---|---|
| Format | SVG | `--format svg` |
| Border width | 0 pixels | `--border 0` |
| Transparent background | Enabled | `--transparent` |
| Appearance | Light (not Automatic) | `--svg-theme light` |
| Embed fonts | Disabled | `--embed-svg-fonts false` |
| Include a copy of the diagram | Disabled | Omit `--embed-diagram` |

Use a transparent canvas in the exported SVG. This does not mean removing the explicit white fills from commit boxes, file cards or other diagram elements. Set Appearance to Light in the advanced SVG export settings so that the diagram retains its intended colors regardless of the browser's color scheme. Do not embed editable diagram data in SVGs: the separate `.drawio` source is the authoritative editable version.

For HTML-formatted labels, draw.io can embed PNG images as fallbacks for viewers that cannot display the HTML. These images can differ between computers even when the source and draw.io version are identical. With `--embed-svg-fonts false`, the tested exports retained the HTML labels and used native SVG text for the fallbacks. This also reduced file sizes.

Fallback text may lose formatting such as bold emphasis within a label. Keep the meaning clear without that emphasis. When changing export settings, check representative multiline labels, file paths and mixed formatting in the rendered tutorial and inspect the fallback text for omissions or truncation.

### Automated export

Generate every SVG diagram committed to the repository from its editable source using [`scripts/export-diagrams.sh`](../scripts/export-diagrams.sh). Run the script manually using Git Bash. It requires draw.io Desktop and its command-line interface, but no additional XML parser or programming language. The script applies the standard export settings automatically.

Use the exact draw.io Desktop release listed in the [README](../README.md#development-tools-and-dependencies) for editing and exporting. The script checks the selected executable against `REQUIRED_DRAWIO_VERSION` before exporting. If the version cannot be determined or does not match, the script stops without replacing any SVGs. Neither `--help` nor `--dry-run` checks the installed version.

For changes to the required version or export settings, follow the [upgrade procedure](technical-verification-guide.md#114-upgrading-rendering-tools) and commit the regenerated output separately from the configuration changes.

Other rendering methods may be used for temporary visual checks during development. Keep these previews outside the repository and never commit them. Check the script-generated SVGs in the rendered tutorial before finalizing the review, since previews may differ from the exported figures.

By default, the script expects the draw.io executable at `/c/Program Files/draw.io/draw.io.exe`. If draw.io is installed elsewhere, set the `DRAWIO` environment variable to the executable path when invoking the script.

Run the following commands from the root of the repository:

| Purpose | Command |
|---|---|
| Export all diagrams | `bash scripts/export-diagrams.sh` |
| Export diagrams for one chapter | `bash scripts/export-diagrams.sh part1-ch06` |
| Export diagrams for multiple chapters | `bash scripts/export-diagrams.sh part1-ch06 app-git-index` |
| Export a standalone diagram | `bash scripts/export-diagrams.sh centralized-vcs` |
| Preview all exports | `bash scripts/export-diagrams.sh --dry-run` |
| Preview exports for one chapter | `bash scripts/export-diagrams.sh --dry-run part1-ch06` |
| Display help | `bash scripts/export-diagrams.sh --help` |

The script selects `.drawio` source files in `diagrams/` by exact filename stem or prefix. With no names supplied, it selects all source files in that directory. It exports every page of the selected files, using the page index to select the page and its name to derive the output filename for multi-page sources. A dry run lists the planned exports without modifying any files.

The script also supports existing naming conventions, including standalone diagrams, older multi-page sources with full diagram names as page names, and existing plain `.svg` filenames. This compatibility is intended to avoid breaking existing figure references; use the standard naming convention for new diagrams.

Existing SVGs are replaced when their exports succeed. The script checks for output filename collisions before exporting and stops on errors. It does not remove obsolete SVGs or automatically stage or commit changes. Review and remove obsolete files manually if a diagram is deleted or renamed.

Do not integrate the export script into Quarto rendering or require draw.io to render the tutorial. The exported SVGs are tracked in Git, allowing the tutorial to be rendered independently of draw.io.

### Maintaining source files and exports

- Keep the editable `.drawio` source and its exported SVGs in the repository. Prefer SVG for the figures embedded in the tutorial.
- When revising a diagram, update its editable source and run the export script for the affected chapter or source file. Do not edit the generated SVG directly.
- Preserve existing export filenames where practical during active development. Renumber chapter-specific diagrams when finalizing a chapter or appendix review, following the procedure above. If a filename changes, update all affected references.
- Crop exported SVGs to the diagram and ensure text and arrows are not clipped. With the export border set to zero, any intended outer spacing must be provided by the diagram layout or figure styling.
- Check the rendered figure in the tutorial at its actual display width; adjust the layout if text becomes too small or command labels do not fit. Verify that the intended colors are retained with both light and dark browser color preferences.
- Review the changes with Git and commit the updated source and exports together with any affected chapter source whenever possible. If the script is unavailable during an iterative review, identify any pending exports when sharing source changes on the feature branch. Regenerate, review and commit those SVGs before integrating the branch.
- Avoid unnecessary renaming of legacy source files or exports during intermediate development. This does not preclude deliberate naming standardization or the final review checkpoint described above.

## 11. Reference examples from Chapter 6

The following Chapter 6 designs illustrate the established conventions for topology, references, transitions and file contents. They predate the revised commit-box convention introduced during the Remote repositories chapter review. Until Chapter 6 is reviewed again, use the written conventions in Sections 3 and 4 rather than copying the older commit shapes, identifiers or message presentation.

| Diagram | Subject | Main convention illustrated |
|---|---|---|
| [01](../diagrams/part1-ch06-01.drawio.svg) | Parent relationships | Neutral commits; arrows point to parents. Original diagram retained. |
| [02](../diagrams/part1-ch06-02.drawio.svg) | Branch reference | Reference box points to a commit; omit redundant label. |
| [03](../diagrams/part1-ch06-03.drawio.svg) | Creating a branch | Opposite-side references; Before/After transition. |
| [04](../diagrams/part1-ch06-04.drawio.svg) | Switching branches | HEAD aligned outside its target branch reference. |
| [05](../diagrams/part1-ch06-05.drawio.svg) | Creating a commit | Before/After comparison; all commits remain white. |
| [06](../diagrams/part1-ch06-06.drawio.svg) | Fast-forward merge | Current branch advances without a new commit. |
| [07](../diagrams/part1-ch06-07.drawio.svg) | Diverging histories | Horizontal central history; lower development history; direct diagonal arrows. |
| [08](../diagrams/part1-ch06-08.drawio.svg) | Three-way merge | Merge commit on central axis; multiple parent arrows; no special highlighting. |
| [09](../diagrams/part1-ch06-09.drawio.svg) | Conflict markers | File cards; matching source colors; neutral conflict markers. |
| [10](../diagrams/part1-ch06-10.drawio.svg) | Deleting a merged branch | Only the deleted reference and its arrow disappear. |

Editable source: [part1-ch06.drawio](../diagrams/part1-ch06.drawio).

## 12. Review checklist

Before finalizing a diagram, check the following:

- [ ] The diagram has a clear pedagogical purpose and accurately represents Git behavior.
- [ ] Commit boxes are neutral rounded rectangles. Parent arrows are darker than the borders and point to the correct parents.
- [ ] Concrete example commit IDs and subject lines match the terminal output; conceptual identifiers are used only where appropriate. Any omission of subject lines from concrete diagrams is justified and consistent within the sequence.
- [ ] Branch references and HEAD point to the correct targets, using the established colors and positioning where applicable. Reference arrows have sufficient space, and references are arranged in a balanced, unambiguous layout.
- [ ] Multiple-repository panels have consistent widths and padding where appropriate, with heights suited to their contents. Linear histories do not reserve unnecessary vertical levels.
- [ ] Divergent histories and merges preserve the actual commit topology.
- [ ] Side-by-side Before/After panels have equal heights. Stacked Before/After panels have equal widths and consistent top alignment.
- [ ] The Before/After panels keep the central branch’s first-parent history on the primary horizontal axis and preserve the positions of unchanged elements. Unreachable commits move to a lower row when needed.
- [ ] Dashed commit outlines and parent arrows agree with reachability from the references represented in the diagram.
- [ ] Transition arrows are visually distinct from parent and reference arrows.
- [ ] Labels, commands and file contents agree with the surrounding text.
- [ ] There are no unnecessary annotations, crossed arrows, clipped labels or misleading visual encodings.
- [ ] The figure remains readable at its rendered size and uses the standard embedding conventions, including appropriate alternative text.
- [ ] Source and page names follow the naming convention, and exported SVG filenames match the chapter source references.
- [ ] For each removed or replaced diagram, check for other uses and remove obsolete source pages, standalone sources and SVG exports.
- [ ] At the final individual chapter or appendix review (and when finalizing subsequent changes to the diagram sequence), chapter-specific pages and export numbers follow their order of appearance without gaps. All affected references have been checked, obsolete exports have been removed where safe, and the rendered figures display the intended diagrams.
- [ ] All new and revised SVG diagrams were generated from their editable sources using `scripts/export-diagrams.sh`. No temporary previews are staged for commit.
- [ ] The rendered figure retains its intended colors with light and dark browser color preferences.
- [ ] Editable source, SVG export and any affected caption or alternative text are consistent.

## 13. Maintaining this guide

Treat this document as the reference for future diagram revisions. Extend it when new concepts require additional conventions. Preserve the existing conventions unless a deliberate, documented change improves the visual language of the tutorial as a whole.

When requesting diagram revisions, refer to `development-guides/diagram-style-guide.md` and the relevant reference diagrams. Use the written conventions as the authoritative starting point rather than reproducing incidental details of an older diagram.
