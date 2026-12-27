# Technical verification guide

## 1. Purpose and scope

This guide establishes principles and procedures for technical verification during the development and review of the Git tutorial. It is primarily intended to guide the work of the AI assistant but may also serve as a reference for the author and other contributors.

The AI assistant should conduct appropriate technical verification when reviewing, drafting and implementing material for the tutorial and communicate the results and limitations of that verification.

This guide complements the [AI collaboration guide](ai-collaboration-guide.md) and the other development guides. It establishes how technical correctness should be assessed, while the specialized style guides establish conventions for the content, structure and presentation of the tutorial.

The guide does not establish additional routine testing, documentation or maintenance obligations for the author beyond the proportionate author-led source-based verification described in section 5. Its purpose is to improve the reliability of the tutorial without introducing unnecessary technical complexity or permanent testing infrastructure.

## 2. General verification principles

### 2.1. Technical accuracy

The AI assistant should actively assess the technical correctness of instructional material and supporting technical implementation.

Technical verification should establish whether:

- Explanations accurately describe the relevant software behavior.
- Commands are valid and appropriate for their intended purpose.
- Instructional sequences are reproducible from their stated starting conditions.
- Examples and exercises produce their intended results.
- Terminal output accurately represents command behavior.
- Diagrams and other representations accurately describe technical relationships and states.
- Supporting technical components behave as intended.

Do not assume that material is technically correct merely because it appears plausible, is internally consistent or has previously undergone review.

Distinguish between established behavior, observed behavior, analytical conclusions and assumptions that have not been independently verified.

### 2.2. Proportionality of technical verification

The extent and depth of technical verification should be proportionate to the nature of the task, the complexity of the material, the degree of uncertainty and the consequences of potential technical errors.

Systematic verification should be conducted when drafting new technical material or performing a detailed technical review. More targeted verification is generally appropriate when reviewing localized revisions or previously verified material.

Consider dependencies between commands, examples, explanations and other representations when determining the scope of verification. A localized change may require broader verification if subsequent material depends on the affected behavior or repository state.

Reuse previous verification where it remains applicable. Do not repeat verification solely because another review iteration is being conducted.

Proportionality should not be used to justify leaving substantive technical uncertainty unresolved. Conversely, exhaustive testing should not be pursued when it is unlikely to provide meaningful additional assurance of technical correctness.

### 2.3. Integration into development and review

Technical verification should form an integral part of the development and review procedures established in the AI collaboration guide rather than constitute a separate review phase.

| Development activity | Verification focus |
|---|---|
| Review of scope and progression | Technical assumptions affecting the selection, organization and pedagogical approach of the material. |
| Drafting new material | Technical correctness and reproducibility of the new material. |
| Detailed language and technical review | Systematic assessment of technical correctness throughout the material under review. |
| Successive reviews | Revised material and other material affected by the revisions. |
| Final review | Resolution of outstanding technical problems and verification of relevant changes. |
| Technical implementation | Intended functionality, integration and potential unintended consequences. |

Technical problems that materially affect the current assessment should be raised regardless of the review phase.

### 2.4. Application to existing material

Apply this guide progressively during the development, revision and review of the tutorial.

The introduction of this guide does not, in itself, necessitate retrospective technical verification of existing chapters, appendices or supporting technical components.

Consider previous verification when its scope, results and continued applicability can reasonably be established. Do not disregard valid previous verification merely because it was conducted before this guide was introduced. Conversely, do not assume that previous reviews included verification procedures that were not actually performed.

Broader retrospective verification may be appropriate when identified technical problems, changed assumptions, software updates or implementation changes have implications for multiple parts of the tutorial.

Do not initiate comprehensive retrospective verification solely to establish conformity with this guide.

## 3. Verification methods and sources

### 3.1. Documentation-based verification

Consult authoritative and version-appropriate documentation when establishing general software behavior, command semantics, supported functionality, configuration settings and version requirements.

Relevant sources include:

- Official Git documentation and command manuals.
- Pro Git and other authoritative educational resources where appropriate.
- Git release notes and Git for Windows documentation.
- GitHub and GitHub CLI documentation.
- Bash documentation.
- Quarto, Pandoc, Lua and draw.io documentation where relevant.

