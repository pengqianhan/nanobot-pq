#!/bin/bash

# nanobot Gateway 启动脚本
# 用途：激活虚拟环境并启动 nanobot gateway

# 切换到项目目录
cd /Users/pengqianhan/Documents/GitHub/nanobot

# 激活虚拟环境
source nanobot_env/bin/activate

# 启动 nanobot gateway
echo "🚀 正在启动 nanobot gateway..."
echo "📱 Telegram bot 已启用"
echo "按 Ctrl+C 停止"
echo "================================"
nanobot gateway
