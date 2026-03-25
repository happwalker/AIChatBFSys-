@echo off
chcp 65001 >nul
echo.
echo 🚀 FullStack Demo 快速启动脚本 (Windows)
echo ==============================

:: 检查 Docker 是否安装
where docker >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Docker 未安装，请先安装 Docker Desktop
    pause
    exit /b 1
)

where docker-compose >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Docker Compose 未安装
    pause
    exit /b 1
)

echo ✅ Docker 环境检查通过

:: 复制环境配置文件
if not exist backend\.env (
    echo 📋 复制后端环境配置...
    copy backend\.env.example backend\.env
)

:: 停止旧容器
echo.
echo 🛑 停止旧容器...
docker-compose down >nul 2>&1

:: 启动服务
echo.
echo 🚀 启动服务...
docker-compose up -d --build

:: 等待服务启动
echo.
echo ⏳ 等待服务启动...
timeout /t 10 /nobreak >nul

:: 检查服务状态
echo.
echo 📊 服务状态:
docker-compose ps

echo.
echo ✅ 启动完成！
echo.
echo 访问地址:
echo   🌐 前端：http://localhost:5173
echo   🔧 后端 API: http://localhost:8000
echo   📖 API 文档：http://localhost:8000/docs
echo.
echo 查看日志：docker-compose logs -f
echo 停止服务：docker-compose down
echo.
pause
