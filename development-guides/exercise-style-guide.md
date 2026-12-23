# Exercise style guide

This guide defines principles and conventions for designing and reviewing exercises in the Git tutorial. It is intended for authors and maintainers, not as part of the tutorial itself.

The principal aim is to help beginners develop proficiency with Git, understand how Git works, and transfer their knowledge to their own projects. Use the guide when creating exercises, revising individual chapters, and reviewing the progression of exercises across the tutorial. Treat it as a living document rather than a rigid set of rules.

Use the [chapter structure style guide](chapter-structure-style-guide.md) for chapter-level learning objectives, prerequisites, instructional examples and the role of exercises within chapters. Follow the [language and terminology style guide](language-and-terminology-style-guide.md) for editorial conventions and technical terminology. This guide remains authoritative for exercise design, structure, hints and solutions.

## 1. General design principles

- Give every exercise a clear learning objective. Decide what the reader should learn, practice, or understand before deciding on the exercise's scenario and structure.
- Focus on Git rather than Bash, programming, or domain-specific knowledge. Exceptions are appropriate when the subject of the chapter is itself a related tool or skill, such as Git Bash or the GitHub CLI.
- Minimize unnecessary cognitive load. The difficulty of an exercise should primarily arise from the Git-related task, not from understanding its context, setting up a repository, or interpreting complicated file contents.
- Use repetition deliberately to consolidate essential skills. Similarity to a chapter example is not in itself a weakness.
- Introduce realistic contexts when they help the reader understand the purpose of an operation or recognize situations in which it is useful.
- Develop independence progressively. Readers should increasingly be able to select appropriate commands, combine operations, verify results, and consult documentation.
- Prefer a small number of purposeful exercises to exercises that exist only to cover every command or option mentioned in a chapter.

## 2. Types of exercises

Distinguish between four types of exercises according to their primary learning objectives.

| Type | Primary learning objective | Typical characteristics |
|---|---|---|
| Reinforcement | Develop familiarity and proficiency with Git commands. | Guided practice, simple repository setups, repetition of recently introduced operations. |
| Application | Develop an understanding of when and why to use Git commands. | Practical problems, meaningful goals, and selection of appropriate commands. |
| Integration | Develop the ability to combine previously acquired knowledge and skills. | Tasks involving several operations or concepts, potentially drawing on multiple chapters. |
| Conceptual | Develop an understanding of how Git works. | Predictions, interpretation of repository states, comparisons, and explanations of Git's behavior. |

The categories are authoring tools, not labels to display in the published tutorial. An exercise may serve more than one purpose. Classify it by its main learning objective when reviewing the balance of exercises. No chapter is required to contain all four types, and the types do not form a strict hierarchy of difficulty.

### Reinforcement exercises

Use reinforcement exercises to consolidate recently introduced commands and concepts and to develop familiarity with common Git operations. They are particularly valuable in the early chapters, where readers are still learning the basic workflow.

- Use simple, controlled repository states and explicit instructions where helpful.
- Allow readers to repeat operations demonstrated in the chapter without merely requiring them to copy an entire example.
- Revisit fundamental operations in later exercises where they arise naturally.

Example: Create a file, stage it, commit it, modify it, and inspect its state after each operation. The first exercise in *Getting started* is a useful existing example.

### Application exercises

Use application exercises to help readers recognize when an operation is useful and select an appropriate command or approach.

- Describe the desired result or problem rather than naming the command when command selection is part of the objective.
- Use short, plausible scenarios when they communicate the motivation for the operation.
- Specify relevant constraints, such as retaining staged changes or preserving shared history, when these determine which operation is appropriate.

Example: You have made experimental changes to a project document that you do not want to keep. Discard its unstaged changes without affecting changes made to other files.

### Integration exercises

Use integration exercises to develop the ability to combine operations and concepts into a coherent sequence of actions.

