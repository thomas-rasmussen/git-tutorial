-- Expected results, specified independently of the production filter.
local cases = {
  {
    name = "Long status with a tab and special characters",
    kind = "RawBlock",
    expected = '<pre class="terminal">$ git status\n' ..
      'On branch master\n\nChanges to be committed:\n' ..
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
    expected = "<pre class=\"terminal\"><span class=\"fmt-bash-prompt-user-host\">username@computer-id</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~/example-getting-started</span> <span class=\"fmt-bash-prompt-branch\">(main)</span>\n" ..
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
      "<span class=\"fmt-git-commit-id\">4827a13</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">main</span><span class=\"fmt-git-ref-punctuation\">)</span> Add file1.txt\n" ..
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
  },
  {
    name = "Commit display: One-line log with decorations",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline --all\n" ..
      "<span class=\"fmt-git-commit-id\">3a91b24</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">master</span><span class=\"fmt-git-ref-punctuation\">,</span> <span class=\"fmt-git-ref-remote\">origin/master</span><span class=\"fmt-git-ref-punctuation\">)</span> Update file.txt\n" ..
      "<span class=\"fmt-git-commit-id\">7c82d13</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-tag\">tag: v1.0</span><span class=\"fmt-git-ref-punctuation\">,</span> <span class=\"fmt-git-ref-local\">feature</span><span class=\"fmt-git-ref-punctuation\">)</span> Add file.txt\n" ..
      "<span class=\"fmt-git-commit-id\">9a18b0c</span> Earlier commit</pre>"
  },
  {
    name = "Commit display: Full headers and untouched commit metadata",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log\n" ..
      "<span class=\"fmt-git-commit-id\">commit bd1a5e136e4acd10d16fe0e4a6199dc42b7abbed</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">main</span><span class=\"fmt-git-ref-punctuation\">)</span>\n" ..
      "Author: Your Name &lt;your@email.com&gt;\n" ..
      "Date:   &lt;Date and time of commit&gt;\n" ..
      "\n" ..
      "    Update deadbeef (feature)\n" ..
      "\n" ..
      "<span class=\"fmt-git-commit-id\">commit ad3facc8ab413488c4195b6c39b6bd8ce89d1a40</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-local\">feature</span><span class=\"fmt-git-ref-punctuation\">)</span>\n" ..
      "Author: Your Name &lt;your@email.com&gt;\n" ..
      "Date:   &lt;Date and time of commit&gt;\n" ..
      "\n" ..
      "    First commit</pre>"
  },
  {
    name = "Commit display: Detached HEAD and remote symbolic reference",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline --all\n" ..
      "<span class=\"fmt-git-commit-id\">3a91b24</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span><span class=\"fmt-git-ref-punctuation\">,</span> <span class=\"fmt-git-ref-remote\">origin/HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-remote\">origin/main</span><span class=\"fmt-git-ref-punctuation\">,</span> <span class=\"fmt-git-ref-remote\">upstream/main</span><span class=\"fmt-git-ref-punctuation\">)</span> Message\n" ..
      "<span class=\"fmt-git-commit-id\">7c82d13</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span><span class=\"fmt-git-ref-punctuation\">)</span> Detached commit</pre>"
  },
  {
    name = "Commit display: Fully qualified and escaped reference names",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline --decorate=full\n" ..
      "<span class=\"fmt-git-commit-id\">3a91b24</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">refs/heads/feature/a&amp;b</span><span class=\"fmt-git-ref-punctuation\">,</span> <span class=\"fmt-git-ref-remote\">refs/remotes/company/main</span><span class=\"fmt-git-ref-punctuation\">,</span> <span class=\"fmt-git-ref-tag\">tag: refs/tags/v1.0</span><span class=\"fmt-git-ref-punctuation\">)</span> a &lt; b</pre>"
  },
  {
    name = "Commit display: Ambiguous short reference names and subjects",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline --all\n" ..
      "<span class=\"fmt-git-commit-id\">3a91b24</span> (fix) Subject begins with parentheses\n" ..
      "<span class=\"fmt-git-commit-id\">7c82d13</span> (feature) Add feature\n" ..
      "<span class=\"fmt-git-commit-id\">9a18b0c</span> (feature/topic) Add topic\n" ..
      "<span class=\"fmt-git-commit-id\">9b18b0c</span> (main, feature) Ambiguous list\n" ..
      "<span class=\"fmt-git-commit-id\">8c18b0c</span> Update (HEAD -&gt; main) and deadbeef\n" ..
      "<span class=\"fmt-git-commit-id\">6e18b0c</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">feature/topic</span><span class=\"fmt-git-ref-punctuation\">)</span> (fix) Subject\n" ..
      "<span class=\"fmt-git-commit-id\">5f18b0c</span> (HEAD -&gt; main, other/topic) Unknown namespace</pre>"
  },
  {
    name = "Commit display: Explicitly disabled decorations",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline --no-decorate\n" ..
      "<span class=\"fmt-git-commit-id\">3a91b24</span> (HEAD -&gt; main) Literal message\n" ..
      "$ git log --oneline --decorate=no\n" ..
      "<span class=\"fmt-git-commit-id\">7c82d13</span> (tag: v1.0) Literal message</pre>"
  },
  {
    name = "Commit display: Reflog entries and selectors",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git reflog\n" ..
      "<span class=\"fmt-git-commit-id\">6891983</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">main</span><span class=\"fmt-git-ref-punctuation\">)</span> HEAD@{0}: checkout: moving from feature to main\n" ..
      "<span class=\"fmt-git-commit-id\">b2d535d</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-local\">feature</span><span class=\"fmt-git-ref-punctuation\">)</span> HEAD@{1}: commit: (fix) C3\n" ..
      "<span class=\"fmt-git-commit-id\">6891983</span> HEAD@{2}: checkout: moving from main to feature\n" ..
      "<span class=\"fmt-git-commit-id\">a961cba</span> HEAD@{3}: commit (initial): C1</pre>"
  },
  {
    name = "Commit display: Show commit header and patch",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git show ad3facc\n" ..
      "<span class=\"fmt-git-commit-id\">commit ad3facc8ab413488c4195b6c39b6bd8ce89d1a40</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-tag\">tag: v1.0</span><span class=\"fmt-git-ref-punctuation\">)</span>\n" ..
      "Author: Your Name &lt;your@email.com&gt;\n" ..
      "Date:   &lt;Date and time of commit&gt;\n" ..
      "\n" ..
      "    Message\n" ..
      "\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 0000000..b25e6e1</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- /dev/null</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -0,0 +1 @@</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+commit deadbeef (HEAD -&gt; main)</span></pre>"
  },
  {
    name = "Commit display: Show blob text and unsupported displays",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git show HEAD:file.txt\n" ..
      "commit deadbeef (HEAD -&gt; main)\n" ..
      "$ git show aabbccd\n" ..
      "commit deadbeef (HEAD -&gt; main)\n" ..
      "Not a commit header\n" ..
      "$ git log --format=%h\n" ..
      "3a91b24 (HEAD -&gt; main)\n" ..
      "$ git log --oneline -p\n" ..
      "3a91b24 (HEAD -&gt; main) Subject\n" ..
      "$ git log --oneline | cat\n" ..
      "3a91b24 (HEAD -&gt; main) Subject\n" ..
      "$ git show-ref\n" ..
      "3a91b24 refs/heads/main\n" ..
      "$ git rev-parse HEAD\n" ..
      "3a91b24</pre>"
  },
  {
    name = "Commit display: Graph metadata with unchanged graph lines",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline --all --graph\n" ..
      "* <span class=\"fmt-git-commit-id\">8a13562</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">main</span><span class=\"fmt-git-ref-punctuation\">)</span> Add file2.txt\n" ..
      "| * <span class=\"fmt-git-commit-id\">ef1e6d1</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-remote\">origin/main</span><span class=\"fmt-git-ref-punctuation\">,</span> <span class=\"fmt-git-ref-remote\">origin/HEAD</span><span class=\"fmt-git-ref-punctuation\">)</span> Update file.txt\n" ..
      "|/\n" ..
      "* <span class=\"fmt-git-commit-id\">08b2d54</span> Initial commit</pre>"
  },
  {
    name = "Commit display: Commit counts and literal revision operands",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline -1\n" ..
      "<span class=\"fmt-git-commit-id\">3a91b24</span> Subject\n" ..
      "$ git log --oneline -n 2 HEAD~1\n" ..
      "<span class=\"fmt-git-commit-id\">7c82d13</span> Subject\n" ..
      "$ git log --oneline --max-count=1 main\n" ..
      "<span class=\"fmt-git-commit-id\">3a91b24</span> Subject</pre>"
  },
  {
    name = "Commit display: Malformed entries and non-commit output",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline\n" ..
      "abc short\n" ..
      "not-a-hash\n" ..
      "1234567x message\n" ..
      "<span class=\"fmt-git-commit-id\">1234567</span> (HEAD -&gt; main, ) Malformed group\n" ..
      "<span class=\"fmt-git-commit-id\">abcdef0</span> (HEAD -&gt; main)extra\n" ..
      "$ git reflog\n" ..
      "abcdef0 arbitrary text\n" ..
      "$ git log\n" ..
      "commit abcdef0 invalid header\n" ..
      "    commit abcdef0 (HEAD -&gt; main)</pre>"
  },
  {
    name = "Commit display: Command context and disabled formatting",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-git-commit-id\">3a91b24</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">main</span><span class=\"fmt-git-ref-punctuation\">)</span> Message</pre>"
  },
  {
    name = "Commit display: No-format override",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline\n" ..
      "3a91b24 (HEAD -&gt; main) a&amp;b</pre>"
  },
  {
    name = "Commit display: Commit and other command boundaries",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log --oneline\n" ..
      "<span class=\"fmt-git-commit-id\">3a91b24</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">main</span><span class=\"fmt-git-ref-punctuation\">)</span> Message\n" ..
      "$ cat file.txt\n" ..
      "3a91b24 (HEAD -&gt; main) Literal\n" ..
      "$ git reflog\n" ..
      "<span class=\"fmt-git-commit-id\">3a91b24</span> HEAD@{0}: commit: message\n" ..
      "$ git status -s\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt</pre>"
  },
  {
    name = "Commit display: Full log with patch and merge header",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git log -p\n" ..
      "<span class=\"fmt-git-commit-id\">commit 1234567</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">main</span><span class=\"fmt-git-ref-punctuation\">)</span>\n" ..
      "Merge: 1111111 2222222\n" ..
      "Author: Your Name &lt;your@email.com&gt;\n" ..
      "Date:   &lt;Date&gt;\n" ..
      "\n" ..
      "    Merge topic\n" ..
      "\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "+deadbeef (HEAD -&gt; main)</pre>"
  },
  {
    name = "Diff: Multiple files and hunks",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff HEAD^ HEAD -- file1.txt file2.txt\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file1.txt b/file1.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 0ff3bbb..b5ad34d 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file1.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file1.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,2 +1,2 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old content</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New content</span>\n" ..
      " Context\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -17 +17 @@</span> function &lt;example&gt;\n" ..
      "<span class=\"fmt-git-diff-deletion\">-20</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+Modified last line</span>\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file2.txt b/file2.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">new file mode 100644</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 0000000..92e49c3</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- /dev/null</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file2.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -0,0 +1 @@</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+Contents of file2.txt</span></pre>"
  },
  {
    name = "Diff: Header-like content and escaping",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff --staged\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/a&amp;b.txt b/a&amp;b.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 85e8799..ebfc449 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/a&amp;b.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/a&amp;b.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,3 +1,3 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">--- old</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+++ new</span>\n" ..
      " diff --git a/fake b/fake\n" ..
      "<span class=\"fmt-git-diff-deletion\">-&lt;old&gt;&amp;</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+&lt;new&gt;&amp;</span>\n" ..
      "+outside hunk</pre>"
  },
  {
    name = "Diff: Zero ranges and newline annotations",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff --cached\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">deleted file mode 100644</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 1234567..0000000</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ /dev/null</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1 +0,0 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Last line</span>\n" ..
      "\\ No newline at end of file\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/new.txt b/new.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">new file mode 100644</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 0000000..1234567</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- /dev/null</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/new.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -0,0 +1 @@</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+Last line</span>\n" ..
      "\\ No newline at end of file</pre>"
  },
  {
    name = "Diff: Rename copy and mode metadata",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff HEAD\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/old.txt b/new.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">similarity index 100%</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">rename from old.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">rename to new.txt</span>\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/a.txt b/b.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">similarity index 100%</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">copy from a.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">copy to b.txt</span>\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/script.sh b/script.sh</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">old mode 100644</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">new mode 100755</span></pre>"
  },
  {
    name = "Diff: Explicit metadata excerpt",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-git-diff-metadata\">index 85e8799..ebfc449 100644</span></pre>"
  },
  {
    name = "Diff: Explicit marker excerpt",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span></pre>"
  },
  {
    name = "Diff: Explicit hunk header excerpt",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-git-diff-hunk-header\">@@ -1 +1,2 @@</span> trailing context</pre>"
  },
  {
    name = "Diff: Explicit content excerpt",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"> Contents of file1.txt\n" ..
      "<span class=\"fmt-git-diff-addition\">+New content in working tree</span></pre>"
  },
  {
    name = "Diff: Ambiguous content without hunk context",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">+literal addition\n" ..
      "-literal deletion</pre>"
  },
  {
    name = "Diff: Diff statistics",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff --stat\n" ..
      " a&amp;b.txt | 5 <span class=\"fmt-git-diff-addition\">+++</span><span class=\"fmt-git-diff-deletion\">--</span>\n" ..
      " added.txt | 2 <span class=\"fmt-git-diff-addition\">++</span>\n" ..
      " removed.txt | 1 <span class=\"fmt-git-diff-deletion\">-</span>\n" ..
      " image.png | Bin 100 -&gt; 200 bytes\n" ..
      " 4 files changed, 5 insertions(+), 3 deletions(-)\n" ..
      " arbitrary +-- text</pre>"
  },
  {
    name = "Diff: Merge and pull statistics",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git merge feature\n" ..
      "Updating 1234567..7654321\n" ..
      "Fast-forward\n" ..
      " file1.txt | 1 <span class=\"fmt-git-diff-addition\">+</span>\n" ..
      " 1 file changed, 1 insertion(+)\n" ..
      "$ git pull --ff-only\n" ..
      "Updating 7654321..abcdef0\n" ..
      "Fast-forward\n" ..
      " file2.txt | 2 <span class=\"fmt-git-diff-deletion\">--</span>\n" ..
      " 1 file changed, 2 deletions(-)\n" ..
      "$ cat file.txt\n" ..
      " file2.txt | 2 --</pre>"
  },
  {
    name = "Diff: Patch and stat together",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff --patch-with-stat\n" ..
      " file.txt | 2 <span class=\"fmt-git-diff-addition\">+</span><span class=\"fmt-git-diff-deletion\">-</span>\n" ..
      " 1 file changed, 1 insertion(+), 1 deletion(-)\n" ..
      "\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 1111111..2222222 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1 +1 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-old</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+new</span></pre>"
  },
  {
    name = "Diff: Show and log statistics",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git show --stat\n" ..
      "<span class=\"fmt-git-commit-id\">commit 1234567</span>\n" ..
      "Author: Your Name &lt;your@email.com&gt;\n" ..
      "Date:   &lt;Date&gt;\n" ..
      "\n" ..
      "    Update file.txt\n" ..
      "\n" ..
      " file.txt | 2 <span class=\"fmt-git-diff-addition\">+</span><span class=\"fmt-git-diff-deletion\">-</span>\n" ..
      " 1 file changed, 1 insertion(+), 1 deletion(-)\n" ..
      "$ git log --stat\n" ..
      "<span class=\"fmt-git-commit-id\">commit 1234567</span>\n" ..
      "Author: Your Name &lt;your@email.com&gt;\n" ..
      "Date:   &lt;Date&gt;\n" ..
      "\n" ..
      "    Update file.txt\n" ..
      "\n" ..
      " file.txt | 2 <span class=\"fmt-git-diff-addition\">+</span><span class=\"fmt-git-diff-deletion\">-</span></pre>"
  },
  {
    name = "Diff: Combined and binary patch boundaries",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff\n" ..
      "diff --cc file.txt\n" ..
      "index 1111111,2222222..0000000\n" ..
      "--- a/file.txt\n" ..
      "+++ b/file.txt\n" ..
      "@@@ -1,1 -1,1 +1,1 @@@\n" ..
      "++combined content\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/image.png b/image.png</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 1111111..2222222 100644</span>\n" ..
      "GIT binary patch\n" ..
      "literal 5\n" ..
      "+binary data\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1 +1 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-old</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+new</span></pre>"
  },
  {
    name = "Diff: Unsupported commands and output",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff --word-diff\n" ..
      "@@ -1 +1 @@\n" ..
      "-old\n" ..
      "+new\n" ..
      "$ git diff --name-only\n" ..
      "+file.txt\n" ..
      "$ git diff --custom\n" ..
      " diff | 2 +-\n" ..
      "$ git diff | cat\n" ..
      "diff --git a/file.txt b/file.txt\n" ..
      "$ git show HEAD:file.txt\n" ..
      "diff --git a/file.txt b/file.txt\n" ..
      "@@ -1 +1 @@\n" ..
      "-old\n" ..
      "+new\n" ..
      "$ git diff\n" ..
      "fatal: not a git repository</pre>"
  },
  {
    name = "Diff: Malformed hunk and command boundaries",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,2 +1,2 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-old</span>\n" ..
      "Unexpected text\n" ..
      "+not a change\n" ..
      "$ git diff\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/new.txt b/new.txt</span>\n" ..
      "@@ -1, +1 @@\n" ..
      "+not a change\n" ..
      "$ cat file.txt\n" ..
      "--- a/file.txt\n" ..
      "+++ b/file.txt\n" ..
      "@@ -1 +1 @@\n" ..
      "-old\n" ..
      "+new</pre>"
  },
  {
    name = "Diff: Disabled diff formatting",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff\n" ..
      "--- a/file.txt\n" ..
      "+++ b/file.txt\n" ..
      "@@ -1 +1 @@\n" ..
      "-old &amp; &lt;content&gt;\n" ..
      "+new</pre>"
  },
  {
    name = "Branch listing: Ordinary tutorial listing",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch\n" ..
      "  feature\n" ..
      "* <span class=\"fmt-git-branch-current\">master</span>\n" ..
      "$ git switch feature\n" ..
      "Switched to branch 'feature'\n" ..
      "$ git branch\n" ..
      "* <span class=\"fmt-git-branch-current\">feature</span>\n" ..
      "  master</pre>"
  },
  {
    name = "Branch listing: All branches and symbolic remote reference",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch -a\n" ..
      "  feature/topic\n" ..
      "* <span class=\"fmt-git-branch-current\">master</span>\n" ..
      "  origin/local\n" ..
      "  <span class=\"fmt-git-branch-remote\">remotes/origin/HEAD</span> -&gt; origin/master\n" ..
      "  <span class=\"fmt-git-branch-remote\">remotes/origin/master</span>\n" ..
      "  <span class=\"fmt-git-branch-remote\">remotes/other/topic</span></pre>"
  },
  {
    name = "Branch listing: Remote-only listing and custom remote name",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch -r\n" ..
      "  <span class=\"fmt-git-branch-remote\">origin/HEAD</span> -&gt; origin/main\n" ..
      "  <span class=\"fmt-git-branch-remote\">origin/main</span>\n" ..
      "  <span class=\"fmt-git-branch-remote\">company/topic</span></pre>"
  },
  {
    name = "Branch listing: Local names with slashes and escaped characters",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch\n" ..
      "* <span class=\"fmt-git-branch-current\">origin/feature/a&amp;b</span>\n" ..
      "  remotes/origin/local\n" ..
      "  feature/&lt;test&gt;</pre>"
  },
  {
    name = "Branch listing: Detached HEAD variants",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch\n" ..
      "* <span class=\"fmt-git-branch-current\">(HEAD detached at 7901d5e)</span>\n" ..
      "  main\n" ..
      "$ git branch --list\n" ..
      "* <span class=\"fmt-git-branch-current\">(HEAD detached from v1.0)</span>\n" ..
      "  main\n" ..
      "$ git branch\n" ..
      "* <span class=\"fmt-git-branch-current\">(no branch)</span>\n" ..
      "  main</pre>"
  },
  {
    name = "Branch listing: Verbose listing without upstream names",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch -v\n" ..
      "  feature/topic 1234567 [gone] Initial commit\n" ..
      "* <span class=\"fmt-git-branch-current\">main</span>          2345678 [ahead 2] Update &lt;file&gt;\n" ..
      "  topic         1234567 [origin/main] Subject begins with brackets</pre>"
  },
  {
    name = "Branch listing: Double verbose upstream and tracking state",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch -avv\n" ..
      "  feature/topic       1234567 [<span class=\"fmt-git-branch-upstream\">origin/feature</span>] Initial commit\n" ..
      "  gone                1234567 [<span class=\"fmt-git-branch-upstream\">origin/missing</span>: gone] Initial commit\n" ..
      "* <span class=\"fmt-git-branch-current\">main</span>                2345678 [<span class=\"fmt-git-branch-upstream\">origin/main</span>: ahead 2, behind 3] Update file\n" ..
      "  other               1234567 [<span class=\"fmt-git-branch-upstream\">company/topic</span>: behind 1] Add file\n" ..
      "  local               1234567 [<span class=\"fmt-git-branch-upstream\">main</span>: ahead 1] Add file\n" ..
      "  <span class=\"fmt-git-branch-remote\">remotes/origin/HEAD</span> -&gt; origin/main\n" ..
      "  <span class=\"fmt-git-branch-remote\">remotes/origin/main</span> 1234567 [origin/main] Subject begins with brackets</pre>"
  },
  {
    name = "Branch listing: Verbose option variants and symbolic reference padding",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch --remotes --verbose --verbose\n" ..
      "  <span class=\"fmt-git-branch-remote\">origin/HEAD</span>  -&gt; origin/main\n" ..
      "  <span class=\"fmt-git-branch-remote\">origin/main</span>  1234567 Initial commit\n" ..
      "$ git branch --all -v -v\n" ..
      "* <span class=\"fmt-git-branch-current\">main</span>  1234567 [<span class=\"fmt-git-branch-upstream\">upstream/main</span>] Initial commit\n" ..
      "  <span class=\"fmt-git-branch-remote\">remotes/upstream/main</span> 1234567 Initial commit</pre>"
  },
  {
    name = "Branch listing: Detached verbose entry and worktree exclusion",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch -vv\n" ..
      "* <span class=\"fmt-git-branch-current\">(HEAD detached at v1.0)</span> 1234567 Initial commit\n" ..
      "+ linked                  1234567 (/tmp/worktree) Linked worktree\n" ..
      "  main                    1234567 [<span class=\"fmt-git-branch-upstream\">origin/main</span>] Initial commit</pre>"
  },
  {
    name = "Branch listing: Ambiguous or malformed verbose annotations",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch -vv\n" ..
      "* <span class=\"fmt-git-branch-current\">main</span>   1234567 [fix] Correct calculation\n" ..
      "  topic  1234567 [company/topic] Ambiguous annotation\n" ..
      "  other  1234567 [origin/main: unknown] Message\n" ..
      "  bogus  not-a-hash [origin/main] Message\n" ..
      "  bad    1234567x Subject\n" ..
      "  branch 1234567 [origin/main]extra\n" ..
      "  topic2 1234567 [<span class=\"fmt-git-branch-upstream\">origin/a&amp;b</span>: ahead 1] Subject</pre>"
  },
  {
    name = "Branch listing: Malformed ordinary listing rows",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch -a\n" ..
      "* (unfamiliar detached message)\n" ..
      "* name with spaces\n" ..
      "  remotes/origin/main -&gt; target with spaces\n" ..
      "  remotes/origin/main junk\n" ..
      "  .bad\n" ..
      "  remotes/origin//main\n" ..
      "+ linked\n" ..
      "  <span class=\"fmt-git-branch-remote\">remotes/origin/main</span></pre>"
  },
  {
    name = "Branch listing: Listing options and explicit literal filter",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch --list main\n" ..
      "* <span class=\"fmt-git-branch-current\">main</span>\n" ..
      "$ git branch --all --list --no-color\n" ..
      "* <span class=\"fmt-git-branch-current\">main</span>\n" ..
      "  <span class=\"fmt-git-branch-remote\">remotes/origin/main</span>\n" ..
      "$ git branch --remotes --color=never\n" ..
      "  <span class=\"fmt-git-branch-remote\">origin/main</span></pre>"
  },
  {
    name = "Branch listing: Unsupported commands and branch operations",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch feature\n" ..
      "* main\n" ..
      "$ git branch -d feature\n" ..
      "Deleted branch feature (was a2afba0).\n" ..
      "$ git branch -m main new\n" ..
      "* main\n" ..
      "$ git branch --show-current\n" ..
      "main\n" ..
      "$ git branch --format=%(refname)\n" ..
      "* main\n" ..
      "$ git branch -a -r\n" ..
      "  remotes/origin/main\n" ..
      "$ git branch --list | cat\n" ..
      "* main\n" ..
      "$ git branch --list 'feature/*'\n" ..
      "* main\n" ..
      "$ git branch --contains HEAD\n" ..
      "* main\n" ..
      "$ cat file.txt\n" ..
      "* main</pre>"
  },
  {
    name = "Branch listing: Explicit command context",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">* <span class=\"fmt-git-branch-current\">main</span>\n" ..
      "  <span class=\"fmt-git-branch-remote\">remotes/origin/main</span></pre>"
  },
  {
    name = "Branch listing: Disabled formatting",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git branch -avv\n" ..
      "* main 1234567 [origin/a&amp;b: ahead 2] Subject\n" ..
      "  remotes/origin/main 1234567 Subject</pre>"
  },
  {
    name = "Bash prompt: Home directory and empty prompt",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-bash-prompt-user-host\">username@computer-id</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~</span>\n" ..
      "$</pre>"
  },
  {
    name = "Bash prompt: Repeated full prompts and commands",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-bash-prompt-user-host\">username@computer-id</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~</span>\n" ..
      "$ mkdir ~/project\n" ..
      "$ cd ~/project\n" ..
      "<span class=\"fmt-bash-prompt-user-host\">username@computer-id</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~/project</span>\n" ..
      "$ git init\n" ..
      "Initialized empty Git repository\n" ..
      "<span class=\"fmt-bash-prompt-user-host\">username@computer-id</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~/project</span> <span class=\"fmt-bash-prompt-branch\">(master)</span>\n" ..
      "$</pre>"
  },
  {
    name = "Bash prompt: Directory spaces and HTML characters",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-bash-prompt-user-host\">user&amp;name@computer-id</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~/My Projects/a&amp;b</span> <span class=\"fmt-bash-prompt-branch\">(feature/topic)</span>\n" ..
      "$ pwd\n" ..
      "/c/Users/user&amp;name/My Projects/a&amp;b</pre>"
  },
  {
    name = "Bash prompt: Absolute and relative directories",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-bash-prompt-user-host\">user@host</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">/c/test/some-folder</span>\n" ..
      "$ pwd\n" ..
      "/c/test/some-folder\n" ..
      "<span class=\"fmt-bash-prompt-user-host\">user@host</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">mv-test</span>\n" ..
      "$ touch file.txt</pre>"
  },
  {
    name = "Bash prompt: Separating tabs and spaces",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-bash-prompt-user-host\">user@host</span>\t<span class=\"fmt-bash-prompt-environment\">MINGW32</span>  <span class=\"fmt-bash-prompt-cwd\">~/project</span>\t<span class=\"fmt-bash-prompt-branch\">(main)</span>\n" ..
      "$ echo hello\n" ..
      "hello</pre>"
  },
  {
    name = "Bash prompt: Standalone information line",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-bash-prompt-user-host\">user@host</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~/repo</span> <span class=\"fmt-bash-prompt-branch\">(main)</span></pre>"
  },
  {
    name = "Bash prompt: Prompt after Git status",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git status -s\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt\n" ..
      "<span class=\"fmt-bash-prompt-user-host\">user@host</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~/repo</span> <span class=\"fmt-bash-prompt-branch\">(main)</span>\n" ..
      "$ git status -s\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file2.txt</pre>"
  },
  {
    name = "Bash prompt: Prompt after truncated patch",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git diff\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -0,0 +1,2 @@</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+new line</span>\n" ..
      "<span class=\"fmt-bash-prompt-user-host\">user@host</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~/repo</span> <span class=\"fmt-bash-prompt-branch\">(main)</span>\n" ..
      "$</pre>"
  },
  {
    name = "Bash prompt: Prompt and commit display",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-bash-prompt-user-host\">user@host</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~/repo</span> <span class=\"fmt-bash-prompt-branch\">(main)</span>\n" ..
      "$ git log --oneline\n" ..
      "<span class=\"fmt-git-commit-id\">3a91b24</span> <span class=\"fmt-git-ref-punctuation\">(</span><span class=\"fmt-git-ref-head\">HEAD</span> <span class=\"fmt-git-ref-punctuation\">-&gt;</span> <span class=\"fmt-git-ref-local\">main</span><span class=\"fmt-git-ref-punctuation\">)</span> Update file.txt\n" ..
      "\n" ..
      "<span class=\"fmt-bash-prompt-user-host\">user@host</span> <span class=\"fmt-bash-prompt-environment\">MINGW64</span> <span class=\"fmt-bash-prompt-cwd\">~/repo</span> <span class=\"fmt-bash-prompt-branch\">(main)</span>\n" ..
      "$ echo done\n" ..
      "done</pre>"
  },
  {
    name = "Bash prompt: Literal prompt-like output",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ cat file.txt\n" ..
      "user@host MINGW64 ~/repo (main)\n" ..
      "A literal line of text\n" ..
      "$ echo user@host MINGW64 ~/repo\n" ..
      "user@host MINGW64 ~/repo</pre>"
  },
  {
    name = "Bash prompt: Unsupported prompt forms",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">user@host UCRT64 ~/repo (main)\n" ..
      "$ echo hello\n" ..
      "hello\n" ..
      "user@host MINGW64 ~/repo (main|REBASE 1/2)\n" ..
      "$ echo hello\n" ..
      "hello\n" ..
      "user@host MINGW64 ~/repo (main) $ git log\n" ..
      "commit deadbeef (HEAD -&gt; main)</pre>"
  },
  {
    name = "Bash prompt: Explicit output-only context",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">user@host MINGW64 ~/repo (main)</pre>"
  },
  {
    name = "Bash prompt: Disabled formatting",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">user@host MINGW64 ~/repo&amp;test (main)\n" ..
      "$ git status -s\n" ..
      " M file.txt</pre>"
  },
  {
    name = "Patch staging: Tutorial split-hunk example",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -p file.txt\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 16f9364..2ad3bbd 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,3 +1,3 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old footer</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New footer</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> s\n" ..
      "<span class=\"fmt-git-interactive-header\">Split into 2 hunks.</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,2 +1,2 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]?</span> y\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -2,2 +2,2 @@</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old footer</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New footer</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(2/2) Stage this hunk [y,n,q,a,d,K,g,/,e,p,?]?</span> n</pre>"
  },
  {
    name = "Patch staging: Help and repeated prompt",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add --patch -- file.txt\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 16f9364..2ad3bbd 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,3 +1,3 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old footer</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New footer</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> ?\n" ..
      "<span class=\"fmt-git-interactive-help\">y - stage this hunk</span>\n" ..
      "<span class=\"fmt-git-interactive-help\">n - do not stage this hunk</span>\n" ..
      "<span class=\"fmt-git-interactive-help\">q - quit; do not stage this hunk or any of the remaining ones</span>\n" ..
      "<span class=\"fmt-git-interactive-help\">a - stage this hunk and all later hunks in the file</span>\n" ..
      "<span class=\"fmt-git-interactive-help\">d - do not stage this hunk or any of the later hunks in the file</span>\n" ..
      "<span class=\"fmt-git-interactive-help\">s - split the current hunk into smaller hunks</span>\n" ..
      "<span class=\"fmt-git-interactive-help\">e - manually edit the current hunk</span>\n" ..
      "<span class=\"fmt-git-interactive-help\">p - print the current hunk, 'P' to use the pager</span>\n" ..
      "<span class=\"fmt-git-interactive-help\">? - print help</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> q</pre>"
  },
  {
    name = "Patch staging: Errors and literal responses",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -p\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 16f9364..2ad3bbd 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,3 +1,3 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old footer</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New footer</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> &lt;x&gt;&amp;\n" ..
      "<span class=\"fmt-git-interactive-error\">Unknown command '&lt;x&gt;&amp;' (use '?' for help)</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> 99\n" ..
      "<span class=\"fmt-git-interactive-error\">Only one letter is expected, got '99'</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> g\n" ..
      "<span class=\"fmt-git-interactive-error\">No other hunks to goto</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> q</pre>"
  },
  {
    name = "Patch staging: Reprinted hunk",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -p\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 16f9364..2ad3bbd 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,3 +1,3 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old footer</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New footer</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> p\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,3 +1,3 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old footer</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New footer</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> y</pre>"
  },
  {
    name = "Patch staging: Selection and search feedback",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -p\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 16f9364..2ad3bbd 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,3 +1,3 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old footer</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New footer</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> s\n" ..
      "<span class=\"fmt-git-interactive-header\">Split into 2 hunks.</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,2 +1,2 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]?</span> g\n" ..
      "  1:  -1,2 +1,2          -Old title\n" ..
      "  2:  -2,2 +2,2          -Old footer\n" ..
      "go to which hunk? 99\n" ..
      "<span class=\"fmt-git-interactive-error\">Sorry, only 2 hunks available.</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]?</span> /\n" ..
      "search for regex? NO_MATCH\n" ..
      "<span class=\"fmt-git-interactive-error\">No hunk matches the given pattern</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]?</span> q</pre>"
  },
  {
    name = "Patch staging: Addition deletion and mode prompts",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -p\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/new.txt b/new.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">new file mode 100644</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 0000000..3e75765</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- /dev/null</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/new.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -0,0 +1 @@</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+new</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage addition [y,n,q,a,d,e,p,?]?</span> y\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/old.txt b/old.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">deleted file mode 100644</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 1234567..0000000</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/old.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ /dev/null</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1 +0,0 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-old</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage deletion [y,n,q,a,d,p,?]?</span> n\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/script.sh b/script.sh</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 1111111..2222222</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/script.sh</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/script.sh</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">old mode 100644</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">new mode 100755</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/2) Stage mode change [y,n,q,a,d,j,J,g,/,p,?]?</span> y\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1 +1 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-old</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+new</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(2/2) Stage this hunk [y,n,q,a,d,K,g,/,e,p,?]?</span> n</pre>"
  },
  {
    name = "Patch staging: Prompt-like and help-like patch contents",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -p\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,2 +1,2 @@</span>\n" ..
      " (1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? y\n" ..
      "<span class=\"fmt-git-diff-deletion\">-y - stage this hunk</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+Split into 2 hunks.</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> y\n" ..
      "ordinary feedback</pre>"
  },
  {
    name = "Patch staging: Explicit prompt excerpt",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> s\n" ..
      "<span class=\"fmt-git-interactive-header\">Split into 2 hunks.</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,2 +1,2 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]?</span> y</pre>"
  },
  {
    name = "Patch staging: Malformed prompt variants",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -p\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 16f9364..2ad3bbd 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,3 +1,3 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old footer</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New footer</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> x\n" ..
      "(0/1) Stage this hunk [y,n,q,a,d,p,?]? n\n" ..
      "(3/2) Stage this hunk [y,n,q,a,d,p,?]? n\n" ..
      "(1/1) Stage arbitrary [y,n,q,a,d,p,?]? n\n" ..
      "(1/1) Stage this hunk [y,n,q,a,d,x,?]? n\n" ..
      "(1/1) Stage this hunk [y,n,q,a,d,p,?]?n\n" ..
      "unrecognised error &amp; message\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> q</pre>"
  },
  {
    name = "Patch staging: Command boundaries",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -p\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 16f9364..2ad3bbd 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,3 +1,3 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old footer</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New footer</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span> q\n" ..
      "$ cat file.txt\n" ..
      "(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s\n" ..
      "Split into 2 hunks.\n" ..
      "$ git status -s\n" ..
      " <span class=\"fmt-git-status-unstaged\">M</span> file.txt</pre>"
  },
  {
    name = "Patch staging: Unsupported invocations",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -i\n" ..
      "(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s\n" ..
      "Split into 2 hunks.\n" ..
      "$ git add file.txt\n" ..
      "(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s\n" ..
      "$ git add -p | cat\n" ..
      "(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s\n" ..
      "$ git add -- -p\n" ..
      "(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s</pre>"
  },
  {
    name = "Patch staging: Disabled formatting",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -p\n" ..
      "(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? &lt;x&gt;&amp;\n" ..
      "Split into 2 hunks.</pre>"
  },
  {
    name = "Patch staging: Prompt without response",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ git add -p\n" ..
      "<span class=\"fmt-git-diff-file-header\">diff --git a/file.txt b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-metadata\">index 16f9364..2ad3bbd 100644</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">--- a/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-markers\">+++ b/file.txt</span>\n" ..
      "<span class=\"fmt-git-diff-hunk-header\">@@ -1,3 +1,3 @@</span>\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old title</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New title</span>\n" ..
      " Main text\n" ..
      "<span class=\"fmt-git-diff-deletion\">-Old footer</span>\n" ..
      "<span class=\"fmt-git-diff-addition\">+New footer</span>\n" ..
      "<span class=\"fmt-git-interactive-prompt\">(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?</span></pre>"
  },
  {
    name = "GitHub CLI: Tutorial authentication status",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh auth status\n" ..
      "<span class=\"fmt-gh-value\">github.com</span>\n" ..
      "  <span class=\"fmt-gh-success\">✓</span> Logged in to github.com account <span class=\"fmt-gh-value\">your-user-name</span> (keyring)\n" ..
      "  - Active account: <span class=\"fmt-gh-value\">true</span>\n" ..
      "  - Git operations protocol: <span class=\"fmt-gh-value\">https</span>\n" ..
      "  - Token: <span class=\"fmt-gh-value\">gho_************************************</span>\n" ..
      "  - Token scopes: <span class=\"fmt-gh-value\">'gist', 'read:org', 'repo', 'workflow'</span></pre>"
  },
  {
    name = "GitHub CLI: Multiple hosts and accounts",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh auth status --active --hostname=github.example.com\n" ..
      "<span class=\"fmt-gh-value\">github.example.com</span>\n" ..
      "  <span class=\"fmt-gh-success\">✓</span> Logged in to github.example.com account <span class=\"fmt-gh-value\">first-user</span> (keyring)\n" ..
      "  - Active account: <span class=\"fmt-gh-value\">true</span>\n" ..
      "  - Git operations protocol: <span class=\"fmt-gh-value\">ssh</span>\n" ..
      "  - Token: <span class=\"fmt-gh-value\">github_pat_******</span>\n" ..
      "  - Token scopes: <span class=\"fmt-gh-value\">none</span>\n" ..
      "\n" ..
      "  <span class=\"fmt-gh-success\">✓</span> Logged in to github.example.com account <span class=\"fmt-gh-value\">second-user</span> (GH_CONFIG_DIR/hosts.yml)\n" ..
      "  - Active account: <span class=\"fmt-gh-value\">false</span>\n" ..
      "  - Git operations protocol: <span class=\"fmt-gh-value\">https</span>\n" ..
      "  - Token: <span class=\"fmt-gh-value\">gho_******</span>\n" ..
      "\n" ..
      "<span class=\"fmt-gh-value\">github.com</span>\n" ..
      "  <span class=\"fmt-gh-error\">X</span> Failed to log in to github.com account <span class=\"fmt-gh-value\">third-user</span> (keyring)\n" ..
      "  - Active account: <span class=\"fmt-gh-value\">true</span>\n" ..
      "  - The token in keyring is invalid.</pre>"
  },
  {
    name = "GitHub CLI: Failure and timeout using token",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh auth status\n" ..
      "<span class=\"fmt-gh-value\">github.com</span>\n" ..
      "  <span class=\"fmt-gh-error\">X</span> Failed to log in to github.com using token (GH_TOKEN)\n" ..
      "  - Active account: <span class=\"fmt-gh-value\">true</span>\n" ..
      "\n" ..
      "<span class=\"fmt-gh-value\">github.example.com</span>\n" ..
      "  <span class=\"fmt-gh-error\">X</span> Timeout trying to log in to github.example.com account <span class=\"fmt-gh-value\">sample-user</span> (keyring)\n" ..
      "  - Active account: <span class=\"fmt-gh-value\">false</span></pre>"
  },
  {
    name = "GitHub CLI: Unrecognised fields and unredacted placeholder",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh auth status\n" ..
      "<span class=\"fmt-gh-value\">github.com</span>\n" ..
      "  <span class=\"fmt-gh-success\">✓</span> Logged in to github.com account <span class=\"fmt-gh-value\">your-user-name</span> (keyring)\n" ..
      "  - Active account: maybe\n" ..
      "  - Git operations protocol: other\n" ..
      "  - Token: NOT_A_REAL_TOKEN\n" ..
      "  - Token scopes: 'repo', unknown\n" ..
      "  - Unknown: &lt;value&gt;&amp;\n" ..
      "  ! Missing required token scopes: 'repo'\n" ..
      "  - Active account: false\n" ..
      "example.com\n" ..
      "  X arbitrary message</pre>"
  },
  {
    name = "GitHub CLI: Tutorial issue listing",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh issue list\n" ..
      "\n" ..
      "<span class=\"fmt-gh-table-header\">ID</span>  <span class=\"fmt-gh-table-header\">TITLE              </span>  <span class=\"fmt-gh-table-header\">LABELS</span>  <span class=\"fmt-gh-table-header\">UPDATED           </span>\n" ..
      "<span class=\"fmt-gh-issue-id\">#1</span>  <span class=\"fmt-gh-value\">Implement feature A</span>          <span class=\"fmt-gh-muted\">about 1 minute ago</span></pre>"
  },
  {
    name = "GitHub CLI: Column alignment and labels",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh issue list --state open --limit=10\n" ..
      "<span class=\"fmt-gh-table-header\">ID  </span>  <span class=\"fmt-gh-table-header\">TITLE              </span>  <span class=\"fmt-gh-table-header\">LABELS     </span>  <span class=\"fmt-gh-table-header\">UPDATED</span>\n" ..
      "<span class=\"fmt-gh-issue-id\">#123</span>  <span class=\"fmt-gh-value\">Fix  spacing &amp; &lt;x&gt;</span>   bug, help    <span class=\"fmt-gh-muted\">about 2 hours ago</span>\n" ..
      "<span class=\"fmt-gh-issue-id\">#2</span>    <span class=\"fmt-gh-value\">Short title</span>                       <span class=\"fmt-gh-muted\">3 days ago</span>\n" ..
      "<span class=\"fmt-gh-issue-id\">#42</span>   <span class=\"fmt-gh-value\">Another title</span>        docs         <span class=\"fmt-gh-muted\">about 1 year ago</span></pre>"
  },
  {
    name = "GitHub CLI: Closed and mixed state listings",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh issue list --state closed\n" ..
      "<span class=\"fmt-gh-table-header\">ID</span>  <span class=\"fmt-gh-table-header\">TITLE              </span>  <span class=\"fmt-gh-table-header\">LABELS</span>  <span class=\"fmt-gh-table-header\">UPDATED           </span>\n" ..
      "#1  <span class=\"fmt-gh-value\">Implement feature A</span>          <span class=\"fmt-gh-muted\">about 1 minute ago</span>\n" ..
      "$ gh issue list -s all\n" ..
      "<span class=\"fmt-gh-table-header\">ID</span>  <span class=\"fmt-gh-table-header\">TITLE              </span>  <span class=\"fmt-gh-table-header\">LABELS</span>  <span class=\"fmt-gh-table-header\">UPDATED           </span>\n" ..
      "#1  <span class=\"fmt-gh-value\">Implement feature A</span>          <span class=\"fmt-gh-muted\">about 1 minute ago</span></pre>"
  },
  {
    name = "GitHub CLI: Issue summaries and unsupported rows",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh issue list\n" ..
      "Showing 4 of 4 open issues in owner/repo\n" ..
      "\n" ..
      "<span class=\"fmt-gh-table-header\">ID</span>  <span class=\"fmt-gh-table-header\">TITLE              </span>  <span class=\"fmt-gh-table-header\">LABELS</span>  <span class=\"fmt-gh-table-header\">UPDATED           </span>\n" ..
      "<span class=\"fmt-gh-issue-id\">#1</span>  <span class=\"fmt-gh-value\">Implement feature A</span>          <span class=\"fmt-gh-muted\">about 1 minute ago</span>\n" ..
      "#2  Non-ASCII title é            about 1 minute ago\n" ..
      "#3  Title without valid columns\n" ..
      "#4  Implement feature A          sometime\n" ..
      "\n" ..
      "#5  Implement feature A          about 1 minute ago</pre>"
  },
  {
    name = "GitHub CLI: No header or different table format",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh issue list\n" ..
      "#1  Implement feature A          about 1 minute ago\n" ..
      "ID  STATE  TITLE  LABELS  UPDATED\n" ..
      "#1  OPEN   Issue          about 1 minute ago\n" ..
      "1\tOPEN\tIssue\t\t2026-01-01\n" ..
      "$ gh issue list\n" ..
      "no open issues in owner/repo</pre>"
  },
  {
    name = "GitHub CLI: Unsupported GitHub CLI invocations",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh issue list --json number,title\n" ..
      "ID  TITLE                LABELS  UPDATED           \n" ..
      "#1  Implement feature A          about 1 minute ago\n" ..
      "$ gh issue list --search 'is:closed'\n" ..
      "ID  TITLE                LABELS  UPDATED           \n" ..
      "#1  Implement feature A          about 1 minute ago\n" ..
      "$ gh auth status --show-token\n" ..
      "github.com\n" ..
      "  ✓ Logged in to github.com account your-user-name (keyring)\n" ..
      "  - Active account: true\n" ..
      "  - Git operations protocol: https\n" ..
      "  - Token: gho_************************************\n" ..
      "  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'\n" ..
      "$ gh auth status --json hosts\n" ..
      "github.com\n" ..
      "  ✓ Logged in to github.com account your-user-name (keyring)\n" ..
      "  - Active account: true\n" ..
      "  - Git operations protocol: https\n" ..
      "  - Token: gho_************************************\n" ..
      "  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'\n" ..
      "$ gh issue list | cat\n" ..
      "ID  TITLE                LABELS  UPDATED           \n" ..
      "#1  Implement feature A          about 1 minute ago\n" ..
      "$ gh pr list\n" ..
      "ID  TITLE                LABELS  UPDATED           \n" ..
      "#1  Implement feature A          about 1 minute ago</pre>"
  },
  {
    name = "GitHub CLI: Explicit command context",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\"><span class=\"fmt-gh-table-header\">ID</span>  <span class=\"fmt-gh-table-header\">TITLE              </span>  <span class=\"fmt-gh-table-header\">LABELS</span>  <span class=\"fmt-gh-table-header\">UPDATED           </span>\n" ..
      "<span class=\"fmt-gh-issue-id\">#1</span>  <span class=\"fmt-gh-value\">Implement feature A</span>          <span class=\"fmt-gh-muted\">about 1 minute ago</span></pre>"
  },
  {
    name = "GitHub CLI: Disabled formatting",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh auth status\n" ..
      "github.com\n" ..
      "  ✓ Logged in to github.com account your-user-name (keyring)\n" ..
      "  - Active account: true\n" ..
      "  - Git operations protocol: https\n" ..
      "  - Token: gho_************************************\n" ..
      "  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'\n" ..
      "$ gh issue list\n" ..
      "ID  TITLE                LABELS  UPDATED           \n" ..
      "#1  Implement feature A          about 1 minute ago</pre>"
  },
  {
    name = "GitHub CLI: Other command boundaries",
    kind = "RawBlock",
    expected = "<pre class=\"terminal\">$ gh issue list\n" ..
      "<span class=\"fmt-gh-table-header\">ID</span>  <span class=\"fmt-gh-table-header\">TITLE              </span>  <span class=\"fmt-gh-table-header\">LABELS</span>  <span class=\"fmt-gh-table-header\">UPDATED           </span>\n" ..
      "<span class=\"fmt-gh-issue-id\">#1</span>  <span class=\"fmt-gh-value\">Implement feature A</span>          <span class=\"fmt-gh-muted\">about 1 minute ago</span>\n" ..
      "$ cat file.txt\n" ..
      "ID  TITLE                LABELS  UPDATED           \n" ..
      "#1  Implement feature A          about 1 minute ago\n" ..
      "$ gh auth status\n" ..
      "<span class=\"fmt-gh-value\">github.com</span>\n" ..
      "  <span class=\"fmt-gh-success\">✓</span> Logged in to github.com account <span class=\"fmt-gh-value\">your-user-name</span> (keyring)\n" ..
      "  - Active account: <span class=\"fmt-gh-value\">true</span>\n" ..
      "  - Git operations protocol: <span class=\"fmt-gh-value\">https</span>\n" ..
      "  - Token: <span class=\"fmt-gh-value\">gho_************************************</span>\n" ..
      "  - Token scopes: <span class=\"fmt-gh-value\">'gist', 'read:org', 'repo', 'workflow'</span>\n" ..
      "$ echo done\n" ..
      "done</pre>"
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
