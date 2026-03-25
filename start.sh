#!/bin/bash

echo "🚀 FullStack Demo 快速启动脚本"
echo "=============================="

# 检查 Docker 是否安装
if ! command -v docker &> /dev/null; then
    echo "❌ Docker 未安装，请先安装 Docker"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose 未安装，请先安装 Docker Compose"
    exit 1
fi

echo "✅ Docker 环境检查通过"

# 复制环境配置文件
if [ ! -f backend/.env ]; then
    echo "📋 复制后端环境配置..."
    cp backend/.env.example backend/.env
fi

# 停止旧容器
echo "🛑 停止旧容器..."
docker-compose down > /dev/null 2>&1

# 启动服务
echo "🚀 启动服务..."
docker-compose up -d --build

# 等待服务启动
echo "⏳ 等待服务启动..."
sleep 10

# 检查服务状态
echo ""
echo "📊 服务状态:"
docker-compose ps

echo ""
echo "✅ 启动完成！"
echo ""
echo "访问地址:"
echo "  🌐 前端：http://localhost:5173"
echo "  🔧 后端 API: http://localhost:8000"
echo "  📖 API 文档：http://localhost:8000/docs"
echo ""
echo "查看日志：docker-compose logs -f"
echo "停止服务：docker-compose down"
