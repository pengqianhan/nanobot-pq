#!/bin/bash

# nanobot Gateway Docker 启动脚本
# 用途：使用 Docker 容器运行 nanobot gateway

echo "🐳 nanobot Docker Gateway 启动脚本"
echo "================================"

# 切换到项目目录
cd /Users/pengqianhan/Documents/GitHub/nanobot

# 检查 Docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker 未运行，请先启动 Docker Desktop"
    exit 1
fi

# 检查镜像是否存在
if ! docker images | grep -q "^nanobot "; then
    echo "📦 Docker 镜像不存在，正在构建..."
    docker build -t nanobot .
    if [ $? -ne 0 ]; then
        echo "❌ Docker 镜像构建失败"
        exit 1
    fi
    echo "✅ Docker 镜像构建成功"
fi

# 检查配置文件是否存在
if [ ! -f ~/.nanobot/config.json ]; then
    echo "⚠️  配置文件不存在，正在初始化..."
    docker run -it -v ~/.nanobot:/root/.nanobot --rm nanobot onboard
    echo ""
    echo "📝 请编辑配置文件添加 API keys："
    echo "   vim ~/.nanobot/config.json"
    echo ""
    read -p "配置完成后按 Enter 继续..."
fi

# 启动容器
echo ""
echo "🚀 正在启动 nanobot gateway (Docker 模式)..."
echo "📱 Telegram bot 已启用"
echo "🌐 Gateway 端口: 18790"
echo "📂 配置目录: ~/.nanobot"
echo "按 Ctrl+C 停止"
echo "================================"
echo ""

# 运行容器
# -v 挂载配置目录
# -p 映射端口
# --rm 容器停止后自动删除
# --name 给容器命名，方便管理
docker run \
    -v ~/.nanobot:/root/.nanobot \
    -p 18790:18790 \
    --rm \
    --name nanobot-gateway \
    nanobot gateway
