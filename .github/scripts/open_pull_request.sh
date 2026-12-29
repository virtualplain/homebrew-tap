#!/usr/bin/env bash
# Open a pull request for the change to one formula in the working tree.
# GitHub makes the commit through its API, so the commit has a verified signature.
# Usage: open_pull_request.sh NAME VERSION. It needs GH_TOKEN, GITHUB_REPOSITORY and GITHUB_SHA.
set -euo pipefail

name=$1
version=$2
file="Formula/$name.rb"
title="$name $version"
branch="update-$name-$version"

# A closed pull request means that a maintainer said no. Reopen it to change that.
existing=$(gh pr list --repo "$GITHUB_REPOSITORY" --head "$branch" --state all --json state,url \
  --jq 'map(select(.state != "MERGED")) | .[0] // empty | "\(.state) \(.url)"')
if [[ -n "$existing" ]]; then
  echo "$title already has a pull request: $existing"
  exit 0
fi

# An earlier run can leave a branch with no pull request. Start again from main.
if gh api "repos/$GITHUB_REPOSITORY/git/ref/heads/$branch" --silent 2>/dev/null; then
  gh api -X DELETE "repos/$GITHUB_REPOSITORY/git/refs/heads/$branch"
fi
gh api "repos/$GITHUB_REPOSITORY/git/refs" -f ref="refs/heads/$branch" -f sha="$GITHUB_SHA" --silent

# shellcheck disable=SC2016 # GraphQL reads $input, not the shell.
query='mutation($input: CreateCommitOnBranchInput!) { createCommitOnBranch(input: $input) { commit { url } } }'
base64 < "$file" | tr -d '\n' | jq -Rs \
  --arg query "$query" --arg repo "$GITHUB_REPOSITORY" --arg branch "$branch" \
  --arg head "$GITHUB_SHA" --arg title "$title" --arg file "$file" \
  '{query: $query, variables: {input: {
    branch: {repositoryNameWithOwner: $repo, branchName: $branch},
    expectedHeadOid: $head,
    message: {headline: $title},
    fileChanges: {additions: [{path: $file, contents: .}]}
  }}}' | gh api graphql --input - --jq '.data.createCommitOnBranch.commit.url'

gh pr create --repo "$GITHUB_REPOSITORY" --base main --head "$branch" --title "$title" \
  --body "The Update formula workflow found $title. Check the version and the SHA-256, then merge."
