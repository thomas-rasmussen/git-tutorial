## Long status with a tab and special characters

```{.terminal}
$ git status
On branch master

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

## Status recognition: Explicit long format

```{.terminal}
$ git status --long
On branch main
Changes not staged for commit:
        modified:   file.txt
```

## Status recognition: Branch option alone

```{.terminal}
$ git status -b
On branch main
Changes not staged for commit:
        modified:   file.txt
$ git status --branch
On branch main
Changes not staged for commit:
        modified:   file.txt
```

## Status recognition: Untracked files options

```{.terminal}
$ git status -u
On branch main
Untracked files:
        data/a.txt
$ git status -uall
On branch main
Untracked files:
        data/a.txt
$ git status -unormal
On branch main
Untracked files:
        data/a.txt
$ git status --untracked-files
On branch main
Untracked files:
        data/a.txt
$ git status --untracked-files=all
On branch main
Untracked files:
        data/a.txt
$ git status --untracked-files=normal
On branch main
Untracked files:
        data/a.txt
```

## Status recognition: No untracked files

```{.terminal}
$ git status -uno
On branch main
Changes not staged for commit:
        modified:   file.txt
$ git status --untracked-files=no
On branch main
Changes not staged for commit:
        modified:   file.txt
```

## Status recognition: Ignored files in long format

```{.terminal}
$ git status --ignored
On branch main
Untracked files:
        file.txt

Ignored files:
        ignored.tmp
$ git status --ignored=traditional
On branch main
Untracked files:
        file.txt

Ignored files:
        ignored.tmp
$ git status --ignored=matching
On branch main
Untracked files:
        file.txt

Ignored files:
        ignored.tmp
```

## Status recognition: Ignored mode no

```{.terminal}
$ git status --ignored=no
On branch main
Untracked files:
        data/a.txt
```

## Status recognition: Short format and branch options

```{.terminal}
$ git status -s -b
## main
 M file.txt
$ git status -sb
## main
 M file.txt
$ git status -bs
## main
 M file.txt
$ git status --short --branch
## main
 M file.txt
$ git status --branch -s
## main
 M file.txt
```

## Status recognition: Combined short options with untracked mode

```{.terminal}
$ git status -suall
 M file.txt
$ git status -su
 M file.txt
$ git status -s -uall
 M file.txt
$ git status --short --untracked-files=all
 M file.txt
```

## Status recognition: Combined branch and untracked options

```{.terminal}
$ git status -sbu
## main
 M file.txt
$ git status -bsuall
## main
 M file.txt
```

## Status recognition: Short format with ignored files

```{.terminal}
$ git status -s --ignored
?? file.txt
!! ignored.tmp
$ git status --ignored=traditional --short
?? file.txt
!! ignored.tmp
```

## Status recognition: Multiple long options

```{.terminal}
$ git status --long --branch --untracked-files=normal
On branch main
Untracked files:
        data/a.txt
```

## Status recognition: Command spacing

```{.terminal}
$ git  status	-s
 M file.txt
```

## Status recognition: Explicit command context with options

```{.terminal command="git status -sb"}
## main
 M file.txt
```

## Status recognition: No-format overrides new option support

```{.terminal .no-format command="git status -sb"}
## main
 M file.txt
```

## Status recognition: Porcelain versions and mixed options

```{.terminal}
$ git status --porcelain
## main
 M file.txt
$ git status --porcelain=v1
## main
 M file.txt
$ git status -sb --porcelain=v2
## main
 M file.txt
$ git status --porcelain -s
## main
 M file.txt
$ git status -s --porcelain
## main
 M file.txt
```

## Status recognition: NUL-delimited variants

```{.terminal}
$ git status -z
 M file.txt
$ git status -sz
 M file.txt
$ git status -zs
 M file.txt
$ git status --short --null
 M file.txt
```

## Status recognition: Verbose and unknown options

```{.terminal}
$ git status -sv
 M file.txt
$ git status --short --verbose
 M file.txt
$ git status -sx
 M file.txt
$ git status --short --unknown
 M file.txt
$ git status --short --column
 M file.txt
```

## Status recognition: Invalid option arguments

```{.terminal}
$ git status -sux
 M file.txt
$ git status -usb
 M file.txt
$ git status -s --untracked-files=
 M file.txt
$ git status --short --untracked-files=invalid
 M file.txt
$ git status -s --ignored=invalid
 M file.txt
```

## Status recognition: Conflicting explicit formats

```{.terminal}
$ git status --long -s
 M file.txt
$ git status -s --long
 M file.txt
```

## Status recognition: Pathspecs and shell expressions

```{.terminal}
$ git status -s file.txt
 M file.txt
$ git status -s -- file.txt
 M file.txt
$ git status -s | cat
 M file.txt
$ git status -s && echo done
 M file.txt
$ git status -s > output.txt
 M file.txt
```

## Status recognition: Exact command name

```{.terminal}
$ git status-other -s
 M file.txt
$ git -C . status -s
 M file.txt
$ git statusfoo -s
 M file.txt
```

## Status recognition: Independent option selection

```{.terminal}
$ git status -s
 M file.txt
