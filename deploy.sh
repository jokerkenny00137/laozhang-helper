#!/bin/bash
# 老张工艺助手 - 通用部署脚本
# 本脚本不包含任何密钥；对话功能为本地演示，无需外部 API。

set -e

PROJECT_DIR="/opt/laozhang-helper"

echo "=== 老张工艺助手部署 ==="

if ! command -v docker >/dev/null 2>&1; then
    echo "请先安装 Docker 后再运行本脚本。"
    exit 1
fi

if ! command -v docker-compose >/dev/null 2>&1; then
    echo "请先安装 Docker Compose 后再运行本脚本。"
    exit 1
fi

mkdir -p "$PROJECT_DIR/uploads/images"
chmod -R 755 "$PROJECT_DIR"

if [ ! -f "$PROJECT_DIR/docker-compose.yml" ]; then
    echo "未找到 $PROJECT_DIR/docker-compose.yml，请先将项目文件上传到该目录。"
    exit 1
fi

cd "$PROJECT_DIR"
docker-compose down 2>/dev/null || true
docker-compose up -d

echo ""
echo "=== 部署完成 ==="
docker-compose ps
echo ""
echo "如需查看日志：docker-compose logs -f"
