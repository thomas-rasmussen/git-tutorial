# Chapter structure style guide

## 1. Purpose and scope

This guide establishes principles for selecting, organizing, explaining and reinforcing educational material in the Git tutorial. It applies to the tutorial as a whole and to individual chapters and appendices, including their introductions, instructional sections, examples, summaries and exercises.

The aim is pedagogical coherence, not uniformity. Use the guide when planning new material, reviewing scope and progression, and evaluating how individual sections contribute to the reader's understanding. Structural defaults are starting points, not templates. Depart from them, including adopting an entirely different chapter structure, when another approach better serves the learning objectives.

Use this guide together with the following development guides:

- [AI collaboration guide](ai-collaboration-guide.md): overarching principles, review procedures and authorization.
- [Language and terminology style guide](language-and-terminology-style-guide.md): editorial conventions, terminology and the formulation of explanations.
- [Exercise style guide](exercise-style-guide.md): exercise design, progression, structure, hints and solutions.
- [Terminal command style guide](terminal-command-style-guide.md): command syntax and preferred invocations.
- [Visual design guide](visual-design-guide.md) and its related guides: choice, construction and presentation of visual representations.

This guide addresses the educational design of examples and other instructional material. Detailed technical verification procedures are established in the [technical verification guide](technical-verification-guide.md).

## 2. Pedagogical foundations

The tutorial is intended for readers with no prior experience with Git. Its aim is to develop practical proficiency with Git while establishing an understanding of how Git works that is sufficient to support independent use.

- Teach readers to perform useful operations and understand their purposes, effects and consequences.
- Develop an accurate mental model of Git progressively. Simplify by omitting unnecessary detail rather than by introducing inaccuracies that readers must later unlearn.
- Use the command line as the standard working environment. Do not rely on graphical interfaces, editor integrations or programming knowledge for ordinary Git instruction. Related tools or interfaces may be introduced where they are directly relevant to the subject or necessary for setup, such as browser-based authentication in the GitHub chapter.
- Prefer ordinary user-facing Git commands. Introduce low-level commands or implementation details when they serve a clear practical or conceptual purpose, particularly in technical appendices.
- Minimize unnecessary cognitive load. The difficulty of the material should arise primarily from the Git concepts or operations being taught, rather than from elaborate examples, unfamiliar shell constructs or unrelated technical knowledge.
- Develop reader independence progressively. Teach readers to inspect repository states, select suitable commands, reason about results and consult documentation.
- Use repetition deliberately to consolidate knowledge or connect concepts. Avoid repetition that does not contribute to understanding.

Neither comprehensive command coverage nor exhaustive explanations of Git's implementation are objectives in themselves. Include complex material when its learning value justifies the complexity.

## 3. Organization of the tutorial

### 3.1. Part I

Part I establishes the fundamentals of Git in a largely sequential progression. By the end, readers should be equipped to use Git for ordinary development and collaboration.

A chapter may assume knowledge from preceding Part I chapters, the prerequisites stated in the Preface and the relevant prerequisite material in the Git Bash appendix. Do not assume knowledge introduced only in later chapters or optional technical appendices.

Introduce concepts and commands at a point where their purpose can be understood. For example, the chapter on comparing versions of files develops the skills needed to interpret diffs before the reader encounters more complex branching and collaboration scenarios. Introduce the practical implications of rewriting shared history when the reader has sufficient knowledge of remote repositories and collaboration.

Use the current book structure in the Quarto configuration and the contents of preceding chapters to determine the reader's assumed knowledge. Do not maintain a separate fixed curriculum in this guide.

### 3.2. Part II

Part II consists of additional topics that readers can study according to their interests and needs after completing Part I.

Chapters should generally be self-contained given knowledge of Part I. Do not silently require another Part II chapter. Where a dependency is useful and justified, identify it explicitly and provide a suitable reference.

Self-contained does not mean repeating the fundamentals in every chapter. Use concise reminders and references to earlier explanations when they support the reader's understanding.

