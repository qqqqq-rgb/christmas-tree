#!/bin/bash
# macOS 一键启动：双击本文件即可
cd "$(dirname "$0")" || exit 1

PORT="${1:-8083}"

if ! command -v node >/dev/null 2>&1; then
  echo "没有找到 Node.js。请先安装 Node 18 或更高版本：https://nodejs.org/"
  read -n 1 -s -r -p "按任意键关闭窗口"
  exit 1
fi

node serve.mjs --no-open "$PORT" &
SERVER_PID=$!

sleep 1
open "http://127.0.0.1:$PORT/"

echo ""
echo "极光圣诞已启动：http://127.0.0.1:$PORT/"
echo "手势控制需要允许浏览器使用摄像头。"
echo "关闭这个终端窗口即停止服务。"
echo ""

wait "$SERVER_PID"