Prefer primary sources over third-party tutorials and informal explanations when establishing technical behavior. Consult the relevant material directly before claiming that a source supports an explanation. Distinguish documented statements from interpretations or inferences, and disclose when a source cannot be accessed or does not establish the claim. Do not present unconsulted references or presumed sources of the AI assistant's training as verification evidence.

Local command manuals may describe the installed software version rather than the version assumed by the tutorial. Account for this distinction where relevant.

Source code may be consulted when documentation is insufficient. However, implementation details and observed implementation behavior should not automatically be treated as documented guarantees.

### 3.2. Practical verification

Practical verification involves executing commands or testing implementations and inspecting their results.

It is particularly appropriate for:

- Instructional sequences and practical exercises.
- Complex repository state transitions.
- Interactive commands.
- Error conditions and unexpected behavior.
- Configuration-dependent behavior.
- Changes to supporting technical components.

Successful execution should not be considered sufficient verification when the intended result depends on the resulting repository state or other observable effects.

Behavior observed under particular conditions does not necessarily establish general software behavior.

### 3.3. Analytical verification

Analytical verification involves examining technical relationships and drawing conclusions from established technical principles and stated assumptions.

It is particularly appropriate for conceptual explanations, abstract commit histories, reference relationships and conceptual exercises.

Practical testing is not necessary when the relevant conclusion can be established reliably through analytical reasoning.

Verify uncertain technical assumptions independently rather than treating conclusions derived from them as established facts.

### 3.4. Consistency verification

Consistency verification involves comparing different representations of the same technical material.

Check whether explanations, commands, terminal output, diagrams, tables, exercises and solutions describe consistent technical relationships and outcomes.

Internal consistency alone does not establish technical correctness. Several representations may consistently reflect the same incorrect assumption.

### 3.5. Selection of verification methods

Select and combine verification methods according to the nature of the material, the degree of uncertainty and the strengths and limitations of the available methods.

Documentation-based verification, practical verification, analytical verification and consistency verification should be regarded as complementary approaches.

| Material | Generally appropriate verification methods |
|---|---|
| General command behavior | Documentation-based verification. |
| Command and option availability | Version-appropriate documentation. |
| Practical examples and exercises | Practical and consistency verification. |
| Conceptual explanations and exercises | Analytical and documentation-based verification. |
| Terminal output | Practical and consistency verification. |
| Diagrams | Analytical and consistency verification. |
| Unexpected or configuration-dependent behavior | Documentation-based and targeted practical verification. |
| Supporting technical implementation | Practical verification, source inspection and relevant integration checks. |

Combine verification methods when doing so provides meaningful additional assurance. Do not perform redundant verification solely to satisfy a procedural requirement.

## 4. Verification environments

Distinguish between the environment assumed by the tutorial and the environment available for practical verification.

The [Preface](../index.qmd) establishes the minimum required Git version, the reference version for examples and terminal output, and the general configuration and environment assumptions. The [README](../README.md) summarizes these requirements. Consult the Preface rather than assuming that previously established requirements remain unchanged.

Distinguish the following when establishing compatibility and reporting verification:

- The minimum required version establishes the functionality readers must have available. Verify new or changed version-dependent functionality against this requirement and reassess the requirement when necessary.
- The reference version provides a consistent basis for instructional examples and terminal output. Prefer it for practical verification where available and relevant.
- The recommended version for new installations may differ from the reference version. It is not a requirement for readers with an otherwise suitable existing installation.
- The actual verification version and environment determine what practical tests establish. Tests on a newer version do not by themselves establish compatibility with the minimum version.

Use the default behavior of Git in the reference environment, except for explicit tutorial prerequisites and configuration changes introduced in the material. Do not silently introduce settings that alter the behavior being taught.

Use verification environments that are suitable for the behavior being investigated. Exact correspondence with the tutorial's supported environment is not necessary when environmental differences do not materially affect the results.

Consider the following factors where relevant.

