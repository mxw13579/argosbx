#!/bin/bash
# ==============================================================================
# ArgoSBX 增强版 - 【严格协议限制机房专用】一键部署脚本
# 专破机房 6 大封锁：禁SMTP / 禁明文HTTP入站 / 禁SOCKS5 / 禁SS全加密流 / 禁WG / 禁QUIC
# 协议组合：
#   1. 主力直连：标准轻量单包 TLS 1.3 VLESS-TCP-Reality (pq=0, 端口 40524, 伪装 www.amd.com)
#   2. 隧道保底：本机回环隐藏式 127.0.0.1:40525 (不对外暴露HTTP入站) + TCP模式 Argo 隧道
#   3. 零 QUIC / 零 UDP 代理端口 / 自动开启 BBR+fq 与纯IPv4防AAAA卡死修复
# ==============================================================================
export pq="${pq:-0}"
export vlpt="${vlpt:-40524}"
export vwpt="${vwpt:-40525}"
export argo="${argo:-vwpt}"
export agqc=""
export reym="${reym:-www.amd.com}"

exec bash <(curl -fsSL https://raw.githubusercontent.com/mxw13579/argosbx/main/argosbx.sh) "$@"