- Draw on skills introduced in the current chapter and earlier material that the reader is expected to know.
- Give the reader an overall goal, with intermediate guidance where appropriate.
- Leave room for alternative valid sequences of commands unless a particular approach is part of the learning objective.
- Avoid turning an integration exercise into a long list of unrelated commands.

Example: Develop a change on a separate branch, inspect and commit the changes, merge the branch into the main branch, and verify the resulting commit history. Use this scenario only after the relevant operations have been introduced.

### Conceptual exercises

Use conceptual exercises to strengthen the reader's mental model of Git. The objective is to understand why Git behaves as it does, rather than primarily to practice command syntax.

- Ask readers to predict the effects of operations, interpret diagrams or command output, distinguish repository states, or explain observed behavior.
- Where useful, ask readers to make a prediction before running a command and then compare their prediction with the observed result.
- Do not require a repository setup or command execution when the objective can be achieved more effectively through a diagram, a description, or a hypothetical scenario.
- Make assumptions and the scope of questions explicit. State whether successive questions refer to the original repository state or build on the results of previous questions.
- Keep the reasoning focused on concepts within the scope of the tutorial; avoid requiring knowledge of implementation details that have not been introduced.

Example: Given a diagram of commits and references, predict how the references would change when switching branches, creating a commit, or performing a fast-forward merge. Exercise 2 in the *Git references* appendix is a useful existing example of a conceptual exercise that does not require command execution. Exercise 1 in the same appendix illustrates how command execution can support conceptual understanding.

## 3. Realism and context

Introduce only as much context as is beneficial to the learning objective. The level of contextualization and the type of exercise are separate design decisions: a realistic exercise can be highly guided, and a generic exercise can require substantial independent reasoning.

| Level | Description | Example |
|---|---|---|
| Generic | Use abstract filenames, simple contents, and operations without a broader project context. | Modify `file1.txt` and commit the changes. |
| Contextualized | Use meaningful names and file contents to give an otherwise simple task a recognizable purpose. | Correct an error in `README.md` and commit the correction. |
| Scenario-based | Introduce a situation or problem that motivates a Git operation or sequence of operations. | A collaborator introduced an incorrect statement in the project documentation. Identify the relevant commit and undo its changes without rewriting shared history. |

Generic exercises are appropriate when meaningful names or scenarios would distract from the operation being studied. They are particularly useful for basic command practice and controlled demonstrations of repository states, references, or diff output.

Contextualized and scenario-based exercises are particularly valuable when the objective is to understand why a command is useful or to select an appropriate approach. Realism can often be achieved by changing filenames, file contents, and commit messages, or by adding a short description of the situation, without making the Git operations more complex.

- Prefer broadly recognizable contexts, such as editing documentation, maintaining a project, correcting a mistake, experimenting with a change, or collaborating with another person.
- Use meaningful filenames, branch names, and commit messages where they help convey the purpose of the task. Use generic names when they improve clarity.
- Keep files small and their contents understandable without knowledge of a particular programming language or professional domain. A realistic project does not need to be functional software.
- Use local repositories to simulate collaboration when an actual hosting service or second person is unnecessary.
- Ensure that the scenario accurately motivates the proposed operations. For example, distinguish between undoing unshared changes and undoing changes that have already been shared with collaborators.
- Avoid elaborate fictional backstories, extraneous project requirements, or context that makes the exercise harder without improving its learning value.

Do not rewrite an effective generic exercise solely to make it more realistic. The aim is transfer of knowledge to real work, not realism for its own sake.

## 4. Progression and difficulty

### Within a chapter

Where appropriate, progress from guided practice to more independent tasks. Begin by consolidating essential operations or concepts, then give readers opportunities to apply them, combine them with previously learned skills, or reason about their effects.

Conceptual questions can also be useful at the beginning of an exercise or chapter's exercise set, for example to establish the reader's understanding before asking them to apply it. Do not impose a fixed order on the four exercise types.

