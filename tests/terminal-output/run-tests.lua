-- Expected results, specified independently of the production filter.
local cases = {
  {
    name = "Long status with a tab and special characters",
    kind = "RawBlock",
    expected = '<pre class="terminal">$ git status\n' ..
      'On branch main\n\nChanges to be committed:\n' ..
      '  (use "git restore --staged &lt;file&gt;..." to unstage)\n' ..
      '\t<span class="fmt-git-status-staged">modified:   a&amp;b.txt</span></pre>'
  },
  {
    name = "Short status",
    kind = "RawBlock",
    expected = '<pre class="terminal">$ git status -s\n' ..
      '<span class="fmt-git-status-staged">M</span>' ..
      '<span class="fmt-git-status-unstaged">M</span> file1.txt\n' ..
      '<span class="fmt-git-status-untracked">??</span> file2.txt</pre>'
  },
  {
    name = "Explicit command context",
    kind = "RawBlock",
    expected = '<pre class="terminal"> ' ..
      '<span class="fmt-git-status-unstaged">M</span> file1.txt</pre>'
  },
  {
    name = "Automatic formatting disabled",
    kind = "RawBlock",
    expected = '<pre class="terminal">$ git status -s\n M file1.txt</pre>'
  },
  {
    name = "Manual formatting",
    kind = "RawBlock",
    expected = '<pre class="terminal">$ ls\n' ..
      '<span class="fmt-bash-ls-directory">data</span>/</pre>'
  },
  {
    name = "Ordinary code block",
    kind = "CodeBlock",
    expected = '$ git status -s\n M file1.txt'
  },
  {
    name = "Example 1: Existing raw HTML",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">\n" ..
      "$ git status\n" ..
      "On branch main\n" ..
      "\n" ..
      "Changes to be committed:\n" ..
      "        new file:   file.txt\n" ..
      "</pre>"
  },
  {
    name = "Example 2: Raw HTML with manual formatting",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">\n" ..
      "$ git status\n" ..
      "On branch main\n" ..
      "\n" ..
      "Changes to be committed:\n" ..
      "<span class=\"fmt-git-status-staged\">        new file:   file.txt</span>\n" ..
      "</pre>"
  },
  {
    name = "Example 3: Fenced code block",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "On branch main\n" ..
      "\n" ..
      "Changes to be committed:\n" ..
      "        <span class=\"fmt-git-status-staged\">new file:   file.txt</span></pre>"
  },
  {
    name = "Example 4: Fenced div containing a code block",
    kind = "CodeBlock",
    wrapper = "terminal",
    expected = "$ git status\n" ..
      "On branch main\n" ..
      "\n" ..
      "Changes to be committed:\n" ..
      "        new file:   file.txt"
  },
  {
    name = "Example 5: Explicit raw HTML block",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">\n" ..
      "$ git status\n" ..
      "On branch main\n" ..
      "nothing to commit, working tree clean\n" ..
      "</pre>"
  },
  {
    name = "Example 6: Special characters and whitespace",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ echo \"Hello world\" &gt; file.txt\n" ..
      "$ git status\n" ..
      "On branch main\n" ..
      "\n" ..
      "Untracked files:\n" ..
      "  (use \"git add &lt;file&gt;...\" to include in what will be committed)\n" ..
      "        <span class=\"fmt-git-status-untracked\">file.txt</span></pre>"
  },
  {
    name = "Example 7: Terminal block inside a callout",
    kind = "RawBlock",
    wrapper = "callout-note",
    expected = "<pre class=\"terminal\">$ git status -s\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file1.txt\n" ..
      "<span class=\"fmt-git-status-staged\">A</span>  file2.txt\n" ..
      "<span class=\"fmt-git-status-untracked\">??</span> file3.txt</pre>"
  },
  {
    name = "Example 8: Output without a command",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">diff --git a/file.txt b/file.txt\n" ..
      "index 85e8799..ebfc449 100644\n" ..
      "--- a/file.txt\n" ..
      "+++ b/file.txt\n" ..
      "@@ -1 +1 @@\n" ..
      "-Old content\n" ..
      "+New content</pre>"
  },
  {
    name = "Example 9: Automatic formatting disabled",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s\n" ..
      " M file1.txt\n" ..
      "A  file2.txt\n" ..
      "?? file3.txt</pre>"
  },
  {
    name = "Example 10: Explicit command context",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"> <span class=\"fmt-git-status-unstaged\">M</span> file1.txt\n" ..
      "<span class=\"fmt-git-status-staged\">A</span>  file2.txt\n" ..
      "<span class=\"fmt-git-status-untracked\">??</span> file3.txt</pre>"
  },
  {
    name = "Example 11: Multiple commands",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file1.txt\n" ..
      "$ git add file1.txt\n" ..
      "$ git status -s\n" ..
      "<span class=\"fmt-git-status-staged\">M</span>  file1.txt</pre>"
  },
  {
    name = "Example 12: Ordinary code block",
    kind = "CodeBlock",
    expected = "$ git status -s\n" ..
      " M file1.txt\n" ..
      "A  file2.txt\n" ..
      "?? file3.txt"
  },
  {
    name = "Example 13: Output resembling Git status",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file1.txt\n" ..
      "$ cat file2.txt\n" ..
      " M file3.txt\n" ..
      "A  file4.txt</pre>"
  },
  {
    name = "Example 14: Empty terminal prompt",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file1.txt\n" ..
      "$</pre>"
  },
  {
    name = "Example 15: Long status with multiple sections",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "On branch main\n" ..
      "Changes to be committed:\n" ..
      "  (use \"git restore --staged &lt;file&gt;...\" to unstage)\n" ..
      "        <span class=\"fmt-git-status-staged\">modified:   file1.txt</span>\n" ..
      "        <span class=\"fmt-git-status-staged\">new file:   file2.txt</span>\n" ..
      "\n" ..
      "Changes not staged for commit:\n" ..
      "  (use \"git add &lt;file&gt;...\" to update what will be committed)\n" ..
      "        <span class=\"fmt-git-status-unstaged\">modified:   file3.txt</span>\n" ..
      "        <span class=\"fmt-git-status-unstaged\">deleted:    file4.txt</span>\n" ..
      "\n" ..
      "Untracked files:\n" ..
      "  (use \"git add &lt;file&gt;...\" to include in what will be committed)\n" ..
      "        <span class=\"fmt-git-status-untracked\">file5.txt</span>\n" ..
      "        <span class=\"fmt-git-status-untracked\">file6.txt</span></pre>"
  },
  {
    name = "Example 16: Long status with automatic formatting disabled",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "On branch main\n" ..
      "Changes to be committed:\n" ..
      "        new file:   file.txt</pre>"
  },
  {
    name = "Example 17: Long status excerpt",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">Changes to be committed:\n" ..
      "        <span class=\"fmt-git-status-staged\">new file:   file.txt</span></pre>"
  },
  {
    name = "Example 18: Other output resembling long status",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "On branch main\n" ..
      "Changes to be committed:\n" ..
      "        <span class=\"fmt-git-status-staged\">new file:   file.txt</span>\n" ..
      "\n" ..
      "$ cat file.txt\n" ..
      "Changes to be committed:\n" ..
      "        new file:   another-file.txt</pre>"
  },
  {
    name = "Example 19: Short status with different change types",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s\n" ..
      "<span class=\"fmt-git-status-staged\">A</span>  file1.txt\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file2.txt\n" ..
      "<span class=\"fmt-git-status-staged\">M</span><span class=\"fmt-git-status-unstaged\">M</span> file3.txt\n" ..
      "<span class=\"fmt-git-status-untracked\">??</span> file4.txt\n" ..
      "<span class=\"fmt-git-status-staged\">D</span>  file5.txt\n" ..
      " <span class=\"fmt-git-status-unstaged\">D</span> file6.txt\n" ..
      "<span class=\"fmt-git-status-staged\">R</span>  old.txt -&gt; new.txt</pre>"
  },
  {
    name = "Example 20: Alternative short status option",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --short\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file1.txt\n" ..
      "<span class=\"fmt-git-status-staged\">A</span>  file2.txt\n" ..
      "<span class=\"fmt-git-status-untracked\">??</span> file3.txt</pre>"
  },
  {
    name = "Example 21: Porcelain output",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --porcelain\n" ..
      " M file1.txt\n" ..
      "A  file2.txt\n" ..
      "?? file3.txt</pre>"
  },
  {
    name = "Example 22: Unmerged status indicators",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s\n" ..
      "<span class=\"fmt-git-status-unmerged\">DD</span> file1.txt\n" ..
      "<span class=\"fmt-git-status-unmerged\">AU</span> file2.txt\n" ..
      "<span class=\"fmt-git-status-unmerged\">UD</span> file3.txt\n" ..
      "<span class=\"fmt-git-status-unmerged\">UA</span> file4.txt\n" ..
      "<span class=\"fmt-git-status-unmerged\">DU</span> file5.txt\n" ..
      "<span class=\"fmt-git-status-unmerged\">AA</span> file6.txt\n" ..
      "<span class=\"fmt-git-status-unmerged\">UU</span> file7.txt</pre>"
  },
  {
    -- Source: `part1-ch02-getting-started.qmd`, line 119.
    name = "Example T1: Untracked file before first commit",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "On branch main\n" ..
      "\n" ..
      "No commits yet\n" ..
      "\n" ..
      "Untracked files:\n" ..
      "  (use \"git add &lt;file&gt;...\" to include in what will be committed)\n" ..
      "        <span class=\"fmt-git-status-untracked\">file1.txt</span>\n" ..
      "\n" ..
      "nothing added to commit but untracked files present (use \"git add\" to track)</pre>"
  },
  {
    -- Source: `part1-ch02-getting-started.qmd`, line 234.
    name = "Example T2: Full Git Bash prompt and unstaged changes",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">username@computer-id MINGW64 ~/example-getting-started (main)\n" ..
      "$ echo \"New changes\" &gt;&gt; file1.txt\n" ..
      "$ git status\n" ..
      "On branch main\n" ..
      "Changes not staged for commit:\n" ..
      "  (use \"git add &lt;file&gt;...\" to update what will be committed)\n" ..
      "  (use \"git restore &lt;file&gt;...\" to discard changes in working directory)\n" ..
      "        <span class=\"fmt-git-status-unstaged\">modified:   file1.txt</span>\n" ..
      "\n" ..
      "no changes added to commit (use \"git add\" and/or \"git commit -a\")</pre>"
  },
  {
    -- Source: `app-git-index.qmd`, line 174.
    name = "Example T3: Short status with staged and unstaged changes",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ echo \"Further updated contents of file2\" &gt; file2.txt\n" ..
      "$ git status -s\n" ..
      "<span class=\"fmt-git-status-staged\">M</span><span class=\"fmt-git-status-unstaged\">M</span> file2.txt\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file3.txt</pre>"
  },
  {
    -- Source: `part1-ch06-branching-and-merging.qmd`, line 431.
    name = "Example T4: Long status with unmerged paths",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "On branch main\n" ..
      "You have unmerged paths.\n" ..
      "  (fix conflicts and run \"git commit\")\n" ..
      "  (use \"git merge --abort\" to abort the merge)\n" ..
      "\n" ..
      "Unmerged paths:\n" ..
      "  (use \"git add &lt;file&gt;...\" to mark resolution)\n" ..
      "\t<span class=\"fmt-git-status-unmerged\">both modified:   file.txt</span>\n" ..
      "\n" ..
      "no changes added to commit (use \"git add\" and/or \"git commit -a\")</pre>"
  },
  {
    -- Source: `part1-ch06-branching-and-merging.qmd`, line 547.
    name = "Example T5: Staged resolution of merge conflicts",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ cat file.txt\n" ..
      "Original content\n" ..
      "Main content\n" ..
      "Feature content\n" ..
      "$ git add file.txt\n" ..
      "$ git status\n" ..
      "On branch main\n" ..
      "All conflicts fixed but you are still merging.\n" ..
      "  (use \"git commit\" to conclude merge)\n" ..
      "\n" ..
      "Changes to be committed:\n" ..
      "\t<span class=\"fmt-git-status-staged\">modified:   file.txt</span></pre>"
  },
  {
    -- Source: `app-ignoring-files.qmd`, line 234.
    name = "Example T6: Long status with the -u option",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ touch scripts/clean-data.R scripts/analyses.R\n" ..
      "$ touch data/clean-data.rds output/analyses.pdf\n" ..
      "$ git status -u\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "  (use \"git add &lt;file&gt;...\" to include in what will be committed)\n" ..
      "        <span class=\"fmt-git-status-untracked\">data/clean-data.rds</span>\n" ..
      "        <span class=\"fmt-git-status-untracked\">scripts/analyses.R</span>\n" ..
      "        <span class=\"fmt-git-status-untracked\">scripts/clean-data.R</span>\n" ..
      "\n" ..
      "nothing added to commit but untracked files present (use \"git add\" to track)\n" ..
      "\n" ..
      "$ git add .\n" ..
      "$ git commit -m\"Clean data and run analyses\"</pre>"
  },
  {
    -- Source: `part2-git-rebase.qmd`, line 901.
    name = "Example T7: Status during an interactive rebase",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git reset HEAD^\n" ..
      "$ git status\n" ..
      "<span class=\"fmt-git-status-operation\">interactive rebase in progress; onto </span>06b1273\n" ..
      "Last command done (1 command done):\n" ..
      "   edit d7c6a64 # Add feature1 and feature2\n" ..
      "No commands remaining.\n" ..
      "You are currently editing a commit while rebasing branch 'main' on '06b1273'.\n" ..
      "  (use \"git commit --amend\" to amend the current commit)\n" ..
      "  (use \"git rebase --continue\" once you are satisfied with your changes)\n" ..
      "\n" ..
      "Untracked files:\n" ..
      "  (use \"git add &lt;file&gt;...\" to include in what will be committed)\n" ..
      "        <span class=\"fmt-git-status-untracked\">feature1.txt</span>\n" ..
      "        <span class=\"fmt-git-status-untracked\">feature2.txt</span></pre>"
  },
  {
    -- Source: `part1-ch05-undoing-changes.qmd`, line 89.
    name = "Example T8: Multiple commands and two status outputs",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline\n" ..
      "4827a13 (HEAD -&gt; main) Add file1.txt\n" ..
      "$ git status\n" ..
      "On branch main\n" ..
      "nothing to commit, working tree clean\n" ..
      "$ echo \"New staged changes\" &gt;&gt; file1.txt\n" ..
      "$ git add file1.txt\n" ..
      "$ git status\n" ..
      "On branch main\n" ..
      "Changes to be committed:\n" ..
      "  (use \"git restore --staged &lt;file&gt;...\" to unstage)\n" ..
      "        <span class=\"fmt-git-status-staged\">modified:   file1.txt</span></pre>"
  },
  {
    name = "Status recognition: Explicit long format",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --long\n" ..
      "On branch main\n" ..
      "Changes not staged for commit:\n" ..
      "        <span class=\"fmt-git-status-unstaged\">modified:   file.txt</span></pre>"
  },
  {
    name = "Status recognition: Branch option alone",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -b\n" ..
      "On branch main\n" ..
      "Changes not staged for commit:\n" ..
      "        <span class=\"fmt-git-status-unstaged\">modified:   file.txt</span>\n" ..
      "$ git status --branch\n" ..
      "On branch main\n" ..
      "Changes not staged for commit:\n" ..
      "        <span class=\"fmt-git-status-unstaged\">modified:   file.txt</span></pre>"
  },
  {
    name = "Status recognition: Untracked files options",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -u\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">data/a.txt</span>\n" ..
      "$ git status -uall\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">data/a.txt</span>\n" ..
      "$ git status -unormal\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">data/a.txt</span>\n" ..
      "$ git status --untracked-files\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">data/a.txt</span>\n" ..
      "$ git status --untracked-files=all\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">data/a.txt</span>\n" ..
      "$ git status --untracked-files=normal\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">data/a.txt</span></pre>"
  },
  {
    name = "Status recognition: No untracked files",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -uno\n" ..
      "On branch main\n" ..
      "Changes not staged for commit:\n" ..
      "        <span class=\"fmt-git-status-unstaged\">modified:   file.txt</span>\n" ..
      "$ git status --untracked-files=no\n" ..
      "On branch main\n" ..
      "Changes not staged for commit:\n" ..
      "        <span class=\"fmt-git-status-unstaged\">modified:   file.txt</span></pre>"
  },
  {
    name = "Status recognition: Ignored files in long format",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --ignored\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">file.txt</span>\n" ..
      "\n" ..
      "Ignored files:\n" ..
      "        <span class=\"fmt-git-status-ignored\">ignored.tmp</span>\n" ..
      "$ git status --ignored=traditional\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">file.txt</span>\n" ..
      "\n" ..
      "Ignored files:\n" ..
      "        <span class=\"fmt-git-status-ignored\">ignored.tmp</span>\n" ..
      "$ git status --ignored=matching\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">file.txt</span>\n" ..
      "\n" ..
      "Ignored files:\n" ..
      "        <span class=\"fmt-git-status-ignored\">ignored.tmp</span></pre>"
  },
  {
    name = "Status recognition: Ignored mode no",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --ignored=no\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">data/a.txt</span></pre>"
  },
  {
    name = "Status recognition: Short format and branch options",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s -b\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "$ git status -sb\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "$ git status -bs\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "$ git status --short --branch\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "$ git status --branch -s\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt</pre>"
  },
  {
    name = "Status recognition: Combined short options with untracked mode",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -suall\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "$ git status -su\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "$ git status -s -uall\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "$ git status --short --untracked-files=all\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt</pre>"
  },
  {
    name = "Status recognition: Combined branch and untracked options",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sbu\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "$ git status -bsuall\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt</pre>"
  },
  {
    name = "Status recognition: Short format with ignored files",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s --ignored\n" ..
      "<span class=\"fmt-git-status-untracked\">??</span> file.txt\n" ..
      "<span class=\"fmt-git-status-ignored\">!!</span> ignored.tmp\n" ..
      "$ git status --ignored=traditional --short\n" ..
      "<span class=\"fmt-git-status-untracked\">??</span> file.txt\n" ..
      "<span class=\"fmt-git-status-ignored\">!!</span> ignored.tmp</pre>"
  },
  {
    name = "Status recognition: Multiple long options",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --long --branch --untracked-files=normal\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">data/a.txt</span></pre>"
  },
  {
    name = "Status recognition: Command spacing",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git  status\t-s\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt</pre>"
  },
  {
    name = "Status recognition: Explicit command context with options",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt</pre>"
  },
  {
    name = "Status recognition: No-format overrides new option support",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">## main\n" ..
      " M file.txt</pre>"
  },
  {
    -- Negative routing tests use synthetic status-like excerpts, not literal
    -- command output for invalid invocations or NUL-delimited streams.
    name = "Status recognition: Porcelain versions and mixed options",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --porcelain\n" ..
      "## main\n" ..
      " M file.txt\n" ..
      "$ git status --porcelain=v1\n" ..
      "## main\n" ..
      " M file.txt\n" ..
      "$ git status -sb --porcelain=v2\n" ..
      "## main\n" ..
      " M file.txt\n" ..
      "$ git status --porcelain -s\n" ..
      "## main\n" ..
      " M file.txt\n" ..
      "$ git status -s --porcelain\n" ..
      "## main\n" ..
      " M file.txt</pre>"
  },
  {
    name = "Status recognition: NUL-delimited variants",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -z\n" ..
      " M file.txt\n" ..
      "$ git status -sz\n" ..
      " M file.txt\n" ..
      "$ git status -zs\n" ..
      " M file.txt\n" ..
      "$ git status --short --null\n" ..
      " M file.txt</pre>"
  },
  {
    name = "Status recognition: Verbose and unknown options",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sv\n" ..
      " M file.txt\n" ..
      "$ git status --short --verbose\n" ..
      " M file.txt\n" ..
      "$ git status -sx\n" ..
      " M file.txt\n" ..
      "$ git status --short --unknown\n" ..
      " M file.txt\n" ..
      "$ git status --short --column\n" ..
      " M file.txt</pre>"
  },
  {
    name = "Status recognition: Invalid option arguments",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sux\n" ..
      " M file.txt\n" ..
      "$ git status -usb\n" ..
      " M file.txt\n" ..
      "$ git status -s --untracked-files=\n" ..
      " M file.txt\n" ..
      "$ git status --short --untracked-files=invalid\n" ..
      " M file.txt\n" ..
      "$ git status -s --ignored=invalid\n" ..
      " M file.txt</pre>"
  },
  {
    name = "Status recognition: Conflicting explicit formats",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --long -s\n" ..
      " M file.txt\n" ..
      "$ git status -s --long\n" ..
      " M file.txt</pre>"
  },
  {
    name = "Status recognition: Pathspecs and shell expressions",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s file.txt\n" ..
      " M file.txt\n" ..
      "$ git status -s -- file.txt\n" ..
      " M file.txt\n" ..
      "$ git status -s | cat\n" ..
      " M file.txt\n" ..
      "$ git status -s &amp;&amp; echo done\n" ..
      " M file.txt\n" ..
      "$ git status -s &gt; output.txt\n" ..
      " M file.txt</pre>"
  },
  {
    name = "Status recognition: Exact command name",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status-other -s\n" ..
      " M file.txt\n" ..
      "$ git -C . status -s\n" ..
      " M file.txt\n" ..
      "$ git statusfoo -s\n" ..
      " M file.txt</pre>"
  },
  {
    name = "Status recognition: Independent option selection",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "$ git status --long\n" ..
      "On branch main\n" ..
      "Changes not staged for commit:\n" ..
      "        <span class=\"fmt-git-status-unstaged\">modified:   file.txt</span>\n" ..
      "$ git status --porcelain\n" ..
      " M file.txt</pre>"
  },
  {
    name = "Status recognition: Verbose long format",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -v\n" ..
      "On branch main\n" ..
      "Changes to be committed:\n" ..
      "        modified:   file.txt\n" ..
      "\n" ..
      "diff --git a/file.txt b/file.txt\n" ..
      "--- a/file.txt\n" ..
      "+++ b/file.txt\n" ..
      "@@ -1 +1 @@\n" ..
      "-Old content\n" ..
      "+New content</pre>"
  },
  {
    name = "Status recognition: Unsupported long format invocations",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --unknown\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        file.txt\n" ..
      "$ git status --column\n" ..
      "On branch main\n" ..
      "Untracked files:\n" ..
      "        file.txt\n" ..
      "$ git status file.txt\n" ..
      "On branch main\n" ..
      "Changes to be committed:\n" ..
      "        modified:   file.txt</pre>"
  },
  {
    name = "Long status: All seven unmerged descriptions",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "On branch main\n" ..
      "You have unmerged paths.\n" ..
      "  (fix conflicts and run \"git commit\")\n" ..
      "  (use \"git merge --abort\" to abort the merge)\n" ..
      "\n" ..
      "Unmerged paths:\n" ..
      "  (use \"git add &lt;file&gt;...\" to mark resolution)\n" ..
      "\t<span class=\"fmt-git-status-unmerged\">both deleted:    DD.txt</span>\n" ..
      "\t<span class=\"fmt-git-status-unmerged\">added by us:     AU.txt</span>\n" ..
      "\t<span class=\"fmt-git-status-unmerged\">deleted by them: UD.txt</span>\n" ..
      "\t<span class=\"fmt-git-status-unmerged\">added by them:   UA.txt</span>\n" ..
      "\t<span class=\"fmt-git-status-unmerged\">deleted by us:   DU.txt</span>\n" ..
      "\t<span class=\"fmt-git-status-unmerged\">both added:      AA.txt</span>\n" ..
      "\t<span class=\"fmt-git-status-unmerged\">both modified:   UU.txt</span>\n" ..
      "\n" ..
      "no changes added to commit (use \"git add\" and/or \"git commit -a\")</pre>"
  },
  {
    name = "Long status: Mixed status sections and escaped paths",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --ignored\n" ..
      "On branch main\n" ..
      "You have unmerged paths.\n" ..
      "\n" ..
      "Changes to be committed:\n" ..
      "\t<span class=\"fmt-git-status-staged\">new file:   staged.txt</span>\n" ..
      "\n" ..
      "Unmerged paths:\n" ..
      "        <span class=\"fmt-git-status-unmerged\">both added:      \"a&amp;b.txt\"</span>\n" ..
      "\n" ..
      "Changes not staged for commit:\n" ..
      "        <span class=\"fmt-git-status-unstaged\">modified:   work.txt</span>\n" ..
      "\n" ..
      "Untracked files:\n" ..
      "\t<span class=\"fmt-git-status-untracked\">notes.txt</span>\n" ..
      "\n" ..
      "Ignored files:\n" ..
      "\t<span class=\"fmt-git-status-ignored\">\"&lt;cache&gt;&amp;.tmp\"</span>\n" ..
      "        <span class=\"fmt-git-status-ignored\">cache/</span></pre>"
  },
  {
    name = "Long status: Ignored paths resembling status descriptions",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --ignored\n" ..
      "On branch main\n" ..
      "\n" ..
      "Ignored files:\n" ..
      "  (use \"git add -f &lt;file&gt;...\" to include in what will be committed)\n" ..
      "        <span class=\"fmt-git-status-ignored\">modified:   notes.tmp</span>\n" ..
      "        <span class=\"fmt-git-status-ignored\">both added:   cache.tmp</span>\n" ..
      "        <span class=\"fmt-git-status-ignored\">HEAD detached at tag.tmp</span>\n" ..
      "        <span class=\"fmt-git-status-ignored\">rebase in progress; onto 123.tmp</span></pre>"
  },
  {
    name = "Long status: Detached at a commit tag or branch",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "<span class=\"fmt-git-status-detached\">HEAD detached at </span>7901d5e\n" ..
      "nothing to commit, working tree clean\n" ..
      "$ git status --long\n" ..
      "<span class=\"fmt-git-status-detached\">HEAD detached at </span>v1.0\n" ..
      "nothing to commit, working tree clean\n" ..
      "$ git status -u\n" ..
      "<span class=\"fmt-git-status-detached\">HEAD detached at </span>feature/topic\n" ..
      "\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">notes.txt</span>\n" ..
      "\n" ..
      "nothing added to commit but untracked files present (use \"git add\" to track)</pre>"
  },
  {
    name = "Long status: Detached from a reference",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "<span class=\"fmt-git-status-detached\">HEAD detached from </span>7901d5e\n" ..
      "nothing to commit, working tree clean\n" ..
      "$ git status\n" ..
      "<span class=\"fmt-git-status-detached\">HEAD detached from </span>v1.0\n" ..
      "nothing to commit, working tree clean</pre>"
  },
  {
    name = "Long status: Non-interactive rebase prefix",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "<span class=\"fmt-git-status-operation\">rebase in progress; onto </span>06b1273\n" ..
      "You are currently rebasing branch 'topic' on '06b1273'.\n" ..
      "  (fix conflicts and then run \"git rebase --continue\")\n" ..
      "  (use \"git rebase --skip\" to skip this patch)\n" ..
      "  (use \"git rebase --abort\" to check out the original branch)\n" ..
      "\n" ..
      "Unmerged paths:\n" ..
      "\t<span class=\"fmt-git-status-unmerged\">both modified:   file.txt</span></pre>"
  },
  {
    name = "Long status: Ordinary branch and operation notices",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "On branch main\n" ..
      "Your branch is ahead of 'origin/main' by 2 commits.\n" ..
      "  (use \"git push\" to publish your local commits)\n" ..
      "\n" ..
      "nothing to commit, working tree clean\n" ..
      "$ git status\n" ..
      "On branch main\n" ..
      "You are currently cherry-picking commit 06b1273.\n" ..
      "  (fix conflicts and run \"git cherry-pick --continue\")\n" ..
      "\n" ..
      "Unmerged paths:\n" ..
      "        <span class=\"fmt-git-status-unmerged\">both modified:   file.txt</span>\n" ..
      "$ git status\n" ..
      "On branch main\n" ..
      "You are currently reverting commit 06b1273.\n" ..
      "  (fix conflicts and run \"git revert --continue\")\n" ..
      "\n" ..
      "Unmerged paths:\n" ..
      "        <span class=\"fmt-git-status-unmerged\">both modified:   file.txt</span></pre>"
  },
  {
    name = "Long status: Unmerged labels outside their section",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "Changes to be committed:\n" ..
      "        both modified:   file.txt\n" ..
      "        modified:   after-unknown.txt\n" ..
      "\n" ..
      "Changes not staged for commit:\n" ..
      "        both added:      other.txt\n" ..
      "        modified:   after-unknown.txt\n" ..
      "\n" ..
      "Untracked files:\n" ..
      "        <span class=\"fmt-git-status-untracked\">both added:      notes.txt</span></pre>"
  },
  {
    name = "Long status: Ordinary labels inside unmerged section",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "Unmerged paths:\n" ..
      "        modified:   file.txt\n" ..
      "        both modified:   after-unknown.txt\n" ..
      "\n" ..
      "Unmerged paths:\n" ..
      "        <span class=\"fmt-git-status-unmerged\">both modified:   recognised.txt</span>\n" ..
      "        unknown description:   file.txt\n" ..
      "        both added:   after-unknown.txt</pre>"
  },
  {
    name = "Long status: Section boundaries",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --ignored\n" ..
      "Ignored files:\n" ..
      "        <span class=\"fmt-git-status-ignored\">first.tmp</span>\n" ..
      "\n" ..
      "        after-blank.tmp\n" ..
      "Ignored files:\n" ..
      "        <span class=\"fmt-git-status-ignored\">second.tmp</span>\n" ..
      "Unexpected heading:\n" ..
      "        after-heading.tmp\n" ..
      "Unmerged paths:\n" ..
      "        <span class=\"fmt-git-status-unmerged\">both added:   first.txt</span>\n" ..
      "\n" ..
      "        both modified:   after-blank.txt\n" ..
      "Unmerged paths:\n" ..
      "        <span class=\"fmt-git-status-unmerged\">both modified:   second.txt</span>\n" ..
      "$ cat file.txt\n" ..
      "Unmerged paths:\n" ..
      "        both modified:   literal.txt\n" ..
      "Ignored files:\n" ..
      "        literal.tmp\n" ..
      "HEAD detached at v1.0\n" ..
      "rebase in progress; onto 06b1273</pre>"
  },
  {
    name = "Long status: Unrecognised message variants",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status\n" ..
      "HEAD detached at\n" ..
      "HEAD detached from\n" ..
      "HEAD detached atx v1.0\n" ..
      "A message containing HEAD detached at v1.0\n" ..
      "interactive rebase in progress; onto\n" ..
      "rebase in progress; onto\n" ..
      "rebase in progress; onto-other 06b1273\n" ..
      "  HEAD detached at v1.0</pre>"
  },
  {
    name = "Long status: Explicit context",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-git-status-detached\">HEAD detached at </span>v1.0\n" ..
      "\n" ..
      "Ignored files:\n" ..
      "        <span class=\"fmt-git-status-ignored\">cache.tmp</span></pre>"
  },
  {
    name = "Long status: Disabled formatting",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --ignored\n" ..
      "HEAD detached at v1.0\n" ..
      "\n" ..
      "Unmerged paths:\n" ..
      "        both modified:   a&amp;b.txt\n" ..
      "\n" ..
      "Ignored files:\n" ..
      "        &lt;cache&gt;.tmp</pre>"
  },
  {
    name = "Long status: Unsupported commands",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status --unknown\n" ..
      "HEAD detached at v1.0\n" ..
      "Unmerged paths:\n" ..
      "        both modified:   a&amp;b.txt\n" ..
      "$ git status -v\n" ..
      "rebase in progress; onto 06b1273\n" ..
      "Ignored files:\n" ..
      "        &lt;cache&gt;.tmp</pre>"
  },
  {
    name = "Short status: Branch without upstream",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sb\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      "$ git status --short --branch\n" ..
      "## <span class=\"fmt-git-status-local-branch\">feature/a&amp;b</span></pre>"
  },
  {
    name = "Short status: Upstream tracking",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sb\n" ..
      "## <span class=\"fmt-git-status-local-branch\">topic</span>...<span class=\"fmt-git-status-remote-branch\">origin/topic</span>\n" ..
      "$ git status -sb\n" ..
      "## <span class=\"fmt-git-status-local-branch\">feature/a&amp;b</span>...<span class=\"fmt-git-status-remote-branch\">remote/&lt;topic&gt;</span></pre>"
  },
  {
    name = "Short status: Ahead and behind counts",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sb\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>...<span class=\"fmt-git-status-remote-branch\">origin/main</span> [ahead <span class=\"fmt-git-status-ahead\">12</span>]\n" ..
      "$ git status -sb\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>...<span class=\"fmt-git-status-remote-branch\">origin/main</span> [behind <span class=\"fmt-git-status-behind\">34</span>]\n" ..
      "$ git status -sb\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>...<span class=\"fmt-git-status-remote-branch\">origin/main</span> [ahead <span class=\"fmt-git-status-ahead\">12</span>, behind <span class=\"fmt-git-status-behind\">34</span>]</pre>"
  },
  {
    name = "Short status: Gone upstream",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sb\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>...<span class=\"fmt-git-status-remote-branch\">origin/main</span> [gone]</pre>"
  },
  {
    name = "Short status: Unborn and detached HEAD",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sb\n" ..
      "## No commits yet on <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      "<span class=\"fmt-git-status-untracked\">??</span> file.txt\n" ..
      "$ git status -sb\n" ..
      "## <span class=\"fmt-git-status-detached\">HEAD (no branch)</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt</pre>"
  },
  {
    name = "Short status: Ignored indicators and escaped filenames",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sb --ignored\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "<span class=\"fmt-git-status-untracked\">??</span> notes.txt\n" ..
      "<span class=\"fmt-git-status-ignored\">!!</span> \"&lt;cache&gt;&amp;.tmp\"\n" ..
      "<span class=\"fmt-git-status-ignored\">!!</span> cache/</pre>"
  },
  {
    name = "Short status: Unrecognised headers",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sb\n" ..
      "## main [ahead 2]\n" ..
      "## main...origin/main [ahead x]\n" ..
      "## main...origin/main [behind 2, ahead 1]\n" ..
      "## main...origin/main [gone] extra\n" ..
      "## main...\n" ..
      "## main...origin/main...extra\n" ..
      "## HEAD (unknown)\n" ..
      "## No commits yet on\n" ..
      "## .hidden\n" ..
      "## feature//topic\n" ..
      "## main.lock\n" ..
      "## main\\topic\n" ..
      "## bad:ref\n" ..
      "## &lt;bad name&gt;\n" ..
      "## main...origin/main [ahead 1] &amp; extra</pre>"
  },
  {
    name = "Short status: Incomplete ignored indicators",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s --ignored\n" ..
      "!!\n" ..
      "!!\tfile.txt\n" ..
      "!  file.txt\n" ..
      "<span class=\"fmt-git-status-ignored\">!!</span> a&amp;b.tmp</pre>"
  },
  {
    name = "Short status: Explicit command context",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">## <span class=\"fmt-git-status-local-branch\">main</span>...<span class=\"fmt-git-status-remote-branch\">origin/main</span> [ahead <span class=\"fmt-git-status-ahead\">2</span>]\n" ..
      "<span class=\"fmt-git-status-ignored\">!!</span> a.tmp</pre>"
  },
  {
    name = "Short status: Disabled formatting",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sb --ignored\n" ..
      "## main...origin/main [ahead 2, behind 1]\n" ..
      "!! a&amp;b.tmp</pre>"
  },
  {
    name = "Short status: Porcelain and command boundaries",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -sb --ignored\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>...<span class=\"fmt-git-status-remote-branch\">origin/main</span> [behind <span class=\"fmt-git-status-behind\">3</span>]\n" ..
      "<span class=\"fmt-git-status-ignored\">!!</span> a.tmp\n" ..
      "$ git status --porcelain -b --ignored\n" ..
      "## main...origin/main [behind 3]\n" ..
      "!! a.tmp\n" ..
      "$ cat file.txt\n" ..
      "## HEAD (no branch)\n" ..
      "!! a.tmp</pre>"
  },
  {
    name = "Short status: Header without explicit branch option",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s\n" ..
      "## <span class=\"fmt-git-status-local-branch\">main</span>\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt</pre>"
  }
}

-- Compare actual and expected values, including whitespace.
local function check_equal(actual, expected, message)
  if actual ~= expected then
    error(message .. '\nExpected: ' .. string.format('%q', expected) ..
      '\nActual:   ' .. string.format('%q', actual), 0)
  end
end

-- Inspect the document after the production filter has run.
function Pandoc(doc)
  if #doc.blocks ~= 2 * #cases then
    error('Unexpected number of document blocks: ' .. #doc.blocks, 0)
  end

  for i, case in ipairs(cases) do
    local heading = doc.blocks[2 * i - 1]
    local block = doc.blocks[2 * i]

    check_equal(heading.t, 'Header', case.name .. ': heading type')
    check_equal(pandoc.utils.stringify(heading), case.name,
      case.name .. ': heading text')
    if case.wrapper then
      check_equal(block.t, 'Div', case.name .. ': wrapper type')
      check_equal(table.concat(block.classes, ' '), case.wrapper,
        case.name .. ': wrapper classes')
      check_equal(tostring(#block.content), '1', case.name .. ': wrapper block count')
      if case.wrapper == 'callout-note' then
        check_equal(block.attributes.title, 'Solution', case.name .. ': callout title')
        check_equal(block.attributes.collapse, 'true', case.name .. ': collapse attribute')
        check_equal(block.attributes.icon, 'false', case.name .. ': icon attribute')
      end
      block = block.content[1]
    end
    check_equal(block.t, case.kind, case.name .. ': block type')

    if case.kind == 'RawBlock' then
      check_equal(block.format, 'html', case.name .. ': raw format')
    else
      check_equal(table.concat(block.classes, ' '), case.wrapper == 'terminal' and '' or 'text',
        case.name .. ': code block classes')
    end

    check_equal(block.text, case.expected, case.name .. ': block content')
    io.stderr:write('PASS: ' .. case.name .. '\n')
  end

  io.stderr:write(string.format('\n%d/%d tests passed.\n', #cases, #cases))
  return doc
end
