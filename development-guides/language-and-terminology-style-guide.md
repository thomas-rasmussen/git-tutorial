# Language and terminology style guide

## 1. Purpose and scope

This guide establishes conventions for writing and reviewing the Git tutorial. Its aim is to make the explanations clear, technically precise, accessible to beginners and consistent across chapters and appendices. It applies to prose, headings, definitions, examples, exercises, solutions, captions and explanatory text in tables and diagrams.

The guide is an editorial resource, not a comprehensive glossary of Git or a general English style manual. Apply its conventions with judgment. Consistency is valuable when it improves understanding, helps readers recognize familiar concepts or reduces recurring editorial decisions. Do not rewrite satisfactory text merely to impose superficial uniformity.

Consult the [AI collaboration guide](ai-collaboration-guide.md) for review procedures and the principles governing collaborative decisions. The [chapter structure style guide](chapter-structure-style-guide.md) addresses the selection, organization and progression of educational material. The [exercise style guide](exercise-style-guide.md) governs exercise design, instructions, hints and solutions. The [terminal command style guide](terminal-command-style-guide.md) governs command syntax and invocations, and the relevant visual guides govern the presentation of technical material.

## 2. General writing principles

- Write for readers with no prior knowledge of Git, taking account of the material they are expected to have read.
- Prefer clear, direct and idiomatic language. Use familiar words when they convey the intended meaning as accurately as more specialized expressions.
- Make the subject, action and relevant repository state clear. Avoid ambiguous pronouns and references such as "this" or "it" when the reader might reasonably interpret them in more than one way.
- Explain the purpose or consequence of an operation where it matters. Do not merely restate what a command or its output says.
- Use technical terms consistently. Repeating an established term is often clearer than introducing a synonym for stylistic variety.
- Avoid unnecessary repetition, filler and vague claims. Retain repetition that reinforces a concept or helps the reader follow an example.
- Preserve meaningful distinctions and qualifications. Conciseness should not come at the expense of accuracy or comprehensibility.

Do not impose arbitrary sentence lengths, paragraph lengths or restrictions on grammatical constructions. Judge the effectiveness of the text in context.

### 2.1. Paragraphing

Organize paragraphs around coherent ideas and aim for connected, flowing prose. Allow an explanation to develop over several sentences within the same paragraph. Keep closely related observations, explanations, examples, qualifications and consequences together when they contribute to the same line of reasoning.

Start a new paragraph when there is a meaningful shift in focus or when doing so makes a complex explanation easier to follow. Avoid unnecessarily fragmenting an explanation into a succession of short paragraphs. Use single-sentence paragraphs deliberately.

Consider the rhythm and continuity of the surrounding prose, particularly in sections already interrupted by terminal transcripts, diagrams and other supporting material.

## 3. Authorial voice and tone

Use different forms of address according to their purpose rather than impose a single voice throughout the tutorial.

| Form | Typical use | Example |
|---|---|---|
| Inclusive *we* | Guided explanations and examples in which the author and reader work through a problem together. | We can use `git status` to inspect the state of the working tree and staging area. |
| Direct *you* | The reader's circumstances, choices, responsibilities or results. | Your commit IDs will differ from those shown here. |
| Imperative | Direct instructions, particularly exercise tasks. | Create a new branch named `feature`. |
| Neutral technical explanation | Describing Git's behavior independently of the reader. | Git updates the current branch reference to point to the new commit. |

Avoid unnecessary changes between *we* and *you* within a passage when the perspective has not changed. Use active or passive constructions according to which makes the explanation clearer.

Maintain a moderately formal but approachable tone. Use uncontracted forms by default (for example, *do not* and *cannot*), but permit contractions where they improve the natural flow of the text. Do not regard an occasional contraction as a problem in itself. Prefer straightforward language to unnecessary academic or conversational phrasing.

Use the present tense for general behavior and the appropriate past, present perfect or present tense for completed operations and resulting states. For example, "Git has created a new commit" describes an observed operation, while "Both branches now point to the same commit" describes the resulting state. Do not impose a single tense on chapter summaries.

## 4. English language conventions