$ git status --long
On branch main
Changes not staged for commit:
        modified:   file.txt
$ git status --porcelain
 M file.txt
```

## Status recognition: Verbose long format

```{.terminal}
$ git status -v
On branch main
Changes to be committed:
        modified:   file.txt

diff --git a/file.txt b/file.txt
--- a/file.txt
+++ b/file.txt
@@ -1 +1 @@
-Old content
+New content
```

## Status recognition: Unsupported long format invocations

```{.terminal}
$ git status --unknown
On branch main
Untracked files:
        file.txt
$ git status --column
On branch main
Untracked files:
        file.txt
$ git status file.txt
On branch main
Changes to be committed:
        modified:   file.txt
```

## Long status: All seven unmerged descriptions

```{.terminal}
$ git status
On branch main
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
	both deleted:    DD.txt
	added by us:     AU.txt
	deleted by them: UD.txt
	added by them:   UA.txt
	deleted by us:   DU.txt
	both added:      AA.txt
	both modified:   UU.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

## Long status: Mixed status sections and escaped paths

```{.terminal}
$ git status --ignored
On branch main
You have unmerged paths.

Changes to be committed:
	new file:   staged.txt

Unmerged paths:
        both added:      "a&b.txt"

Changes not staged for commit:
        modified:   work.txt

Untracked files:
	notes.txt

Ignored files:
	"<cache>&.tmp"
        cache/
```

## Long status: Ignored paths resembling status descriptions

```{.terminal}
$ git status --ignored
On branch main

Ignored files:
  (use "git add -f <file>..." to include in what will be committed)
        modified:   notes.tmp
        both added:   cache.tmp
        HEAD detached at tag.tmp
        rebase in progress; onto 123.tmp
```

## Long status: Detached at a commit tag or branch

```{.terminal}
$ git status
HEAD detached at 7901d5e
nothing to commit, working tree clean
$ git status --long
HEAD detached at v1.0
nothing to commit, working tree clean
$ git status -u
HEAD detached at feature/topic

Untracked files:
        notes.txt

nothing added to commit but untracked files present (use "git add" to track)
```

## Long status: Detached from a reference

```{.terminal}
$ git status
HEAD detached from 7901d5e
nothing to commit, working tree clean
$ git status
HEAD detached from v1.0
nothing to commit, working tree clean
```

## Long status: Non-interactive rebase prefix

```{.terminal}
$ git status
rebase in progress; onto 06b1273
You are currently rebasing branch 'topic' on '06b1273'.
  (fix conflicts and then run "git rebase --continue")
  (use "git rebase --skip" to skip this patch)
  (use "git rebase --abort" to check out the original branch)

Unmerged paths:
	both modified:   file.txt
```

## Long status: Ordinary branch and operation notices

```{.terminal}
$ git status
On branch main
Your branch is ahead of 'origin/main' by 2 commits.
  (use "git push" to publish your local commits)

nothing to commit, working tree clean
$ git status
On branch main
You are currently cherry-picking commit 06b1273.
  (fix conflicts and run "git cherry-pick --continue")

Unmerged paths:
        both modified:   file.txt
$ git status
On branch main
You are currently reverting commit 06b1273.
  (fix conflicts and run "git revert --continue")

Unmerged paths:
        both modified:   file.txt
```

## Long status: Unmerged labels outside their section

```{.terminal}
$ git status
Changes to be committed:
        both modified:   file.txt
        modified:   after-unknown.txt

Changes not staged for commit:
        both added:      other.txt
        modified:   after-unknown.txt

Untracked files:
        both added:      notes.txt
```

## Long status: Ordinary labels inside unmerged section

```{.terminal}
$ git status
Unmerged paths:
        modified:   file.txt
        both modified:   after-unknown.txt

Unmerged paths:
        both modified:   recognised.txt
        unknown description:   file.txt
        both added:   after-unknown.txt
```

## Long status: Section boundaries

```{.terminal}
$ git status --ignored
Ignored files:
        first.tmp

        after-blank.tmp
Ignored files:
        second.tmp
Unexpected heading:
        after-heading.tmp
Unmerged paths:
        both added:   first.txt

        both modified:   after-blank.txt
Unmerged paths:
        both modified:   second.txt
$ cat file.txt
Unmerged paths:
        both modified:   literal.txt
Ignored files:
        literal.tmp
HEAD detached at v1.0
rebase in progress; onto 06b1273
```

## Long status: Unrecognised message variants

```{.terminal}
$ git status
HEAD detached at
HEAD detached from
HEAD detached atx v1.0
A message containing HEAD detached at v1.0
interactive rebase in progress; onto
rebase in progress; onto
rebase in progress; onto-other 06b1273
  HEAD detached at v1.0
```

## Long status: Explicit context

```{.terminal command="git status --ignored"}
HEAD detached at v1.0

Ignored files:
        cache.tmp
```

## Long status: Disabled formatting

```{.terminal .no-format}
$ git status --ignored
HEAD detached at v1.0

Unmerged paths:
        both modified:   a&b.txt

Ignored files:
        <cache>.tmp
```

## Long status: Unsupported commands

