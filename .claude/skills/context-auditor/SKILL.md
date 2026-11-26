---
name: context-auditor
description: >-
  Audita a saúde do home repo (hub): repos.md vs. pastas clonadas, memória em
  docs/projects/, instructions do Copilot, specs do OpenSpec e links do grafo Obsidian,
  comparando com o código e o git dos repos. Use quando o usuário pedir para verificar,
  auditar ou sincronizar a documentação/contexto do hub.
---

# Skill: Context Auditor (Hub)

## Checklist
1. **Repos:** cada linha de `repos.md` tem a pasta clonada (ou remote para clonar), `docs/projects/<repo>/README.md` e `.github/instructions/<repo>.instructions.md`. Pastas de primeiro nível que não estão em `repos.md` nem são do hub → reportar.
2. **Isolamento:** `git status` do hub não lista nenhum repo filho; `git -C <repo> status` não mostra arquivos do hub (specs, notas, configs de agente) dentro do repo.
3. **Links (grafo Obsidian):** todos os links Markdown relativos em `AGENTS.md`, `repos.md`, `docs/` e `.github/instructions/` apontam para arquivos existentes.
4. **Specs:** `openspec validate --specs` passa; toda capability está em `openspec/specs/<repo>/...` e listada no README do repo no hub; `openspec list` sem changes esquecidas (tasks todas `[x]` e não arquivadas).
5. **Defasagem:** compare `git -C <repo> log -n 10 --oneline` com o mapa, os comandos e as specs do README do repo no hub; aponte divergências.
6. **Orçamento de tokens:**
   - `AGENTS.md` do hub < 60 linhas; cada `.instructions.md` em ~3 linhas.
   - Entradas de `pitfalls.md` com ~4 linhas.
   - Nenhuma regra duplicada entre `AGENTS.md`, `openspec/config.yaml`, instructions e as regras do próprio repo.

## Saída
Relatório curto das divergências e oferta de corrigir só os arquivos do hub.
