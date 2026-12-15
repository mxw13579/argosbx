#!/bin/bash
# ==============================================================================
# ArgoSBX 增强版 - 【无限制服务器专用】一键部署脚本
# 协议组合：VLESS-TCP-Reality (40524) + Hysteria2 QUIC (40526)
# 内置优化：自动开启 BBR+fq / 32MB QUIC防丢包大缓冲 / 纯IPv4防AAAA卡死修复
# ==============================================================================
export vlpt="${vlpt:-40524}"
export hypt="${hypt:-40526}"
export reym="${reym:-www.amd.com}"

exec bash <(curl -fsSL https://raw.githubusercontent.com/mxw13579/argosbx/main/argosbx.sh) "$@"