Conceptual exercises are particularly suitable for exploring complex repository states and relationships. By removing the need to establish and manipulate repositories, they allow readers to concentrate on reasoning about Git's behavior. Where appropriate, use conceptual exercises to explore situations that would be unnecessarily demanding to reproduce in a practical exercise.

Use the degree of guidance deliberately. An exercise should not give away the decision that it is intended to teach, nor should it require the reader to discover an unfamiliar command accidentally.

| Degree or purpose of guidance | Example instruction |
|---|---|
| Explicit command | Use `git restore` to discard the unstaged changes to `file1.txt`. |
| Desired operation | Discard the unstaged changes to `file1.txt`. |
| Practical goal | Your experimental changes to a project document did not work. Discard them without affecting staged changes or other files. |
| Conceptual reasoning | Predict what will happen to the working tree when you execute the following command. Explain your prediction. |

Use collapsible hints to bridge the gap between what the reader is expected to know and what the exercise requires. A hint should provide enough direction to make progress without unnecessarily revealing the solution.

### Across the tutorial

The following table describes a suggested emphasis for reviewing the exercises as a whole. It is not a quota or a requirement for each chapter. Adjust the balance according to the purpose of the chapter and the needs of the reader.

| Chapter or topic | Reinforcement | Application | Integration | Conceptual |
|---|---|---|---|---|
| Getting started | High | Low | Low | Low |
| Inspecting the commit history | High | Medium | Low | Low |
| Inspecting changes (`git diff`) | High | Medium | Low | Medium |
| Undoing changes | Medium | High | Low | Medium |
| Branching and merging | Medium | High | Medium | High |
| Remotes | Medium | High | High | High |
| Part II chapters | Medium | High | High | Varies |
| Technical appendices | Medium | Low | Low | High |

Early Part I exercises should establish familiarity with the command-line workflow and fundamental Git operations. As the tutorial progresses, readers should increasingly decide what to do, interpret more complex repository states, and combine previously introduced skills.

Part II chapters are intended to be largely self-contained given knowledge of Part I. Do not assume knowledge of another Part II chapter unless that dependency is stated and justified. Similarly, do not make an exercise depend on material in an optional appendix unless the prerequisite is explicit and appropriate.

Technical appendices, particularly those on Git references and the staging area, may emphasize conceptual understanding and controlled experiments over practical scenarios.

Encourage independent use of the documentation progressively. Tasks deliberately asking readers to discover a command or option are appropriate when they have been introduced to the relevant documentation and given a sufficiently clear goal. They need not be restricted to commands already demonstrated in the tutorial.

## 5. Exercise structure and wording

Follow the established presentation conventions in the tutorial. Keep the structure appropriate to the exercise rather than forcing every exercise into the same template.

### Titles and introduction

- Use `## Exercises` as the section heading and place it after the chapter summary, where a summary is present.
- Use numbered level-three headings for individual exercises, for example `### Exercise 1 - Inspect the commit history`, even when the chapter contains only one exercise.
- Number exercises within each chapter and give each a concise, informative title that reflects its objective or task. Use the form `### Exercise 2 (optional) - Descriptive title` for optional exercises.
- Introduce the exercise with a short description of its purpose or scenario when this helps the reader. A separate statement of the learning objective is not necessary if the title and task already communicate it clearly.
- Mark optional exercises or tasks explicitly when they are genuinely optional; do not make essential learning objectives optional merely because they are challenging.

### Repository setup

Distinguish repository setup from the task being practiced.

If creating the repository is part of the learning objective, let the reader perform the setup using instructions and an appropriate solution. If the setup is incidental to the objective, provide the necessary commands directly so the reader can concentrate on the task. Avoid repeating a large setup for individual questions that can share a clearly defined repository state.

Use a new repository for each independent practical exercise by default. When an exercise depends on an earlier exercise, state the dependency and make the required starting state clear. Conceptual exercises may not need a repository at all.

### Steps and questions

