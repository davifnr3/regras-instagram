---
name: regras-instagram
description: Regras de formato, margem, largura de texto e safe zone para posts do Instagram - Reels (1080x1920), capa de Reels, carrossel e feed (1080x1350). Use sempre que for criar, diagramar, revisar ou exportar um Reels, uma capa, um carrossel ou um post de feed, junto com a skill que produz a peça, e quando o usuário perguntar sobre tamanho, margem, corte na grade ou se um texto está sendo coberto pela interface.
metadata:
  author: Davi Pimentel
  version: "1.1.0"
---

# Regras para posts do Instagram

Reels, carrossel e post de feed são **três formatos diferentes**, cada um com seu guia. Identifique o formato, leia só o guia dele e não leve regra de um para o outro.

| Formato | O que é | Guia |
|---|---|---|
| **Reels** (e a capa dele) | vídeo vertical em tela cheia | [references/reels.md](references/reels.md) |
| **Carrossel** | várias telas para passar e ler | [references/carrossel.md](references/carrossel.md) |
| **Post de feed** | uma imagem única | [references/feed.md](references/feed.md) |

Se o usuário disser só "post" e não der para saber qual é, pergunte. Se a mesma ideia for sair em mais de um formato, refaça a composição para cada um; não recorte uma peça para virar outra.

Esta skill define o espaço e a leitura. O estilo e o roteiro vêm da skill que produz a peça; se as margens dela forem diferentes, valem as daqui.

## O que vale para os três

- Medidas em pixels, com origem no canto superior esquerdo. Em outra resolução, escale na mesma proporção.
- Texto, logo e CTA ficam inteiros na área do texto, contando contorno, sombra, tarja e o maior tamanho da animação. Fundo e personagens podem ocupar o quadro todo.
- Antes de entregar, rode o `scripts/conferir.sh` com o tipo certo e abra a imagem: nenhuma letra pode tocar o vermelho (a linha azul marca o centro). Corrija e confira de novo. Essa imagem não faz parte da entrega.
- Os guias mostram o script no caminho do Claude Code (`~/.claude/skills/regras-instagram/`). Em outra ferramenta, rode o `scripts/conferir.sh` da pasta onde esta skill está instalada. Se não houver ffmpeg, confira pelas medidas do guia e avise que o script não rodou.
- A interface do Instagram muda. Se um print atual contradisser os números, mostre ao usuário e proponha a atualização.

## Outras proporções para carrossel e feed (só se o usuário pedir)

- **3:4 (1080x1440):** mesmas margens (y de 100 a 1340); não perde nada na grade. Algumas ferramentas de agendamento só aceitam até 4:5; avise.
- **1:1 (1080x1080):** a grade corta 135 px de cada lado. Use x de 165 a 915 (largura 750).
