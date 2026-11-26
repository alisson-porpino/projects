---
name: hub-add-repo
description: >-
  Adiciona um repositório ao home repo (hub): clona na raiz, registra em repos.md,
  cria a memória em docs/projects/<repo>/, as instructions do Copilot com applyTo e,
  opcionalmente, specs base em openspec/specs/<repo>/. Nunca escreve dentro do repo filho.
  Use quando o usuário pedir para adicionar, clonar, importar ou mapear um repo no hub.
---

# Skill: Adicionar Repo ao Hub

Templates em [`.agents/templates/`](../../templates/). **Regra central:** nada é criado ou alterado dentro de `<repo>/`, só no hub.

## Passo 1: Obter o repo
1. Pergunte o remote e o nome da pasta, se não foram dados.
2. Se `<repo>/` não existe na raiz do hub: `git clone <remote> <repo>`.
3. Confirme que `git status` no hub não mostra `<repo>/` (o `.gitignore` ignora toda pasta de primeiro nível que não é do hub). Se mostrar, pare e avise.

## Passo 2: Inspeção (somente leitura)
1. Árvore de primeiro e segundo nível (ignore `node_modules`, `target`, `dist`, `.venv`, `.git`).
2. Manifestos (`package.json`, `Cargo.toml`, `pyproject.toml`, `go.mod`, `*.csproj`) e `README.md` para stack e comandos.
3. Regras existentes do repo: `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md`, `.github/instructions/`, `docs/`, `specs/`. **Não duplique** o conteúdo delas no hub; aponte para elas.
4. Não leia `.env` nem arquivos de credenciais.

## Passo 3: Registrar no hub
1. **`repos.md`:** adicione uma linha: `**<repo>** (<o que é>): \`<repo>/\` — \`<remote>\` — [memória](docs/projects/<repo>/README.md). Leia \`<arquivo de regras do repo>\` antes de mudar.`
2. **`docs/projects/<repo>/README.md`** ← [`PROJECT_README.template.md`](../../templates/PROJECT_README.template.md). Preencha só o que for verificado. Remova a seção "Mapa" se o repo for pequeno.
3. **`docs/projects/<repo>/pitfalls.md`** ← [`PITFALLS.template.md`](../../templates/PITFALLS.template.md), começando com "Nenhuma registrada ainda."
4. **`.github/instructions/<repo>.instructions.md`** ← [`PROJECT_INSTRUCTIONS.template.md`](../../templates/PROJECT_INSTRUCTIONS.template.md), com o arquivo de regras real do repo.
5. **Obsidian:** adicione as pastas de código/build pesadas do repo em `userIgnoreFilters` de `.obsidian/app.json`. Mantenha visíveis o `AGENTS.md`, o `README.md` e as docs do repo.

## Passo 4: Specs base (opcional — pergunte)
Se o usuário quiser documentar capabilities existentes:
1. Crie `openspec/specs/<repo>/<capability>/spec.md` no formato OpenSpec (`## Purpose`, `## Requirements`, `### Requirement:` com SHALL/MUST, `#### Scenario:` com WHEN/THEN), com base no código e nas docs do repo.
2. Valide com `openspec validate --specs` e liste as specs na tabela do `README.md` do repo no hub.

## Saída
Resuma o que foi criado no hub e confirme que `git -C <repo> status` não mostra mudanças feitas pela skill.
