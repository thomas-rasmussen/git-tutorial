# Discussion conclusions

This document summarizes eight discussions between the author and ChatGPT during Phase 4 of the development of [Working with AI](README.md).

The discussions were based on the author's [independent reflections](02-independent-reflections.md) and explored his experiences developing the Git tutorial, the lessons learned and their potential relevance to everyday research activities within clinical epidemiology.

ChatGPT prepared this summary based on the discussions. The examples of potential applications in research are intended to encourage further consideration and discussion. The author's practical experience with extensive AI-assisted development concerns the Git tutorial.

## 1. From proofreading to sustained collaboration

### Background

The development of the Git tutorial was prompted by repeated requests from colleagues for a 30-minute introduction to Git. The author felt that a short presentation might generate interest, but that learning to use Git independently would require a more extensive educational effort. The original ambition was to develop a one-day seminar accompanied by a comprehensive tutorial that colleagues could continue to use as a reference. Practical exercises and live demonstrations were central to the intended teaching approach from the beginning.

The author had previously developed educational resources that remained useful to colleagues after the associated teaching activities had concluded. He intended the Git tutorial to serve a similar purpose.

### Independent development

Before involving AI, the author had already spent considerable time independently developing the tutorial. He had extensive experience with Git and had established many of the fundamental characteristics of the project.

These included:

- The educational objectives.
- The intended audience.
- The overall scope and structure of the tutorial.
- The relationship between the tutorial and the seminar.
- The emphasis on practical exercises.
- The use of live demonstrations during teaching.
- The intention to develop a lasting educational resource.

Early drafts of most chapters had already been written, although they varied considerably in their level of completeness and refinement.

During this period, the author revisited existing educational resources and technical documentation concerning Git. He also deliberately allowed himself to explore subjects that were only indirectly related to the development of the tutorial. These included learning to use Vim and Neovim, investigating the configuration of Neovim using Lua, learning basic HTML and CSS and exploring whether JavaScript could be used to reproduce the appearance of colored terminal output in the tutorial. These investigations contributed to the author's understanding of several technologies that subsequently became relevant to the collaboration with AI.

The discussion raised an interesting question about how introducing AI earlier might have influenced this process. Had the author been able to delegate the implementation of technical solutions from the beginning, he might have had less motivation to investigate some of these subjects independently. Alternatively, access to AI might have allowed him to explore them in considerably greater depth.

The author has no basis for determining which of these outcomes would have been more likely. This also establishes an important limitation when interpreting the experiences described in this document. The author's experience primarily concerns introducing AI into an existing project with relatively well-established objectives, substantial preliminary development and considerable existing subject knowledge.

### Initial motivation for experimenting with AI

The author's original motivation for experimenting with AI was relatively modest. He wanted assistance identifying spelling and grammatical errors in chapters he had already written. He compared this decision to using the spellchecker in a word processor. Given the availability of a tool that could help identify errors, it seemed reasonable to take advantage of it.

At the same time, the author had considerable reservations about more extensive use of AI. He was concerned that delegating work to AI might result in him doing very little himself, learning less and potentially forgetting things he already knew.

The tutorial also provided an opportunity to experiment with AI under circumstances that differed considerably from those of his everyday research activities. The publicly available nature of the project allowed him substantially more freedom to explore different approaches to AI-assisted development.

### Initial experiences

The author's first interactions with ChatGPT involved supplying existing material and requesting language review and suggested improvements. He subsequently evaluated the suggestions and implemented the changes himself.

What immediately surprised him was ChatGPT's ability to consider an entire chapter in context. In addition to identifying spelling and grammatical errors, it identified some incorrect technical explanations and frequently suggested improvements to the precision and clarity of otherwise correct explanations. The ability to evaluate the technical contents of a chapter considerably exceeded the author's original expectations.

The author gradually began exploring additional applications of AI as he gained experience with its capabilities and limitations.

### Gradually developing confidence in AI

The author's willingness to delegate increasingly extensive tasks was largely influenced by his experience of evaluating previous contributions.

He initially involved AI in relatively limited tasks where he felt confident in his ability to assess the results. Positive experiences encouraged him to investigate whether AI could also contribute to other aspects of the project. This process allowed him to gradually develop experience with AI while retaining control over the extent of its involvement.

The discussion also identified a potential risk associated with developing confidence in this manner. Demonstrated competence in one area may encourage a user to place greater confidence in recommendations concerning another area where that confidence has yet to be justified. For example, an AI assistant that performs exceptionally well when reviewing the language of a statistical analysis plan might subsequently provide convincing recommendations concerning the statistical methodology. The quality of the language review provides little information about the reliability of those recommendations.

The relationship between confidence, domain expertise and independent verification is explored further in Discussion 3.

### Evolution of the collaboration

The collaboration gradually expanded from individual requests for language review to sustained involvement in most aspects of the development of the tutorial.

| Stage | AI's contribution | Author's contribution |
|---|---|---|
| Independent development | None | Research, planning, writing and implementation |
| Language review | Identifying grammatical errors and suggesting improvements | Writing, evaluating suggestions and implementing changes |
| Technical review | Evaluating technical accuracy, precision and clarity | Evaluating recommendations and discussing alternatives |
| Delegated implementation | Rewriting chapters and implementing agreed changes | Establishing objectives, reviewing results and requesting revisions |
| Structured collaboration | Participating in planning, development, implementation, verification and project management | Directing the project, contributing ideas, critically reviewing results and retaining decision-making responsibility |

These stages overlapped considerably. Individual tasks continued to involve different degrees of delegation throughout the project.

The transition was largely motivated by practical considerations. For example, manually incorporating extensive language and technical revisions became increasingly time-consuming. Delegating the implementation of agreed changes allowed the author to concentrate on evaluating the resulting material.

Providing ChatGPT with access to the GitHub repository also simplified the collaboration. The author could make changes available for review without repeatedly supplying individual documents. Eventually, ChatGPT was also authorized to implement agreed changes directly in the repository.

An interesting development was the gradual reversal of some responsibilities. Initially, the author produced material and AI reviewed it. Eventually, AI produced substantial amounts of material that the author reviewed. Both continued to contribute ideas and critically evaluate each other's proposals. The author had not originally intended to investigate how extensively he could delegate the development of an educational resource to AI. The resulting working practices emerged gradually through experimentation, discussions and attempts to improve the efficiency and quality of the collaboration.

### Identifying problems and developing solutions

The development of automatic coloring of terminal output represented an important turning point in the collaboration.

The author had previously identified the desirability of reproducing the appearance of terminal output in the tutorial and had independently investigated possible technical solutions. With assistance from ChatGPT, a solution was subsequently developed using a Pandoc Lua filter and CSS. The author considers this one of the first substantial technical subprojects where he was comfortable delegating virtually the entire implementation to AI.

The discussion identified several distinct contributions involved in developing such a solution.

| Contribution | Example |
|---|---|
| Identifying a problem | Recognizing that terminal transcripts could be more difficult to read without colors |
| Establishing a desired outcome | Reproducing the appearance of colored terminal output in the tutorial |
| Investigating possible solutions | Exploring alternative approaches to implementing automatic coloring |
| Selecting a technical approach | Implementing a Pandoc Lua filter |
| Implementing the solution | Developing the Lua filter and supporting CSS |
| Establishing verification procedures | Developing test cases and regression tests |
| Evaluating the result | Assessing the appearance and correctness of the rendered terminal output |

The author had independently identified the problem and established the desired outcome before involving AI. ChatGPT subsequently made substantial contributions to developing, implementing and testing the technical solution. This distinction is relevant when considering the respective intellectual and practical contributions to a project. The person identifying a problem and determining what constitutes a satisfactory solution may contribute substantially to the project even when someone else performs most of the implementation.

Similar distinctions can be made in research between identifying a scientific question, determining the information required to answer it, selecting an appropriate methodological approach, implementing the analysis and interpreting the results.

### Distinguishing existing ambitions from AI contributions

The considerable development of the tutorial following the introduction of AI makes it tempting to attribute most subsequent improvements and increases in ambition to the collaboration.

However, several important characteristics of the tutorial were established independently and continued to guide the project throughout the collaboration.

| Established independently | Substantially influenced by AI collaboration |
|---|---|
| Educational objectives and intended audience | Clarity and precision of explanations |
| Overall educational philosophy | Technical and linguistic review |
| Broad structure and scope | Refinement of chapter structure and progression |
| Emphasis on practical exercises | Development and refinement of individual exercises |
| Use of live demonstrations | Refinement and verification of examples |
| Intention to standardize diagrams | Extensive visual standardization and automated diagram export |
| Intention to produce a lasting educational resource | Formalization of development and review procedures |

The distinction is necessarily approximate. Several aspects of the tutorial were initially developed independently and subsequently refined extensively through collaboration.

The planned duration of the seminar provides an additional example. The author initially envisaged a one-day seminar but had already begun to suspect that the scope of the tutorial would make this impractical around the time AI was introduced. The subsequent decision to plan a seminar extending over several days therefore cannot confidently be attributed to the introduction of AI. Recognizing these distinctions is important when assessing the contribution of AI to the resulting project.

### Relevance to research activities

A similar approach to introducing AI could be explored when developing research protocols, statistical analysis plans and manuscripts.

A researcher could begin by independently preparing a draft and requesting critical feedback from AI. Such feedback might concern language, terminology, logical progression, consistency, missing explanations or methodological considerations. The researcher could subsequently evaluate the recommendations and decide which changes to implement, whether additional investigation is necessary and whether to delegate any of the revisions.

More generally, the author's experience illustrates how collaboration with AI can evolve gradually as the person using it gains experience and confidence in evaluating its contributions. It also illustrates that there is considerable flexibility in determining the extent of AI involvement. A researcher may find substantial value in requesting critical feedback, exploring unfamiliar subjects and discussing alternative approaches while retaining responsibility for producing all of the actual project material.

## 2. Efficiency, quality and ambition

### Increased efficiency and increased working time

One of the more surprising observations was that the author believes he has spent considerably more time developing the tutorial than he would have spent without AI assistance. AI made numerous individual tasks considerably more efficient. At the same time, it introduced possibilities that the author had previously considered impractical or had not considered at all. Consequently, both the scope and the ambition of the project increased. The author also spent considerably less time writing and considerably more time discussing what the tutorial should contain, how individual subjects should be introduced and how the material should be presented.

Several different aspects of productivity emerged during the discussion.

| Aspect | Consideration |
|---|---|
| Efficiency | How much time does it take to complete a particular task? |
| Quality | How good is the resulting work? |
| Scope | How much work is ultimately undertaken? |
| Total working time | How much time is invested in the entire project? |
| Personal development | What knowledge and competencies are acquired during the project? |

These aspects can develop independently of one another. An increase in the efficiency of individual tasks may result in a reduction in total working time, an improvement in the quality of the resulting work, an expansion of the scope of the project or some combination of these.

The author believes that he could have completed a useful tutorial considerably faster working independently. However, he considers the quality of the resulting tutorial substantially higher than what he could realistically have achieved independently. While developing a tutorial of comparable quality without AI assistance might have been technically possible, the author considers the necessary investment of time and effort unrealistic. Certain technical implementations might also have been beyond his existing competencies.

### Maintaining higher standards

The development and maintenance of approximately 100 diagrams provides a concrete example.

