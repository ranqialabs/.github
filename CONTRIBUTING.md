# How code reaches main at RanqIA

These rules apply to every repository in the `ranqialabs` organization. The organization ruleset `main-guard` enforces them.

## Names

Issues, branches, pull requests and commits follow [Conventional Commits](https://www.conventionalcommits.org/).

| Item | Format | Example |
|---|---|---|
| Issue | `type(scope): subject` | `fix(api): reject the expired coupon` |
| Branch | `type/lowercase-slug` | `fix/expired-coupon` |
| Pull request | `type(scope): subject` | `fix(api): reject the expired coupon` |
| Commit | `type(scope): subject` | `fix(api): reject the expired coupon` |

The types are `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`, `build`, `ci` and `revert`. Branches also accept `release/` and `hotfix/`. The scope is optional. A `!` after the type marks a breaking change.

The `conventional-names` check reads the pull request title, its branch and each of its commits. It accepts the `Merge ...`, `Revert "..."` and `fixup!` commits that Git and GitHub write. It skips pull requests opened by bots. An issue with a title outside the format gets the `needs-title` label, and the label goes away when someone fixes the title.

## Merging into main

- Every change to `main` goes through a pull request. Nobody can push to `main` directly, force push it or delete it.
- A pull request needs 1 approval from another person with write access. A new commit dismisses the approval. Every conversation must be resolved before the merge.
- Changes to `.github/`, Terraform files, migrations and Dockerfiles need an approval from `@ranqialabs/core`.
- The branch must be up to date with `main` and its checks must pass. Use *Update branch* with rebase.
- Pull requests merge by squash only. The pull request title becomes the commit title and the description becomes the commit body, so write the description for the history. GitHub deletes the branch after the merge.

## Who merges

- Organization owners merge into `main` in every repository.
- Members of the `mergers` team can also merge, in the repositories where they have write access, an approved pull request that an owner opened.
- A pull request opened by someone who is not an owner waits for an owner to merge it. The `merge-owner` check fails on it until then.

## Exceptions

Organization owners can merge a pull request that does not meet these rules when no reviewer is available. They can only do it through a pull request, never by pushing to `main`, and the audit log records it.
