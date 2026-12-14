# How code reaches main at RanqIA

These rules apply to every repository in the `ranqialabs` organization. Organization rulesets enforce them.

## Names

Issues, branches, pull requests and commits follow [Conventional Commits](https://www.conventionalcommits.org/).

| Item | Format | Example |
|---|---|---|
| Issue | `type(scope): subject` | `fix(api): reject the expired coupon` |
| Branch | `type/lowercase-slug` | `fix/expired-coupon` |
| Pull request | `type(scope): subject` | `fix(api): reject the expired coupon` |
| Commit | `type(scope): subject` | `fix(api): reject the expired coupon` |

The types are `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`, `build`, `ci` and `revert`. Branches also accept `release/` and `hotfix/`. The scope is optional. A `!` after the type marks a breaking change.

The `PR title, branch and commits` check enforces the format on pull requests. It skips pull requests opened by bots.

## Merging into main

- Every change goes through a pull request. Nobody pushes to `main`, force pushes it or deletes it.
- A pull request needs 1 approval from someone other than its author. A new commit dismisses the approval, and every conversation must be resolved.
- The branch must be up to date with `main`, and its checks must pass.
- Pull requests merge by squash. The title becomes the commit title and the description becomes the commit body.

## Who merges

Write access to a repository lets someone open pull requests, approve other people's pull requests and merge approved ones. Nobody approves their own pull request. Only organization owners can bypass these rules, for a hotfix from a `hotfix/...` branch.

## Release tags

Only organization owners create, move or delete tags that start with `v`.
