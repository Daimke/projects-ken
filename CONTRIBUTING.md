# 贡献指南

感谢你的贡献！在提交 Issue 或 PR 之前，请阅读以下内容。

## 开发流程

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feat/amazing-feature`)
3. 提交更改 (`git commit -m 'feat: 添加新功能'`)
4. 推送到分支 (`git push origin feat/amazing-feature`)
5. 提交 Pull Request

## 提交规范

遵循 [Conventional Commits](https://www.conventionalcommits.org/)：

```
type(scope): subject

body

footer
```

**Type 类型：** `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`

## 代码风格

- 使用 Prettier 格式化代码
- 提交前运行 `npm run lint` 和 `npm test`
- 保持 PR 聚焦，避免混合多个无关改动

## 提交 PR

- 填写 PR 模板
- 关联相关 Issue
- 确保 CI 通过
