#!/usr/bin/env bash
# 演示一：网络入侵检测与自动封禁（独立脚本）。只攻击自建靶机 rtsp-target（登记为演示摄像头 cam-02）。
# 内部调用 make demo-reset + make attack：真实 RTSP 弱口令爆破，触发 HYD-NET-0001，不发任何伪造事件。
# 前置：已执行 make demo-up（换过网络也要先 demo-up）。可透传 make 参数，例如无 GPU：
#   ./tools/dev/demo-net.sh GPU=0
set -euo pipefail
cd "$(dirname "$0")/../.."

bar() { printf '\033[1;36m%s\033[0m\n' "$*"; }

bar "══ 慧眼盾演示 ① 网络入侵检测与自动封禁 ══"
echo "目标：自建靶机 rtsp-target（登记为演示摄像头 cam-02）的 RTSP 认证接口"
echo "看点：红方弱口令爆破 → 慧眼盾秒级检测 → 自动封禁，攻击连接被切断"
echo

bar "▌复位演示环境（解除上一轮封禁、清空去重期）"
make --no-print-directory -s demo-reset "$@"
echo

read -rp $'\033[1;32m准备就绪，按回车开始攻击…\033[0m' _

bar "▌弱口令爆破（真实 RTSP 认证尝试，被封禁后连接切断）"
make --no-print-directory attack "$@"
echo

bar "▌攻击结束"
echo "到控制台查看：告警栏的 HYD-NET-0001，以及自动处置——封禁（带 TTL 与 rollback）"
echo "再演示一次：./tools/dev/demo-net.sh    全部复位：make demo-reset"
