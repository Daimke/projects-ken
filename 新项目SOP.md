# 🚀 新项目 SOP（标准操作流程）

> 每创建一个新项目，必须严格按此流程执行。
> **不允许跳过任何步骤，不允许将文件放到项目文件夹以外。**

---

## 📋 前置检查

在开始之前，确认：

- [ ] 已阅读 `CODEX_WORKSPACE.md`，了解工作区规则
- [ ] 已阅读 `WISDOM_LOG.md`，查看是否有类似项目的踩坑记录
- [ ] 确认下一个项目编号（从项目列表获取）
- [ ] 确认项目名称（英文小写，连字符分隔）

---

## 📐 命名规范

### 项目文件夹命名

```
projects/proj-NNN-项目名/
```

| 规则 | 说明 | 示例 |
|------|------|------|
| 固定前缀 | 必须是 `proj-` | `proj-` |
| 三位编号 | 从 001 开始递增，补零 | `001`, `042` |
| 分隔符 | 固定连字符 `-` | `-` |
| 项目名 | 英文小写，连字符分隔，简短清晰 | `blog-api`, `data-dashboard` |

**正确示例：**
- `projects/proj-001-hello-world/`
- `projects/proj-042-image-processor/`

**错误示例：**
- ❌ `projects/my-project/`（缺编号）
- ❌ `projects/proj-1-hello/`（编号不是三位数）
- ❌ `projects/proj-001_HelloWorld/`（用了下划线和大写）
- ❌ `hello-world/`（不在 projects 目录下）

### 编号管理

1. 查看 `CODEX_WORKSPACE.md` 中的「项目列表」
2. 找到最大编号 N
3. 新项目使用 `proj-(N+1)项目名/`
4. 创建后在列表中登记

---

## 🔧 标准流程

### 第一步：创建项目文件夹

```bash
# 1. 确定下一个编号和项目名
# 例如：proj-001-hello-world

# 2. 创建项目目录
mkdir -p /Users/ken/codexprojects/projects/proj-NNN-项目名

# 3. 进入项目目录
cd /Users/ken/codexprojects/projects/proj-NNN-项目名
```

### 第二步：初始化 Git 仓库

```bash
git init
```

### 第三步：复制基础配置文件

将模板目录中的配置文件复制到项目根目录：

| 文件 | 来源 | 说明 |
|------|------|------|
| `.gitignore` | 模板根目录 | Git 忽略规则 |
| `.editorconfig` | 模板根目录 | 编辑器配置 |
| `.prettierrc` | 模板根目录 | 代码格式配置 |
| `.env.example` | 模板根目录 | 环境变量模板 |
| `commitlint.config.js` | 模板根目录 | 提交信息规范 |
| `LICENSE` | 模板根目录 | MIT 许可证 |
| `CONTRIBUTING.md` | 模板根目录 | 贡献指南 |
| `README_TEMPLATE.md` | 模板根目录 | README 模板 |

### 第四步：复制项目初始化脚本

```bash
cp /Users/ken/codexprojects/init-project.sh .
```

### 第五步：创建项目目录结构

```bash
mkdir -p src/{controllers,models,routes,services,middleware,utils,config}
mkdir -p tests/{unit,integration}
mkdir -p docs/{api,guides}
mkdir -p scripts
```

### 第六步：创建语言特定文件

**Node.js 项目：**
```bash
cat > package.json << 'PKGJSON'
{
  "name": "项目名",
  "version": "1.0.0",
  "description": "项目描述",
  "main": "src/index.js",
  "scripts": {
    "dev": "node --watch src/index.js",
    "start": "node src/index.js",
    "build": "echo 'Build command'",
    "test": "jest",
    "lint": "eslint src/",
    "format": "prettier --write 'src/**/*.js'"
  },
  "dependencies": {},
  "devDependencies": {},
  "engines": { "node": ">=20.0.0" },
  "license": "MIT"
}
PKGJSON
npm install
```

**Python 项目：**
```bash
cat > requirements.txt << 'REQ'
# 依赖列表
REQ
pip install -r requirements.txt
```

### 第七步：创建 README.md

从 `README_TEMPLATE.md` 创建，并填写实际内容。

### 第八步：创建 .env

```bash
cp .env.example .env
```

### 第九步：初始提交

```bash
git add .
git commit -m "init: 项目模板初始化"
```

### 第十步：更新工作台

在 `CODEX_WORKSPACE.md` 的项目列表中登记：

| 编号 | 项目名 | 路径 | 语言 | 状态 | 创建日期 |
|------|--------|------|------|------|----------|
| NNN | 项目名 | `projects/proj-NNN-项目名/` | node/python | 进行中 | YYYY-MM-DD |

---

## ✅ 完成检查清单

项目创建完成后，逐项确认：

- [ ] 项目文件夹在 `projects/proj-NNN-项目名/` 下
- [ ] 文件夹命名符合 `proj-NNN-项目名` 规范
- [ ] 已初始化 Git 仓库
- [ ] `.gitignore` 已就位
- [ ] `.editorconfig` 已就位
- [ ] `.prettierrc` 已就位
- [ ] `.env.example` 已复制为 `.env`
- [ ] `commitlint.config.js` 已就位
- [ ] `package.json` / `requirements.txt` 已创建
- [ ] `src/`, `tests/`, `docs/`, `scripts/` 目录已创建
- [ ] `README.md` 已创建并填写内容
- [ ] 已执行初始 Git 提交
- [ ] `CODEX_WORKSPACE.md` 项目列表已更新
- [ ] 项目内没有文件散落到项目文件夹以外

---

## 🚫 绝对禁止

- ❌ 在项目外创建任何文件
- ❌ 将项目文件存放到其他位置
- ❌ 跳过任何步骤
- ❌ 使用不符合命名规范的文件夹名
- ❌ 将多个项目放在同一个文件夹下
- ❌ 在根目录创建临时文件或缓存

---

## 📝 变更说明

- 本 SOP 由 Codex 维护，用户审核后更新
- 流程变更需同时更新 `CODEX_WORKSPACE.md`
- 每次执行 SOP 后如有改进，记录到 `WISDOM_LOG.md`
