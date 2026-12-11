# How code reaches main at RanqIA

These rules apply to every repository in the `ranqialabs` organization. The organization rulesets enforce them. Owners see them in *Settings > Repository > Rulesets*.

## Names

Issues, branches, pull requests and commits follow [Conventional Commits](https://www.conventionalcommits.org/).

| Item | Format | Example |
|---|---|---|
| Issue | `type(scope): subject` | `fix(api): reject the expired coupon` |
| Branch | `type/lowercase-slug` | `fix/expired-coupon` |
| Pull request | `type(scope): subject` | `fix(api): reject the expired coupon` |
| Commit | `type(scope): subject` | `fix(api): reject the expired coupon` |

The types are `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`, `build`, `ci` and `revert`. Branches also accept `release/` and `hotfix/`. The scope is optional. A `!` after the type marks a breaking change.

The `PR title, branch and commits` check reads the pull request title, its branch and each of its commits. It accepts the `Merge ...`, `Revert "..."` and `fixup!` commits that Git and GitHub write. It skips pull requests opened by bots. Two more checks run in each repository through the `Conventions` workflow. An issue with a title outside the format gets the `needs-title` label, and the label goes away when someone fixes the title. A squash commit on `main` with a title outside the format fails the `Squash commit follows Conventional Commits` check, and the check comments on the pull request.

## Merging into main

- Every change to `main` goes through a pull request. Nobody can push to `main` directly, force push it or delete it.
- A pull request needs 1 approval from someone other than its author and the last person to push to it. A new commit dismisses the approval. Every conversation must be resolved before the merge.
- Only approvals from `@ranqialabs/core` count. In `dorothy-api`, approvals from `@ranqialabs/dorothy-api-reviewers` count too.
- Changes to `.github/`, Terraform files, migrations and Dockerfiles need an approval from `@ranqialabs/core`.
- The branch must be up to date with `main` and its required checks must pass. Use *Update branch* with rebase. The required checks of each repository live in the ruleset `CI: <repository>`.
- Pull requests merge by squash only. The pull request title becomes the commit title and the description becomes the commit body, so write the description for the history. GitHub deletes the branch after the merge, and the history of `main` stays linear.

## Who merges

- Organization owners merge into `main` in every repository.
- In `dorothy-api`, members of `@ranqialabs/dorothy-api-reviewers` merge too.
- An author can merge their own pull request once someone else approved it.

## Release tags

Only organization owners and GitHub Actions create, move or delete tags that start with `v`, because those tags trigger deploys.

## Exceptions

Organization owners can merge a pull request that does not meet these rules, for a hotfix when no reviewer is available. Name its branch `hotfix/...`. They can only do it through a pull request, never by pushing to `main`, and the audit log records it.
