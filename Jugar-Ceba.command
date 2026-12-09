#!/bin/zsh
# 세바 · 일곱 겹의 세계. 더블클릭하면 플레이합니다.
cd "$(dirname "$0")"
PORT=8231
lsof -tiTCP:$PORT -sTCP:LISTEN | xargs kill 2>/dev/null
node tools/serve.mjs $PORT &
SRV=$!
sleep 0.6
open "http://127.0.0.1:$PORT/"
echo "세바 실행 중: http://127.0.0.1:$PORT/  (이 창을 닫으면 종료)"
trap "kill $SRV 2>/dev/null" EXIT
wait $SRV
