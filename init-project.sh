#!/bin/bash
# 项目初始化脚本
# 用法: ./init-project.sh <项目名> [node|python]

set -e

PROJECT_NAME="${1:?用法: ./init-project.sh <项目名> [node|python]}"
TARGET_DIR="$PROJECT_NAME"
LANG="${2:-node}"  # 默认 node

if [ -d "$TARGET_DIR" ]; then
  echo "❌ 目录 '$TARGET_DIR' 已存在"
  exit 1
fi

echo "📦 正在创建项目: $PROJECT_NAME ($LANG)"

# 创建项目目录
mkdir -p "$TARGET_DIR"
cd "$TARGET_DIR"

# 初始化 Git
git init

# 复制基础配置文件
cp /Users/ken/codexprojects/.gitignore .
cp /Users/ken/codexprojects/.editorconfig .
cp /Users/ken/codexprojects/.prettierrc .
cp /Users/ken/codexprojects/.env.example .
cp /Users/ken/codexprojects/README_TEMPLATE.md README.md
cp /Users/ken/codexprojects/commitlint.config.js .

# 创建语言特定的文件
if [ "$LANG" = "node" ]; then
  mkdir -p src/{controllers,models,routes,services,middleware,utils,config}
  mkdir -p tests/{unit,integration}
  mkdir -p docs/{api,guides}
  mkdir -p scripts

  cat > package.json << 'PKGJSON'
{
  "name": "project-name",
  "version": "1.0.0",
  "description": "项目描述",
  "main": "src/index.js",
  "scripts": {
    "dev": "node --watch src/index.js",
    "start": "node src/index.js",
    "build": "echo 'Build command'",
    "test": "jest",
    "test:watch": "jest --watch",
    "lint": "eslint src/",
    "format": "prettier --write 'src/**/*.js'",
    "commit": "commitizen commit"
  },
  "dependencies": {},
  "devDependencies": {},
  "engines": {
    "node": ">=20.0.0"
  },
  "license": "MIT"
}
PKGJSON

elif [ "$LANG" = "python" ]; then
  mkdir -p src/{controllers,models,routes,services,middleware,utils,config}
  mkdir -p tests
  mkdir -p docs/{api,guides}
  mkdir -p scripts

  cat > requirements.txt << 'REQ'
# 依赖列表
# flask==3.0.0
# psycopg2-binary==2.9.9
REQ

  cat > setup.py << 'SETUP'
from setuptools import setup, find_packages

setup(
    name="project-name",
    version="1.0.0",
    description="项目描述",
    packages=find_packages(),
    python_requires=">=3.9",
    install_requires=[],
    dev_requires=[
        "pytest",
        "black",
        "flake8",
    ],
)
SETUP

  touch src/__init__.py tests/__init__.py
fi

# 提交初始版本
git add .
git commit -m "init: 项目模板初始化 ($LANG)"

echo ""
echo "✅ 项目 '$PROJECT_NAME' 创建完成！"
echo "   路径: $TARGET_DIR"
echo "   语言: $LANG"
echo "   下一步: cd $TARGET_DIR && npm install  # 或 pip install -r requirements.txt"