Use American English in authored prose. This includes headings, captions, exercise text and development documentation written under this guide.

| Preferred | Avoid as a spelling variant in authored prose |
|---|---|
| behavior | behaviour |
| color, coloring | colour, colouring |
| organize, organization | organise, organisation |
| initialize, initialization | initialise, initialisation |
| recognize | recognise |
| centralized | centralised |
| practice (noun and verb) | practise |
| license (noun and verb) | licence |
| analyze | analyse |
| customize | customise |

Do not alter the spelling of literal terminal output, command names, options, configuration variables, filenames, interface labels, proper names or quotations. Preserve the wording of illustrative file contents when the exact text is material to the example.

Use sentence case for headings. Capitalize proper names and acronyms (Git, GitHub, Bash, Git Bash, CLI, VCS, ID), but not ordinary concepts such as commit, branch or staging area. Use forms such as IDs and VCSs for ordinary plurals, without an apostrophe.

Use grammatically parallel wording for closely related headings, list items and table entries where it aids comprehension. The grammatical form of headings may vary with their purpose: a question, a concept, an activity and an instruction can all be appropriate. Use punctuation to make relationships and meaning clear rather than enforce stylistic uniformity for its own sake.

Apply these conventions during new authoring and future chapter reviews. Do not undertake a separate spelling or language migration of existing material merely to conform to this guide.

## 5. Introducing technical terminology

Introduce unfamiliar concepts before relying on them. Give important technical terms a concise definition or explanation at the point where the reader needs to understand them.

Use italics when formally introducing an important conceptual term. For example:

> A reference that points to another reference rather than directly to a Git object is called a *symbolic reference*.

Distinguish a term's formal introduction from its first occurrence. A term may be mentioned briefly before it is explained, and a familiar term need not be formally introduced again. Use ordinary typography in subsequent occurrences. Use inline code for literal technical material even when introducing it; do not italicize a command, identifier or filename merely because it is being introduced.

Introduce unfamiliar abbreviations where needed, generally by giving the full expression followed by the abbreviation, as in *version control system* (VCS). Avoid introducing an abbreviation that provides little benefit to the reader.

Introduce alternative terminology when it helps readers understand Git's documentation or a related concept. For example, the staging area is also commonly referred to as the *index*. Prefer the established term in ordinary explanations rather than alternate between synonyms without a reason.

A definition should support the reader's understanding at that point in the tutorial. It need not exhaust all implementation details or exceptional cases. A later explanation may refine an earlier definition but should not contradict it.

## 6. Preferred terminology

The following reference addresses terms for which consistent usage, technical distinctions or established pedagogical decisions matter. The entries are guidance for authors, not definitions to reproduce verbatim in the tutorial. Use appropriate qualifications and depth for the reader's assumed knowledge.

### 6.1. Repository components

| Term | Usage |
|---|---|
| Project | The broader work and collection of files being developed. |
| Git repository | Use in its ordinary practical sense, as in creating, cloning or working in a repository. Distinguish the stored repository data from the working tree and staging area when explaining their relationships. |
| Git directory | The directory containing Git's repository data, typically `.git` in an ordinary repository with a working tree. Do not imply that every repository uses this layout. |
| Working tree | The working files and directories associated with a repository. Prefer this term when discussing Git's comparisons and operations. |
| Current working directory | The shell's current location for resolving relative paths. It may be a subdirectory of a working tree or be outside a repository altogether. |
| Staging area | The preferred conceptual term for the component representing the proposed snapshot for the next ordinary commit. |
| Index | The corresponding technical term. Use when discussing index entries, storage, implementation or the terminology used by Git's documentation. |

Do not replace every occurrence of *working directory* with *working tree*. The terms refer to different concepts. Likewise, do not artificially restrict *repository* to mean only the object database when the ordinary practical sense is unambiguous.

Describe staging as updating the proposed snapshot, not as placing a collection of differences in a container. The staging area also represents unchanged files and does not become empty when an ordinary commit is created. The snapshot model is appropriate for the ordinary non-conflicted state; explain special states when relevant.

### 6.2. Commits and commit histories

