#!/usr/bin/env bash
# 演示二：物理+网络双域联动（独立脚本）。只攻击自建靶机 rtsp-target。
# 内部调用 make attack-show：分步骤叙事化演示——锁定目标 → 弱口令爆破（被封禁后连接切断）
# → 画面重放篡改 → 慧眼盾关联出跨域事件 HYD-X-0001。attack-show 自带复位、预热与抓包口恢复。
# 前置：已执行 make demo-up。可透传 make 参数，例如 GPU=0、或 YES=1（不等回车）：
#   ./tools/dev/demo-cross.sh GPU=0
set -euo pipefail
cd "$(dirname "$0")/../.."

printf '\033[1;36m%s\033[0m\n' "══ 慧眼盾演示 ② 物理+网络双域联动 ══"
echo "看点：网络爆破与画面重放单看都不足以定性，双域关联后拼成一起跨域事件 HYD-X-0001"
echo "结束后到控制台看右侧“事件研判”面板中 AI 的逐步调查过程；全部复位：make demo-reset"
echo
exec make --no-print-directory attack-show "$@"
