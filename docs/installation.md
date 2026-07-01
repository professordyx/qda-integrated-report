# Guia de instalação

Existem três cenários de instalação.

## Cenário 1 — Instalação em Claude.ai (Skills)

Se você é usuário do Claude.ai com acesso à funcionalidade de Skills:

1. **Clone ou baixe este repositório** localmente.
2. **Compacte a pasta `qda-integrated-report/`** em um arquivo
   `.zip` ou `.skill`:

   ```bash
   cd qda-integrated-report
   zip -r ../qda-integrated-report.skill . -x "*.pyc" -x "__pycache__/*"
   ```

3. **Faça upload em Claude.ai** → Settings → Skills → Upload Skill.

4. **Ative a skill** no toggle correspondente.

A skill será disparada automaticamente quando você mencionar palavras-chave
como "análise qualitativa", "análise de conteúdo", "análise de discurso",
"simular IRaMuTeQ", "CHD Reinert", "codificação axial", "formações
discursivas", "relatório qualitativo em HTML", entre outras (lista
completa em `SKILL.md`).

## Cenário 2 — Uso via Claude Code

Se você usa Claude Code (agentic coding via terminal), a skill pode ser
utilizada de duas formas:

### 2.1 Como diretório de skill local

Copie a pasta `qda-integrated-report/` para o diretório de skills que
o Claude Code enxerga (verificar documentação atual do Claude Code
para o caminho exato):

```bash
mkdir -p ~/.claude/skills/
cp -r qda-integrated-report ~/.claude/skills/
```

Reinicie o Claude Code. A skill aparecerá disponível.

### 2.2 Como projeto de referência

Você também pode abrir este repositório como projeto no Claude Code
(`cd qda-integrated-report && claude .`) e pedir ao Claude para seguir
o workflow descrito em `qda-integrated-report/SKILL.md`.

## Cenário 2.5 — Codex (Codex CLI / IDE)

1. Copie a pasta da skill para o diretório de skills do Codex:

   ```bash
   mkdir -p ~/.codex/skills/qda-integrated-report
   cp -r qda-integrated-report/* ~/.codex/skills/qda-integrated-report/
   ```

2. Se o seu projeto usa `AGENTS.md`, referencie a skill lá para reforçar quando ela
   deve ser ativada:

   ```md
   ## Skills
   - qda-integrated-report: ver .codex/skills/qda-integrated-report/SKILL.md — usar
     para análise qualitativa integrada (conteúdo + discurso) de transcrições.
   ```

3. Reinicie a sessão do Codex. As skills carregam nativamente e são ativadas quando o
   pedido do usuário combina com a descrição da skill.

> Nomes de diretório podem variar conforme a versão do Codex CLI — confirme em
> `codex --help` se `~/.codex/skills/` não existir.

## Cenário 2.6 — Manus

1. No Manus, abra **Configurações → Conhecimento (Knowledge)** ou **Skills** (o nome
   exato do menu pode variar conforme a versão do produto).
2. Crie uma nova entrada/skill e cole o conteúdo de `qda-integrated-report/SKILL.md`
   como instrução persistente, com o nome `qda-integrated-report`.
3. Se o Manus suportar anexos, envie também `assets/` e `references/` para que a skill
   tenha acesso à paleta WCAG, ao template HTML e às referências APA 7.
4. Associe a skill ao workspace/tarefa relevante e teste com um pedido de análise
   qualitativa.

## Cenário 3 — Contribuição / desenvolvimento

Se você quer contribuir com melhorias:

```bash
git clone https://github.com/professordyx/qda-integrated-report.git
cd qda-integrated-report

# Verificação de contraste WCAG
python3 qda-integrated-report/scripts/wcag_contrast_check.py --palette \
    qda-integrated-report/assets/color_palette.css
```

Leia `CONTRIBUTING.md` antes de abrir issues ou PRs.

## Verificação da instalação

Para confirmar que a skill está funcional:

1. Envie um pequeno trecho de texto qualitativo ao Claude e solicite:
   *"Aplique a skill qda-integrated-report sobre este corpus,
   finalidade A, idioma português."*
2. A skill deve iniciar perguntando os parâmetros que faltam, depois
   proceder com a análise em três camadas e gerar HTML em
   `/mnt/user-data/outputs/`.

Se algo falhar, abra uma issue com o template `bug_report.md`.

## Desinstalação

- **Claude.ai**: Settings → Skills → clique na skill → Delete.
- **Claude Code**: `rm -rf ~/.claude/skills/qda-integrated-report`.