```{.terminal}
$ git status --unknown
HEAD detached at v1.0
Unmerged paths:
        both modified:   a&b.txt
$ git status -v
rebase in progress; onto 06b1273
Ignored files:
        <cache>.tmp
```

## Short status: Branch without upstream

```{.terminal}
$ git status -sb
## main
$ git status --short --branch
## feature/a&b
```

## Short status: Upstream tracking

```{.terminal}
$ git status -sb
## topic...origin/topic
$ git status -sb
## feature/a&b...remote/<topic>
```

## Short status: Ahead and behind counts

```{.terminal}
$ git status -sb
## main...origin/main [ahead 12]
$ git status -sb
## main...origin/main [behind 34]
$ git status -sb
## main...origin/main [ahead 12, behind 34]
```

## Short status: Gone upstream

```{.terminal}
$ git status -sb
## main...origin/main [gone]
```

## Short status: Unborn and detached HEAD

```{.terminal}
$ git status -sb
## No commits yet on main
?? file.txt
$ git status -sb
## HEAD (no branch)
 M file.txt
```

## Short status: Ignored indicators and escaped filenames

```{.terminal}
$ git status -sb --ignored
## main
 M file.txt
?? notes.txt
!! "<cache>&.tmp"
!! cache/
```

## Short status: Unrecognised headers

```{.terminal}
$ git status -sb
## main [ahead 2]
## main...origin/main [ahead x]
## main...origin/main [behind 2, ahead 1]
## main...origin/main [gone] extra
## main...
## main...origin/main...extra
## HEAD (unknown)
## No commits yet on
## .hidden
## feature//topic
## main.lock
## main\topic
## bad:ref
## <bad name>
## main...origin/main [ahead 1] & extra
```

## Short status: Incomplete ignored indicators

```{.terminal}
$ git status -s --ignored
!!
!!	file.txt
!  file.txt
!! a&b.tmp
```

## Short status: Explicit command context

```{.terminal command="git status -sb --ignored"}
## main...origin/main [ahead 2]
!! a.tmp
```

## Short status: Disabled formatting

```{.terminal .no-format}
$ git status -sb --ignored
## main...origin/main [ahead 2, behind 1]
!! a&b.tmp
```

## Short status: Porcelain and command boundaries

```{.terminal}
$ git status -sb --ignored
## main...origin/main [behind 3]
!! a.tmp
$ git status --porcelain -b --ignored
## main...origin/main [behind 3]
!! a.tmp
$ cat file.txt
## HEAD (no branch)
!! a.tmp
```

## Short status: Header without explicit branch option

```{.terminal}
$ git status -s
## main
 M file.txt
```

## Commit display: One-line log with decorations

```{.terminal}
$ git log --oneline --all
3a91b24 (HEAD -> master, origin/master) Update file.txt
7c82d13 (tag: v1.0, feature) Add file.txt
9a18b0c Earlier commit
```

## Commit display: Full headers and untouched commit metadata

```{.terminal}
$ git log
commit bd1a5e136e4acd10d16fe0e4a6199dc42b7abbed (HEAD -> main)
Author: Your Name <your@email.com>
Date:   <Date and time of commit>

    Update deadbeef (feature)

commit ad3facc8ab413488c4195b6c39b6bd8ce89d1a40 (feature)
Author: Your Name <your@email.com>
Date:   <Date and time of commit>

    First commit
```

## Commit display: Detached HEAD and remote symbolic reference

```{.terminal}
$ git log --oneline --all
3a91b24 (HEAD, origin/HEAD -> origin/main, upstream/main) Message
7c82d13 (HEAD) Detached commit
```

## Commit display: Fully qualified and escaped reference names

```{.terminal}
$ git log --oneline --decorate=full
3a91b24 (HEAD -> refs/heads/feature/a&b, refs/remotes/company/main, tag: refs/tags/v1.0) a < b
```

## Commit display: Ambiguous short reference names and subjects

```{.terminal}
$ git log --oneline --all
3a91b24 (fix) Subject begins with parentheses
7c82d13 (feature) Add feature
9a18b0c (feature/topic) Add topic
9b18b0c (main, feature) Ambiguous list
8c18b0c Update (HEAD -> main) and deadbeef
6e18b0c (HEAD -> feature/topic) (fix) Subject
5f18b0c (HEAD -> main, other/topic) Unknown namespace
```

## Commit display: Explicitly disabled decorations

```{.terminal}
$ git log --oneline --no-decorate
3a91b24 (HEAD -> main) Literal message
$ git log --oneline --decorate=no
7c82d13 (tag: v1.0) Literal message
```

## Commit display: Reflog entries and selectors

```{.terminal}
$ git reflog
6891983 (HEAD -> main) HEAD@{0}: checkout: moving from feature to main
b2d535d (feature) HEAD@{1}: commit: (fix) C3
6891983 HEAD@{2}: checkout: moving from main to feature
a961cba HEAD@{3}: commit (initial): C1
```

## Commit display: Show commit header and patch