| Term | Usage |
|---|---|
| Commit | A Git object representing a snapshot and associated metadata, including references to its parent commits, if any. |
| Snapshot | A recorded or proposed version of a collection of files. Do not imply that Git must store a separate physical copy of every file for each commit. |
| Commit ID | Preferred general term for the identifier of a commit. |
| Object ID | Use for the identifier of a Git object generally, including objects other than commits. |
| Abbreviated commit ID | Use when referring to a shortened representation of a commit ID. |
| Hash / checksum | Use when discussing hashing, calculated values or the underlying mechanism. Prefer *commit ID* or *object ID* when the value's role as an identifier is relevant. |
| Commit history | The history represented by commits and their parent relationships, not necessarily a single chronological sequence. |
| Parent commit | A commit referenced as a parent by another commit. |
| Ancestor commit | A commit earlier in the history by following parent relationships. Distinguish a direct parent from a more distant ancestor when relevant. |
| Merge commit | A commit with more than one parent. |
| Unreachable commit | A commit not reachable by following parent relationships from references (including detached `HEAD`, where applicable). Distinguish lack of reachability from deletion of the object; reflogs may still provide access to it. |
| Reflog | A local log of updates to a reference. Do not confuse it with the commit history displayed by `git log`. |

Distinguish rewriting commit history from modifying a commit object. Once created, a commit cannot be modified in place. Amending creates a replacement commit. Rebasing can also create replacement commits, for example when replaying changes onto a different parent. When explaining these operations, describe what changes in the branch history and avoid implying that Git edits the original commit.

Use *commit history* rather than alternate between terms such as *commit log* and *commit history* for variety. A log or log output is a representation of history, not the history itself.

Avoid implying that a commit contains only the changes made since its parent commit. A diff describes differences between snapshots; it is not the snapshot itself. It is nevertheless natural to say that a commit introduces changes.

### 6.3. Current commit, branches and references

| Term or expression | Usage |
|---|---|
| Current commit | The commit to which `HEAD` resolves, if one exists. Prefer when discussing operations relative to `HEAD`. |
| Current branch | The branch currently checked out, when `HEAD` refers to a branch. There is no current branch in detached HEAD state. |
| Tip of a branch | The commit to which the specified branch reference points. |
| Last commit on a branch | Accessible alternative to *tip of a branch* when the intended meaning is clear. |
| Most recent commit | Use only where the intended history, ordering or chronological meaning is clear. Do not use indiscriminately as a synonym for *current commit*. |
| Reference | A name pointing to a Git object or, for a symbolic reference, to another reference. |
| Branch | Describe an established branch as a movable reference to a commit, with a history determined by following parent relationships from that commit. An unborn branch has no commit yet. |
| `HEAD` | Describe initially as identifying the current commit if that is sufficient. When explaining references, distinguish its normal symbolic form from detached HEAD and an unborn branch where relevant. |
| Detached HEAD state | The state in which `HEAD` points directly to a commit rather than to a branch reference. |
| Revision expression | An expression such as `HEAD^` or `master~2` that Git evaluates to identify an object. Do not describe the expression itself as a reference. |

Use *on the `master` branch* rather than *in the `master` branch* when referring to branch membership or the branch on which work is performed. Prefer *switch to a branch* when discussing `git switch`.