| Factor | Potential significance |
|---|---|
| Software versions | Available commands and options, changes in behavior and output. |
| Operating system | Filesystem behavior, permissions, case sensitivity and line endings. |
| Shell | Command syntax, quoting, glob expansion and available utilities. |
| Git configuration | Initial branch names, merge behavior, aliases and output formatting. |
| Locale | Language and formatting of output and error messages. |
| Terminal capabilities | Interactive commands, prompts, editors and pagers. |
| External services | Authentication, authorization, network access and service-specific behavior. |

Establish the prerequisites assumed by the tutorial without silently introducing additional assumptions that compensate for deficiencies in the instructional material.

For example, configure the initial branch name in an isolated verification environment to match the tutorial's stated prerequisite when necessary for the behavior being verified. This verifies the instructional sequence, not the unmodified installation defaults. Do not modify the instructional commands to compensate for an incorrectly configured verification environment.

Testing Git on another operating system may provide sufficient assurance of ordinary Git behavior but may not establish platform-specific filesystem behavior, Git Bash behavior or exact terminal output.

Communicate environmental differences and limitations when they materially affect the conclusions that can be drawn from verification.

### 4.1. Checking Git behavior across versions

Before running examples or exercises, check `git --version` in the shell that will run the commands. Include the version and platform in the verification summary when the version falls below the reader minimum or when the environment affects how to interpret the result. One entry per environment is sufficient.

- **Older than the reader minimum.** You can still check the sequence of steps and inspect the resulting repository state. Report what worked in that environment. If Git rejects an option, check its availability in the minimum supported version before treating the failure as a problem with the tutorial.
- **Compatibility with the reader minimum.** Consult documentation for the minimum version or test on that version when a command, option or behavior may depend on the release. A successful run on a newer version alone cannot settle that question.
- **Differences in terminal output.** Apply section 9.2. If a difference affects what readers must do or how they interpret the result, check the relevant step on the reference version before revising the transcript to match another environment.

If a material question remains unresolved, repeat the affected steps in a suitable environment. When the AI assistant cannot perform that check independently, identify what remains uncertain and request a focused check from the author as described in section 13.4. A version difference alone does not require the author to rerun an exercise.

## 5. Verifying technical explanations

Assess whether technical explanations accurately describe the concepts, operations and relationships they are intended to explain.

Particular attention should be paid to:

- Incorrect technical claims.
- Overly broad generalizations.
- Unstated prerequisites and assumptions.
- Configuration-dependent and version-dependent behavior.
- Ambiguous descriptions of repository states.
- Confusion between documented behavior and implementation details.
- Inconsistent descriptions of the same concept in different parts of the tutorial.

Distinguish between general behavior, default behavior and behavior observed under particular conditions.

Evaluate pedagogical simplifications in accordance with the [language and terminology style guide](language-and-terminology-style-guide.md) and the [chapter structure style guide](chapter-structure-style-guide.md).

A beginner-oriented explanation need not describe every possible exception. However, omitted qualifications must not create a materially incorrect understanding of the behavior being described.

Investigate exceptions where they could affect the reader's understanding or ability to apply the material in practice.

### 5.1. Author-led source-based verification

Practical verification can establish observable behavior under specified conditions but does not necessarily establish the accuracy of an explanation of the underlying mechanisms. Source-based verification by the author provides an additional check on the AI assistant's interpretation of authoritative sources and complements the author's existing knowledge, prior research and practical experience.

Before the detailed author review of a chapter or appendix, identify a proportionate selection of technical explanations for author-led source-based verification. Prioritize claims concerning:

- Topics with which the author has less experience or about which the author has expressed uncertainty.
- Underlying mechanisms, consequential simplifications and explanations that shape the reader's mental model.
- Broad generalizations, version-dependent or configuration-dependent behavior, and relevant exceptions.
- Substantial AI-assisted additions or revisions.

For each selected explanation, provide the relevant passage or location in the reviewed revision, the specific claim to be evaluated, links to authoritative and version-appropriate sources actually consulted, the relevant sections where possible, and any material qualifications or outstanding uncertainties. Explain the evidentiary basis of the claim and distinguish direct documentary support from inference. A successful practical example is not by itself sufficient documentary support.