```{.terminal}
$ git show ad3facc
commit ad3facc8ab413488c4195b6c39b6bd8ce89d1a40 (tag: v1.0)
Author: Your Name <your@email.com>
Date:   <Date and time of commit>

    Message

diff --git a/file.txt b/file.txt
index 0000000..b25e6e1
--- /dev/null
+++ b/file.txt
@@ -0,0 +1 @@
+commit deadbeef (HEAD -> main)
```

## Commit display: Show blob text and unsupported displays

```{.terminal}
$ git show HEAD:file.txt
commit deadbeef (HEAD -> main)
$ git show aabbccd
commit deadbeef (HEAD -> main)
Not a commit header
$ git log --format=%h
3a91b24 (HEAD -> main)
$ git log --oneline -p
3a91b24 (HEAD -> main) Subject
$ git log --oneline | cat
3a91b24 (HEAD -> main) Subject
$ git show-ref
3a91b24 refs/heads/main
$ git rev-parse HEAD
3a91b24
```

## Commit display: Graph metadata with unchanged graph lines

```{.terminal}
$ git log --oneline --all --graph
* 8a13562 (HEAD -> main) Add file2.txt
| * ef1e6d1 (origin/main, origin/HEAD) Update file.txt
|/
* 08b2d54 Initial commit
```

## Commit display: Commit counts and literal revision operands

```{.terminal}
$ git log --oneline -1
3a91b24 Subject
$ git log --oneline -n 2 HEAD~1
7c82d13 Subject
$ git log --oneline --max-count=1 main
3a91b24 Subject
```

## Commit display: Malformed entries and non-commit output

```{.terminal}
$ git log --oneline
abc short
not-a-hash
1234567x message
1234567 (HEAD -> main, ) Malformed group
abcdef0 (HEAD -> main)extra
$ git reflog
abcdef0 arbitrary text
$ git log
commit abcdef0 invalid header
    commit abcdef0 (HEAD -> main)
```

## Commit display: Command context and disabled formatting

```{.terminal command="git log --oneline"}
3a91b24 (HEAD -> main) Message
```

## Commit display: No-format override

```{.terminal .no-format}
$ git log --oneline
3a91b24 (HEAD -> main) a&b
```

## Commit display: Commit and other command boundaries

```{.terminal}
$ git log --oneline
3a91b24 (HEAD -> main) Message
$ cat file.txt
3a91b24 (HEAD -> main) Literal
$ git reflog
3a91b24 HEAD@{0}: commit: message
$ git status -s
 M file.txt
```

## Commit display: Full log with patch and merge header

```{.terminal}
$ git log -p
commit 1234567 (HEAD -> main)
Merge: 1111111 2222222
Author: Your Name <your@email.com>
Date:   <Date>

    Merge topic

diff --git a/file.txt b/file.txt
+deadbeef (HEAD -> main)
```

## Diff: Multiple files and hunks

```{.terminal}
$ git diff HEAD^ HEAD -- file1.txt file2.txt
diff --git a/file1.txt b/file1.txt
index 0ff3bbb..b5ad34d 100644
--- a/file1.txt
+++ b/file1.txt
@@ -1,2 +1,2 @@
-Old content
+New content
 Context
@@ -17 +17 @@ function <example>
-20
+Modified last line
diff --git a/file2.txt b/file2.txt
new file mode 100644
index 0000000..92e49c3
--- /dev/null
+++ b/file2.txt
@@ -0,0 +1 @@
+Contents of file2.txt
```

## Diff: Header-like content and escaping

```{.terminal}
$ git diff --staged
diff --git a/a&b.txt b/a&b.txt
index 85e8799..ebfc449 100644
--- a/a&b.txt
+++ b/a&b.txt
@@ -1,3 +1,3 @@
--- old
+++ new
 diff --git a/fake b/fake
-<old>&
+<new>&
+outside hunk
```

## Diff: Zero ranges and newline annotations

```{.terminal}
$ git diff --cached
diff --git a/file.txt b/file.txt
deleted file mode 100644
index 1234567..0000000
--- a/file.txt
+++ /dev/null
@@ -1 +0,0 @@
-Last line
\ No newline at end of file
diff --git a/new.txt b/new.txt
new file mode 100644
index 0000000..1234567
--- /dev/null
+++ b/new.txt
@@ -0,0 +1 @@
+Last line
\ No newline at end of file
```

## Diff: Rename copy and mode metadata

```{.terminal}
$ git diff HEAD
diff --git a/old.txt b/new.txt
similarity index 100%
rename from old.txt
rename to new.txt
diff --git a/a.txt b/b.txt
similarity index 100%
copy from a.txt
copy to b.txt
diff --git a/script.sh b/script.sh
old mode 100644
new mode 100755
```

## Diff: Explicit metadata excerpt

```{.terminal command="git diff"}
index 85e8799..ebfc449 100644
```

## Diff: Explicit marker excerpt

```{.terminal command="git diff"}
--- a/file.txt
+++ b/file.txt
```

## Diff: Explicit hunk header excerpt

```{.terminal command="git diff"}
@@ -1 +1,2 @@ trailing context
```

## Diff: Explicit content excerpt

```{.terminal command="git diff"}
 Contents of file1.txt
+New content in working tree
```

## Diff: Ambiguous content without hunk context