A reference *points to* an object or another reference. A reader can *identify* or *specify* a commit using its ID, an appropriate reference name or a revision expression. These expressions are not competing synonyms in all contexts. Distinguish a reference name from an expression derived from it: `HEAD` is a reference, whereas `HEAD^` identifies a parent commit by evaluation. See [gitrevisions](https://git-scm.com/docs/gitrevisions) for the underlying syntax.

Use the names of branches and references in inline code. Do not imply that a branch contains an independent physical collection of commits or files. It is appropriate to refer to commits as being on a branch in ordinary explanations.

### 6.4. File states and changes

| Term | Usage |
|---|---|
| Tracked file | In an ordinary working tree, a file whose path is represented in the index. Do not define a tracked file as any file that has ever been committed. |
| Untracked file | A working-tree file whose path is not represented in the index in the ordinary case. Distinguish untracked and ignored files when discussing status output. |
| Staged changes | Differences between the proposed snapshot in the staging area and the current commit (or the empty starting state before the initial commit). |
| Unstaged changes | In ordinary usage, changes to tracked files in the working tree relative to the staging area. |
| Uncommitted changes | A broad expression. Specify whether staged changes, unstaged changes or untracked files are relevant when their distinction matters. |
| Ignored file | In ordinary usage, an untracked file excluded by applicable ignore rules. Do not imply that adding a tracked file to `.gitignore` stops Git from tracking it. |
| Stage changes | Prepare changes for inclusion in the next commit by updating the proposed snapshot. |
| Unstage changes | Remove changes from the proposed snapshot, without necessarily discarding the corresponding working-tree changes. |

These descriptions concern ordinary repository states. Do not extend them without qualification to special states such as unresolved merges.

A file can have both staged and unstaged changes. A path removed from the index can also have a staged deletion and a remaining untracked working-tree file at the same time (for example, after `git rm --cached`). Describe the relevant state rather than treating status categories as mutually exclusive. Where relevant, distinguish a file from a particular version of it in the working tree, staging area or a commit. Prefer descriptions such as "the changes to `file1.txt` have been staged" when the distinction matters. Conventional expressions such as *stage a file* are acceptable when their meaning is clear.

### 6.5. Local and remote repositories

| Term | Usage |
|---|---|
| Local repository | The repository from whose perspective an operation or explanation is being considered. |
| Remote repository | A repository accessed from another repository. It can be on the same computer, on a local network or on a hosting service. |
| Remote | Common shorthand for a remote repository; also a configured name and associated connection information. Distinguish these meanings when discussing configuration. |
| Remote branch | A branch in the remote repository. |
| Remote-tracking branch | A local reference tracking the state of a branch in another repository. It reflects information obtained through communication with that repository, not necessarily its current state. |
| Upstream branch | The branch configured as the upstream of a local branch, normally represented locally by a remote-tracking branch or, in some configurations, another local branch. Do not equate an upstream with a remote repository. |
| Bare repository | A repository without a working tree of its own. |
| Private history | Commit history that has not been made available to others. |
| Shared history | Commit history that has been made available to others, regardless of whether they have retrieved it or based work on it. |

Use *exchange commits* as a general description of communication between repositories when discussing commit histories. This is a pedagogical simplification, not a claim that commits are the only objects transferred or that only branch references can be exchanged. Use *share commits* or *share changes* when explaining the motivation for collaboration. When the operation matters, prefer the specific verb *push* or *fetch*. Use *retrieve commits* to describe fetching and *integrate changes* to describe merging or other integration operations. Fetching does not itself integrate the retrieved changes into the current branch.

Use *synchronize* with an explicit or clearly understood scope, such as synchronizing the histories of two branches. Do not imply that repositories have identical contents, configuration or working trees merely because their branch tips agree. Use *push* for the Git operation and *share* for making commit history available to others. Use *private history* and *shared history* consistently rather than *unpublished history* and *published history*. Whether collaborators have based work on shared history is a separate consideration; distinguish the availability of the history from dependence on it. Avoid using *publish* as an alternative technical term for pushing or sharing commit history; preserve verbatim command output and ordinary uses of the word in other contexts.

When describing a remote as a backup, specify that it contains the committed work pushed to it. Do not imply that it is a complete backup of the local repository or that a copy on the same computer protects against loss of that computer.

Expand these conventions as further material, including the Rebasing chapter, is developed and reviewed. Do not attempt to document terminology before its intended use has been established.

### 6.6. Configuration and commands

| Term | Usage |
|---|---|
| Configuration setting | Preferred general expression when discussing Git configuration. |
| Configuration variable | A named configurable property, such as `user.name`. |
| Configuration value | The value assigned to a configuration variable. |
| Configuration key | Use where referring to a key in a configuration file or to a key-value relationship. Distinguish a section-local key from a fully qualified variable name where necessary. |
| Configuration scope | A scope such as system, global or local. |
| Command | A named command or an invocation, as appropriate in context. |
| Subcommand | A subordinate command, such as `status` in `git status`, when the distinction is useful. |
| Option | Preferred general term for command-line options such as `--oneline` and `-m`. |
| Argument | A value supplied to a command. Distinguish positional arguments from arguments supplied to an option when explaining syntax. |
| Flag | Acceptable for switch-like options, but do not use as the preferred general synonym for *option*. |

Follow the terminal command style guide for option ordering, spacing, quoting, placeholders and preferred invocations. Do not alternate between equivalent command forms merely for stylistic variety.

### 6.7. Git, GitHub and the command-line environment

Distinguish Git, the version control system, from GitHub, a service for hosting Git repositories and facilitating collaboration. Issues, pull requests and GitHub's forking facilities are not features of Git itself. Distinguish Git commands from GitHub CLI commands.

Use Git and GitHub CLI when referring to the respective tools, and `git` and `gh` when referring to their commands or executable names.

Retain the distinctions introduced in the Git Bash appendix between a terminal, a shell, the command line, a command-line interface, a prompt and output. Ordinary phrases such as *working from the terminal* are acceptable where a more precise distinction would add no value. Do not conflate Bash, Git Bash, Git for Windows and Git when describing their individual roles.

## 7. Describing operations and technical simplification

Use familiar Git expressions where the surrounding teaching establishes an accurate mental model. Do not replace every conventional expression with a detailed description of Git's internal operations.

| Conventional expression | Understanding to establish where relevant |
|---|---|
| Commit changes | A commit represents a snapshot, not merely a set of differences. |
| Stage changes | Staging modifies the proposed snapshot represented by the staging area. |
| Amend a commit | Git creates a replacement commit rather than modifying the existing commit object. |
| Undo a commit | Explain the specific effect of the command; changing the current commit is not the same as immediately deleting the old commit object. |
| Delete a branch | Git removes the branch reference, not necessarily the commit objects reachable from it. |
| Merge branches | Git integrates histories and changes rather than combining two independent containers of commits. A fast-forward need not create a commit. |
| Lose a commit | A commit may become unreachable without immediately being removed from the repository. |

Simplify by omitting unnecessary detail, not by introducing inaccuracies. Establish mental models that can be refined as the reader progresses. For example, describing `HEAD` as identifying the current commit is suitable before introducing branches; saying it always points directly to a commit is not.

Distinguish general behavior from defaults, configuration-dependent behavior, version-dependent behavior and the result observed in a particular example. The [Preface](../index.qmd) establishes the reference Git version and the general assumption of default configuration, subject to explicit prerequisites and settings introduced in the tutorial. Describe behavior within these assumptions without repeatedly qualifying it. Discuss alternative configurations or version-dependent differences when they materially affect the reader's understanding, ability to follow the instructions or the learning objective. Avoid unqualified claims such as *always*, *never* or *permanently* unless warranted.

Do not require every explanation to discuss all possible exceptions. State material assumptions or limits and defer detail when its inclusion would distract from the learning objective. Use authoritative documentation or practical verification where needed; detailed verification procedures are established in the [technical verification guide](technical-verification-guide.md). The [Git glossary](https://git-scm.com/docs/gitglossary) and the [git status documentation](https://git-scm.com/docs/git-status) are useful references for terminology and repository states.

## 8. Explaining commands, output and consequences

Connect the command, its intended purpose, the observed result and its significance as appropriate. Do not leave readers to infer the relevant change in repository state from a transcript alone, particularly when a new concept is being introduced.

- Distinguish what the reader is expected to do from what Git does in response.
- Identify the relevant starting state, comparison direction, reference or version of a file where ambiguity would affect the explanation.
- Distinguish abstract command syntax, executable commands and illustrative alternatives. Follow the terminal command style guide for their presentation.
- Explain meaningful elements of output, rather than paraphrase every line. Do not infer more from a particular output than it demonstrates.
- Distinguish example-specific values from general behavior. Acknowledge differences in commit IDs, timestamps, paths or configuration-dependent output where they matter.
- Distinguish an operation's immediate effect from possible later consequences.

Write warnings in terms of actual consequences and relevant conditions. For example, prefer "This command discards unstaged changes to the specified file. You may not be able to recover those changes" to a vague instruction to be careful. Distinguish losing uncommitted changes from making commits unreachable, and distinguish private history from shared history.

Place critical information before a reader is expected to perform a consequential operation. The chapter structure guide addresses the pedagogical placement of warnings; the [visual design guide](visual-design-guide.md) governs their presentation.

## 9. Technical material in prose

Use inline code for literal technical material and ordinary prose typography for concepts and explanations.

| Material | Example |
|---|---|
| Commands and executable names | `git status`, `git` |
| Command options and syntax placeholders | `--oneline`, `<commit>` |
| Configuration variables and literal values | `user.name`, `master` |
| Filenames, paths and patterns | `file1.txt`, `.git/refs/heads/`, `*.pdf` |
| Concrete reference names | `master`, `origin/master`, `HEAD` |
| Actual commit IDs and revision expressions | `a1b2c3d`, `HEAD^` |
| Literal output and markers discussed in prose | `On branch master`, `??` |
| Technical concepts | working tree, staging area, branch |
| Newly introduced conceptual terms | *symbolic reference* |

Use typography to distinguish literal material from its conceptual meaning. For example, a branch is an ordinary term, while `master` is a literal branch name. Git is the software, while `git` is the command.

Preserve literal spelling, capitalization, punctuation and meaningful whitespace when quoting technical material. Apply the same semantic distinctions in HTML tables and other visual elements using their relevant source conventions. See the [table style guide](table-style-guide.md), [diagram style guide](diagram-style-guide.md), [preformatted illustrations style guide](preformatted-illustrations-style-guide.md) and [terminal output formatting style guide](terminal-output-formatting-style-guide.md).

## 10. Cross-references and external documentation

Use Quarto cross-references to connect the reader with relevant sections of the tutorial. Prefer a reference to a specific section when the location matters. Explain whether the reference provides a prerequisite, a reminder or optional further reading when this is not apparent.

Provide enough explanation locally that readers can understand the required material without consulting optional appendices. Do not repeat an entire explanation merely to make a section self-contained, and do not repeatedly refer readers to the same appendix when the relevant concept has already been established.

Link to authoritative external documentation where it provides useful reference information, further learning or support for independent problem-solving. Use meaningful link text and follow the tutorial's convention that external links open in a new tab. Do not rely on an external link to replace an essential explanation in the tutorial.

## 11. Review checklist

Use this checklist during drafting and detailed language and technical reviews. The checklist is not a requirement to generate feedback in every category.

- [ ] Is the explanation clear, idiomatic and appropriate for the reader's assumed knowledge?
- [ ] When read as a whole, does the passage develop a connected explanation, with paragraph breaks that help the reader follow the reasoning?
- [ ] Are important technical terms introduced and used consistently, with meaningful distinctions preserved?
- [ ] Does the explanation establish or reinforce an accurate mental model without unnecessary implementation detail?
- [ ] Are material assumptions, defaults, limitations and consequences expressed accurately?
- [ ] Are commands, repository states, reference names and observations described without ambiguity?
- [ ] Are warnings specific about the relevant consequences?
- [ ] Are authorial voice, tone, American English spelling and technical typography appropriate?
- [ ] Are cross-references and links useful and consistent with the tutorial's conventions?
- [ ] Would a proposed change materially improve the text, or merely replace one satisfactory formulation with another?

## 12. Maintaining this guide

Treat this guide as a living document. Add or refine conventions when chapter reviews reveal recurring decisions or meaningful gaps. In particular, extend the terminology reference when distinctions become important to the tutorial, not simply because a term occurs in Git's documentation.

Where a convention produces poor editorial or pedagogical outcomes, evaluate the convention itself. Distinguish requirements that preserve technical meaning from editorial defaults and contextual recommendations. A justified departure from a default is not necessarily a problem.

Apply the guide during new development and future reviews, preserving the author's voice and avoiding retrospective rewriting solely for uniformity. Resolve conflicts with other development guides explicitly and keep detailed conventions in the guide responsible for them.
