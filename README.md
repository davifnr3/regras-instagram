# Regras para posts do Instagram

Skill para Claude, Claude Code, Google Antigravity e ChatGPT Codex com as regras de tamanho, margem, largura de texto e safe zone de cada formato do Instagram.

**Autor:** Davi Pimentel

## Formatos

| Formato | Tamanho | O que manda | Guia |
|---|---|---|---|
| Reels e capa | 1080x1920 | safe zone | [reels.md](references/reels.md) |
| Carrossel | 1080x1350 | leitura e sequência | [carrossel.md](references/carrossel.md) |
| Post de feed | 1080x1350 | impacto imediato | [feed.md](references/feed.md) |

O carrossel tem dois modelos: **dica rápida** e **estudo**.

## Instalar

| Ferramenta | Como instalar | Como chamar |
|---|---|---|
| [Claude](#claude-site-e-aplicativo) | enviar um ZIP | automático |
| [Claude Code](#claude-code) | `~/.claude/skills` | `/regras-instagram` |
| [Antigravity](#google-antigravity) | `~/.gemini/config/skills` | `/regras-instagram` |
| [ChatGPT Codex](#chatgpt-codex) | `~/.agents/skills` | `$regras-instagram` |

Em todas, a skill também pode entrar sozinha quando você pede um Reels, uma capa, um carrossel ou um post de feed. Os comandos abaixo precisam do [Git](https://git-scm.com).

### Claude (site e aplicativo)

1. Nesta página, clique em **Code** e depois em **Download ZIP**.
2. Descompacte e renomeie a pasta de `regras-instagram-main` para `regras-instagram`. O nome precisa ser igual ao da skill.
3. Compacte a pasta de novo. O ZIP deve ter a pasta `regras-instagram` dentro, e não os arquivos soltos.
4. No Claude, ative a execução de código em **Settings > Capabilities**.
5. Abra **Plugins > Add > Upload plugin** e envie o ZIP. Se o seu menu mostrar **Customize**, use **Customize > Skills > + > Create skill > Upload a skill**.
6. Confira se a skill está ativada.

### Claude Code

```bash
git clone https://github.com/davifnr3/regras-instagram.git "$HOME/.claude/skills/regras-instagram"
```

Se ela não aparecer em `/skills`, rode `/reload-skills`.

### Google Antigravity

```bash
git clone https://github.com/davifnr3/regras-instagram.git "$HOME/.gemini/config/skills/regras-instagram"
```

Se ela não aparecer, abra uma conversa nova. No CLI, rode `/skills reload`.

### ChatGPT Codex

```bash
git clone https://github.com/davifnr3/regras-instagram.git "$HOME/.agents/skills/regras-instagram"
```

Confira em `/skills`. Se ela não aparecer, reinicie o Codex.

### Só em um projeto

Rode na raiz do projeto. No Claude Code:

```bash
git clone https://github.com/davifnr3/regras-instagram.git .claude/skills/regras-instagram
```

No Antigravity e no Codex, que usam a mesma pasta:

```bash
git clone https://github.com/davifnr3/regras-instagram.git .agents/skills/regras-instagram
```

### Atualizar

Rode `git pull` na pasta onde a skill foi instalada. Por exemplo, no Claude Code:

```bash
git -C "$HOME/.claude/skills/regras-instagram" pull
```

No Claude (site e aplicativo), baixe e envie o ZIP de novo.

## Conferir uma peça

O script pinta de vermelho a área onde não pode haver texto. Precisa do [ffmpeg](https://ffmpeg.org). Rode na pasta da skill:

```bash
bash scripts/conferir.sh <reels|capa|carrossel|feed> <arquivo> <saida.jpg> [segundos]
```

## Observações

As medidas não são oficiais do Instagram: vêm de referências e de padrões de projeto, e a interface do aplicativo pode mudar. A origem de cada regra está no fim de cada guia.

## Licença

[MIT](LICENSE) © 2026 Davi Pimentel