The author had originally intended to standardize the appearance of the diagrams. With AI assistance, it became feasible to establish detailed visual conventions, apply them consistently across the tutorial and develop a script that automatically exports the diagrams to SVG. The author estimates that automating the export process alone has saved him countless hours of work.

The collaboration also influenced the quality of the educational material itself. In addition to improving the language and precision of technical explanations, extensive discussions contributed to refining the progression of chapters, developing examples and exercises and determining which subjects to include or exclude.

An important distinction emerged between producing individual components of the tutorial and maintaining the quality of the tutorial as a whole.

| Producing the tutorial | Maintaining the quality of the tutorial |
|---|---|
| Writing individual chapters | Ensuring consistency across chapters |
| Developing examples | Systematically verifying examples |
| Developing exercises | Testing exercises and their solutions |
| Creating diagrams | Maintaining visual consistency across approximately 100 diagrams |
| Improving individual explanations | Establishing and documenting general conventions |
| Reviewing individual chapters | Reviewing the tutorial as a coherent educational resource |

Many of these quality assurance activities were desirable from the beginning. AI assistance made it practical to pursue them considerably more thoroughly than the author had originally anticipated. The author considers the systematic verification of examples and exercises, the development of extensive documentation and the planned individual and comprehensive final reviews particularly important examples of activities that became feasible through AI assistance.

### The value of discussions

The author considers the discussions with AI valuable independently of its ability to implement changes directly. These discussions frequently involved evaluating alternative approaches, identifying weaknesses in proposed solutions, exploring unfamiliar subjects and reconsidering decisions made elsewhere in the tutorial.

The educational benefits of these discussions also had a cumulative effect. For example, when ChatGPT initially suggested developing a style guide, the author became aware of the potential benefits of documenting other aspects of the project. This subsequently prompted him to identify additional opportunities for developing guides and establishing conventions.

Similarly, discussions about how to introduce a particular Git concept frequently influenced his assessment of how other subjects were presented. A pedagogical consideration identified during the review of one chapter could subsequently lead the author to reconsider explanations, examples and exercises elsewhere in the tutorial. Knowledge acquired during the collaboration consequently improved the author's ability to identify further opportunities for improvement and direct subsequent AI contributions.

The author considers this comparable to working with an experienced colleague. A particularly valuable discussion with a colleague can influence how someone approaches an entire class of problems in future projects.

### AI as the experienced colleague you don't have

The author was the sole human contributor to the tutorial and was responsible for subjects ranging from Git and Bash to educational design, technical writing, graphic design, programming and web development. He did not have an experienced colleague available to discuss every aspect of the project. Traditionally, he would have had to acquire the necessary knowledge independently, seek assistance elsewhere or accept certain limitations in the resulting product.

AI provided access to a discussion partner across a considerably broader range of subjects than he could reasonably have expected from any individual colleague. The ability to engage in extensive discussions, pursue minor questions and repeatedly request clarification was particularly valuable.

Even when working in an organization with considerable collective expertise, researchers may encounter situations where:

- Nobody is familiar with the particular problem they are investigating.
- The person they would normally consult is unavailable.
- They would like to explore an idea before approaching a colleague.
- They have numerous relatively minor questions that they would hesitate to repeatedly interrupt a colleague to ask.
- They would benefit from a critical assessment of an approach they have developed independently.
- Understanding the problem would require a colleague to invest considerable time familiarizing themselves with the project.

The last consideration was particularly relevant to the development of the tutorial. Finding someone willing to review an individual explanation would presumably have been considerably easier than finding someone willing to spend dozens of hours discussing the structure, terminology, examples and exercises of an extensive educational resource. The author considers access to this type of sustained discussion one of the most valuable aspects of the collaboration.

The analogy with an experienced colleague also has important limitations. An AI assistant lacks the professional accountability and personal experience of a human colleague, and its recommendations may require extensive independent evaluation. The situations in which someone most needs assistance from an expert may be precisely those in which they are least equipped to evaluate the advice provided by AI.

### Benefiting from AI without delegating implementation

The author believes that he would have obtained considerable value from ChatGPT even if it had been unable to modify files or implement changes directly.

A substantial proportion of the collaboration involved activities that could also be undertaken through ordinary conversations with an AI assistant.

- Discussing alternative approaches.
- Identifying weaknesses in proposed solutions.
- Reviewing the structure of existing material.
- Investigating unfamiliar concepts.
- Examining assumptions and implications.
- Providing critical feedback.
- Exploring the reasoning behind recommendations.

The possibility of using AI exclusively for these purposes may be particularly relevant to people who are uncomfortable delegating the production of their work or who have access to AI assistants with limited capabilities.

Scientific writing provides an example. A researcher might request the following assistance when reviewing a manuscript.

> Review the following section of my manuscript. Identify weaknesses in the logical progression, unclear explanations, ambiguous terminology, unnecessary repetition and grammatical errors. Explain why you consider each point problematic. Do not rewrite the text or provide alternative formulations unless I explicitly request them.

Provided that such use is permitted, the researcher could subsequently evaluate the feedback and independently formulate the necessary revisions.

The author considers this a potentially attractive approach to benefiting from AI assistance while retaining responsibility for formulating the text. It may also provide an opportunity to develop writing competencies through the process of addressing identified weaknesses independently.

The implications of different approaches to AI-assisted writing are explored further in Discussion 5.

### The longer-term value of AI-assisted work

The discussion identified three different outcomes that may contribute to the value of an interaction with AI.

| Outcome | Example from the tutorial |
|---|---|
| An immediate deliverable | An improved chapter, exercise or diagram |
| A reusable resource | A development guide, review procedure or automation script |
| Personal development | Improved understanding of how to structure, implement or evaluate a project |

The latter two outcomes may extend the value of an interaction considerably beyond the immediate task. For example, spending several hours discussing and documenting conventions for organizing a project might appear excessive when evaluated exclusively against the immediate deliverable. However, the knowledge acquired and the resulting documentation might subsequently be applicable to numerous other projects.

The author considers this particularly relevant to research activities, where developing methodological and technical competencies is itself an important professional activity.

The potential educational benefits of AI assistance are explored further in Discussion 4.

### Diminishing returns and opportunity costs

The author considers the extensive discussions and refinements undertaken during the project worthwhile, partly because of the knowledge he acquired through them. Some of these discussions concerned relatively minor details, including the appearance of diagram borders, the colors used to represent different Git concepts, paragraphing conventions and the standardization of the rendering environment across computers.

The author acknowledges that other people might consider some of these activities excessive. His own assessment is influenced by his interest in understanding the reasoning behind individual decisions and learning about subjects beyond the immediate requirements of the tutorial.

Several questions emerged when considering the value of such activities.

- Was the discussion interesting?
- Did the author learn something?
- Did the resulting change improve the tutorial?
- Was the improvement worth the time invested?
- Was this the best available use of that time?

It is possible to answer the first four questions affirmatively while remaining uncertain about the fifth. The ability to identify and implement additional improvements may also make it increasingly difficult to determine when a project is sufficiently complete.

The appropriate balance between thoroughness and efficiency depends on the objectives of the project, individual preferences, available resources and deadlines. The author had considerable freedom to explore additional subjects during the development of the tutorial. Similar freedom may be unavailable in research projects with predetermined deliverables, budgets and deadlines.

### Relevance to research activities

The maintenance of standardized diagrams has an obvious parallel in the production of tables and figures for scientific publications. More generally, increased efficiency could make it feasible to undertake more extensive documentation, verification and quality assurance than would otherwise be practical.

Potential examples include:

- Reviewing consistency between research protocols, statistical analysis plans and manuscripts.
- Investigating whether the implementation of an analysis corresponds to its specification.
- Checking the consistency of variable definitions across programs and documentation.
- Comparing numerical results reported in manuscripts with the corresponding tables and figures.
- Reviewing terminology, formatting and presentation across tables and figures.
- Maintaining comprehensive documentation throughout a research project.

These are potential applications that would require appropriate authorization, investigation and verification.

The discussions also raised several questions relevant to research activities.

- If AI makes individual tasks more efficient, how should the additional capacity be used?
- Which quality assurance activities would researchers undertake more systematically if they had the necessary resources?
- How should the value of acquiring knowledge and developing reusable resources be weighed against immediate project deadlines?
- In which situations could an AI assistant provide valuable opportunities for professional discussion that would otherwise be unavailable?
- How should researchers determine when further refinement of a project is no longer a worthwhile investment?

## 3. Delegation, expertise and verification

### Deciding what to delegate

The author did not establish a formal set of criteria for determining which tasks to delegate to AI. His approach developed gradually through practical experience, and he acknowledges that he may occasionally have been inconsistent in his decisions.

Several considerations emerged when examining these decisions retrospectively.

- How central is the task to the overall purpose of the project?
- How much does the author know about the subject?
- How easily can the result be independently evaluated?
- What are the consequences of an undetected error?
- How easily can a decision be reversed?

The development of a Lua filter for automatically coloring terminal output illustrates how these considerations influenced the collaboration.

Although the author had some familiarity with Lua, developing the filter independently would have required substantial additional investigation. He was comfortable delegating virtually the entire implementation to AI because the desired result was relatively straightforward to specify and evaluate visually. Occasional formatting errors would generally have limited consequences.

The author remained considerably more involved in developing technical explanations, determining the progression of the tutorial and designing exercises. These activities were central to the educational objectives of the project and required judgments about the needs and existing knowledge of the intended audience.

The author did not consciously consider reversibility when determining which tasks to delegate. Since the project was maintained under version control, he generally regarded changes as reversible. This provided considerable freedom to experiment with alternative solutions and delegate extensive implementation tasks.

However, the discussion identified an important limitation of this reasoning. An error must first be discovered before the ability to reverse it becomes useful. An incorrect technical explanation that survives the review process and subsequently misleads readers presents a different problem from an immediately apparent formatting error. Furthermore, the ability to restore an earlier version of a document or program does not necessarily reverse the consequences of decisions made on the basis of incorrect information.

### Understanding an implementation

The development of the Lua filter raised a broader question concerning how extensively someone needs to understand an AI-generated implementation before they can responsibly use it.

The author was comfortable using the filter despite being unlikely to reproduce its implementation independently. However, he expressed considerably greater reservations about applying the same reasoning to statistical analyses.

In his professional experience, implementing a statistical analysis is frequently relatively straightforward once the appropriate analytical approach has been established. Considerably greater intellectual effort may be required to determine whether the approach is appropriate and how the resulting estimates should be interpreted. Consequently, the ability to reproduce numerical results may provide insufficient reassurance about the appropriateness of an analysis.

The discussion identified several distinct questions that could be considered when evaluating an AI-generated implementation.

- Do I understand the problem that the implementation is intended to solve?
- Do I understand what the implementation does?
- Do I understand the assumptions underlying the implementation?
- Can I establish whether it produces the intended result?
- Can I identify circumstances in which it might produce misleading results?
- Do I understand the implementation sufficiently to investigate unexpected behavior?

The necessary level of understanding may depend considerably on the purpose of the implementation and the consequences of accepting an incorrect result. The relationship between understanding an implementation and independently acquiring the competencies necessary to develop it is explored further in Discussion 4.

### The importance of domain expertise

The author considers his existing knowledge of Git and Bash, together with the extensive independent development of the tutorial before involving AI, essential to the success of the collaboration. His experience has been that the more he knows about a subject, the better equipped he is to recognize incorrect explanations, identify inappropriate recommendations and challenge proposed solutions.

