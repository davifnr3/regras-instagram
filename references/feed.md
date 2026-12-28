# Post de feed (imagem única)

Uma imagem só, vista de relance enquanto a pessoa rola. O que manda aqui é o impacto imediato: não há próxima tela para explicar.

**Quadro:** 1080x1350 (4:5).
**Área do texto:** x de 100 a 980, y de 100 a 1250. Largura máxima 880.

- **Uma mensagem só**, entendida sem ler a legenda. O que sobrar vai para a legenda do post, não para uma segunda tela.
- **Um elemento domina:** ou a imagem, ou a frase. O outro apoia.
- **Pouco texto:** uma frase principal e, no máximo, um apoio curto.
- **Alinhamento livre** (esquerda ou centro), conforme a composição, mas um só na peça.
- **Sem sinais de carrossel:** nada de seta, numeração ou "arrasta".
- **CTA:** normalmente na legenda do post. Na arte, só se for o objetivo da peça, como um evento com data.
- **Grade do perfil:** corta 34 px de cada lado, já cobertos pela margem. A frase principal precisa ser lida em miniatura.
- **Fonte mínima:** frase principal 84 px, apoio 36 px, assinatura 24 px. Se não couber, corte palavras.

## Conferir

```bash
bash ~/.claude/skills/regras-instagram/scripts/conferir.sh feed <post.png> <saida.jpg>
```

Depois reduza a imagem para uns 300 px de largura: a mensagem ainda se lê?

**Origem:** padrão de projeto, ainda sem referência do usuário. Se ele mandar um post de exemplo, ajuste por ele.