- Divide multi-stage exercises into numbered steps, using the existing bold step-label convention. Give steps descriptive labels when these help readers navigate a longer practical exercise.
- Use numbered questions for independent conceptual questions, and use bullets for related questions within a step where appropriate.
- State tasks directly using clear instructions. Distinguish between actions to perform, questions to answer, and observations to make.
- State whether the reader should use a specific command or independently determine an appropriate command.
- Make the intended outcome and relevant constraints clear without inadvertently revealing the solution.
- Where reasoning is important, ask the reader to explain why an outcome occurs rather than merely report the output.
- Specify whether questions and steps are independent or cumulative when there is any ambiguity.
- Ask readers to inspect the repository state when doing so supports the learning objective. Avoid adding verification commands mechanically after every operation.

### Hints and solutions

Use the existing collapsible Quarto callouts. Place hints after the relevant task and before its solution. Place solutions immediately after the question or group of related questions to which they apply, or after the whole exercise when revealing intermediate answers would undermine the task.

The following illustrates the existing source conventions; the content is deliberately abbreviated.

```markdown
### Exercise 1 - Discard unwanted changes

You have made experimental changes to a project document that you do not want to keep.

<b>1. Set up a repository.</b>

[Setup instructions]

<b>2. Discard the changes.</b>

Discard the unstaged changes to the document.

::: {.callout-tip title="Hint" collapse="true" icon="false"}

[Hint, if needed]

:::

::: {.callout-note title="Solution" collapse="true" icon="false"}

[Commands and explanation]

:::
```

## 6. Technical conventions

- Use the command-line interface and Git Bash as the standard working environment. Do not require a GUI, editor integration, or programming language to solve ordinary Git exercises. Exercises in the GitHub chapter may explicitly ask readers to explore the web interface when that is the objective.
- Use only Bash commands and constructs that readers are expected to know from the tutorial and its Git Bash appendix. Avoid advanced shell constructs or tools introduced solely to make setup code shorter, such as `sed`, `seq`, or `echo -e`.
- Prefer porcelain Git commands for ordinary tasks. Low-level commands and inspection of internal files are appropriate in technical appendices when directly relevant to the subject.
- Use commands and options available in the tutorial's supported Git environment, and follow the tutorial's configuration assumptions. Use `git init` for ordinary repository creation, following the initial branch naming assumption in the Preface.
- Use unique and consistent names for exercise directories, such as `ex01-getting-started` or `ex02-git-references`, following the existing chapter-specific naming convention. Create repositories in the home directory or another clearly specified safe location.
- Provide deterministic file contents, relevant commit messages, branch names, and instructions wherever a particular repository state is required. Do not expect commit IDs, timestamps, or other environment-dependent output to be identical to those in the tutorial.
- Keep exercises reproducible and easy to repeat. If resetting or cleaning up is necessary, provide safe instructions or tell the reader to start again in a fresh exercise directory. Do not encourage deleting or modifying existing personal repositories.
- Prefer local remotes and simulated collaborators where sufficient. Clearly identify external accounts, authentication, network access, and cleanup requirements where actual remote services are part of the exercise. Use disposable test repositories for potentially destructive operations.
- Do not introduce Git commands or concepts before the reader is expected to know them, except in explicit documentation-discovery tasks or when sufficient guidance is provided for incidental setup.
- Present terminal commands, output, file contents, and diagrams using the established conventions of the tutorial and the relevant style guides. Use the diagram style guide for any exercise figures.
- Verify every practical exercise and its solution by executing the commands from the stated starting state. Check that the resulting repository state and displayed output support the intended learning objective. Verify conceptual questions against Git's behavior and state any simplifying assumptions.

## 7. Solutions

A solution is a learning resource, not merely an answer key. Match the level of detail to the objective and the reader's expected knowledge at that point in the tutorial.

