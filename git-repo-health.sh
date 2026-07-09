#!/bin/bash

# Audit git repositories for uncommitted or unpushed changes

REPO_DIRS=("/projects/app1" "/projects/app2" "/projects/infra")
DIRTY_REPOS=()
UNPUSHED_REPOS=()

echo "Git Repository Health Check"
echo "============================"

for repo in "${REPO_DIRS[@]}"; do

    # Skip if not a git repo
    if [[ ! -d "$repo/.git" ]]; then
        echo "$repo — NOT a git repo, skipping"
        continue
    fi

    echo -e "\n### $repo ###"
    cd "$repo" || continue

    # Check for uncommitted changes
    if ! git diff --quiet || ! git diff --cached --quiet; then
        echo "DIRTY — Has uncommitted changes"
        DIRTY_REPOS+=("$repo")
        git status --short          # shows which files changed
    else
        echo "CLEAN — No uncommitted changes"
    fi

    # Check for unpushed commits
    unpushed=$(git log @{u}.. --oneline 2>/dev/null | wc -l)
    if [[ "$unpushed" -gt 0 ]]; then
        echo "UNPUSHED — $unpushed commit(s) not pushed"
        UNPUSHED_REPOS+=("$repo")
    else
        echo "SYNCED — All commits pushed"
    fi

done

# --- Summary ---
echo -e "\n====== Summary ======"
echo "Dirty repos:    ${#DIRTY_REPOS[@]} — ${DIRTY_REPOS[*]}"
echo "Unpushed repos: ${#UNPUSHED_REPOS[@]} — ${UNPUSHED_REPOS[*]}"