The discussion identified several complementary competencies involved in working effectively with AI.

| Competence in working with AI | Domain expertise |
|---|---|
| Communicating objectives effectively | Establishing appropriate objectives |
| Providing relevant context | Recognizing which contextual information matters |
| Organizing tasks and interactions | Determining which tasks are necessary |
| Requesting critical feedback | Evaluating whether the criticism is justified |
| Requesting verification | Determining what requires verification |
| Obtaining convincing solutions | Recognizing whether the solutions are appropriate |

The author doubts that someone with little knowledge of Git and Bash could have developed a tutorial of comparable quality, even with extensive experience using AI agents. Such a person might acquire the necessary expertise during the development process. However, the ability to direct the project and critically evaluate the resulting material would still require developing an understanding of the subject.

An observation that emerged repeatedly throughout the discussions was that recognizing a poor solution can require considerably more expertise than requesting a solution.

### Technical knowledge and professional judgment

The author's confidence in AI-generated contributions varies considerably depending on the nature of the task.

He has found ChatGPT particularly useful when investigating the behavior of Git and Bash commands. In many cases, the questions can be formulated precisely, relevant documentation is available and the explanations can be evaluated through direct experimentation. He is considerably more cautious when evaluating recommendations that depend on extensive contextual knowledge, competing methodological considerations or professional judgment.

The distinction can be illustrated through three questions concerning statistical analysis.

1. How do I fit a particular statistical model in R?
2. What is the mathematical interpretation of a particular parameter in that model?
3. Is that parameter an appropriate answer to our scientific research question, and how should we communicate its interpretation?

An AI assistant could provide satisfactory answers to the first two questions while providing an inappropriate answer to the third.

In the author's professional experience, implementing a statistical model is often relatively straightforward. Selecting an appropriate model, evaluating its assumptions and interpreting the resulting estimates in the context of a particular study can require considerably more expertise. Consequently, automating the implementation of a statistical analysis may provide relatively modest benefits compared with other potential applications of AI.

### AI as a methodological discussion partner

The author would nevertheless be interested in exploring the use of AI when considering alternative statistical methods and interpretations.

Potential applications include:

- Identifying alternative analytical approaches.
- Examining the assumptions underlying a proposed analysis.
- Discussing advantages and disadvantages of competing methods.
- Challenging an interpretation of results.
- Identifying potential weaknesses in a statistical analysis plan.

The value of a suggestion does not depend entirely on whether it is ultimately accepted. An inappropriate recommendation might still prompt the researcher to investigate an overlooked assumption or reconsider an existing decision. This introduces an interesting tension. Some of the potentially most valuable applications of AI may also be those in which the author is least willing to trust its conclusions.

When investigating a methodological problem within his existing area of expertise, the author would consider beginning with a discussion of potential approaches with AI, followed by independent investigation of the relevant methodology. This differs somewhat from his initial recommendation to conduct independent research before involving AI. The discussion identified a distinction between acquiring foundational knowledge of a subject and investigating a specific problem within an established area of expertise.

A potential disadvantage of involving AI early in an investigation is that its initial recommendations might influence which alternatives the researcher subsequently considers. An independent investigation of three suggested methods could still overlook a fourth, more appropriate method.

### Independent verification

Several approaches to evaluating AI contributions were employed during the development of the tutorial.

| Approach | Example |
|---|---|
| Direct inspection | Examining the appearance of diagrams and terminal output |
| Experimental verification | Reproducing Git commands and comparing actual and expected results |
| Existing subject knowledge | Evaluating the correctness of a technical explanation |
| Critical discussion | Investigating the reasoning behind a recommendation |
| External verification | Consulting documentation and examining relevant source code |
| Contextual evaluation | Determining whether an explanation is appropriate for the intended audience |

The author's existing knowledge frequently allowed him to evaluate technical explanations immediately.

However, relying on existing knowledge introduces the possibility that the author and AI share the same misconception. An explanation that confirms an existing understanding may consequently receive less scrutiny than one that challenges it. Similarly, previous experiences of receiving accurate explanations do not establish the correctness of subsequent contributions.

The appropriate extent of verification depends on the nature of the task, the available methods of verification and the consequences of accepting an incorrect result.

### The importance of being challenged

The author considers the willingness of an AI assistant to challenge his decisions an important characteristic of a productive collaboration. This expectation was explicitly documented in the [AI collaboration guide](../../development-guides/ai-collaboration-guide.md). The assistant is expected to critically evaluate proposals, identify weaknesses, question assumptions and explain disagreements.

The author indicated that his confidence in AI would be considerably lower if he suspected that it routinely agreed with his proposals simply to accommodate his preferences.

During the development of the tutorial, disagreements have generally been resolved through discussion. The author's impression is that one participant has usually recognized the merits of the other's arguments relatively quickly. However, reaching agreement does not independently establish that the resulting decision is correct. The possibility that an AI assistant might be excessively accommodating was therefore raised during the discussion.

The author has generally experienced frequent challenges to his proposals, including relatively minor imprecisions. He considers this an important characteristic of the collaboration.

However, the discussion identified an important distinction between challenging individual decisions and challenging fundamental assumptions. For example, ChatGPT frequently questioned terminology, technical explanations and the presentation of individual exercises. It rarely challenged the author's fundamental decision to teach Git exclusively through the command line or his overall educational philosophy.

The author considers these fundamental decisions particularly important to his perception of intellectual ownership. They reflect his own professional experience and understanding of the intended audience.

One possible approach to future projects would be to explicitly invite criticism of fundamental assumptions during the initial planning process. Once those assumptions have been examined and decisions made, they could be documented as established project requirements unless new information warrants reconsideration. The objective of encouraging critical feedback is to obtain independent assessments of proposed decisions. Raising unnecessary objections simply to demonstrate a willingness to disagree would provide little benefit.

### Delegating data management

The author sees considerable potential for AI-assisted data management in clinical epidemiological research. Extensive data management may involve thousands of lines of code. Although individual studies frequently have unique requirements, researchers may repeatedly encounter similar programming problems for which existing implementations and established working practices could provide useful guidance.

The author would be particularly interested in investigating whether an AI assistant with access to suitable documentation, examples and template code could implement some of these procedures more efficiently.

The discussion identified several possible approaches to providing an AI assistant with relevant methodological and technical information.

- Supplying documentation and examples during individual conversations.
- Providing access to an approved collection of reference materials.
- Developing project-specific instructions and implementation guidelines.
- Investigating whether additional model training would be appropriate.

The development guides used in the Git tutorial provide an example of communicating project-specific requirements to an AI assistant without modifying the underlying language model. Establishing suitable documentation may itself constitute a substantial undertaking. AI assistance could potentially contribute to documenting existing implementations and working practices before more extensive automation is attempted.

However, the author remains uncertain about the desirability of extensively automating data management, even if AI could perform the work more efficiently.

An important consideration is that researchers develop an understanding of their data through the process of managing it. That understanding may subsequently influence methodological decisions and the interpretation of statistical results. Delegating these activities consequently raises questions extending beyond the correctness of the resulting code and dataset.

This subject is explored further in Discussion 4.

### Considerations when delegating work to AI

The following questions emerged retrospectively from the discussion. They summarize considerations that may be useful when evaluating potential applications of AI in other projects.

| Question | Consideration |
|---|---|
| Do I know what a satisfactory result looks like? | Ability to establish objectives |
| Can I recognize a poor result? | Domain expertise |
| Can I independently verify the result? | Availability of verification methods |
| What happens if an error goes unnoticed? | Consequences |
| Which decisions am I comfortable delegating? | Intellectual responsibility |
| Am I permitted to use AI for this task? | Institutional and professional obligations |

These questions were developed during the reflection process. The author did not consciously follow such a checklist throughout the development of the tutorial.

## 4. Learning and intellectual independence

### Original concerns about learning

Before introducing AI into the development of the tutorial, the author was concerned that extensive use of AI would interfere with his own learning. In particular, he was concerned that delegating increasingly extensive tasks might result in him acquiring very little new knowledge and potentially forgetting things he already knew.

These concerns were particularly relevant because the author considered the opportunity to learn an important benefit of developing the tutorial. During the initial stages of the project, he had deliberately allowed himself to investigate subjects beyond the immediate requirements of the tutorial.

His subsequent experience with AI has been considerably more nuanced than he originally anticipated. He believes that he has learned substantially more during the development of the tutorial than he originally expected. At the same time, he has observed changes in his working practices that leave some of his original concerns unresolved.

### AI as an individually tailored educational resource

Despite having considerable previous experience with Git, the author encountered several useful commands and command options through the collaboration that he had previously been unfamiliar with. Examples include the `git clean` command and the `--ff-only` option to `git merge`.

Perhaps more importantly, extensive discussions about the underlying mechanisms of Git have contributed to improving his mental model of how Git works. The author has previously found it difficult to investigate some of these subjects independently because much of the readily available educational material provides explanations at a relatively superficial level.

One limitation of conventional educational resources is that the author must determine in advance how much detail to include, which prerequisites to assume and which questions readers are likely to have. The development of the Git tutorial itself involved extensive discussions about precisely these considerations.

An AI assistant provides an opportunity to adapt an explanation to the existing knowledge, interests and subsequent questions of an individual user. The user can continue investigating a particular subject in considerably greater depth than would be appropriate in an introductory educational resource.

The author frequently took advantage of this opportunity, including when the resulting discussions had little immediate relevance to the material being developed.

### Evaluating detailed explanations

The author generally found ChatGPT's explanations of Git and Bash trustworthy, particularly when they corresponded to his existing understanding, available documentation and experimentally observed behavior.

In some cases, the collaboration also involved investigating the underlying source code of relevant software. For example, when investigating default configuration choices during the installation of Git for Windows, ChatGPT examined the source code of the installer. The findings corresponded to behavior the author had independently observed during an installation.

The discussion nevertheless identified several different types of evidence that might contribute to confidence in an explanation.

- The explanation is consistent with the user's existing understanding.
- The explanation is consistent with available documentation.
- The explanation corresponds to experimentally observed behavior.
- The explanation has been investigated by examining the relevant source code.

These provide different degrees and types of reassurance.

A particularly interesting consideration concerns explanations that extend beyond the level of detail available in conventional educational resources. The additional information may constitute much of the educational value of the interaction, while simultaneously being the part of the explanation that the user finds most difficult to verify independently. The ability of an AI assistant to investigate source code and documentation can be valuable in these situations, provided that the relevant material is actually examined and interpreted correctly.

### Different levels of understanding

The author's experiences with subjects outside his primary area of expertise differed from his experiences with Git.

His preliminary investigations of programming, scripting and web technologies enabled him to broadly follow several of the technical implementations developed during the collaboration. However, he estimates that independently developing a comparable diagram export script would require considerable additional investigation. He doubts that he could independently reproduce the Lua filter responsible for automatically formatting terminal output.

The discussion identified several levels at which someone might understand a technical solution.

1. Understanding the problem that the solution addresses.
2. Understanding what the solution does.
3. Broadly understanding how the solution works.
4. Understanding the implementation sufficiently to modify it.
5. Being able to independently develop a comparable solution.

The appropriate level of understanding depends on the purpose of the implementation, the responsibilities of the person using it and the consequences of potential errors. For example, statistical programmers routinely make use of software implementing algorithms that they might find difficult to reproduce independently. The extent to which they need to understand the underlying implementation depends on the circumstances in which the software is used.