### 3.3. Appendices

Appendices serve different purposes and should be structured accordingly.

| Purpose | Existing example | Implication |
|---|---|---|
| Prerequisite skills | Git Bash | Establish skills needed to follow the main tutorial. |
| Supplementary instruction | Configuration of Git; Ignoring files | Develop useful knowledge that is not central to the main progression. |
| Deeper technical understanding | Git references; The staging area | Explain concepts and mechanisms in greater depth. |
| Reference and further learning | Additional resources | Help readers locate relevant information without requiring a conventional instructional structure. |

The Git Bash appendix has a different role from optional technical appendices: readers unfamiliar with the terminal are expected to acquire the relevant skills before following command-line examples. Do not make other appendices implicit prerequisites for learning the fundamentals of Git.

A technical appendix may assume knowledge of relevant Part I chapters. State the expected knowledge where it is not evident from the subject or introduction. Apply the structural defaults in this guide to appendices where appropriate, not mechanically to all appendices.

## 4. Defining scope and learning objectives

Identify what readers should understand or be able to do after studying the chapter before deciding on its contents. Learning objectives need not appear as a formal list in the tutorial.

Evaluate proposed material using the following considerations.

| Consideration | Question |
|---|---|
| Learning objective | Does the material contribute to the purpose of the chapter? |
| Practical relevance | Will it help readers understand or perform useful Git operations? |
| Prerequisites | Can readers reasonably understand it at this point? |
| Depth and complexity | Does the learning value justify the explanation and additional concepts required? |
| Placement | Would it be better introduced in another chapter or appendix? |
| Redundancy | Has it already been adequately explained, and would repetition serve a purpose? |
| Mental model | Would omitting or simplifying the material create a misconception? |

Do not include every option of a command merely because the command has been introduced. Conversely, do not omit a concept solely because it is difficult if it is essential to understanding or using Git effectively.

Distinguish between material to be taught, material worth briefly acknowledging and material to exclude. A brief mention of an operation outside the chapter's scope can help readers recognize that a solution exists without teaching the operation. For example, the branching and merging chapter mentions temporarily setting aside changes with `git stash` without developing a lesson on stashing. Such a mention should not establish an unstated prerequisite or invite a digression that distracts from the main objective.

Prefer supplementary appendices for deeper explanations when the practical instruction can establish a sound mental model without those details. For instance, the staging area can be introduced as a proposed snapshot before explaining index entries and Git objects.

## 5. Prerequisites and conceptual progression

Introduce terminology, concepts and operations before readers are expected to use them independently. Assess the progression within a section, across a chapter and across the tutorial.

- Establish only the knowledge needed for the immediate learning objective. Introduce further detail when it becomes relevant.
- Provide a brief explanation if a term or operation must be mentioned before its full introduction. Do not rely on the reader understanding a forward reference.
- State important prerequisites and environment assumptions. Refer to the Preface or an earlier section instead of repeating global assumptions unnecessarily.
- Use reminders and cross-references to connect earlier material to new concepts.
- Keep optional further reading optional. Provide sufficient explanation in the main text for the reader to follow the required material.

For example, the chapter on comparing versions of files can introduce `HEAD` as a reference identifying the current commit without requiring the reader to understand branches or symbolic references. The later chapters and the Git references appendix can refine that explanation.

Avoid teaching concepts in an order determined solely by command names or the structure of the Git documentation. Choose an order that develops understanding and supports practical use.

## 6. Default chapter structure

Most ordinary instructional chapters benefit from the following structure.

| Component | Purpose |
|---|---|
| Introduction | Motivate the subject, establish the chapter's purpose and identify relevant prerequisites. |
| Instructional material | Develop concepts, explain operations and demonstrate their use in an appropriate progression. |
| Summary | Consolidate essential knowledge and skills; provide reference material where useful. |
| Exercises | Reinforce, apply and integrate knowledge or develop conceptual reasoning. |