```{.terminal command="git diff"}
+literal addition
-literal deletion
```

## Diff: Diff statistics

```{.terminal}
$ git diff --stat
 a&b.txt | 5 +++--
 added.txt | 2 ++
 removed.txt | 1 -
 image.png | Bin 100 -> 200 bytes
 4 files changed, 5 insertions(+), 3 deletions(-)
 arbitrary +-- text
```

## Diff: Merge and pull statistics

```{.terminal}
$ git merge feature
Updating 1234567..7654321
Fast-forward
 file1.txt | 1 +
 1 file changed, 1 insertion(+)
$ git pull --ff-only
Updating 7654321..abcdef0
Fast-forward
 file2.txt | 2 --
 1 file changed, 2 deletions(-)
$ cat file.txt
 file2.txt | 2 --
```

## Diff: Patch and stat together

```{.terminal}
$ git diff --patch-with-stat
 file.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/file.txt b/file.txt
index 1111111..2222222 100644
--- a/file.txt
+++ b/file.txt
@@ -1 +1 @@
-old
+new
```

## Diff: Show and log statistics

```{.terminal}
$ git show --stat
commit 1234567
Author: Your Name <your@email.com>
Date:   <Date>

    Update file.txt

 file.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
$ git log --stat
commit 1234567
Author: Your Name <your@email.com>
Date:   <Date>

    Update file.txt

 file.txt | 2 +-
```

## Diff: Combined and binary patch boundaries

```{.terminal}
$ git diff
diff --cc file.txt
index 1111111,2222222..0000000
--- a/file.txt
+++ b/file.txt
@@@ -1,1 -1,1 +1,1 @@@
++combined content
diff --git a/image.png b/image.png
index 1111111..2222222 100644
GIT binary patch
literal 5
+binary data
diff --git a/file.txt b/file.txt
--- a/file.txt
+++ b/file.txt
@@ -1 +1 @@
-old
+new
```

## Diff: Unsupported commands and output

```{.terminal}
$ git diff --word-diff
@@ -1 +1 @@
-old
+new
$ git diff --name-only
+file.txt
$ git diff --custom
 diff | 2 +-
$ git diff | cat
diff --git a/file.txt b/file.txt
$ git show HEAD:file.txt
diff --git a/file.txt b/file.txt
@@ -1 +1 @@
-old
+new
$ git diff
fatal: not a git repository
```

## Diff: Malformed hunk and command boundaries

```{.terminal}
$ git diff
diff --git a/file.txt b/file.txt
--- a/file.txt
+++ b/file.txt
@@ -1,2 +1,2 @@
-old
Unexpected text
+not a change
$ git diff
diff --git a/new.txt b/new.txt
@@ -1, +1 @@
+not a change
$ cat file.txt
--- a/file.txt
+++ b/file.txt
@@ -1 +1 @@
-old
+new
```

## Diff: Disabled diff formatting

```{.terminal .no-format}
$ git diff
--- a/file.txt
+++ b/file.txt
@@ -1 +1 @@
-old & <content>
+new
```

## Branch listing: Ordinary tutorial listing

```{.terminal}
$ git branch
  feature
* master
$ git switch feature
Switched to branch 'feature'
$ git branch
* feature
  master
```

## Branch listing: All branches and symbolic remote reference

```{.terminal}
$ git branch -a
  feature/topic
* master
  origin/local
  remotes/origin/HEAD -> origin/master
  remotes/origin/master
  remotes/other/topic
```

## Branch listing: Remote-only listing and custom remote name

```{.terminal}
$ git branch -r
  origin/HEAD -> origin/main
  origin/main
  company/topic
```

## Branch listing: Local names with slashes and escaped characters

```{.terminal}
$ git branch
* origin/feature/a&b
  remotes/origin/local
  feature/<test>
```

## Branch listing: Detached HEAD variants

```{.terminal}
$ git branch
* (HEAD detached at 7901d5e)
  main
$ git branch --list
* (HEAD detached from v1.0)
  main
$ git branch
* (no branch)
  main
```

## Branch listing: Verbose listing without upstream names

```{.terminal}
$ git branch -v
  feature/topic 1234567 [gone] Initial commit
* main          2345678 [ahead 2] Update <file>
  topic         1234567 [origin/main] Subject begins with brackets
```

## Branch listing: Double verbose upstream and tracking state

```{.terminal}
$ git branch -avv
  feature/topic       1234567 [origin/feature] Initial commit
  gone                1234567 [origin/missing: gone] Initial commit
* main                2345678 [origin/main: ahead 2, behind 3] Update file
  other               1234567 [company/topic: behind 1] Add file
  local               1234567 [main: ahead 1] Add file
  remotes/origin/HEAD -> origin/main
  remotes/origin/main 1234567 [origin/main] Subject begins with brackets
```

## Branch listing: Verbose option variants and symbolic reference padding

```{.terminal}
$ git branch --remotes --verbose --verbose
  origin/HEAD  -> origin/main
  origin/main  1234567 Initial commit
$ git branch --all -v -v
* main  1234567 [upstream/main] Initial commit
  remotes/upstream/main 1234567 Initial commit
```

