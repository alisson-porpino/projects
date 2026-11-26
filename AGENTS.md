# Home Repo — Regras Globais

Este repositório é o **hub** (padrão *home repo*): guarda regras, skills, specs e memória de vários repositórios, que ficam clonados dentro dele e ignorados pelo git. Abra o agente **a partir desta raiz**. Vale para Claude Code, Gemini/Antigravity e Copilot.

## Repositórios
- Lista de repos (caminho, remote, notas): [`repos.md`](./repos.md). Se um repo listado não existir no caminho, clone-o do remote indicado.
- **Antes de mudar um repo, leia o `AGENTS.md` (ou `.github/copilot-instructions.md`) dele.** Regras do repo prevalecem sobre estas quando forem mais específicas.
- **Nunca escreva arquivos do hub dentro de um repo filho** (specs, notas, skills, configs de agente). Tudo isso mora aqui.
- Commits acontecem no repo filho, na branch dele. Push só com pedido explícito.

## Regras de Engenharia
- **Sem compatibilidade reversa:** ao mudar API/schema/fronteira interna, atualize todos os consumidores e remova a forma antiga.
- **Sem fallback silencioso:** nunca troque uma abordagem/modelo de maior qualidade por um mais fraco sem aprovação explícita.
- **Escopo mínimo:** a menor mudança limpa que resolve; nada de refatoração cosmética no mesmo diff.
- **Verificação enxuta:** só o check/teste focado no escopo alterado, em `debug`. Suítes completas, E2E e `release` apenas se pedido.
- **Commits:** nunca adicione assistentes de IA como co-autores (`Co-Authored-By` proibido).
- **Segredos:** não leia `.env` nem arquivos de credenciais dos repos.
- **Idioma:** PT-BR nos artefatos do hub; dentro de um repo, siga o idioma dele.

## Fluxo SDD (OpenSpec no hub)
- Um único `openspec/` na raiz. Capabilities ficam prefixadas pelo repo: `openspec/specs/<repo>/<capability>/spec.md`. Changes: `openspec/changes/<repo>-<nome>/`.
- Features e mudanças estruturais: `/opsx:propose` → revisão → `/opsx:apply` → `/opsx:archive`. Se a proposta contradiz uma regra ou pitfall, pare e pergunte.
- Pastas geradas pelo OpenSpec (skills `openspec-*`, comandos/workflows/prompts `opsx-*`) não são editadas à mão: use `openspec update`.

## Leitura Sob Demanda (economia de tokens)
- Memória por repo em `docs/projects/<repo>/`: `README.md` (resumo, comandos, mapa) e `pitfalls.md` (ao desenhar/implementar). Não carregue `docs/` inteiro.
- Padrões que valem para todos os repos: `docs/shared/`.
- `notes/` são anotações pessoais (Obsidian): **não leia, a menos que o usuário peça.**

## Kit vs. Instância
- **Kit** (genérico, atualizado via `git pull kit main`): este arquivo, `CLAUDE.md`, `.agents/`, `.github/copilot-instructions.md`, `openspec/config.yaml`, `docs/shared/`, `.vscode/`, `.gitignore`.
- **Instância** (dados desta máquina/empresa, nunca vão para o kit): `repos.md`, `docs/projects/`, `openspec/specs/`, `openspec/changes/`, `.github/instructions/`, `notes/`, `.obsidian/app.json` (filtros por repo).
- Skills próprias: fonte única em `.agents/skills/` (`hub-add-repo`, `context-auditor`). Após editar, rode `.agents/sync-skills.ps1`.