This structure is a default, not a mandatory template. A chapter may organize conceptual and practical material differently, omit components that serve no useful purpose or adopt an entirely different structure when justified by its educational objectives.

Distinguish requirements that preserve a correct document hierarchy or technical meaning from structural defaults and pedagogical recommendations. A justified departure from a default is not a defect.

### 6.1. Chapter introductions

Begin by establishing the subject and purpose of the chapter in a way that is meaningful to the reader.

Where relevant, communicate:

- The practical or conceptual problem addressed by the chapter and why it matters.
- What the reader will learn.
- Important prerequisites or assumptions that are not already established.
- Conventions that affect how the reader follows the examples, such as the use of independent repositories or the omission of routine terminal output.

Use natural prose. Do not require separate learning-objective lists, chapter roadmaps or introductory subsections. A short introduction may be sufficient. Avoid repeating information already apparent from the title or the reader's prior knowledge.

The Undoing changes chapter provides a useful example of motivating the subject through common mistakes before introducing the commands used to address them.

### 6.2. Instructional sections

Organize sections around related concepts, operations or practical problems. Use headings that help readers locate the relevant material and understand its relationship to the rest of the chapter.

A useful instructional pattern is to:

1. Motivate a concept or operation.
2. Establish the conceptual knowledge needed to understand it.
3. Introduce the relevant command or approach.
4. Demonstrate its use in an example.
5. Explain the result and its significance.

Adapt the pattern to the subject. It may be preferable to demonstrate behavior before explaining its cause, to introduce several related commands together or to explain a concept through a diagram without an executable example. Do not force every section to contain all five components.

Introduce alternative command forms and options in an order that makes their purpose clear. Prefer the essential operation first unless a comparison or alternative provides a better introduction. Avoid presenting a catalogue of syntax before readers understand why the operations are useful.

### 6.3. Headings and navigation

Maintain a logical heading hierarchy in the Quarto source.

- Use the level-one heading for the chapter or appendix title.
- Use level-two headings for major sections and level-three headings for their subsections. Introduce deeper levels only when warranted by the material.
- Do not use a heading level merely to achieve a visual appearance. Do not skip levels or introduce an additional level-one heading inside an ordinary chapter.
- Use informative headings that reflect the organization of the material, following the sentence-case and grammatical conventions in the language and terminology style guide.
- Integrate examples into the sections they illustrate when the explanation leads naturally into the demonstration. Moving from a concept to a practical example does not by itself warrant a new subsection.
- Give an example its own subsection when it illustrates a distinct application, introduces a substantial stage of a running example, or would be useful to locate directly in the table of contents. Prefer a descriptive heading that identifies the subject or operation.
- Use stable section identifiers for material that needs to be cross-referenced. Check affected cross-references when changing the organization of a chapter.

The default headings for summaries and exercise sections are `## Summary` and `## Exercises`. Individual exercise headings follow the exercise style guide.

Do not divide a short, coherent explanation into multiple sections simply for uniformity. Conversely, use subsections to make lengthy or complex instructional material navigable. Assess the structure in the context of the rendered table of contents.

## 7. Examples and demonstrations

Examples demonstrate concepts and operations in controlled circumstances. Unlike exercises, their primary purpose is to establish understanding rather than require the reader to discover or select a solution independently.

### 7.1. Running and independent examples

Use a running example when the sequence of operations and repository states contributes to understanding. It can reduce repeated setup and demonstrate a coherent workflow.

Use independent examples when a controlled starting state makes the operation easier to understand, reproduce or demonstrate. A chapter may combine both approaches.

| Approach | Existing example |
|---|---|
| A running example for a sequence of fundamental operations | Getting started |
| Independent repositories for different operations or comparisons | Comparing versions of files; Undoing changes |
| Running examples within related topics, with separate repositories for substantially different scenarios | Branching and merging |

