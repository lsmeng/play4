#!/bin/bash
# 双击就玩。只在这台电脑上开一个本机网页,不连外网;关掉这个窗口就停。
cd "$(dirname "$0")" || exit 1
for p in 48881 48882 48883 48884 48885 48886; do nc -z 127.0.0.1 $p 2>/dev/null || { P=$p; break; }; done
[ -z "$P" ] && { echo "48881–48886 这几个端口都被占用了,先关掉别的窗口再试。"; read -r -p "按回车关闭"; exit 1; }
if command -v python3 >/dev/null; then python3 -m http.server $P --bind 127.0.0.1 >/dev/null 2>&1 & S=$!
elif command -v ruby >/dev/null; then ruby -run -e httpd . -p $P -b 127.0.0.1 >/dev/null 2>&1 & S=$!
else echo "这台电脑没有 python3 也没有 ruby,没法起本机网页。"; read -r -p "按回车关闭"; exit 1; fi
trap 'kill $S 2>/dev/null' EXIT
for i in $(seq 1 30); do nc -z 127.0.0.1 $P 2>/dev/null && break; sleep .2; done
if [ -z "$NO_OPEN" ]; then if [ -d "/Applications/Google Chrome.app" ]; then open -a "Google Chrome" "http://127.0.0.1:$P/"; else open "http://127.0.0.1:$P/"; fi; fi
echo "《青绿》已在浏览器打开:http://127.0.0.1:$P/"
echo "建议用新版 Chrome 或 Edge,戴耳机。玩的时候别关这个窗口。"
wait $S