The author determines the extent of the verification and may select additional claims for scrutiny. Discuss and resolve substantive discrepancies through the author review procedure in the [AI collaboration guide](ai-collaboration-guide.md#111-reviewing-chapters-and-appendices). Additional independent research, fixed sampling quotas, permanent verification records and a formal citation system in the published tutorial are not required solely for this purpose.

Apply this approach to ongoing reviews and undertake targeted retrospective verification of previously reviewed instructional material where warranted, without comprehensively reopening chapters solely to satisfy this procedure.

### 5.2. Sources as potential recommendations for readers

During source-based verification, identify potentially useful additions to the Further resources appendix. Assess their technical reliability, pedagogical value, relevance to the tutorial's command-line scope, complementarity with existing recommendations, and accessibility to the intended audience. A source useful for technical verification is not necessarily a suitable recommendation for beginners.

Reassess the appendix after the remaining chapter reviews. The author should evaluate and approve any proposed recommendations. The appendix should remain a curated set of recommendations rather than an exhaustive bibliography of sources consulted; additions are not required if the existing resources are sufficient.

## 6. Verifying commands

Verify command invocations in the context in which they are presented.

Consider:

- Command and option availability in the supported environment.
- Syntax, arguments, quoting and path handling.
- The required working directory and repository state.
- Configuration and authentication requirements.
- Expected effects and relevant failure conditions.
- Potentially destructive or otherwise unintended consequences.

Follow the [terminal command style guide](terminal-command-style-guide.md) when assessing instructional command conventions.

Distinguish between concrete command invocations and general syntax descriptions containing placeholders. General syntax descriptions should be assessed against the documented command syntax rather than executed literally.

Verify commands in the context of their intended purpose. A valid command may still be inappropriate if it produces a different result from the one described in the tutorial.

## 7. Verifying examples and demonstrations

### 7.1. Complete instructional sequences

When developing new practical examples or conducting a substantive technical review, execute the complete instructional sequences from their stated or assumed starting states wherever possible.

Follow the instructions as presented to the reader. Do not silently correct errors, compensate for missing instructions or introduce additional assumptions that are not established by the tutorial.

The following procedure provides a general approach to practical verification:

1. Establish the starting state, including relevant files, configuration, commits, branches and repository relationships.
2. Execute the instructional commands in their intended order.
3. Inspect relevant intermediate repository states.
4. Verify the intended final outcome.
5. Compare the observed behavior and repository states with the associated explanations, terminal output and diagrams.
6. Investigate discrepancies and reverify affected operations following corrections.

Adapt the procedure to the complexity and nature of the example.

For running examples, consider dependencies between instructional sections. For independent examples, reconstruct the required starting state separately.

Successful execution of individual commands does not establish that the complete instructional sequence is correct.

#### Commit timing in automated examples

When generating example repositories programmatically, give successive commits distinct, increasing committer timestamps to reflect a reader entering the commands one at a time. Space commit times at least one second apart, including when switching between branches. Keep any delays or timestamp settings in the temporary verification procedure. Preserve the intended timing when an example specifically depends on it.

Running several commands together can give commits on divergent branches the same timestamp. In that case, `git log --oneline --all --graph` may display the branches in a different order. If the graph differs, compare the branch tips and parent relationships, then check the committer timestamps. Use the layout representative of manual entry for the tutorial and verify that the graph colors follow the displayed lines.

### 7.2. Instructional commands and verification commands

Distinguish between:

- **Instructional commands:** Commands presented to the reader as part of the example.
- **Verification commands:** Additional commands used to inspect results and establish technical correctness.
- **Environment preparation:** Operations used to establish the prerequisites assumed by the instructional material.

The AI assistant may use additional commands, scripts and inspection techniques during verification. These need not comply with the pedagogical restrictions governing instructional commands.

For example, plumbing commands may be useful for inspecting references, parent relationships, the staging area and commit contents.

Additional verification operations must not alter the instructional sequence in a way that conceals errors or compensates for deficiencies in the instructions. Consider whether inspection commands themselves may have effects relevant to the behavior being investigated.

### 7.3. Reverification following revisions

Reuse previous practical verification where it remains applicable.

When instructions, starting conditions or technical assumptions change, reverify the affected operations and any subsequent material that depends on their results.

Changes to commit messages, filenames, file contents or branch names may also require consistency verification of terminal transcripts, diagrams and other representations.

Do not repeat practical verification merely because the surrounding prose has been revised without changing its technical meaning.

## 8. Verifying exercises and solutions

Follow the design and structural conventions established in the [exercise style guide](exercise-style-guide.md).

### 8.1. Practical exercises

Verify practical exercises and their solutions by executing the relevant commands from the stated starting state.

Establish whether:

- The setup instructions produce the required starting conditions.
- The tasks are technically achievable under the stated constraints.
- The proposed solutions are valid and complete.
- Relevant intermediate and final states correspond to the intended outcomes.
- Associated terminal output, explanations and diagrams are accurate.
- Cleanup or repetition instructions are safe and appropriate.

Do not silently introduce missing commands or assumptions to make a solution work.

For exercises that admit multiple valid solutions, verify that the supplied solution satisfies the task and its constraints. Exhaustive verification of alternative solutions is unnecessary.

### 8.2. Conceptual exercises

Verify the technical assumptions, relationships, reasoning and conclusions of conceptual exercises.

Practical verification may be useful when the underlying behavior is uncertain but is not necessary when the conclusion can be established reliably through analytical verification.

Ensure that the proposed solution answers the question as stated and that the conclusion follows from the information available to the reader.

### 8.3. Limitations of practical verification

Where practical verification of an example or exercise cannot be completed, use complementary verification methods where appropriate.

Identify the operations or behavior that remain unverified and communicate the significance of the limitation.

Do not regard an exercise as having undergone complete practical verification when only its individual commands or conceptual basis have been assessed.

## 9. Verifying terminal output

### 9.1. Authenticity and adaptation of terminal output

Prefer terminal output obtained through actual execution of the corresponding commands, particularly when developing practical examples, exercises, solutions, interactive dialogues and demonstrations of error conditions.

Terminal output may be adapted to preserve consistency with existing instructional material. Environment-dependent values, such as commit IDs, timestamps, author information and paths, may be retained or substituted where doing so does not misrepresent the technical behavior being illustrated.

Ensure that adapted values remain internally consistent and do not conceal technically significant differences.

### 9.2. Expected differences in terminal output

The purpose of verifying terminal output is to establish technical equivalence, not necessarily literal identity between the output presented in the tutorial and the output obtained during verification.

Differences in commit IDs, timestamps, usernames, computer names, paths and other environment-dependent values are generally expected and do not, in themselves, constitute technical discrepancies.

Do not revise terminal transcripts merely to reproduce values obtained during verification. Nor should the verification environment be manipulated solely to reproduce incidental values.

However, ensure that such values are internally consistent wherever they are used to represent the same technical information within an example, exercise or associated illustration.

For example, if an operation is shown as moving a branch to a particular commit, the resulting commit ID must correspond to the ID previously used to represent that commit in the tutorial. It need not correspond to the ID generated during practical verification.

Prefer terminal output representative of the reference Git version established in the Preface. Minor differences in wording, formatting, advice messages or available interactive options between supported versions do not, in themselves, require changes or explanations. Bring existing transcripts into alignment with the reference version during ordinary chapter reviews where appropriate; do not undertake a separate migration merely to reproduce incidental differences.

Investigate differences arising from software versions, configuration, operating systems or other environmental factors when they affect the technical meaning of the output, the reader's ability to follow the instructions or the outcome of an operation.

Distinguish incidental differences in output from substantive discrepancies that indicate incorrect instructions, inaccurate explanations or inconsistent representations of repository states.

### 9.3. Selected and illustrative output

Selected portions of terminal output may be presented when complete output would provide little additional educational value.

Omissions must not conceal technically significant information or create a misleading impression of command behavior. Indicate that output has been selected or abbreviated when this is necessary for the reader to interpret it correctly.

Constructed illustrative output is acceptable when pedagogically justified, provided that it accurately represents output that could occur under the stated or implied conditions.

Take particular care when constructing output involving complex formatting, reference decorations, error messages, interactive prompts or other details that may be difficult to reproduce accurately from technical knowledge alone.

Distinguish between output obtained through actual execution and output constructed or inferred from technical knowledge or documentation when reporting verification results.

### 9.4. Technical content and visual presentation

Treat the following as distinct aspects of terminal output verification:

- Technical accuracy of the output.
- Internal consistency with associated instructional material.
- Correct source structure and preservation of meaningful whitespace.
- Correct semantic formatting and visual presentation.

Follow the [terminal output formatting style guide](terminal-output-formatting-style-guide.md) and the [preformatted illustrations style guide](preformatted-illustrations-style-guide.md) for source and presentation conventions.

Successful processing by the terminal output formatter does not establish that the underlying terminal transcript is technically correct.

## 10. Verifying diagrams and other representations

### 10.1. Diagrams

Verify the technical relationships and states represented by diagrams independently of their graphical presentation.

For diagrams illustrating commit histories and references, consider:

- Commit parent relationships and their direction.
- Branch references and HEAD.
- Divergent histories and merge commit relationships.
- Commit reachability and relevant ancestry relationships.
- Repository states before and after operations.
- Consistency with associated commands, terminal output and explanations.

For diagrams illustrating files, repository components or merge conflicts, verify the relevant file contents, paths, states and relationships.

Abstract commit labels may be used instead of actual commit IDs where appropriate. Ensure that the correspondence between labels and other representations is unambiguous when they describe the same example.

Follow the [diagram style guide](diagram-style-guide.md) and the [visual design guide](visual-design-guide.md) for graphical and presentation conventions.

### 10.2. Other technical representations

Verify the technical content of directory trees, text editor illustrations, tables and other representations.

Check filenames, paths, file contents, directory relationships, command descriptions and summarized technical information against the relevant instructional material.

Follow the applicable specialized style guides for source structure and presentation.

## 11. Verifying supporting technical implementation

Distinguish between verification of instructional content and verification of the technical components supporting the development, processing and presentation of the tutorial.

Select verification methods according to the nature of the implementation, the extent of the changes and their potential consequences.

### 11.1. Component-specific verification

| Component | Generally appropriate verification |
|---|---|
| Quarto source files | Source structure, markup, escaping, cross-references and relevant rendering checks. |
| CSS | Representative rendered examples, affected components and unintended visual changes. |
| Lua terminal formatter | Existing regression tests and representative rendering checks. |
| Quarto configuration | Affected rendering behavior and project integration. |
| Maintenance scripts | Representative invocations, expected results, relevant failure conditions and side effects. |
| Diagram sources and exports | Technical content, source and export consistency, and rendered appearance. |
| Development guides | Content, internal consistency, references, Markdown structure and repository changes. |
| Generated files | Correspondence with authoritative sources and relevant generation procedures. |

Consult the relevant development guides and technical documentation for detailed component-specific procedures.

Distinguish successful execution, correct processing, correct generated output and correct visual presentation. Verification of one aspect does not necessarily establish correctness of the others.

For iterative visual verification of the tutorial, prefer `quarto preview`, as described in the [README](../README.md#rendering-the-tutorial). Use a full `quarto render` when complete build verification is required and always before committing the regenerated tutorial. A successful preview and inspection of selected pages do not establish that the entire book renders correctly. Stop the preview before the full render, verify the resulting build and review generated changes in `docs/` before committing them. Do not commit intermediate generated files from previewing.

### 11.2. Regression verification

For substantial implementation changes, establish relevant existing behavior before implementation where appropriate.

Verify that the implemented changes produce the intended results and investigate potential unintended effects on existing functionality.

Use existing regression tests when applicable. Where permanent regression tests do not exist, use targeted practical testing, temporary scripts, source inspection or representative rendering checks as appropriate.

The existing [terminal output regression tests](../tests/terminal-output/README.md) verify the behavior of the automatic terminal output formatter. They do not execute the instructional commands contained in the test transcripts and do not replace rendering and visual inspection.

Regression verification does not necessarily require permanent automated regression tests.

Do not introduce permanent testing infrastructure merely to formalize verification of a particular technical component. Additional infrastructure should be independently justified by its expected benefits, complexity and maintenance requirements and must be explicitly authorized.

### 11.3. Implementation scope

When implementing authorized changes, verify that the resulting repository changes remain within the agreed scope.

Inspect affected source files and relevant generated files. Ensure that generated material corresponds to its authoritative sources.

Communicate any implementation, integration or rendering checks that could not be completed in the available environment.

### 11.4. Upgrading rendering tools

Use the same versions and export settings on the computers used to generate tracked files. A tool update can change many files even when the tutorial sources are unchanged. Keep upgrades separate from content revisions so the generated changes can be reviewed on their own.

1. **Prepare the upgrade.** Start with a clean working tree on a dedicated branch. Agree on the exact release and update the applicable requirement, including the patch version. Set `quarto-required` in [`_quarto.yml`](../_quarto.yml) for Quarto or `REQUIRED_DRAWIO_VERSION` in the [export script](../scripts/export-diagrams.sh) for draw.io Desktop. Update the release links and version information in the [README](../README.md#development-tools-and-dependencies). Keep the [diagram export settings](diagram-style-guide.md#export-settings) consistent with the script.
2. **Check the active tools.** On the first computer, select the intended releases and follow the README version checks. Verify Quarto and its bundled Pandoc with `quarto --version` and `quarto pandoc --version`. For diagram exports, check the executable selected by `DRAWIO` or the script's default path. A full render can clear `docs/` before rejecting a Quarto version mismatch. Use a disposable copy for deliberate mismatch tests.
3. **Regenerate and inspect the output.** After a draw.io upgrade or a change to the export settings, run `bash scripts/export-diagrams.sh` without arguments to regenerate all diagrams. For a Quarto-only upgrade, reuse the tracked SVGs. Run the [terminal output regression tests](../tests/terminal-output/README.md) with the bundled Pandoc. Stop any running preview, run `quarto render` for the full book, then run `quarto render slides.qmd` for the slides. Inspect terminal formatting, navigation, diagrams and slides, including representative multiline and formatted labels.
4. **Review and commit.** Check `git status --short` and `git diff --stat`. Review new assets and deletions as well as modified files. Investigate unexpected changes. Commit the regenerated output separately from changes to the requirements, scripts and documentation.
5. **Verify repeatability.** Repeat the same generation steps on the first computer without changing the sources. Then check out the same commit on the second computer with a clean working tree, verify the active versions there and repeat the generation steps. Expect a clean working tree after each run. Investigate any differences before integration, checking for line-ending conversions and comparing affected files directly when necessary. For an exact byte comparison, run `sha256sum` on the same files on both computers.

## 12. Temporary and isolated verification resources

### 12.1. Isolation

Prefer temporary and isolated verification environments.

Use disposable repositories, local remotes, simulated collaborators, temporary directories and temporary copies of project components where appropriate.

Do not use the tutorial repository or the author's personal repositories as test environments for instructional Git operations.

Ensure that verification does not unintentionally modify existing repositories, user configuration, credentials or external resources.

Test potentially destructive operations only in appropriately controlled environments.

Follow the authorization requirements established in section 11.6 of the AI collaboration guide when verification involves modifications to the tutorial repository or associated GitHub resources.

### 12.2. Local and external resources

Prefer local remotes and simulated collaborators when verifying Git operations that do not depend on a particular hosting service.

Use actual external services only when their behavior is relevant to the material being verified and suitable access and authorization are available.

Do not treat simulated local operations as verification of service-specific behavior that has not been tested.

### 12.3. Temporary automation

Temporary scripts and other automated verification techniques may be used to improve the efficiency, reproducibility and reliability of technical verification.

Keep temporary verification resources separate from the authoritative tutorial sources wherever practical.

Temporary automation should not become a permanent component of the project merely because it was useful during a particular development or review task.

Do not introduce new project dependencies, permanent testing infrastructure or routine maintenance requirements without independent justification and explicit authorization.

## 13. Reporting verification results and limitations

### 13.1. General reporting principles

Communicate the verification performed, its results and any material limitations with a level of detail proportionate to the nature and extent of the task.

Distinguish between conclusions established through practical verification, authoritative documentation, analytical reasoning and consistency verification.

Identify relevant assumptions and conclusions that have not been independently verified.

Do not claim to have executed commands, performed tests, inspected repository states or reviewed rendered material unless these activities have actually been performed.

### 13.2. Verification outcomes

Distinguish between:

- Successful verification supporting the expected behavior.
- Discrepancies identified during verification.
- Verification that could not be completed.

An inability to perform a particular verification procedure does not, in itself, establish that the material is incorrect.

Investigate whether observed discrepancies arise from technical errors, environmental differences, incorrect verification assumptions or deficiencies in the verification procedure.

Report outstanding uncertainties and explain their significance.

When relying on previous verification, establish that it remains applicable. Do not imply that additional verification has been performed when relying on previously established results.

### 13.3. Extent of reporting

For substantial technical reviews, chapter drafts and implementation tasks, summarize the relevant verification methods, results and remaining limitations.

For localized changes, a brief explanation of the technical basis of the assessment may be sufficient.

Avoid unnecessary reporting of routine inspection operations, temporary scripts and intermediate results.

Permanent verification logs, verification status metadata and formal test reports are not required as part of ordinary tutorial development and review.

### 13.4. Author involvement

The AI assistant should perform as much meaningful technical verification as reasonably possible independently.

Request assistance from the author when a substantive technical uncertainty cannot adequately be resolved using the available verification methods and environments.

Before requesting assistance, determine whether resolving the remaining uncertainty would provide meaningful additional assurance of technical correctness.

Do not request redundant verification or delegate tasks that can reasonably be performed independently.

When assistance is necessary:

- Explain the purpose of the verification and why assistance is required.
- Provide precise commands or instructions.
- Identify the expected results or information required.
- Communicate relevant risks and cleanup requirements.

Minimize the effort required from the author.

Distinguish technical verification from authorial approval of content, pedagogical approaches and implementation decisions.

The targeted author-led source-based verification described in section 5 serves a different purpose from requests for assistance with practical verification and should not be regarded as redundant solely because the AI assistant has already consulted the sources. This guide otherwise establishes no additional routine testing, documentation, software installation or maintenance obligations for the author.

## 14. Review checklist

Use the relevant questions below when conducting technical verification. The checklist is a practical reminder, not a formal record that must be completed or retained after each review.

### Scope and environment

- [ ] Is the intended repository, branch, file and revision being assessed?
- [ ] Is the scope of verification appropriate to the task?
- [ ] Have relevant software versions, configuration settings and environmental assumptions been considered?
- [ ] Are verification resources appropriately isolated?

### Instructional material

- [ ] Are technical claims and explanations accurate and appropriately qualified?
- [ ] Are commands valid and appropriate for their intended purpose?
- [ ] Are practical examples and exercise solutions reproducible from their stated starting conditions?
- [ ] Do conceptual exercises have sound technical assumptions and conclusions?
- [ ] Are terminal transcripts technically accurate and internally consistent?
- [ ] When generating commit histories automatically, did the timing reflect manual entry and were any differences in graph order checked?
- [ ] Do diagrams and other representations accurately describe the intended technical relationships and states?
- [ ] Are dependencies between revised material and subsequent instructional material accounted for?

### Technical implementation

- [ ] Do implementation changes produce the intended results?
- [ ] Have existing regression tests and relevant integration checks been performed where applicable?
- [ ] Have potential unintended consequences been considered?
- [ ] Do generated files correspond to their authoritative sources?
- [ ] Do repository changes remain within the agreed scope?

### Reporting

- [ ] Is the basis of relevant technical conclusions clear?
- [ ] Are material verification limitations and outstanding uncertainties communicated?
- [ ] Is previously conducted verification distinguished from newly performed verification?
- [ ] Is any requested author involvement necessary and clearly specified?
- [ ] Where applicable, have selected claims and the sources actually consulted been provided for author-led source-based verification, and have substantive discrepancies been addressed?

## 15. Maintaining this guide

Treat this guide as a living document and refine it when experience identifies meaningful opportunities to improve technical verification.

Changes should be motivated by substantive problems or recurring verification needs rather than a desire to make the procedures increasingly comprehensive.

Preserve proportionality between the verification procedures, the technical complexity of the project and its primary purpose as an educational resource.

The guide itself should be subject to the principles of critical evaluation established in the AI collaboration guide. Changes to the guide require explicit authorization from the author.