Avoid unnecessary dependencies between examples. In a running example, do not perform an incidental operation that breaks the state required by later material. If a change is made solely to demonstrate an operation, either account for its consequences in subsequent steps or explicitly restore the required state.

Design examples so that they can also be followed during a live demonstration. A reader should be able to repeat an independent example without reconstructing the entire chapter. Conceptual examples may use diagrams, hypothetical states or real project cases without requiring command execution or repository setup when those would add no educational value.

### 7.2. Starting state and transitions

Make the required starting state clear. Indicate whether the reader is continuing an earlier example, creating a new repository, switching to a different repository or examining a hypothetical scenario.

Provide setup commands or instructions where necessary. If a command or concept not yet taught is genuinely incidental to setup, prefer a simpler known approach when available; otherwise provide enough guidance for the reader to use it without having to understand unrelated material. Do not use unexplained Git operations to establish a state whose construction is itself important to the learning objective.

When switching between repositories or collaborators, identify the repository or role from whose perspective an operation is performed. Make changes of working directory explicit where necessary. When the current branch, current commit, staging area or contents of a file matter, establish that state through appropriate prose, commands, output or diagrams.

Avoid requiring readers to infer a state transition from a change of filename, prompt or commit ID alone.

### 7.3. Naming and context

Prefer simple, descriptive and distinct names for example repositories. Use the existing naming conventions as defaults:

| Purpose | Example |
|---|---|
| A single example repository | `example-getting-started` |
| Several independent example repositories | `example01-git-diff`, `example02-git-diff` |
| Generic example files | `file1.txt`, `file2.txt` |
| Generic feature branch | `feature` |

Use more meaningful names when they help distinguish roles, collaborators, operations or practical purposes. Keep names and file contents consistent throughout a demonstration. Exercise repository naming is governed by the exercise style guide.

Introduce only as much context as benefits the learning objective. Generic text files can be particularly effective for demonstrating diffs, repository states and relationships between commits. A recognizable project scenario can be more effective for explaining the purpose of a workflow or collaborative operation.

Do not require knowledge of a programming language or specialized domain merely to understand an example. Prefer small files with understandable contents. Use descriptive commit messages where appropriate, rather than treating commit messages as arbitrary labels.

### 7.4. Commands and reader actions

Follow the terminal command style guide. Use the tutorial's supported Git and Git Bash environment and the configuration assumptions in the Preface, including the stated initial branch naming assumption for locally initialized repositories. Do not assume shell skills before they are introduced in the Git Bash appendix. Use ordinary user-facing Git commands and shell constructs that the reader is expected to know. Avoid advanced Bash tools and constructs merely to shorten setup.

Make it clear which commands are intended to be executed and which are abstract syntax descriptions or illustrative alternatives. An alternative command must not silently change the state assumed by subsequent demonstrations.

For example, the branching and merging chapter illustrates a command for creating a branch pointing to an earlier commit and explicitly states that it will not be executed in the example.

Provide concrete arguments in executable examples. Explain when readers must substitute their own values, such as a commit ID, username or repository URL. Do not make the reader copy an example-specific identifier that cannot work in their repository.

### 7.5. Output and interpretation

Show output when it demonstrates the behavior of an operation, helps the reader verify a result or is necessary to understand the explanation.

- Retain the output needed to establish or interpret the relevant repository state.
- Omit repetitive setup or routine output when it adds no learning value. Acknowledge omissions where their absence might otherwise be misleading.
- Do not omit warnings, errors or consequential messages that affect the interpretation of an operation.
- Distinguish intentionally illustrated failures from unexpected failures. Explain the relevant cause and, when needed to continue, how to resolve the problem.
- Explain relevant variation in commit IDs, timestamps, paths, prompts or other environment-dependent output rather than imply that readers must obtain identical transcripts.
- Inspect the repository state when doing so supports the learning objective; avoid adding verification commands mechanically after every operation.

