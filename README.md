# Regras para posts do Instagram

Skill para o Claude Code com as regras de tamanho, margem, largura de texto e safe zone de cada formato do Instagram.

**Autor:** Davi Pimentel

## Formatos

| Formato | Tamanho | O que manda | Guia |
|---|---|---|---|
| Reels e capa | 1080x1920 | safe zone | [reels.md](references/reels.md) |
| Carrossel | 1080x1350 | leitura e sequência | [carrossel.md](references/carrossel.md) |
| Post de feed | 1080x1350 | impacto imediato | [feed.md](references/feed.md) |

O carrossel tem dois modelos: **dica rápida** e **estudo**.

## Instalar

```bash
git clone https://github.com/davifnr3/regras-instagram.git ~/.claude/skills/regras-instagram
```

O Claude Code passa a usar a skill quando você pedir um Reels, uma capa, um carrossel ou um post de feed.

## Conferir uma peça

O script pinta de vermelho a área onde não pode haver texto. Precisa do [ffmpeg](https://ffmpeg.org).

```bash
bash ~/.claude/skills/regras-instagram/scripts/conferir.sh <reels|capa|carrossel|feed> <arquivo> <saida.jpg> [segundos]
```

## Observações

As medidas não são oficiais do Instagram: vêm de referências e de padrões de projeto, e a interface do aplicativo pode mudar. A origem de cada regra está no fim de cada guia.
