# Como o código entra nos repositórios da RanqIA

Vale para todos os repositórios da organização `ranqialabs`, pelo ruleset da organização `main-guard`.

## Nomes

Issue, branch, pull request e commit seguem [Conventional Commits](https://www.conventionalcommits.org/).

| O quê | Formato | Exemplo |
|---|---|---|
| Issue | `type(scope): assunto` | `fix(api): recusar o cupom vencido` |
| Branch | `type/slug-em-minusculas` | `fix/cupom-vencido` |
| Pull request | `type(scope): assunto` | `fix(api): recusar o cupom vencido` |
| Commit | `type(scope): assunto` | `fix(api): recusar o cupom vencido` |

Tipos: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`, `build`, `ci`, `revert`. Branch aceita também `release/` e `hotfix/`. O escopo é opcional, e `!` depois do tipo marca uma quebra de compatibilidade.

O check `conventional-names` confere o título, a branch e cada commit do pull request. Commits `Merge ...`, `Revert "..."` e `fixup!` passam. Pull requests abertos por bots não são conferidos. Issue fora do padrão ganha o label `needs-title` até o título ser corrigido.

## Entrar na main

- Nada entra na `main` sem pull request: sem push direto, sem force push, sem apagar a branch.
- Um pull request precisa de **1 aprovação** de outra pessoa com acesso de escrita. A aprovação cai se entrar commit novo, e todas as conversas precisam estar resolvidas.
- Mudanças em caminhos sensíveis precisam da aprovação do time `@ranqialabs/core`: `.github/`, Terraform, migrations e Dockerfiles.
- A branch precisa estar **atualizada com a main** e com os checks verdes. Use *Update branch* com rebase.
- O merge é só **squash**: o título do pull request vira o título do commit, e a descrição vira o corpo. Escreva a descrição pensando no histórico. A branch é apagada depois do merge.

## Exceções

Os owners da organização podem mergear um pull request sem cumprir as regras quando não houver revisor disponível. É sempre por pull request, nunca por push direto, e fica registrado no audit log.