The language and terminology style guide addresses the formulation of explanations of output. The [terminal output formatting style guide](terminal-output-formatting-style-guide.md) governs transcript structure and presentation.

### 7.6. Safety, reproducibility and cleanup

Use disposable example repositories in clearly specified locations, normally in the reader's home directory or another safe location. For demonstrations that do not require Git, such as shell operations, use similarly isolated example files or directories when manipulating files. Choose distinct directory names and make assumptions about their existence clear. Do not encourage readers to overwrite or delete their own repositories or files to follow a demonstration.

Explain potentially destructive operations and relevant prerequisites before asking the reader to perform them. In particular, distinguish operations that discard uncommitted changes from operations that change access to existing commits or rewrite shared history.

Prefer local repositories and simulated collaborators when an external service is unnecessary. Where an actual service is essential, identify accounts, authentication, permissions, network access and relevant cleanup requirements. Avoid exposing credentials or other sensitive values in examples.

Make examples repeatable without requiring destructive cleanup. If cleanup is useful, clearly identify the example files or repositories to be removed and the consequences of removal. Cleanup may be optional when it is incidental to the objective, but account for external resources and state that would interfere with later material.

Verify that executable examples can be followed from the stated starting state and that their outputs, diagrams and explanations are consistent. For conceptual examples, verify the stated assumptions, relationships and conclusions even when no command sequence is provided. The [technical verification guide](technical-verification-guide.md) establishes detailed verification procedures; this guide does not prescribe additional automated testing infrastructure.

## 8. Explaining concepts and operations

Balance technical precision, practical relevance and beginner accessibility. The language and terminology style guide establishes conventions for describing operations and using appropriate technical shorthand; this section addresses the organization and depth of explanations.

- Explain why an operation is useful, what it does and how its result can be interpreted when these are relevant to the learning objective.
- Distinguish general behavior from results specific to the example. Establish important assumptions before relying on them.
- Use conceptual explanations to help readers reason about unfamiliar situations, not simply memorize command sequences.
- Introduce implementation details where they clarify a practical observation or serve a technical learning objective. Defer them where they would obscure the essential model.
- Connect new material to earlier concepts when the relationship contributes to understanding.

For instance, teach that a commit represents a snapshot and that staging prepares that snapshot before discussing the index file, blobs and tree objects. The later technical explanation should deepen the earlier model rather than replace it.

Where several operations are available, explain the distinctions that matter for selecting an appropriate operation. Do not present every alternative as equally useful, and do not require a comparison of all possible commands when one straightforward approach satisfies the learning objective.

## 9. Supporting educational elements

Choose supporting material according to what the reader needs to understand. Use the visual design guide and the specialized visual guides for representation and implementation conventions.

| Element | Typical instructional purpose |
|---|---|
| Prose | Explain concepts, reasoning, assumptions and consequences. |
| Terminal transcript | Demonstrate a command and its observable effects. |
| Diagram | Explain relationships, structures or transitions between states. |
| Table | Compare related operations or states, or provide concise reference information. |
| Directory tree | Show relevant directory and file relationships. |
| Text editor illustration | Show file contents or an editing operation. |
| Callout | Communicate a significant warning, qualification or supplementary explanation. |

Integrate supporting material into the explanation. Introduce a diagram or transcript where its significance is not evident, and interpret the parts that matter. Avoid repeating an entire explanation in prose, a diagram and a caption when the repetition serves no purpose.

Use callouts selectively. Place critical warnings before the operation to which they apply, where readers can act on them. Do not isolate essential explanations in optional or collapsible material. Use ordinary prose for qualifications that do not warrant special emphasis. Follow the visual design guide for callout presentation and the exercise style guide for hints and solutions.

## 10. Chapter summaries

Include a summary by default in ordinary instructional chapters and appendices. Place it after the instructional material and before the exercises, where exercises are present.

A summary should consolidate the concepts, operations and practical lessons that readers should retain. It may provide a convenient reference, but need not catalogue every command, option or detail introduced in the chapter.

