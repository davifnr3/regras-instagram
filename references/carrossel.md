# Carrossel

Várias telas que a pessoa passa e lê. O que manda aqui é a leitura e a sequência.

**Quadro:** 1080x1350 (4:5), o mesmo em todas as telas. Até 20 telas.
**Área do texto:** x de 100 a 980, y de 100 a 1250. Largura máxima 880.
**Canto do contador:** sem texto em x acima de 900 com y abaixo de 120; ali aparece o "1/10".

## Regras de leitura

1. **Alinhe à esquerda.** Título, corpo e botão começam na mesma linha vertical, igual em todas as telas. Não centralize tudo. Exceção: tela com pouquíssimas palavras, como o fechamento.
2. **Pense na grade 3:4, não na quadrada.** A primeira tela perde 34 px de cada lado na grade do perfil; a margem de 100 já cobre isso.
3. **Crie contraste entre título e apoio.** Título pelo menos o dobro do corpo, e mais pesado.
4. **Uma ideia por tela.** Se houver informação demais, abra outra tela.
5. **Use um sistema visual próprio e consistente**, não um layout pronto: cor de texto, de destaque, de realce e de respiro (fundo), mais as fontes. Se o projeto já tiver paleta, use a dela.
6. **Não diminua o texto para caber.** Dimensione pelo grid: 4 colunas de 205 px com 20 px entre elas. Título ocupa até 4 colunas; corpo, cerca de 3 (655 px). Se não couber, corte palavras ou abra outra tela.
7. **Termine indicando a próxima ação.** Um único pedido: salvar, comentar, seguir ou enviar.

**Fonte mínima:** título 72 px, corpo 36 px, apoio 24 px.

## Sequência

- Abertura → um passo por tela → CTA. A abertura precisa funcionar sozinha na grade.
- Título, corpo, assinatura e seta ficam nas mesmas posições em todas as telas, para nada pular ao passar.
- Seta ou linha que continua na tela seguinte convida a passar. Texto nunca atravessa a emenda.
- Exporte em ordem: `01.png`, `02.png`, `03.png`…

## Modelos

As regras acima valem para os dois, salvo as exceções escritas no modelo. Escolha pelo conteúdo e diga ao usuário qual escolheu.

| Modelo | Quando usar | Texto por tela |
|---|---|---|
| **Dica rápida** | passos, erros e acertos, lista | título e 1 frase curta |
| **Estudo** | tema bíblico, histórico ou doutrinário que precisa de explicação | título, contexto e até 3 blocos curtos |

### Modelo "estudo"

**Capa:** foto cobrindo a tela inteira, escurecida com a cor do projeto; título curto em duas linhas (uma fina, uma em negrito) e um apoio pequeno. O título pode ficar do lado vazio da foto, mesmo à direita.

**Telas internas**, um assunto em cada, sempre nesta ordem:
1. Logo pequeno no topo, centralizado.
2. Título em caixa alta, pesado, na cor de destaque (72 a 88 px, o mesmo tamanho em todas as telas; se não couber, quebre em duas linhas).
3. Linha de contexto em itálico: data, lugar ou origem.
4. Um ou dois parágrafos de até 4 linhas, com só as palavras-chave em negrito (corpo de 36 px ou mais).
5. Uma pergunta fixa em negrito, repetida em todas as telas de assunto (ex.: "Por que é tão relevante?"), com resposta de 1 ou 2 frases em itálico.
6. Imagem real do assunto, recortada, saindo pela borda de baixo ou de lado, sem passar por trás do texto.
7. Numeração "2/5" na base, centralizada, terminando até y = 1250 e legível sobre a imagem.

Logo e numeração são as únicas partes centralizadas; o resto fica à esquerda. Fundo claro e liso nas telas internas.

**Exceções deste modelo às regras gerais:** o corpo pode usar os 880 px inteiros (não só 3 colunas) e o título da capa pode ir à direita.

**Última tela:** conclusão que amarra o tema, seguida de um pedido curto (salvar, comentar ou enviar). Se a conclusão ocupar a tela, ponha o pedido em uma tela só dele.

**Antes de entregar:** revise a ortografia de todas as telas e confira datas, nomes e referências bíblicas em fonte confiável.

## Conferir

```bash
bash ~/.claude/skills/regras-instagram/scripts/conferir.sh carrossel <01.png> <saida.jpg>
```

Confira todas as telas. Depois veja as telas lado a lado: alinhadas à esquerda? nada pula? uma ideia em cada? ação final clara?

**Origem:** as regras 1 a 7 vêm do carrossel de referência do usuário, de @kacio.filipe: https://www.instagram.com/p/Dhfc8YQk3HN/ (princípios, não o visual). A margem de 100 aproxima a medida nele. Colunas, fontes mínimas e canto do contador são padrão de projeto. O modelo "estudo" vem de outro carrossel enviado pelo usuário, de @juv_cnnct: https://www.instagram.com/p/DYwvm93EWlV/. O pedido final foi acrescentado pela regra 7; o original termina na conclusão.
