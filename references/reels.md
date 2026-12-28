# Reels

Vídeo vertical, visto em tela cheia, com a interface por cima. O que manda aqui é a safe zone.

**Quadro:** 1080x1920 (9:16).

| Parte | x | y | Largura máxima |
|---|---|---|---|
| De cima | 70 a 1025 | 250 a 1110 | 955 |
| De baixo | 70 a 887 | 1110 a 1500 | 817 |

## Texto, legenda e CTA

A interface cobre o topo (250), a base (420) e, a partir de y = 1110, a coluna de botões à direita (193).

- **Legenda e CTA: sempre centralizados em x = 540.** Nunca desloque o centro para caber.
- A largura centralizada é menor que a da tabela, porque a margem é desigual: **940** acima de y = 1110 e **694** abaixo. Se o bloco cruzar y = 1110, vale 694.
- O centro vertical da legenda fica entre 330 e 1440, com o bloco inteiro entre 250 e 1500.
- Se a legenda não couber, siga esta ordem:
  1. diminua a fonte, até 78% do tamanho original;
  2. suba as legendas daquele plano para y ≈ 1040, sem cobrir rosto;
  3. se cobrir rosto, mantenha embaixo e quebre em menos palavras.
- Títulos ficam com o topo das letras abaixo de y = 250. CTA nunca vai no rodapé.

## Capa de Reels

A grade do perfil mostra o centro em 3:4 (y de 240 a 1680), e um corte 4:5 mostra y de 285 a 1635. Por isso o título começa em y = 285 e termina até y = 1500. Ele precisa ser lido em miniatura: poucas palavras, em letra grande.

## Conferir

```bash
bash ~/.claude/skills/regras-instagram/scripts/conferir.sh reels <video.mp4> <saida.jpg> [segundos]
bash ~/.claude/skills/regras-instagram/scripts/conferir.sh capa <capa.png> <saida.jpg>
```

Confira cada plano, inclusive os de legenda mais longa.

**Origem:** regra do usuário, igual ao `SAFE_ZONE.md` do projeto de vídeos, quando houver. Se um mudar, atualize o outro.