## Branch listing: Detached verbose entry and worktree exclusion

```{.terminal}
$ git branch -vv
* (HEAD detached at v1.0) 1234567 Initial commit
+ linked                  1234567 (/tmp/worktree) Linked worktree
  main                    1234567 [origin/main] Initial commit
```

## Branch listing: Ambiguous or malformed verbose annotations

```{.terminal}
$ git branch -vv
* main   1234567 [fix] Correct calculation
  topic  1234567 [company/topic] Ambiguous annotation
  other  1234567 [origin/main: unknown] Message
  bogus  not-a-hash [origin/main] Message
  bad    1234567x Subject
  branch 1234567 [origin/main]extra
  topic2 1234567 [origin/a&b: ahead 1] Subject
```

## Branch listing: Malformed ordinary listing rows

```{.terminal}
$ git branch -a
* (unfamiliar detached message)
* name with spaces
  remotes/origin/main -> target with spaces
  remotes/origin/main junk
  .bad
  remotes/origin//main
+ linked
  remotes/origin/main
```

## Branch listing: Listing options and explicit literal filter

```{.terminal}
$ git branch --list main
* main
$ git branch --all --list --no-color
* main
  remotes/origin/main
$ git branch --remotes --color=never
  origin/main
```

## Branch listing: Unsupported commands and branch operations

```{.terminal}
$ git branch feature
* main
$ git branch -d feature
Deleted branch feature (was a2afba0).
$ git branch -m main new
* main
$ git branch --show-current
main
$ git branch --format=%(refname)
* main
$ git branch -a -r
  remotes/origin/main
$ git branch --list | cat
* main
$ git branch --list 'feature/*'
* main
$ git branch --contains HEAD
* main
$ cat file.txt
* main
```

## Branch listing: Explicit command context

```{.terminal command="git branch -a"}
* main
  remotes/origin/main
```

## Branch listing: Disabled formatting

```{.terminal .no-format}
$ git branch -avv
* main 1234567 [origin/a&b: ahead 2] Subject
  remotes/origin/main 1234567 Subject
```

## Bash prompt: Home directory and empty prompt

```{.terminal}
username@computer-id MINGW64 ~
$
```

## Bash prompt: Repeated full prompts and commands

```{.terminal}
username@computer-id MINGW64 ~
$ mkdir ~/project
$ cd ~/project
username@computer-id MINGW64 ~/project
$ git init
Initialized empty Git repository
username@computer-id MINGW64 ~/project (master)
$
```

## Bash prompt: Directory spaces and HTML characters

```{.terminal}
user&name@computer-id MINGW64 ~/My Projects/a&b (feature/topic)
$ pwd
/c/Users/user&name/My Projects/a&b
```

## Bash prompt: Absolute and relative directories

```{.terminal}
user@host MINGW64 /c/test/some-folder
$ pwd
/c/test/some-folder
user@host MINGW64 mv-test
$ touch file.txt
```

## Bash prompt: Separating tabs and spaces

```{.terminal}
user@host	MINGW32  ~/project	(main)
$ echo hello
hello
```

## Bash prompt: Standalone information line

```{.terminal}
user@host MINGW64 ~/repo (main)
```

## Bash prompt: Prompt after Git status

```{.terminal}
$ git status -s
 M file.txt
user@host MINGW64 ~/repo (main)
$ git status -s
 M file2.txt
```

## Bash prompt: Prompt after truncated patch

```{.terminal}
$ git diff
diff --git a/file.txt b/file.txt
--- a/file.txt
+++ b/file.txt
@@ -0,0 +1,2 @@
+new line
user@host MINGW64 ~/repo (main)
$
```

## Bash prompt: Prompt and commit display

```{.terminal}
user@host MINGW64 ~/repo (main)
$ git log --oneline
3a91b24 (HEAD -> main) Update file.txt

user@host MINGW64 ~/repo (main)
$ echo done
done
```

## Bash prompt: Literal prompt-like output

```{.terminal}
$ cat file.txt
user@host MINGW64 ~/repo (main)
A literal line of text
$ echo user@host MINGW64 ~/repo
user@host MINGW64 ~/repo
```

## Bash prompt: Unsupported prompt forms

```{.terminal}
user@host UCRT64 ~/repo (main)
$ echo hello
hello
user@host MINGW64 ~/repo (main|REBASE 1/2)
$ echo hello
hello
user@host MINGW64 ~/repo (main) $ git log
commit deadbeef (HEAD -> main)
```

## Bash prompt: Explicit output-only context

```{.terminal command="cat file.txt"}
user@host MINGW64 ~/repo (main)
```

## Bash prompt: Disabled formatting

```{.terminal .no-format}
user@host MINGW64 ~/repo&test (main)
$ git status -s
 M file.txt
```

## Patch staging: Tutorial split-hunk example

```{.terminal}
$ git add -p file.txt
diff --git a/file.txt b/file.txt
index 16f9364..2ad3bbd 100644
--- a/file.txt
+++ b/file.txt
@@ -1,3 +1,3 @@
-Old title
+New title
 Main text
-Old footer
+New footer
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s
Split into 2 hunks.
@@ -1,2 +1,2 @@
-Old title
+New title
 Main text
(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]? y
@@ -2,2 +2,2 @@
 Main text
-Old footer
+New footer
(2/2) Stage this hunk [y,n,q,a,d,K,g,/,e,p,?]? n
```

