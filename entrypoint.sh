#!/usr/bin/env bash
set -euo pipefail

INTERVAL="${INTERVAL_SECONDS:-2700}"

if [[ $# -gt 0 ]]; then
  exec /usr/local/bin/xunlei-speedup "$@"
fi

trap 'echo "[$(date "+%F %T")] 收到退出信号，停止保活"; exit 0' TERM INT

echo "[$(date "+%F %T")] 迅雷快鸟保活容器启动，间隔 ${INTERVAL} 秒"
while true; do
  echo "[$(date "+%F %T")] 开始执行提速续期..."
  if /usr/local/bin/xunlei-speedup run; then
    echo "[$(date "+%F %T")] 本轮执行完成，等待 ${INTERVAL} 秒"
  else
    echo "[$(date "+%F %T")] 本轮执行失败，60 秒后重试"
    sleep 60 &
    wait $!
    continue
  fi
  sleep "$INTERVAL" &
  wait $!
done
