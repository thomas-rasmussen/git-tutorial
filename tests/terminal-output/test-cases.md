## Long status with a tab and special characters

```{.terminal}
$ git status
On branch main

Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   a&b.txt
```

## Short status

```{.terminal}
$ git status -s
MM file1.txt
?? file2.txt
```

## Explicit command context

```{.terminal command="git status -s"}
 M file1.txt
```

## Automatic formatting disabled

```{.terminal .no-format}
$ git status -s
 M file1.txt
```

## Manual formatting

```{=html}
<pre class="terminal">$ ls
<span class="fmt-bash-ls-directory">data</span>/</pre>
```

## Ordinary code block

```text
$ git status -s
 M file1.txt
```

## Example 1: Existing raw HTML

<pre class="terminal">
$ git status
On branch main

Changes to be committed:
        new file:   file.txt
</pre>

## Example 2: Raw HTML with manual formatting

<pre class="terminal">
$ git status
On branch main

Changes to be committed:
<span class="fmt-git-status-staged">        new file:   file.txt</span>
</pre>

## Example 3: Fenced code block

```{.terminal}
$ git status
On branch main

Changes to be committed:
        new file:   file.txt
```

## Example 4: Fenced div containing a code block

::: {.terminal}

```
$ git status
On branch main

Changes to be committed:
        new file:   file.txt
```

:::

## Example 5: Explicit raw HTML block

```{=html}
<pre class="terminal">
$ git status
On branch main
nothing to commit, working tree clean
</pre>
```

## Example 6: Special characters and whitespace

```{.terminal}
$ echo "Hello world" > file.txt
$ git status
On branch main

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        file.txt
```

## Example 7: Terminal block inside a callout

::: {.callout-note title="Solution" collapse="true" icon="false"}

```{.terminal}
$ git status -s
 M file1.txt
A  file2.txt
?? file3.txt
```

:::

## Example 8: Output without a command

```{.terminal}
diff --git a/file.txt b/file.txt
index 85e8799..ebfc449 100644
--- a/file.txt
+++ b/file.txt
@@ -1 +1 @@
-Old content
+New content
```

## Example 9: Automatic formatting disabled

```{.terminal .no-format}
$ git status -s
 M file1.txt
A  file2.txt
?? file3.txt
```

## Example 10: Explicit command context

```{.terminal command="git status -s"}
 M file1.txt
A  file2.txt
?? file3.txt
```

## Example 11: Multiple commands

```{.terminal}
$ git status -s
 M file1.txt
$ git add file1.txt
$ git status -s
M  file1.txt
```

## Example 12: Ordinary code block

```text
$ git status -s
 M file1.txt
A  file2.txt
?? file3.txt
```

## Example 13: Output resembling Git status

```{.terminal}
$ git status -s
 M file1.txt
$ cat file2.txt
 M file3.txt
A  file4.txt
```

## Example 14: Empty terminal prompt

```{.terminal}
$ git status -s
 M file1.txt
$
```

## Example 15: Long status with multiple sections

```{.terminal}
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   file1.txt
        new file:   file2.txt

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
        modified:   file3.txt
        deleted:    file4.txt

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        file5.txt
        file6.txt
```

## Example 16: Long status with automatic formatting disabled

```{.terminal .no-format}
$ git status
On branch main
Changes to be committed:
        new file:   file.txt
```

## Example 17: Long status excerpt

```{.terminal command="git status"}
Changes to be committed:
        new file:   file.txt
```

## Example 18: Other output resembling long status

```{.terminal}
$ git status
On branch main
Changes to be committed:
        new file:   file.txt

$ cat file.txt
Changes to be committed:
        new file:   another-file.txt
```

## Example 19: Short status with different change types

```{.terminal}
$ git status -s
A  file1.txt
 M file2.txt
MM file3.txt
?? file4.txt
D  file5.txt
 D file6.txt
R  old.txt -> new.txt
```

## Example 20: Alternative short status option

```{.terminal}
$ git status --short
 M file1.txt
A  file2.txt
?? file3.txt
```

## Example 21: Porcelain output

```{.terminal}
$ git status --porcelain
 M file1.txt
A  file2.txt
?? file3.txt
```

## Example 22: Unmerged status indicators

```{.terminal}
$ git status -s
DD file1.txt
AU file2.txt
UD file3.txt
UA file4.txt
DU file5.txt
AA file6.txt
UU file7.txt
```

## Example T1: Untracked file before first commit

```{.terminal}
$ git status
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        file1.txt

nothing added to commit but untracked files present (use "git add" to track)
```

## Example T2: Full Git Bash prompt and unstaged changes

```{.terminal}
username@computer-id MINGW64 ~/example-getting-started (main)
$ echo "New changes" >> file1.txt
$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   file1.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

## Example T3: Short status with staged and unstaged changes

```{.terminal}
$ echo "Further updated contents of file2" > file2.txt
$ git status -s
MM file2.txt
 M file3.txt
```

## Example T4: Long status with unmerged paths

```{.terminal}
$ git status
On branch main
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
	both modified:   file.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

## Example T5: Staged resolution of merge conflicts

```{.terminal}
$ cat file.txt
Original content
Main content
Feature content
$ git add file.txt
$ git status
On branch main
All conflicts fixed but you are still merging.
  (use "git commit" to conclude merge)

Changes to be committed:
	modified:   file.txt
```

## Example T6: Long status with the -u option

```{.terminal}
$ touch scripts/clean-data.R scripts/analyses.R
$ touch data/clean-data.rds output/analyses.pdf
$ git status -u
On branch main
Untracked files:
  (use "git add <file>..." to include in what will be committed)
        data/clean-data.rds
        scripts/analyses.R
        scripts/clean-data.R

nothing added to commit but untracked files present (use "git add" to track)

$ git add .
$ git commit -m"Clean data and run analyses"
```

## Example T7: Status during an interactive rebase

```{.terminal}
$ git reset HEAD^
$ git status
interactive rebase in progress; onto 06b1273
Last command done (1 command done):
   edit d7c6a64 # Add feature1 and feature2
No commands remaining.
You are currently editing a commit while rebasing branch 'main' on '06b1273'.
  (use "git commit --amend" to amend the current commit)
  (use "git rebase --continue" once you are satisfied with your changes)

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        feature1.txt
        feature2.txt
```

## Example T8: Multiple commands and two status outputs

```{.terminal}
$ git log --oneline
4827a13 (HEAD -> main) Add file1.txt
$ git status
On branch main
nothing to commit, working tree clean
$ echo "New staged changes" >> file1.txt
$ git add file1.txt
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   file1.txt
```
