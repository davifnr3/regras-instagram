#!/bin/bash
# Pinta de vermelho a área onde não pode haver texto. Requer ffmpeg.
# Uso: conferir.sh <reels|capa|carrossel|feed> <arquivo> <saida.jpg> [segundos]
set -euo pipefail
[ $# -ge 3 ] || { sed -n '3s/^# //p' "$0" >&2; exit 2; }
tipo=$1; arq=$2; saida=$3; seg=${4:-}
[ -f "$arq" ] || { echo "Arquivo não encontrado: $arq" >&2; exit 2; }
[ "$arq" != "$saida" ] || { echo "A saída não pode ser o próprio arquivo." >&2; exit 2; }
dim=$(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0:s=x "$arq" | head -1)
w=${dim%%x*}; h=${dim#*x}; h=${h%%x*}

case $tipo in
  reels|capa) H=1920; opcoes="1080x1920";;
  carrossel|feed)
    opcoes="1080x1350 (ou 1080x1440, 1080x1080)"
    H=1350; for o in 1440 1080; do [ $((w*o)) -ne $((h*1080)) ] || H=$o; done;;
  *) echo "Tipo inválido: $tipo (use reels, capa, carrossel ou feed)" >&2; exit 2;;
esac
# proporção errada: não dá para conferir sem distorcer
[ $((w*H)) -eq $((h*1080)) ] || { echo "ERRO: ${w}x${h} tem proporção errada para $tipo. Esperado: $opcoes" >&2; exit 1; }
[ "$w" -eq 1080 ] || echo "AVISO: ${w}x${h}; o tamanho padrão é 1080x${H}"

cx() { printf 'drawbox=x=%s:y=%s:w=%s:h=%s:color=red@0.45:t=fill,' "$@"; }
if [ "$H" = 1920 ]; then
  T=250; [ "$tipo" = reels ] || T=285
  f=$(cx 0 0 1080 $T; cx 0 1500 1080 420; cx 0 $T 70 $((1500-T)); cx 1025 $T 55 $((1110-T)); cx 887 1110 193 390)
else
  M=100; [ $H != 1080 ] || M=165
  V=100
  f=$(cx 0 0 1080 $V; cx 0 $((H-V)) 1080 $V; cx 0 $V $M $((H-2*V)); cx $((1080-M)) $V $M $((H-2*V)))
  # canto do contador 1/10
  [ "$tipo" = feed ] || f="$f$(cx 900 $V $((180-M)) 20)"
fi
rm -f "$saida"
log=$(ffmpeg -v error -y ${seg:+-ss "$seg"} -i "$arq" -frames:v 1 \
  -vf "scale=1080:$H,setsar=1,format=rgb24,${f}drawbox=x=539:y=0:w=2:h=$H:color=blue@0.6:t=fill" -q:v 3 -update 1 "$saida" 2>&1) || true
[ -s "$saida" ] || { printf '%s\n' "ERRO: nenhum quadro gerado (o instante passa do fim do vídeo?)" "$log" >&2; exit 1; }
echo "OK: $saida (abra e confira: nenhuma letra no vermelho)"