## Patch staging: Help and repeated prompt

```{.terminal}
$ git add --patch -- file.txt
diff --git a/file.txt b/file.txt
index 16f9364..2ad3bbd 100644
--- a/file.txt
+++ b/file.txt
@@ -1,3 +1,3 @@
-Old title
+New title
 Main text
-Old footer
+New footer
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? ?
y - stage this hunk
n - do not stage this hunk
q - quit; do not stage this hunk or any of the remaining ones
a - stage this hunk and all later hunks in the file
d - do not stage this hunk or any of the later hunks in the file
s - split the current hunk into smaller hunks
e - manually edit the current hunk
p - print the current hunk, 'P' to use the pager
? - print help
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? q
```

## Patch staging: Errors and literal responses

```{.terminal}
$ git add -p
diff --git a/file.txt b/file.txt
index 16f9364..2ad3bbd 100644
--- a/file.txt
+++ b/file.txt
@@ -1,3 +1,3 @@
-Old title
+New title
 Main text
-Old footer
+New footer
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? <x>&
Unknown command '<x>&' (use '?' for help)
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? 99
Only one letter is expected, got '99'
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? g
No other hunks to goto
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? q
```

## Patch staging: Reprinted hunk

```{.terminal}
$ git add -p
diff --git a/file.txt b/file.txt
index 16f9364..2ad3bbd 100644
--- a/file.txt
+++ b/file.txt
@@ -1,3 +1,3 @@
-Old title
+New title
 Main text
-Old footer
+New footer
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? p
@@ -1,3 +1,3 @@
-Old title
+New title
 Main text
-Old footer
+New footer
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? y
```

## Patch staging: Selection and search feedback

```{.terminal}
$ git add -p
diff --git a/file.txt b/file.txt
index 16f9364..2ad3bbd 100644
--- a/file.txt
+++ b/file.txt
@@ -1,3 +1,3 @@
-Old title
+New title
 Main text
-Old footer
+New footer
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s
Split into 2 hunks.
@@ -1,2 +1,2 @@
-Old title
+New title
 Main text
(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]? g
  1:  -1,2 +1,2          -Old title
  2:  -2,2 +2,2          -Old footer
go to which hunk? 99
Sorry, only 2 hunks available.
(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]? /
search for regex? NO_MATCH
No hunk matches the given pattern
(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]? q
```

## Patch staging: Addition deletion and mode prompts

```{.terminal}
$ git add -p
diff --git a/new.txt b/new.txt
new file mode 100644
index 0000000..3e75765
--- /dev/null
+++ b/new.txt
@@ -0,0 +1 @@
+new
(1/1) Stage addition [y,n,q,a,d,e,p,?]? y
diff --git a/old.txt b/old.txt
deleted file mode 100644
index 1234567..0000000
--- a/old.txt
+++ /dev/null
@@ -1 +0,0 @@
-old
(1/1) Stage deletion [y,n,q,a,d,p,?]? n
diff --git a/script.sh b/script.sh
index 1111111..2222222
--- a/script.sh
+++ b/script.sh
old mode 100644
new mode 100755
(1/2) Stage mode change [y,n,q,a,d,j,J,g,/,p,?]? y
@@ -1 +1 @@
-old
+new
(2/2) Stage this hunk [y,n,q,a,d,K,g,/,e,p,?]? n
```

## Patch staging: Prompt-like and help-like patch contents

```{.terminal}
$ git add -p
diff --git a/file.txt b/file.txt
--- a/file.txt
+++ b/file.txt
@@ -1,2 +1,2 @@
 (1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? y
-y - stage this hunk
+Split into 2 hunks.
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? y
ordinary feedback
```

## Patch staging: Explicit prompt excerpt

```{.terminal command="git add -p"}
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s
Split into 2 hunks.
@@ -1,2 +1,2 @@
-Old title
+New title
 Main text
(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]? y
```

## Patch staging: Malformed prompt variants

```{.terminal}
$ git add -p
diff --git a/file.txt b/file.txt
index 16f9364..2ad3bbd 100644
--- a/file.txt
+++ b/file.txt
@@ -1,3 +1,3 @@
-Old title
+New title
 Main text
-Old footer
+New footer
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? x
(0/1) Stage this hunk [y,n,q,a,d,p,?]? n
(3/2) Stage this hunk [y,n,q,a,d,p,?]? n
(1/1) Stage arbitrary [y,n,q,a,d,p,?]? n
(1/1) Stage this hunk [y,n,q,a,d,x,?]? n
(1/1) Stage this hunk [y,n,q,a,d,p,?]?n
unrecognised error & message
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? q
```

## Patch staging: Command boundaries

```{.terminal}
$ git add -p
diff --git a/file.txt b/file.txt
index 16f9364..2ad3bbd 100644
--- a/file.txt
+++ b/file.txt
@@ -1,3 +1,3 @@
-Old title
+New title
 Main text
-Old footer
+New footer
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? q
$ cat file.txt
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s
Split into 2 hunks.
$ git status -s
 M file.txt
```

