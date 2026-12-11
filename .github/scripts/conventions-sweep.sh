#!/usr/bin/env bash
# Checks recent issue titles and recent commit titles on main across the organization,
# because rulesets only run workflows on pull requests.
#
# - An issue with a title outside Conventional Commits gets the "needs-title" label and
#   one comment. The label goes away once the title is fixed.
# - A commit on main with a title outside the format gets one comment on its pull request.
#
# Each run looks back LOOKBACK_MINUTES, longer than the schedule interval, so runs
# overlap. The label and a hidden marker in each comment keep the result idempotent.
#
# Needs GH_TOKEN with issues and pull requests write access to every repository.
# Set DRY_RUN=1 to print what it would do without writing anything.
set -euo pipefail

ORG="${ORG:-ranqialabs}"
LOOKBACK_MINUTES="${LOOKBACK_MINUTES:-30}"
DRY_RUN="${DRY_RUN:-0}"
RULES="https://github.com/$ORG/.github/blob/main/CONTRIBUTING.md"

TYPES='feat|fix|docs|style|refactor|perf|test|chore|build|ci|revert'
HEADER="^(${TYPES})(\([^)]+\))?!?: .+"
REVERT='^Revert ".+"'

since=$(date -u -d "-${LOOKBACK_MINUTES} minutes" +%Y-%m-%dT%H:%M:%SZ)

follows_format() {
  [[ "$1" =~ $HEADER || "$1" =~ $REVERT ]]
}

write() {
  if [ "$DRY_RUN" = 1 ]; then
    echo "  dry run: gh $1 $2"
  else
    gh "$@" >/dev/null
  fi
}

check_issues() {
  echo "Issues updated since $since"
  gh api -X GET search/issues --paginate \
    -f q="org:$ORG is:issue archived:false updated:>=$since" \
    --jq '.items[] | [.repository_url, .number, .title, ([.labels[].name] | index("needs-title") != null)] | @tsv' |
    while IFS=$'\t' read -r repo_url number title labelled; do
      repo="${repo_url#https://api.github.com/repos/}"
      if follows_format "$title"; then
        if [ "$labelled" = true ]; then
          echo "fixed  $repo#$number $title"
          write issue edit "$number" -R "$repo" --remove-label needs-title
        fi
        continue
      fi
      if [ "$labelled" = true ]; then
        continue
      fi
      echo "title  $repo#$number $title"
      write label create needs-title -R "$repo" --color d93f0b --description "Title outside type(scope): subject" --force
      write issue edit "$number" -R "$repo" --add-label needs-title
      write issue comment "$number" -R "$repo" --body "The title must follow \`type(scope): subject\`, for example \`fix(api): reject the expired coupon\`. The types are ${TYPES//|/, }. The \`needs-title\` label goes away when the title is fixed. Rules: $RULES"
    done
}

check_main_commits() {
  echo "Commits on main since $since"
  gh api "orgs/$ORG/repos" --paginate --jq '.[] | select(.archived | not) | select(.size > 0) | [.full_name, .default_branch] | @tsv' |
    while IFS=$'\t' read -r repo branch; do
      gh api -X GET "repos/$repo/commits" -f sha="$branch" -f since="$since" --jq '.[] | [.sha, (.commit.message | split("\n")[0])] | @tsv' 2>/dev/null |
        while IFS=$'\t' read -r sha subject; do
          if follows_format "$subject"; then
            continue
          fi
          number=$(gh api "repos/$repo/commits/$sha/pulls" --jq '.[0].number // empty')
          if [ -z "$number" ]; then
            echo "::warning title=Commit on main::$repo $sha '$subject' has no pull request to comment on."
            continue
          fi
          marker="<!-- conventions-sweep:$sha -->"
          if gh api "repos/$repo/issues/$number/comments" --paginate --jq '.[].body' | grep -qF "$marker"; then
            continue
          fi
          echo "commit $repo#$number $sha $subject"
          write pr comment "$number" -R "$repo" --body "$marker
The squash commit \`${sha:0:7}\` reached \`$branch\` as \`$subject\`, which is outside \`type(scope): subject\`. Keep the pull request title when you merge. Rules: $RULES"
        done
    done
}

check_issues
check_main_commits