The author also considers the technical solutions developed during the collaboration useful educational resources in their own right. He can subsequently investigate the implementation of the Lua filter if he wishes to develop a more extensive understanding of Lua programming. However, acquiring an educational resource and acquiring the corresponding competence are separate outcomes.

### Learning more while practicing less

The author has experienced several developments simultaneously.

- An improved conceptual understanding of Git.
- An expanded knowledge of available Git commands and options.
- Fewer opportunities to practice certain Git operations independently.
- An increasing reluctance to produce initial written drafts himself.

For example, he occasionally delegates relatively straightforward Git operations that he could easily perform independently, such as pushing changes to the remote repository. He considers it unlikely that delegating these particular operations will cause him to forget how to perform them. Nevertheless, he is conscious that he practices them less frequently than he otherwise would.

He has also become increasingly reluctant to write initial drafts of documents himself because he considers ChatGPT capable of producing better initial drafts.

These observations illustrate how developing a better conceptual understanding of a subject could coincide with spending less time practicing its associated competencies. Someone might become increasingly proficient at evaluating programming solutions while becoming less practiced at independently implementing them. Similarly, someone might develop a better understanding of what constitutes a good technical explanation while spending less time independently formulating such explanations.

The author considers his experience with extensive AI-assisted development insufficient to determine the long-term consequences of these changes in his working practices.

### Learning through independent investigation and discussion

Before introducing AI into the project, the author frequently interrupted the development of the tutorial to investigate subjects that interested him. This tendency continued throughout the collaboration. Discussions regularly developed in directions that had little immediate relevance to the task originally being undertaken.

Some of these investigations resulted in improvements to the tutorial. Others primarily contributed to the author's own understanding.

The author considers his willingness to request explanations of unfamiliar concepts and decisions particularly important to the educational value of the collaboration. He could have accepted many of the proposed solutions without investigating them further. Instead, he frequently requested explanations of the reasoning behind recommendations, the available alternatives and the mechanisms underlying their implementation.

He remains uncertain about how this experience compares with the learning that would have resulted from conducting the corresponding investigations independently. Introducing AI earlier in the development process might have encouraged more extensive exploration of unfamiliar subjects. It might equally have reduced the motivation to investigate subjects that could have been delegated to AI.

### Writing as an intellectual activity

The author's increasing reluctance to produce initial written drafts prompted a discussion about the relationship between writing and intellectual development.

When attempting to communicate a complicated subject in writing, an author may discover weaknesses in their own understanding. An idea that initially seemed clear may prove difficult to formulate precisely or communicate coherently. The process of writing can consequently contribute to developing and refining the underlying ideas.

Delegating the formulation of written material therefore raises questions about the extent to which the corresponding intellectual activities are retained.

The author believes that the extensive discussions throughout the development of the tutorial have compensated for much of the intellectual work he would ordinarily have performed while writing independently. These discussions frequently concerned the precise meaning of individual sentences, the logical progression of explanations, the knowledge that could reasonably be assumed of the reader and the advantages and disadvantages of alternative formulations.

In some circumstances, the collaboration may also have encouraged the author to articulate his reasoning more explicitly. When working independently, a decision can be made without explicitly formulating the justification for it. When ChatGPT proposed an alternative approach, the author frequently had to explain why he disagreed.

The discussion identified three different activities.

| Activity | Description |
|---|---|
| Delegating the formulation of existing thoughts | The author establishes what he wants to communicate and asks AI to formulate it |
| Developing ideas collaboratively | The author and AI discuss alternatives, challenge interpretations and develop an approach together |
| Delegating the development of ideas | AI proposes what should be communicated and the author subsequently evaluates the proposal |

All three activities occurred during the development of the tutorial, although their relative importance varied considerably between chapters.

The author generally considers himself to have delegated the formulation of his thoughts in writing while retaining extensive involvement in the underlying intellectual work.

The implications for authorship and intellectual responsibility are explored further in Discussion 5.

### The additional benefits of performing a task

The discussion identified several activities where performing the task may provide benefits beyond the immediate deliverable.

| Activity | Immediate deliverable | Potential additional benefit |
|---|---|---|
| Data management | Analysis-ready dataset | Developing an understanding of the data |
| Programming | Functioning program | Developing programming and problem-solving competencies |
| Writing | Completed document | Clarifying and developing one's own thinking |
| Literature review | Overview of existing research | Developing independent methodological judgment |
| Preparing educational material | Tutorial or presentation | Identifying gaps in one's own understanding |

The extent to which these additional benefits are retained when delegating a task to AI may depend on how the collaboration is organized.

This observation led to a general question that the author considers particularly relevant to research activities.

**Before automating a task, what else do we gain from performing it?**

### Data management as a means of understanding data

The author considers data management a particularly important example of this question.

In clinical epidemiological research, developing an analysis-ready dataset may require extensive programming and investigation of the underlying data. During this process, researchers may encounter observations that influence their understanding of the data and its limitations.

Hypothetical examples from registry-based research include:

- Unexpected combinations of diagnoses and procedures.
- Apparently contradictory registration dates.
- Substantial changes in the distribution of a variable during a particular calendar year.
- Information that is systematically missing for a particular subgroup.
- Multiple registrations where a single registration was expected.
- Variable definitions that require additional methodological decisions.

Such observations may have implications extending beyond the immediate data management problem. They may influence the researcher's understanding of potential biases, changes in registration practices, the validity of variable definitions or the interpretation of unexpected results.

The discussion identified three potential outcomes of performing data management.

| Outcome | Description |
|---|---|
| Dataset | The data required to perform the statistical analyses |
| Documentation | An account of how the dataset was constructed and which decisions were made |
| Understanding | The knowledge acquired about the data, its peculiarities and its limitations |

The author is concerned that extensive automation could improve the efficiency of producing the first two outcomes while compromising the third. Even if an AI assistant were capable of correctly handling every unexpected observation, the researcher might acquire less knowledge of the underlying data than they would ordinarily obtain through performing the data management themselves.

An important consideration is that this knowledge is specific to the individual study. Extensive general experience with statistical programming and clinical epidemiology cannot necessarily compensate for insufficient familiarity with the particular data being analyzed.

### Could AI improve our understanding of the data?

The discussion also identified a potential counterargument.

An AI assistant might make it feasible to investigate the data more extensively than a researcher would ordinarily have time to do independently. It could potentially identify unexpected observations, generate descriptive summaries, investigate discrepancies and present its findings for discussion. Under such circumstances, AI-assisted data management might contribute to a more extensive understanding of the data.

Several hypothetical approaches were considered.

| Approach | Working practice |
|---|---|
| Extensive automation | AI produces an analysis-ready dataset and documentation according to supplied specifications |
| Supervised implementation | AI implements individual data management steps, presents intermediate results and discusses unexpected findings before proceeding |
| Independent implementation with AI review | The researcher performs the data management and uses AI to examine code, assumptions, intermediate results and potential problems |

These approaches could also be combined, with different degrees of delegation applied to different parts of the data management process. The author has insufficient practical experience with AI-assisted data management to determine which approach would provide the greatest value or how extensively such activities should be delegated.

The discussion consequently left an important question unresolved.

**If AI could perform our data management faster and more accurately than we could ourselves, would we necessarily want it to?**

### Implications for developing professional competencies

The discussion also considered whether the appropriate use of AI might depend on the existing competencies of the person using it.

An experienced statistical programmer and a newly employed graduate might obtain different educational benefits from independently performing the same programming task. Similarly, their ability to evaluate an AI-generated solution and identify potential problems might differ considerably.

The author was reluctant to make specific recommendations concerning how less experienced colleagues should use AI when developing their professional competencies. His own experience primarily concerns introducing AI into a project involving a subject with which he was already familiar. He has considerably less experience using AI to acquire foundational professional competencies.

The discussion therefore identified several questions that might be useful to explore with colleagues.

- Which competencies are important to acquire through independent practical experience?
- Which activities could reasonably be delegated while developing those competencies?
- How can AI be used to support learning while preserving opportunities for independent problem-solving?
- How can experienced professionals maintain competencies that they increasingly delegate to AI?
- Should researchers approach AI-assisted work differently depending on their existing knowledge and experience?

## 5. Authorship, responsibility and accomplishment

### Describing the author's contribution

The extensive involvement of AI in developing the tutorial has made it difficult for the author to describe his own contribution in familiar terms.

He would be uncomfortable claiming that he had written the tutorial himself. Although he independently prepared early drafts of most chapters, ChatGPT subsequently revised or rewrote substantial portions of the material. His preferred description is that he developed the tutorial with extensive assistance from AI.

The author nevertheless considers the tutorial his own work in many respects. He established its purpose, educational philosophy, intended audience, overall structure and fundamental approach to teaching Git. These decisions were informed by his professional experience and were established before the introduction of AI. Throughout the subsequent collaboration, he remained extensively involved in determining what the tutorial should contain, how individual subjects should be introduced and how the material should be communicated to readers.

The author also acknowledges that his perception of intellectual ownership remains somewhat fluid. His understanding of what constitutes an appropriate division of responsibilities has developed throughout the project and may continue to change.

### Different contributions to the same project

The author's perception of intellectual ownership varies between different components of the project.

He feels a substantial degree of ownership of the primary educational material, including chapters where ChatGPT was responsible for formulating most of the final text. He is considerably more inclined to attribute the development of certain technical implementations, such as the Lua filter for automatically formatting terminal output, almost exclusively to AI.

The discussion identified several distinct contributions that may be involved in developing a substantial educational resource.

- Identifying the need for the resource.
- Establishing its educational objectives.
- Determining its scope and intended audience.
- Developing the underlying ideas.
- Establishing the structure and progression.
- Formulating individual explanations.
- Developing examples and exercises.
- Implementing technical solutions.
- Evaluating the resulting material.
- Accepting responsibility for the published resource.

The relative contributions of the author and AI varied considerably across these activities. Consequently, describing the extent of AI involvement exclusively in terms of the proportion of text or code generated by AI would provide limited information about the underlying intellectual contributions.

### Ownership through participation in intermediate decisions

The discussion considered a hypothetical alternative approach to developing the tutorial.

Suppose the author had supplied ChatGPT with the educational objectives, intended audience and overall chapter structure. ChatGPT had subsequently developed the entire tutorial independently, after which the author had conducted a comprehensive review, corrected mistakes and approved the resulting material. The author indicated that he would be uncomfortable describing the resulting tutorial as his own work. He also considered this an undesirable approach to using AI for this particular project.

The hypothetical approach and the actual collaboration can be compared across several activities.

| Activity | Actual collaboration | Hypothetical collaboration |
|---|---|---|
| Establishing educational objectives | Author | Author |
| Determining overall scope and structure | Author | Author |
| Developing individual explanations | Collaborative | AI |
| Determining progression within chapters | Collaborative | AI |
| Designing examples and exercises | Collaborative | AI |
| Resolving technical and pedagogical questions | Collaborative | AI |
| Formulating the final text | Predominantly AI | AI |
| Reviewing the finished material | Author | Author |
| Accepting responsibility | Author | Author |

In both situations, the author establishes the fundamental objectives, reviews the finished material and accepts responsibility for the result. The important difference for the author is his participation in the numerous intermediate decisions that shape the resulting product.