## Patch staging: Unsupported invocations

```{.terminal}
$ git add -i
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s
Split into 2 hunks.
$ git add file.txt
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s
$ git add -p | cat
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s
$ git add -- -p
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? s
```

## Patch staging: Disabled formatting

```{.terminal .no-format}
$ git add -p
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]? <x>&
Split into 2 hunks.
```

## Patch staging: Prompt without response

```{.terminal}
$ git add -p
diff --git a/file.txt b/file.txt
index 16f9364..2ad3bbd 100644
--- a/file.txt
+++ b/file.txt
@@ -1,3 +1,3 @@
-Old title
+New title
 Main text
-Old footer
+New footer
(1/1) Stage this hunk [y,n,q,a,d,s,e,p,?]?
```

## GitHub CLI: Tutorial authentication status

```{.terminal}
$ gh auth status
github.com
  ✓ Logged in to github.com account your-user-name (keyring)
  - Active account: true
  - Git operations protocol: https
  - Token: gho_************************************
  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'
```

## GitHub CLI: Multiple hosts and accounts

```{.terminal}
$ gh auth status --active --hostname=github.example.com
github.example.com
  ✓ Logged in to github.example.com account first-user (keyring)
  - Active account: true
  - Git operations protocol: ssh
  - Token: github_pat_******
  - Token scopes: none

  ✓ Logged in to github.example.com account second-user (GH_CONFIG_DIR/hosts.yml)
  - Active account: false
  - Git operations protocol: https
  - Token: gho_******

github.com
  X Failed to log in to github.com account third-user (keyring)
  - Active account: true
  - The token in keyring is invalid.
```

## GitHub CLI: Failure and timeout using token

```{.terminal}
$ gh auth status
github.com
  X Failed to log in to github.com using token (GH_TOKEN)
  - Active account: true

github.example.com
  X Timeout trying to log in to github.example.com account sample-user (keyring)
  - Active account: false
```

## GitHub CLI: Unrecognised fields and unredacted placeholder

```{.terminal}
$ gh auth status
github.com
  ✓ Logged in to github.com account your-user-name (keyring)
  - Active account: maybe
  - Git operations protocol: other
  - Token: NOT_A_REAL_TOKEN
  - Token scopes: 'repo', unknown
  - Unknown: <value>&
  ! Missing required token scopes: 'repo'
  - Active account: false
example.com
  X arbitrary message
```

## GitHub CLI: Tutorial issue listing

```{.terminal}
$ gh issue list

ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
```

## GitHub CLI: Column alignment and labels

```{.terminal}
$ gh issue list --state open --limit=10
ID    TITLE                LABELS       UPDATED
#123  Fix  spacing & <x>   bug, help    about 2 hours ago
#2    Short title                       3 days ago
#42   Another title        docs         about 1 year ago
```

## GitHub CLI: Closed and mixed state listings

```{.terminal}
$ gh issue list --state closed
ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
$ gh issue list -s all
ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
```

## GitHub CLI: Issue summaries and unsupported rows

```{.terminal}
$ gh issue list
Showing 4 of 4 open issues in owner/repo

ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
#2  Non-ASCII title é            about 1 minute ago
#3  Title without valid columns
#4  Implement feature A          sometime

#5  Implement feature A          about 1 minute ago
```

## GitHub CLI: No header or different table format

```{.terminal}
$ gh issue list
#1  Implement feature A          about 1 minute ago
ID  STATE  TITLE  LABELS  UPDATED
#1  OPEN   Issue          about 1 minute ago
1	OPEN	Issue		2026-01-01
$ gh issue list
no open issues in owner/repo
```

## GitHub CLI: Unsupported GitHub CLI invocations

```{.terminal}
$ gh issue list --json number,title
ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
$ gh issue list --search 'is:closed'
ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
$ gh auth status --show-token
github.com
  ✓ Logged in to github.com account your-user-name (keyring)
  - Active account: true
  - Git operations protocol: https
  - Token: gho_************************************
  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'
$ gh auth status --json hosts
github.com
  ✓ Logged in to github.com account your-user-name (keyring)
  - Active account: true
  - Git operations protocol: https
  - Token: gho_************************************
  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'
$ gh issue list | cat
ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
$ gh pr list
ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
```

## GitHub CLI: Explicit command context

```{.terminal command="gh issue list"}
ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
```

## GitHub CLI: Disabled formatting

```{.terminal .no-format}
$ gh auth status
github.com
  ✓ Logged in to github.com account your-user-name (keyring)
  - Active account: true
  - Git operations protocol: https
  - Token: gho_************************************
  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'
$ gh issue list
ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
```

## GitHub CLI: Other command boundaries

```{.terminal}
$ gh issue list
ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
$ cat file.txt
ID  TITLE                LABELS  UPDATED           
#1  Implement feature A          about 1 minute ago
$ gh auth status
github.com
  ✓ Logged in to github.com account your-user-name (keyring)
  - Active account: true
  - Git operations protocol: https
  - Token: gho_************************************
  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'
$ echo done
done
```