| Exercise type | Emphasis of the solution |
|---|---|
| Reinforcement | Correct commands, relevant output, and brief explanations of the operations or resulting states. |
| Application | An appropriate approach and why it achieves the desired result under the stated constraints. |
| Integration | A coherent sequence of operations, the reasoning behind important decisions, and verification of the final result. |
| Conceptual | Clear reasoning about Git's behavior, including the relevant repository state or relationships. Commands or diagrams may support the explanation but are not always necessary. |

- Answer every question explicitly and address all constraints in the task.
- When an exercise or step contains multiple questions, generally address them in the same order in the solution. Make it easy for readers to identify the answer to each question. Combine closely related answers when doing so improves the explanation.
- In longer conceptual exercises with several related questions, consider numbering the questions and using matching numbered headings in a single collapsible solution for each group. Give each heading a short description of the topic it addresses. Restart numbering for each group. If a short explanation answers the questions clearly, keep it together without separate headings.
- Show commands in executable order using the exercise's actual filenames, branches, and repository state. Do not require additional unstated setup.
- Include output where it helps the reader verify a result or interpret Git's behavior. Omit irrelevant or repetitive output when it adds no learning value.
- Explain why the result follows when reasoning is part of the learning objective. Avoid repeating explanations from the chapter in full when a brief explanation is sufficient.
- Acknowledge alternative valid approaches when they are useful to the reader. It is not necessary to list every possible command or solution.
- Do not treat incidental differences, such as different commit IDs, valid commit messages, or equivalent command sequences, as incorrect unless exact values are required by the task.
- Use hints to support independent work and keep solutions collapsed by default.

## 8. Reviewing exercises

Review exercises at three levels. A well-designed individual exercise does not necessarily imply that the chapter or tutorial has a well-designed set of exercises.

### Individual exercise

- [ ] Does the exercise have a clear learning objective and an appropriate primary exercise type?
- [ ] Does the task actually assess or develop that objective?
- [ ] Is the level of realism appropriate? Would more or less context improve the exercise?
- [ ] Does the exercise avoid unnecessary Bash, programming, setup, and domain-specific complexity?
- [ ] Is the degree of guidance appropriate, without revealing decisions the reader should make independently?
- [ ] Are the instructions, assumptions, prerequisites, and starting repository state clear?
- [ ] Can the task and solution be reproduced safely in the expected environment?
- [ ] Are the commands, output, conceptual explanations, and solution technically correct and consistent?
- [ ] Do the formatting, terminology, and illustrations follow the tutorial's conventions?

### Chapter

- [ ] Do the exercises collectively address the most important skills and concepts introduced in the chapter?
- [ ] Is there a suitable balance of exercise types for the chapter's purpose?
- [ ] Is there a sensible progression of difficulty and independence?
- [ ] Is repetition intentional and useful, rather than redundant?
- [ ] Are essential tasks distinguished from optional extensions?
- [ ] Does the set contain a manageable amount of setup and work relative to its learning value?

### Tutorial

- [ ] Do the exercises collectively develop command proficiency, practical judgment, independent problem-solving, and conceptual understanding?
- [ ] Does the degree of guidance gradually decrease where appropriate as readers acquire more experience?
- [ ] Are there sufficient opportunities to apply Git in recognizable practical and collaborative settings?
- [ ] Are fundamental skills revisited often enough to consolidate them?
- [ ] Are technical and conceptual topics supported by appropriate reasoning exercises?
- [ ] Are exercises consistent with chapter ordering, prerequisites, and the intended self-contained nature of Part II chapters?
- [ ] Is there unnecessary duplication, or are there important gaps in the progression of exercises?

During a systematic review, classify each existing exercise by its primary learning objective and assess its contribution to the chapter and tutorial before proposing changes. Prioritize revisions that address a concrete pedagogical weakness or improve transfer to real work. Retain effective exercises, including generic reinforcement exercises, rather than rewriting them merely for uniformity.

Revise this guide when future exercise design or review reveals a principle or convention worth applying throughout the tutorial.