Choose a format that serves the material:

| Format | Typical use |
|---|---|
| Short prose | Consolidating a few central concepts or practical lessons. |
| Bullet list | Reviewing several distinct concepts or operations. |
| Table | Providing a concise comparison or command reference. |
| Combination | Consolidating both conceptual knowledge and related practical operations. |

Avoid introducing new concepts or commands in the summary. Do not repeat lengthy explanations from the chapter. Use terminology and command invocations consistent with the instructional material.

Omit a summary when it would provide little additional educational value, for example in a short reference-oriented appendix. A different placement or structure is acceptable when justified by the chapter's purpose.

## 11. Exercises

Exercises help readers consolidate knowledge, apply it in new circumstances, integrate previously acquired skills and develop conceptual reasoning.

Include exercises where they contribute to the chapter's educational objectives. Documentation-discovery tasks may explicitly ask readers to find a command or option that has not been demonstrated, provided the necessary background and a clear goal are established. Evaluate the exercise set in relation to the instructional material: it should address the most important concepts and skills without requiring unstated prerequisites or covering every command merely for completeness.

Place the exercise section after the summary by default. Follow the [exercise style guide](exercise-style-guide.md) for exercise types, realism, difficulty, progression, setup, numbering and titles, hints, solutions and review criteria. Use its standard section and numbered exercise headings even when there is only one exercise.

The chapter structure guide establishes the educational role and placement of exercises; the exercise style guide remains authoritative for their design and presentation. Instructional examples and exercises should complement one another. Deliberate reinforcement of a demonstrated operation can be valuable, while application and conceptual tasks may require the reader to make decisions independently.

## 12. Reviewing chapter structure

Use the following checklist during planning and reviews of scope and progression. Apply the criteria in context rather than treating every item as a mandatory component of every chapter.

### Tutorial and chapter

- [ ] Does the material serve a clear purpose within the tutorial?
- [ ] Are the scope, depth and level of complexity appropriate for the intended audience?
- [ ] Are prerequisites and dependencies appropriate and clear?
- [ ] Does the chapter progress logically from the reader's assumed knowledge toward its learning objectives?
- [ ] Are terminology and concepts introduced before they are relied upon?
- [ ] Does the chapter establish an accurate mental model without unnecessary implementation detail?
- [ ] Are the introduction, headings, summary and exercise placement useful? Are departures from structural defaults justified?

### Instructional material and examples

- [ ] Are concepts and operations motivated and explained at a suitable level?
- [ ] Do examples have clear purposes, starting states and transitions?
- [ ] Are examples reproducible, safe and free from unnecessary setup or unrelated complexity?
- [ ] Can readers distinguish commands to execute from illustrative alternatives?
- [ ] Do output, explanations and supporting representations reinforce the intended learning objectives?
- [ ] Are important assumptions, limitations and warnings placed where readers need them?
- [ ] Are repetition, omissions and cross-references pedagogically justified?

### Consolidation and assessment

- [ ] Does the summary, where present, consolidate essential knowledge without introducing new material?
- [ ] Do the exercises collectively support the chapter's learning objectives and the progression of the tutorial?
- [ ] Does the material help readers develop independence and transfer their knowledge to practical situations?

Use the more detailed exercise and visual review checklists where relevant. Follow the AI collaboration guide for review phases, presentation of feedback and deciding when further refinement is unlikely to yield meaningful benefits.

## 13. Maintaining this guide

Treat this guide as a living document. Refine its conventions when future development reveals recurring pedagogical decisions or meaningful gaps.

Evaluate established practices and proposed deviations on their merits. If applying a default produces consistently poor results, reconsider the default rather than assume the material is defective. Preserve useful variation between chapters and appendices.

Apply the guide during new authoring and future chapter reviews. Do not systematically restructure existing material solely to achieve uniformity. Keep detailed conventions in the development guide responsible for them, while retaining shared principles where they make individual guides more useful.