Throughout the actual collaboration, individual explanations, examples, exercises and technical implementations have frequently been discussed and reconsidered extensively before reaching their final form. For the author, this continuous intellectual involvement contributes substantially to his perception of ownership.

The discussion consequently raised the question of how much information final human approval alone provides about the extent of human intellectual involvement in an AI-assisted project.

### Communicating the extent of AI involvement

The author anticipates some difficulty explaining his contribution to someone with little experience using AI. The description that a project was developed with AI assistance encompasses a considerable variety of working practices.

Someone unfamiliar with extensive AI-assisted collaboration might imagine that developing the tutorial consisted primarily of submitting a request such as:

> Develop a comprehensive Git tutorial for my colleagues.

Such an interpretation would overlook the independent development preceding the collaboration, the extensive discussions, the evaluation of competing proposals, the technical verification and the numerous decisions made throughout the project. The author therefore considers transparency about the nature and extent of AI involvement important.

The existing acknowledgment in the [repository README](https://github.com/thomas-rasmussen/git-tutorial#readme) describes the initial independent development, the subsequent involvement of ChatGPT in different aspects of the project and the author's responsibility for reviewing and approving the resulting material. The author currently considers this acknowledgment sufficient, although his assessment may change as he acquires further experience.

The accompanying presentation development documents provide a more detailed account of how collaboration with AI can be organized in practice.

### Responsibility for errors

The author considers himself fully responsible for errors in the published tutorial, including errors originating from AI-generated contributions. If ChatGPT introduced an incorrect technical explanation and the author failed to identify it during his review, he would consider the resulting error his responsibility.

The potential consequences of errors nevertheless vary considerably between different components of the project. An incorrect explanation of Git behavior could cause readers to develop an inaccurate understanding of the subject. An occasional error in the automatic formatting of terminal output would generally have considerably smaller consequences.

These differences influence how extensively the author considers it necessary to investigate, understand and verify individual implementations.

A comparable distinction could be considered in research programming. A script responsible for applying formatting conventions to a publication table and a script responsible for defining the study population may warrant considerably different levels of scrutiny, even if AI was equally involved in developing both.

### Different approaches to AI-assisted writing

The discussion identified several ways in which AI can participate in developing written material.

| Approach | AI's contribution | Author's contribution |
|---|---|---|
| Proofreading | Identifying spelling and grammatical errors | Writing and correcting the text |
| Critical review | Identifying weaknesses, ambiguities and inconsistencies | Evaluating the criticism and independently revising the text |
| Editorial assistance | Suggesting alternative formulations | Evaluating suggestions and developing the final wording |
| Rewriting | Producing a revised version of an existing draft | Providing the original material and evaluating the revision |
| Drafting | Producing text based on instructions and discussions | Establishing the content, direction and requirements |
| Content development | Participating in developing ideas, arguments and text | Directing, evaluating and approving the contributions |

Most of these approaches have been employed at various stages during the development of the tutorial.

The author considers requesting critical feedback while independently formulating the resulting revisions a potentially attractive approach, particularly when someone wishes to retain responsibility for the wording of a document.

The discussion also distinguished between manually implementing a recommendation and independently formulating a revision. Manually incorporating an AI-generated sentence verbatim does not change who originally formulated that sentence. The extent of the author's intellectual involvement therefore depends partly on how the underlying ideas, recommendations and formulations were developed and evaluated.

### Scientific writing

The discussion considered how the author's assessment of AI-assisted writing might transfer to the preparation of scientific articles. For the purposes of this discussion, it was assumed that the relevant activities were permitted and that AI involvement would be transparently disclosed.

Several hypothetical applications were considered.

- Identifying grammatical mistakes.
- Providing critical feedback on an existing manuscript.
- Suggesting alternative formulations of individual sentences.
- Rewriting existing paragraphs.
- Drafting a methods section based on a detailed statistical analysis plan and the corresponding analysis code.
- Drafting a discussion section based on results and interpretations independently established by the researchers.
- Independently suggesting interpretations and developing arguments for the discussion section.

The author considers it possible that all these applications could be defensible under appropriate circumstances. He expressed the greatest uncertainty regarding the independent development of interpretations and arguments by AI.

An important consideration is the distinction between requesting suggestions concerning alternative interpretations and accepting those interpretations as scientifically justified.

The discussion subsequently considered a hypothetical situation in which researchers had conducted a study, performed the analyses, independently interpreted the results and extensively discussed the structure, arguments and conclusions of the resulting article. AI subsequently produced the entire initial manuscript, which the researchers critically reviewed and revised.

The author recognized similarities between this hypothetical approach and the approach adopted when developing the presentation accompanying this document. Nevertheless, he expressed greater reservations about applying the same procedure to a scientific article. In particular, he emphasized the potentially substantial consequences of publishing incorrect information and the possibility that researchers within the same professional community might hold considerably different views concerning acceptable AI involvement.

The discussion identified three related questions.

| Question | Consideration |
|---|---|
| Intellectual ownership | Have the researchers contributed sufficiently to consider the resulting material their own work? |
| Scientific responsibility | Are the researchers sufficiently confident in the correctness of what they are communicating? |
| Professional acceptability | Is the approach consistent with the requirements and expectations governing their work? |

The author has yet to establish a definitive position concerning the extent to which he would personally be comfortable delegating the production of scientific manuscripts. His experience developing the tutorial provides a foundation for considering these questions, although the differences between educational resources and scientific publications limit the conclusions that can be drawn.

### AI and personal accomplishment

The author initially expressed concerns that extensive use of AI might result in him contributing very little to the development of the tutorial. His subsequent experience has been that the involvement of AI has enhanced his sense of personal accomplishment.

He attributes this primarily to the quality of the resulting tutorial. The collaboration enabled him to develop a substantially more ambitious and polished educational resource than he considers realistic under his original working conditions. He has also learned considerably more than he anticipated and found the experience of becoming familiar with a new technology particularly rewarding.

The author acknowledges that some of this enthusiasm may be attributable to the novelty of working extensively with AI. He expects this aspect of the experience to diminish as AI becomes more familiar. Whether he would experience a similar increase in personal accomplishment when using AI in his everyday research activities remains uncertain.

### The development of this presentation as an example

The development of the presentation accompanying this document provides an additional opportunity to examine the relationship between intellectual involvement and the production of individual deliverables.

During the development of the Git tutorial, the author independently prepared early drafts of most chapters before involving AI extensively.

For the presentation, a different approach was deliberately adopted. ChatGPT would be responsible for producing the initial draft of the slides and accompanying presenter notes following agreement on the intellectual foundation, principal messages and structure of the presentation. Before the production of any slides, the author had already spent several hours reflecting independently and discussing his experiences with ChatGPT.

These activities included:

- Establishing the purpose and intended audience.
- Developing questions for independent reflection.
- Preparing independent assessments of his experiences.
- Discussing and challenging interpretations of those experiences.
- Identifying potential lessons and limitations.
- Investigating their relevance to everyday research activities.
- Establishing the principal messages of the presentation.

Despite having delegated the subsequent production of the initial slides, the author already felt a substantial degree of intellectual ownership of the presentation. He indicated that this assessment would probably remain unchanged even if the resulting slides required relatively few revisions.

This provides an opportunity to invite the audience to consider two related questions.

**If AI produced every slide in this presentation, would you consider it the author's own presentation?**

**Would your answer change if the same approach had been used to develop a scientific article?**

These questions remain open for discussion.

## 6. Organization, continuity and practical constraints

### The development of structured working practices

The author initially approached AI-assisted development in a relatively simple manner. He supplied individual documents to ChatGPT, requested a review, evaluated the suggested changes and implemented selected recommendations himself. As the collaboration expanded, increasingly extensive procedures emerged for organizing the work, documenting decisions, reviewing material and verifying technical implementations.

The author did not begin the project with extensive knowledge of how to organize a sustained collaboration with an AI assistant. Many of the working practices subsequently adopted emerged through discussions about individual tasks and opportunities for improving the collaboration. The author recalls that ChatGPT suggested developing the first style guide. ChatGPT also began independently testing examples and exercises to verify their behavior without initially receiving explicit instructions to do so.

More formal procedures for delegation and authorization emerged later, particularly as the collaboration expanded to include technical implementations and direct modifications to the repository.

An interesting aspect of this development was that AI itself contributed to establishing the conditions for effective collaboration with AI. Someone beginning a substantial project could similarly involve an AI assistant in discussing how the collaboration should be organized, which decisions should be documented and what quality assurance procedures might be appropriate.

Such recommendations would require critical evaluation in the context of the individual project.

### Development guides

Throughout the project, the author and ChatGPT developed a collection of guides documenting the conventions, principles and procedures governing different aspects of the tutorial.

These included guides concerning:

- Collaboration between the author and AI.
- Chapter structure and educational progression.
- Language and terminology.
- Exercise design.
- Visual design and diagram conventions.
- Presentation of terminal commands.
- Formatting of terminal output.
- Technical verification.

The author finds it difficult to identify a single guide that has provided the greatest value. He considers the combined coverage of the different aspects of the project particularly beneficial.

The guides serve several purposes.

- Communicating expectations to the AI assistant.
- Maintaining consistency across chapters and other project materials.
- Preserving decisions across conversations.
- Establishing criteria against which contributions can be evaluated.
- Facilitating the identification of deviations from agreed conventions.
- Documenting the reasoning behind selected working practices.

Developing the guides also required the author to explicitly consider and formulate preferences that might otherwise have remained implicit. In some cases, the process of discussing and documenting conventions prompted him to consider aspects of the project that he might otherwise have overlooked.

### Documentation as a means of developing standards

The discussion concerning paragraphing conventions provides a concrete example.

During the review of the tutorial, the author noticed that ChatGPT frequently divided explanations into numerous relatively short paragraphs. Although the individual paragraphs might be grammatically appropriate, the resulting text sometimes appeared fragmented and interrupted the progression of the explanation. This observation led to a discussion about the purpose of paragraphs, the relationship between individual sentences and the importance of maintaining a coherent narrative. The resulting decision was documented in the relevant development guides through [issue #45](https://github.com/thomas-rasmussen/git-tutorial/issues/45).

The process involved several activities.

1. Identifying a recurring problem.
2. Examining concrete examples.
3. Discussing what constituted an appropriate solution.
4. Establishing and documenting a general convention.
5. Incorporating the convention into subsequent review criteria.

Documenting the convention helped communicate the author's preferences to ChatGPT. It also provided the author with an explicit criterion for evaluating future contributions.

Similar considerations apply to decisions concerning terminology, the structure of exercises, the presentation of examples and the visual appearance of diagrams.

An additional potential benefit of involving AI in an existing project is that having to explain established working practices may reveal assumptions, preferences and conventions that have never been explicitly documented.

### Memory and continuity

One of the most recurring frustrations experienced by the author was ChatGPT's occasional failure to follow previously established instructions. Even after developing extensive documentation, the author found it necessary to remain attentive to whether the agreed conventions were being applied consistently.

The consequences of these deviations have generally been minor during the development of the tutorial. The author also considers the resulting need to remain attentive potentially beneficial, since it encourages continued involvement in the work.

The discussion identified several possible challenges associated with maintaining continuity throughout an extensive collaboration.

- Retaining decisions made during previous conversations.
- Maintaining awareness of instructions provided earlier in an extensive conversation.
- Identifying and consulting relevant development guides.
- Consistently applying documented conventions.
- Maintaining awareness of the broader objectives while concentrating on individual tasks.

The author has particularly experienced problems with the consistent application of documented instructions. He has not established the underlying technical reasons for these deviations.

The experience illustrates the importance of distinguishing between documenting how a task should be performed and independently establishing whether the task has been performed accordingly. The consequences of overlooking an instruction also depend considerably on its nature. A deviation from an established paragraphing convention and a deviation from a prespecified definition of a study population would warrant very different levels of concern.

### Project management

The organization of outstanding tasks evolved throughout the development of the tutorial. Initially, the author maintained a relatively simple TODO file. As the project expanded, outstanding tasks were transferred to GitHub Issues, a system for documenting, organizing and tracking individual tasks associated with a project.

The author considers this transition particularly valuable. Individual issues can contain information about:

- The background and motivation for a task.
- The intended objective.
- The scope of the work.
- Decisions made during preliminary investigations.
- Individual activities required to complete the task.
- Dependencies on other tasks.
- Verification requirements.
- Progress and completion.

By maintaining separate descriptions of outstanding tasks, the author and ChatGPT have been able to divide a relatively complicated project into manageable components. At the time of the discussion, the author considered the remaining work required to complete the tutorial extensively documented through the issue system.

This approach also made it possible to concentrate on individual tasks without losing track of improvements identified during the development of other parts of the tutorial.

### Managing emerging ideas and limiting the scope of individual tasks

The development of the tutorial frequently involved identifying potential improvements outside the immediate scope of the task being undertaken.

The review of the chapter concerning remote repositories provides an example. During this review, a discussion identified an opportunity to improve the explanation of how to interrupt a running command using Ctrl+C in the Git Bash appendix.

ChatGPT investigated the existing material and initially recommended implementing the improvement immediately. The author questioned whether this was appropriate given the scope of the ongoing chapter review.

The improvement was subsequently documented separately in [issue #24](https://github.com/thomas-rasmussen/git-tutorial/issues/24). The issue described the motivation for the change, the intended improvements and when they should be addressed. This allowed the original chapter review to continue without incorporating an unrelated revision.

The example illustrates several potential contributions of an AI assistant to project management.

- Identifying opportunities for improvement.
- Investigating existing material.
- Evaluating possible solutions.
- Formulating individual tasks.
- Documenting decisions and proposed activities.
- Establishing relationships between tasks.
- Maintaining an overview of outstanding work.

It also illustrates the importance of critically evaluating recommendations concerning the scope and prioritization of work. An AI assistant may identify and investigate improvements that are individually worthwhile but inappropriate to pursue immediately. The ability to generate additional ideas and implement changes relatively efficiently can itself contribute to an expansion of the scope of a project.

### Maintaining continuity across conversations

Extensive development tasks have frequently been divided across multiple conversations with ChatGPT. This approach has worked well in the author's experience. Individual conversations could concentrate on a particular subject, chapter, exercise or technical problem while the broader project context was maintained through documentation and the repository.

The different types of documentation served complementary purposes.

| Documentation | Question addressed |
|---|---|
| Project description | What are we trying to accomplish? |
| Development guides | How have we agreed to work? |
| Individual task descriptions | What are we currently trying to accomplish? |
| Completed tasks and documented decisions | What have we already done and decided? |
| Project files and version history | What is the current state of the project, and how has it changed? |

When moving to a new conversation, the collaboration frequently involved preparing a brief description of the current task, relevant files, completed activities, established decisions and intended next steps. This allowed the subsequent conversation to begin with a clearly defined objective and references to relevant project material.

An important consideration is that much of the information required to continue the collaboration was maintained independently of any individual conversation. Consequently, the ability to continue working on the project was less dependent on the AI assistant retaining a complete account of all previous interactions.

### The administrative overhead of structured collaboration

Extensive documentation, formal review procedures and systematic project management can require considerable administrative work.

The author nevertheless considers the organizational structure established during the development of the tutorial manageable.

One contributing factor is that ChatGPT performs much of the work associated with maintaining this structure. For example, ChatGPT frequently assists with:

- Investigating emerging problems.
- Summarizing discussions.
- Formulating descriptions of individual tasks.
- Documenting objectives and completion criteria.
- Updating development guides.
- Preparing summaries for subsequent conversations.
- Maintaining an overview of outstanding activities.

The author evaluates the recommendations, establishes priorities and approves consequential decisions. This represents another example of AI assistance making it feasible to maintain a more extensive organizational structure than the author might otherwise have considered practical.

The author acknowledges that the procedures adopted during the development of the tutorial may exceed the requirements of smaller projects. He has yet to establish which elements he would retain when undertaking a less extensive project, such as developing an individual statistical analysis plan or preparing a scientific manuscript.

### Relevance to research activities

The working practices developed during the tutorial project have several potential applications in research.

| Tutorial development practice | Potential research equivalent |
|---|---|
| Language and terminology conventions | Definitions, abbreviations and reporting conventions |
| Visual design guides | Specifications for tables and figures |
| Technical verification procedures | Programming and analysis validation procedures |
| Chapter structure conventions | Agreed structures for protocols and statistical analysis plans |
| AI collaboration guide | Responsibilities, delegation and review procedures |
| Individual project issues | Outstanding analyses, documentation tasks and reviewer comments |

Several of these working practices can be implemented independently of the particular software used during the development of the tutorial. For example, a structured task list maintained in a document or spreadsheet could record descriptions of outstanding tasks, priorities, completion criteria and progress.

Project-specific documentation could similarly be maintained in ordinary documents, approved shared folders or existing knowledge management systems.

The author already employs simpler versions of some of these working practices in his professional activities.

The appropriate degree of documentation and standardization remains dependent on the individual project. The distinction between documenting existing working practices, establishing project-specific conventions and imposing common standards across research projects is explored further in Discussion 7.

### Subscription costs and usage limitations

The author's initial experimentation with ChatGPT involved access through a free subscription. As the extent of the collaboration increased, he obtained a paid subscription. He considers the personal subscription cost relatively modest compared with the value obtained throughout the development of the tutorial.

However, sustained collaboration introduced practical considerations that had been largely irrelevant during his initial experimentation.

During an extensive review of the chapter concerning rebasing, the author exhausted a short-term usage allowance despite having a substantial proportion of his longer-term allowance remaining. This experience initially raised concerns about whether it would be possible to continue collaborating with ChatGPT to the same extent.

The author subsequently found the limitations manageable. Dividing extensive development tasks across multiple conversations also worked well, although the effect of this practice on the consumption of available resources was never established.

He remains uncertain about how extensively these limitations might affect larger projects involving more frequent or resource-intensive interactions. The author would generally be comfortable relying on AI assistance when working towards a deadline, provided that potential limitations on access and usage had been considered in advance.

The experience raised several practical questions concerning sustained professional use of AI.

- How predictable are the costs associated with extensive AI-assisted development?
- How frequently might usage limitations interrupt ongoing work?
- How dependent would a project become on continued access to a particular AI assistant?
- How easily could work continue if access became temporarily unavailable?
- How do the practical requirements of occasional experimentation differ from those of sustained professional use?

The author's experience with a personal subscription provides insufficient information to assess the costs or practical implications of introducing AI assistance throughout an organization.

### Starting a similar project today

Based on his experiences developing the tutorial, the author would approach another comparable project somewhat differently.

He would begin by independently establishing a preliminary outline of the project, including its objectives, scope, structure and anticipated components. He would subsequently involve AI in critically reviewing and refining these plans, identifying potential problems and investigating alternative approaches.

Having established the overall direction of the project, he would temporarily discontinue the collaboration to conduct the necessary independent research.

He would then return to working with AI during the implementation and subsequent review of the project.

| Stage | Approach |
|---|---|
| Preliminary planning | Independent |
| Discussion and refinement of plans | Collaborative |
| Research and development of foundational knowledge | Independent |
| Implementation | Collaborative |
| Verification and review | Collaborative and independent |

This proposed working practice reflects the author's desire to establish his own initial understanding of a project, benefit from critical feedback and develop the knowledge necessary to evaluate subsequent contributions. It also illustrates that extensive use of AI can coexist with deliberately established periods of independent work.

The development of the presentation accompanying this document incorporates a similar principle through the inclusion of an independent reflection phase between collaborative planning and subsequent discussion.

This approach represents how the author currently anticipates organizing another comparable project. Its suitability for other types of projects remains to be investigated.

## 7. Transfer to clinical epidemiology

### Identifying transferable experiences

The development of an extensive educational resource about Git differs considerably from the author's everyday professional activities within clinical epidemiology. His professional responsibilities primarily involve developing research protocols and statistical analysis plans, managing data, performing statistical analyses, preparing results for publication and contributing to scientific articles.

An important objective of the discussions was therefore to identify which experiences from the tutorial project might be relevant to these activities.

The author initially identified language review, documentation, discussion and planning as particularly promising applications. When considering which activities he would personally prioritize if an appropriate AI assistant became available for his research projects, he identified two areas of particular interest.

- Developing and refining research protocols and statistical analysis plans.
- Documenting existing programs and the organization of research projects.

The discussion subsequently explored several additional possibilities. The examples presented in this section assume that the relevant activities are permitted and that the necessary tools and information can be made available appropriately. They represent potential applications that the author would be interested in investigating or that emerged during the discussions.

### Developing research protocols and statistical analysis plans

The author considers the development of research protocols and statistical analysis plans (SAPs) one of the most immediately interesting applications of AI-assisted collaboration. Developing a comprehensive and internally consistent protocol or SAP can be a particularly demanding task. Decisions concerning individual aspects of a study may have implications for numerous other sections of the document.

Several parallels can be drawn between developing the Git tutorial and developing a protocol or SAP.

| Developing the Git tutorial | Developing a protocol or SAP |
|---|---|
| Establishing educational objectives | Establishing research objectives |
| Defining the scope of the tutorial | Defining the scope of the study |
| Establishing the progression of chapters | Establishing relationships between research questions and planned analyses |
| Maintaining consistent terminology | Maintaining consistent definitions of exposures, outcomes and covariates |
| Identifying missing explanations | Identifying insufficiently specified procedures |
| Identifying implicit prerequisites | Identifying implicit assumptions |
| Reviewing individual chapters | Reviewing individual sections |
| Reviewing the tutorial as a whole | Reviewing the consistency and completeness of the entire document |

The author would approach the development of a protocol or SAP by independently establishing the preliminary ideas, scope and structure of the study and preparing a rough initial draft. He would subsequently use this material as the starting point for an extensive collaboration with AI, critically discussing and refining individual aspects of the document.

Potential contributions from an AI assistant could include:

- Identifying inconsistencies between sections.
- Identifying ambiguous or insufficiently specified procedures.
- Identifying terminology that is used inconsistently.
- Investigating whether the planned analyses address the stated research objectives.
- Identifying assumptions that have not been explicitly documented.
- Discussing alternative methodological approaches.
- Improving the clarity and precision of individual explanations.
- Investigating the implications of proposed revisions elsewhere in the document.

The last consideration has a particularly close parallel to the development of the tutorial. For example, consider a hypothetical situation where researchers revise the definition of a study population following a discussion with their collaborators.

Such a revision could have implications for several aspects of the study.

- Eligibility criteria.
- Definition of the study population.
- Start and end of follow-up.
- Descriptive analyses.
- Subgroup analyses.
- Sensitivity analyses.
- Presentation and interpretation of results.

An AI assistant could potentially investigate the existing document and identify sections requiring reconsideration following the decision. Similar activities were undertaken repeatedly during the development of the tutorial when revising terminology, introducing new concepts or modifying the progression of educational material.

The researchers would remain responsible for evaluating the identified issues and determining which changes were appropriate.

### Documenting existing programs and project structures

The author considers documentation of existing programs and project structures another particularly promising application. Research projects may involve numerous programs, intermediate datasets, supporting documents and individual analytical procedures. Understanding the relationships between these components can require considerable investigation, particularly when returning to a project after an extended period or when responsibility for a project changes.

An AI assistant with appropriate access to the relevant material could potentially assist with documenting:

- The overall purpose and organization of a project.
- The responsibilities of individual programs.
- The relationships and dependencies between programs.
- The order in which programs should be executed.
- The inputs and outputs of individual procedures.
- The construction of derived variables.
- The relationships between implemented analyses and the corresponding methodological specifications.
- Decisions and assumptions that may require further documentation.

The resulting documentation could be reviewed and refined by researchers familiar with the project.

An additional consideration concerns the distinction between documenting what a program currently does and explaining why a particular implementation was chosen. An AI assistant might be able to establish how a variable is constructed by examining the corresponding code. Establishing the scientific or practical justification for that definition may require information that is unavailable from the implementation itself.

Similarly, AI-generated documentation of an incorrect implementation could accurately describe the behavior of the program while leaving the underlying error undetected.

The process of developing documentation could therefore also provide an opportunity to identify inconsistencies, investigate undocumented decisions and reconsider existing implementations.

### Documentation and standardization

The discussion identified an important distinction between documenting existing working practices and standardizing how different research projects should be organized.

The development of the tutorial benefited considerably from establishing consistent conventions across the project. However, the author is cautious about transferring this experience directly to the standardization of research projects.

Individual studies may differ substantially in their objectives, data sources, methodological requirements, programming approaches and organizational circumstances. Requiring all projects to follow the same programming structure could introduce unnecessary complexity or interfere with otherwise appropriate working practices.

The discussion distinguished between three activities.

| Activity | Example |
|---|---|
| Documentation | Describing the existing organization of a research project and explaining how its programs are used |
| Project-specific conventions | Establishing naming conventions, documentation requirements and programming practices appropriate to an individual study |
| Standardization across projects | Requiring multiple studies to follow common organizational and programming conventions |

The author sees considerable potential in improving documentation while remaining cautious about the extent to which common standards should be imposed across studies. One potential advantage of AI assistance is the possibility of accommodating differences between existing projects. An AI assistant could investigate and document the organization of an individual project while preserving its existing structure.

A similar consideration applies to the development guides established during the Git tutorial project. Several of these guides are highly specific to the educational objectives and technical implementation of the tutorial. They would be inappropriate for many other projects, even if those projects involved the same author.

The transferable experience concerns the process of identifying, establishing and documenting appropriate working practices within a project. Determining which conventions should be shared across projects requires separate consideration.

### Implementing well-defined data management tasks

Although the author remains uncertain about the desirability of extensively automating data management, he identified individual programming tasks where he would be interested in investigating AI-assisted implementation.

One example concerns the implementation of existing code lists in registry-based research. Researchers may spend considerable time translating extensive lists of diagnostic, procedural or pharmaceutical codes into programming instructions. This can be a relatively straightforward task that is nevertheless time-consuming and susceptible to errors.

The example illustrates an important distinction between two activities.

- Determining which codes should be included in the definition of an exposure, outcome or other variable.
- Implementing an established code list in a program.

The first activity may require extensive clinical and epidemiological expertise. The second may involve a substantial amount of relatively mechanical programming. The author would consider using AI to develop an initial implementation of an established code list, followed by independent evaluation and verification.

Depending on the nature of the code list and the underlying data, relevant verification activities might include investigating whether:

- All supplied codes have been included.
- Additional codes have inadvertently been introduced.
- Exact matches and matches involving code prefixes are implemented as intended.
- Differences in the representation of individual codes have been handled appropriately.
- Missing values are handled as intended.
- The resulting variable corresponds to the agreed definition.

Such activities could provide an opportunity to investigate AI-assisted programming while retaining control over the substantive decisions underlying the implementation.

The example also illustrates the importance of defining an appropriate boundary for delegation. The desirability of delegating the implementation of an agreed definition does not necessarily imply that the underlying definition should also be delegated.

### Quality assurance and independent double programming

The author has yet to determine which applications of AI would provide the greatest value in the quality assurance of his everyday research activities. One possibility he would be particularly interested in investigating is the use of AI to independently implement an entire study based on the SAP and accompanying documentation.

The discussion distinguished this approach from asking AI to review an existing implementation.

When reviewing existing code, an AI assistant is explicitly exposed to the researcher's solution. An alternative approach would be to supply the relevant methodological specifications and documentation while withholding the original implementation. The researcher and AI assistant could subsequently produce separate implementations of the study, allowing the resulting outputs to be compared.

A hypothetical procedure might involve the following activities.

1. Establishing the methodological specifications and supporting documentation.
2. Developing the researcher's implementation.
3. Providing an AI assistant with the specifications and relevant documentation independently of the researcher's implementation.
4. Developing an additional implementation using AI.
5. Comparing intermediate datasets, population counts, derived variables and analytical results.
6. Investigating discrepancies between the implementations.
7. Revising the specifications, documentation or implementations where appropriate.

Potential benefits could include:

- Identifying programming errors.
- Identifying ambiguous methodological specifications.
- Identifying undocumented decisions made during data management.
- Investigating discrepancies between the intended and implemented analyses.
- Evaluating whether the existing documentation is sufficient to reproduce the study.

The last consideration is particularly interesting. Even an unsuccessful attempt to reproduce an analysis might reveal important limitations in the accompanying documentation.

However, agreement between two implementations would provide limited reassurance about errors originating from incorrect methodological specifications, shared assumptions or common misunderstandings of the underlying data. The degree of independence between the implementations would also require careful consideration. It would depend partly on the information available to the AI assistant and the extent to which the development of one implementation influenced the other.

The author has not evaluated this approach in practice and remains uncertain about its feasibility, reliability and potential benefits.

### Methodological discussions

The author considers discussions concerning statistical methodology a potentially valuable application, even in circumstances where AI cannot access project-specific material. As discussed in Discussion 3, he would be interested in using AI to explore alternative approaches, investigate assumptions and challenge preliminary interpretations, followed by independent investigation of the relevant methodology.

Such discussions might also provide opportunities to develop an understanding of unfamiliar methods or investigate particular aspects of familiar methods in greater depth. For example, someone investigating a statistical method might wish to explore the following questions.

- Why is a particular assumption necessary?
- What are the consequences of violating it?
- How does the method relate to an alternative approach?
- Can the underlying principle be illustrated using a simplified example?
- Under which circumstances might a particular interpretation be inappropriate?

These activities have a close parallel to the author's experience of investigating the underlying mechanisms of Git through extensive discussions with ChatGPT. The ability to continue asking questions and request explanations at different levels of detail may be particularly useful when investigating unfamiliar methodological subjects.

The author would nevertheless remain cautious about accepting methodological recommendations without independent evaluation.

### Potential applications under restricted working conditions

The freedom to experiment with AI during the development of the tutorial differs considerably from the conditions under which the author ordinarily conducts research. Research activities may involve sensitive personal data, confidential information, restricted computing environments, contractual obligations, institutional requirements and publication guidelines.

The availability of an AI assistant does not independently establish whether it may be used for a particular activity or which information may be supplied to it.

Depending on the applicable requirements, it may nevertheless be possible to explore some of the working practices identified during the development of the tutorial without involving actual research material.

Potential examples include:

- Discussing general statistical and methodological questions.
- Investigating programming problems using independently constructed examples.
- Exploring the behavior of programming languages and software.
- Investigating publicly available documentation.
- Requesting explanations of unfamiliar technical concepts.
- Discussing general approaches to documentation and project organization.

The author considers the use of AI to investigate questions that he would ordinarily have approached using an internet search engine a particularly accessible starting point.

An important difference is the ability to ask follow-up questions, challenge an explanation and investigate specific aspects of the subject in greater depth. The convenience of obtaining an explanation does not establish its reliability. The distinction between requesting an explanation and independently evaluating the information remains relevant.

### Differences between the tutorial project and research activities

The author considers the Git tutorial an unusual project in the context of his professional activities.

Although several of the working practices appear potentially transferable, the discussion identified important differences between the circumstances under which the tutorial was developed and those commonly encountered in research.

| Git tutorial | Research activities |
|---|---|
| The author had considerable freedom to determine working practices | Decisions may require agreement among multiple collaborators |
| Additional ideas could be investigated relatively freely | Additional investigations may be constrained by budgets, deadlines and prespecified analyses |
| Project materials were suitable for public distribution | Research material may be confidential or subject to restrictions |
| Many technical examples could be reproduced directly | Some methodological decisions require extensive professional judgment |
| Errors generally had relatively limited consequences | Errors may influence scientific conclusions and subsequent decisions |
| The author could determine how to acknowledge AI involvement | Institutional, contractual and publication requirements may apply |

The author's personal motivation for developing the tutorial also influenced the nature of the collaboration. He enjoyed investigating unfamiliar subjects and had considerable freedom to pursue ideas beyond the immediate objectives of the project. These circumstances contributed to the educational value of the collaboration and his willingness to undertake extensive discussions and refinements.

A research project with predetermined deliverables and a strict deadline might provide considerably less opportunity for such exploration. The author expects that the practical limitations of transferring his experiences to research activities will become clearer through direct experimentation and subsequent evaluation.

### Potential applications for further investigation

The discussion identified several applications that differ in their relationship to the author's existing experience and the extent to which they would require further investigation.

| Potential application | Relationship to the author's experience |
|---|---|
| Developing and reviewing protocols and SAPs | Closely related to the collaborative development and review of tutorial chapters |
| Documenting existing programs and project structures | Related to the development of supporting documentation and project management procedures |
| Methodological discussions and learning | Related to the investigation of technical subjects through extensive discussions |
| Implementing well-defined programming tasks | Related to delegating technical implementations with clearly specified objectives |
| Reviewing existing programs and analyses | Related to technical verification and critical review |
| Independent double programming | A potential quality assurance application requiring practical investigation |
| Extensive automation of data management | An application involving unresolved questions concerning knowledge acquisition and verification |
| Standardization across research projects | Requires consideration of differences between individual projects |

The author's experiences with the tutorial provide a starting point for investigating these possibilities. Their practical usefulness, appropriate scope and limitations in clinical epidemiological research remain to be established.

## 8. Professional implications and overall assessment

### The author's initial expectations and subsequent experience

The author initially approached AI-assisted development with relatively modest expectations and considerable reservations about its potential consequences for his own learning and intellectual involvement. His original intention was to investigate whether AI could assist with proofreading existing material. He had little previous experience with more extensive applications of generative AI and had not given substantial consideration to its implications for his professional future.

His subsequent experience has been overwhelmingly positive, although several of his original concerns remain unresolved.

The discussion identified several developments in the author's perception of AI throughout the project.

| Initial expectations and concerns | Subsequent experience |
|---|---|
| Expected assistance with spelling and grammar | Extensive collaboration on most aspects of the project |
| Concerned that he would contribute very little himself | Extensive involvement in intellectual discussions and decisions |
| Concerned that he would learn less | Learned considerably more than anticipated |
| Concerned about losing existing competencies | Practices certain competencies less frequently and remains uncertain about the long-term consequences |
| Limited expectations regarding the capabilities of AI | Developed a considerably more ambitious and polished educational resource |
| Concerned about the consequences of delegating work | Experienced an increased sense of personal accomplishment |

The author considers the experience positive, productive and efficient. He believes that the quality of the resulting tutorial substantially exceeds what he could realistically have achieved independently. At the same time, he recognizes that his experiences concern a particular project undertaken under unusually favorable circumstances for extensive experimentation.

### The extent of human involvement in AI-assisted work

One of the most important observations for the author concerns the difference between his initial perception of AI-assisted work and his subsequent experience.

Someone with limited experience using AI might imagine that delegating a substantial task involves supplying a description of the desired product, allowing AI to produce it and subsequently accepting the result. Although AI can be used in that manner, the author's experience illustrates a considerably more involved approach.

Throughout the development of the tutorial, the collaboration repeatedly involved activities such as:

- Establishing objectives and requirements.
- Investigating existing material.
- Discussing possible approaches.
- Identifying weaknesses in proposed solutions.
- Evaluating competing recommendations.
- Agreeing on implementation decisions.
- Reviewing and verifying the resulting material.
- Reconsidering previous decisions when necessary.

A considerable proportion of the actual writing, programming and technical implementation was eventually delegated to ChatGPT. Nevertheless, the author remained extensively involved in the intellectual development of the project. In several respects, he spent more time discussing, investigating and evaluating individual decisions than he anticipated he would have spent working independently.

The author considers this distinction particularly important when communicating his experiences to people unfamiliar with sustained AI-assisted collaboration.

The extent to which AI produces the individual components of a project provides limited information about the extent of the human involvement underlying those components.

### Increased productivity and changing expectations

The author is cautiously optimistic about the implications of AI for his profession.

One consideration contributing to this optimism is the relationship between increased productivity and increased expectations concerning the quality and scope of work.

During the development of the tutorial, improvements in the efficiency of individual tasks were accompanied by considerable increases in the author's expectations of the resulting product. Activities that he would previously have considered impractical became feasible. These included maintaining extensive documentation, systematically verifying examples and exercises, automating technical procedures and establishing consistent visual conventions across approximately 100 diagrams.

The author consequently spent more time developing the tutorial than he originally anticipated, despite becoming considerably more efficient at performing many individual tasks.

The discussion raised the possibility that similar developments could occur in research activities. For example, researchers might be able to undertake more extensive quality assurance, maintain more comprehensive documentation, investigate additional methodological considerations or independently reproduce analyses that would previously have been prohibitively resource-intensive.

Some of these activities might subsequently influence expectations concerning the quality and thoroughness of research projects.

The author considers this one possible implication of increased productivity. His experiences with the tutorial provide insufficient grounds for determining whether similar developments will occur in research or how they might influence employment and professional responsibilities.

Several questions were therefore considered more appropriate for discussion with colleagues.

- If AI makes individual activities considerably more efficient, how should the resulting capacity be used?
- Will increased efficiency allow researchers to complete projects more quickly, undertake additional projects or investigate individual projects more thoroughly?
- Which activities that are currently considered impractical might become feasible?
- How might expectations concerning documentation, verification and reproducibility change?
- How might increased productivity influence the organization and distribution of professional responsibilities?

### Technological development and professional expertise

During the discussions, the author drew a comparison with previous technological developments, including the introduction of electronic calculators and the increasing availability of personal computers. The analogy was motivated by the observation that the automation of calculations and the availability of increasingly powerful computational resources have expanded the range of activities feasible within mathematics, statistics and research.

The author considers the possibility of similar developments with AI a reason for optimism.

However, the analogy has limitations. AI can participate in formulating solutions, evaluating arguments, developing written material and making recommendations about the direction of a project. Several of these activities involve different considerations from those associated with automating numerical calculations. The analogy is therefore intended to encourage discussion about the relationship between technological development and professional practice. It does not establish how the introduction of AI will affect individual professions.

### Adapting to AI-assisted work

The author considers the ability to adapt to the increasing availability of AI an important professional consideration.

His experiences have prompted him to reconsider which competencies might be particularly valuable when working extensively with AI.

He anticipates that an increasing proportion of relatively routine programming activities could be delegated to AI, including some of the extensive programming involved in data management. At the same time, he has found considerable value in developing a broader technical understanding of the tools and systems involved in his own work.

The discussion identified three complementary areas of competence.

| Competence | Potential contribution to AI-assisted work |
|---|---|
| Domain expertise | Establishing appropriate objectives, evaluating methodological choices and interpreting results |
| Technical understanding | Understanding, inspecting, testing and maintaining technical implementations |
| AI collaboration | Communicating objectives, providing context, establishing working practices and critically evaluating AI contributions |

The author considers his existing knowledge of Git and his independent preparation essential to his ability to direct the development of the tutorial. He has also benefited from developing an understanding of subjects such as version control, command-line interfaces, programming, automation and the capabilities and limitations of AI agents.

In clinical epidemiological research, an equivalent consideration concerns the importance of understanding statistical methodology, the assumptions underlying analytical approaches and the interpretation of resulting estimates.

The possibility of delegating the implementation of a statistical analysis raises questions about which competencies researchers need to develop and maintain to evaluate the resulting implementation appropriately.

The discussion identified a distinction between the ability to produce a solution and the ability to evaluate a solution. Increasing automation could influence the relative importance of these competencies.

The author considers the continued development of professional expertise entirely compatible with developing the ability to work effectively with AI.

### Remaining concerns

Despite his positive experience, the author remains concerned about the consequences of extensive delegation for learning, understanding and intellectual independence.

He has personally experienced considerable educational benefits through his collaboration with ChatGPT. He attributes an important part of these benefits to his willingness to request explanations, investigate unfamiliar concepts and challenge recommendations. However, he has also observed that he increasingly delegates activities that he could perform independently and has become more reluctant to produce initial written drafts himself.

The author remains uncertain about the long-term consequences of these changes in his working practices.

His concerns also extend to the possibility of producing technically convincing material without acquiring a sufficient understanding of the underlying subject.

The development of the tutorial has demonstrated to him that substantial technical implementations can be obtained without possessing the competencies necessary to independently reproduce them. Depending on the circumstances, this may be entirely appropriate. In other situations, insufficient understanding could compromise the ability to identify errors, evaluate assumptions or accept responsibility for the result.

The discussion of AI-assisted data management provided a particularly important example. Even if AI could produce a correct analysis-ready dataset, researchers might acquire less knowledge of the underlying data if they were insufficiently involved in its preparation and investigation.

These considerations contributed to the author's assessment that the potential educational and professional benefits of AI depend considerably on how it is used.

### Encouraging informed experimentation

The author hopes that the presentation will encourage colleagues to experiment with AI where appropriate and permitted.

An accessible starting point could be a question that someone would ordinarily investigate using an internet search engine. For example, someone could select a familiar technical or methodological subject and undertake the following activities.

1. Request an explanation of a particular concept or problem.
2. Ask follow-up questions concerning individual aspects of the explanation.
3. Request an alternative explanation or approach.
4. Challenge an assertion or describe a potential limitation.
5. Request relevant documentation or supporting information.
6. Independently evaluate the resulting explanation.

Beginning with a familiar subject may make it easier to recognize both the capabilities and limitations of the AI assistant.

The author considers the opportunity to participate in an extended discussion particularly important. Someone whose previous experience consists primarily of requesting individual answers may have had limited exposure to this aspect of AI-assisted work. The purpose of encouraging experimentation is to allow colleagues to develop their own informed assessments of the potential value of AI in their professional activities.

The presentation is also intended to contribute to broader discussions about appropriate applications of AI, the competencies required to use it responsibly and the practical circumstances under which it could become valuable in research.

### Development of the principal messages

At the conclusion of his independent reflections, the author identified several immediate lessons from his experience.

- Domain expertise remains important when working with AI.
- Independent investigation and preparation are valuable.
- Communication and planning contribute to effective collaboration.
- AI can provide opportunities for further learning.

The subsequent discussions expanded these observations to include the relationship between efficiency and quality, the importance of intellectual involvement, the potential consequences of delegation and the broader implications for professional practice. The author and ChatGPT subsequently agreed on three principal messages for the presentation.

#### 1. AI can enable us to accomplish considerably more

The author's experience extends beyond improvements in the efficiency of individual tasks. AI has provided access to a discussion partner, technical assistance, critical review and opportunities for learning. It has enabled the author to undertake activities he would otherwise have considered impractical and to develop a substantially more ambitious educational resource.

One particularly valuable aspect of the collaboration has been the opportunity to engage in sustained discussions across subjects for which the author did not have an experienced colleague available.

#### 2. How we use AI matters

The author's experience demonstrates that extensive delegation can coexist with substantial intellectual involvement, critical evaluation and learning. At the same time, the ability to obtain solutions without developing a corresponding understanding raises concerns about verification, learning and the maintenance of existing competencies.

The author considers it important to consciously evaluate which activities should be delegated, which require independent investigation and which competencies should be developed or maintained.

An important consideration is what the person performing a task might ordinarily gain from the process itself, in addition to the resulting deliverable.

#### 3. We need to adapt, and our expertise remains valuable

The author considers the development of competencies in AI-assisted work an important opportunity for professional development. His experience has reinforced his appreciation of domain expertise, technical understanding and independent judgment.

Establishing appropriate objectives, recognizing weaknesses in proposed solutions, evaluating evidence and interpreting results remain central to his understanding of effective AI-assisted collaboration.

The author considers the following observation particularly relevant to this message.

> Recognizing a poor solution can require considerably more expertise than requesting a solution.

### Perspective of the presentation

The author intends the presentation to communicate a cautiously optimistic assessment of AI-assisted work while acknowledging its limitations and unresolved questions. He would like colleagues to leave the presentation better informed about the possibilities of working with AI, curious about potential applications and reassured about the continuing value of their professional expertise.

During the final discussion, the author expressed reservations about making predictions concerning the future of AI or the development of individual professions. He considered such predictions beyond the intended scope of an informal presentation based on personal experience.

Three categories of statements were consequently established to guide the development of the presentation.

| Category | Description |
|---|---|
| Personal experiences | What happened during the development of the tutorial |
| Personal assessments | How the author evaluates and interprets those experiences |
| Open questions | What these experiences might imply for everyday research activities |

Several potential predictions were reformulated as questions for discussion.

| Subject | Question for discussion |
|---|---|
| Automation | Which aspects of our work would we be comfortable delegating to AI? |
| Productivity | How should we use the additional capacity if AI makes us more efficient? |
| Professional development | Which competencies should we prioritize developing? |
| Learning | How do we maintain competencies that we increasingly delegate to AI? |
| Professional responsibilities | How might our responsibilities change if AI assumes an increasing proportion of our current tasks? |

The author also decided that the presentation should remain grounded in his own experiences and assessments. The presentation will therefore refrain from reviewing scientific literature, presenting external research findings or making general claims about the effects of AI on learning, productivity or employment. These principles apply to the main presentation, supplementary slides and accompanying presenter notes.
