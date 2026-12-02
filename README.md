# Git tutorial

Source code for a Git tutorial for beginners. The rendered tutorial can be found [here](https://thomas-rasmussen.github.io/git-tutorial/).

How to render tutorial and slides:

- To render the tutorial use the command "quarto render".

- To render the slides use the command "quarto render slides.qmd"

Note, that the slides are not hosted on GitHub Pages.

The tutorial was developed using Quarto and RStudio. ChatGPT was used for language and technical review.


**---TODO: DCE seminar---**

- Slides currently just rendered in root of project with a separate "quarto render slides.qmd" command. This means that the rendered .html file is not published on GitHub pages. this is probably irrelevant. In any case it is not clear to me how to make a better solution. Could maybe manually move rendered slides to doc folder before making commits, but this does not seem feasible.

- Make slides for seminar. Focus on including slides with diagrams from tutorial, and reminders on when to do live-coding examples. Add notes on these slides for what to go through in example?

- How do I best remember what to do in examples without having to do excessive preparations for the seminar? Keep tutorial open on phone beside computer for help if I can't remember exact commands I want to illustrate?

- Keep switching between full-screen slides and a full-screen terminal? Have to test this before seminar, and maybe configure font-size in terminal.

- Have to prepare laptop for seminar. Make sure that the Git installation has not been configured, and is up to date. Remember to set core.editor to Vim if it has been changed. Maybe best to delete Git for Windows and make a fresh installation of everything needed for the seminar.

- Need to familiarize myself with the projector equipment. Pointer/slide changer often seems to not be working. Make sure to check this beforehand.

- Make a program for the day. Include information on each planned session and estimated start and end time. Include information on (lunch) breaks to get a timeline for the entire day.


**---TODO: content---**

**"Remotes"and "Rebasing" chapters**

Only rough outlines / first draft of chapters so far. These chapters need a lot of work still. A lot of the current content is now explained in appendixes, so some topics can be removed/simplified to make the main chapters more focused on learning how to use Git without introducing too many technical details.


**---TODO: technical stuff---**

- Develop a style guide for coloring terminal output. This first step will enable ChatGPT to the coloring instead of me having to do it manually. The second step might be to develop a script to do it, so an LLM does not need to be involved. In connection with this, I need to go through all the CSS classes defined in styles.css. Some are not used anymore, and it might be worth it to rename some of the existing classes to something more appropriate.

- Rerun all examples and exercises from a clean Git for Windows installation,
  to make sure everything works as intended.

- Make sure that "git commit -m 'message'" is consistently used instead of "git commit -m'message'".

- When exporting .drawio diagrmas to .svg, remember to set "Appereance" to "light" to make sure diagrams are displayed correctly when viewed in a browser using a dark theme. Is there a way to automatate this process?

- Make a fresh installation of Git for Windows and check what the default branch name is using the newest
version of Git for Windows. If it is not "main", consider if "master" should be used in tutorial.

- Use style guides for exercises, diagrams, and output colouring when developing/reviewing the tutorial.



