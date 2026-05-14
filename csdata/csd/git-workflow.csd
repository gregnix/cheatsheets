title    "Git Workflow -- Cheat Sheet"
subtitle "commit, tag, push, branch, stash -- Release-Workflow"
sections {
    {title "daily workflow" type table mono 1 content {
        {{status}            {git status}}
        {{diff}              {git diff}}
        {{diff staged}       {git diff --cached}}
        {{add}               {git add -A  ;# all changes}}
        {{add patch}         {git add -p  ;# interactive}}
        {{commit}            {git commit -m "message"}}
        {{amend}             {git commit --amend --no-edit}}
        {{log}               {git log --oneline -10}}
    }}
    {title "release workflow" type code content {
        {# 1. Develop + test}
        {tclsh tests/all.tcl}
        ""
        {# 2. Version bump}
        {tclsh tools/bump.tcl}
        ""
        {# 3. Build}
        {make}
        ""
        {# 4. Commit + tag}
        {git add -A}
        {git commit -m "0.9.4.25: ISO B/C paper, write -chan"}
        {git tag -a v0.9.4.25 -m "0.9.4.25"}
        ""
        {# 5. Push}
        {git push origin master --tags}
    }}
    {title "branch" type table mono 1 content {
        {{create}            {git checkout -b feature-x}}
        {{switch}            {git checkout main}}
        {{list}              {git branch -a}}
        {{merge}             {git merge feature-x}}
        {{delete}            {git branch -d feature-x}}
        {{rebase}            {git rebase main}}
    }}
    {title "stash" type table mono 1 content {
        {{save}              {git stash  ;# push WIP}}
        {{save msg}          {git stash push -m "wip: canvas fix"}}
        {{list}              {git stash list}}
        {{pop}               {git stash pop  ;# apply + drop}}
        {{apply}             {git stash apply stash@{1}}}
        {{drop}              {git stash drop stash@{0}}}
    }}
    {title "tag" type table mono 1 content {
        {{list}              {git tag}}
        {{annotated}         {git tag -a v1.0 -m "Release 1.0"}}
        {{lightweight}       {git tag v1.0}}
        {{push tags}         {git push origin --tags}}
        {{delete}            {git tag -d v1.0}}
        {{show}              {git show v1.0}}
    }}
    {title "remote" type table mono 1 content {
        {{list}              {git remote -v}}
        {{add}               {git remote add origin url}}
        {{fetch}             {git fetch origin}}
        {{pull}              {git pull origin main}}
        {{push}              {git push origin main}}
        {{push -u}           {git push -u origin main  ;# set upstream}}
        {{push force}        {git push --force-with-lease}}
    }}
    {title "undo" type table mono 1 content {
        {{unstage}           {git restore --staged file.tcl}}
        {{discard}           {git restore file.tcl}}
        {{reset soft}        {git reset --soft HEAD~1  ;# keep changes}}
        {{reset hard}        {git reset --hard HEAD~1  ;# lose changes}}
        {{revert}            {git revert HEAD  ;# new commit undoing}}
        {{reflog}            {git reflog  ;# recover lost commits}}
    }}
    {title "gitignore patterns" type table mono 0 content {
        {{build out}         {out/  *.pdf  *.log}}
        {{privat}            {nogit/}}
        {{backups}           {*.bak  *~}}
        {{OS}                {.DS_Store  Thumbs.db}}
        {{negation}          {!important.pdf  ;# keep this file}}
        {{check}             {git check-ignore -v filename}  1}
    }}
}
