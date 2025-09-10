# Contributing to Awesome AI Workflows

感谢你为 Awesome AI Workflows 做出贡献！我们欢迎任何形式的贡献，包括但不限于：

- 🐛 报告 Bug
- ✨ 提出新功能
- 📚 改进文档
- 💻 提交代码
- 🎨 设计改进

## 🤝 如何贡献

### 1. 报告 Bug

如果你发现了 Bug，请通过 [GitHub Issues](https://github.com/bruecezhao1875/awesome-ai-workflows/issues) 提交问题报告。

**好的 Bug 报告应该包含：**
- 清晰的标题
- 详细的问题描述
- 复现步骤
- 期望的行为
- 实际的行为
- 环境信息（操作系统、Shell 版本等）

### 2. 提出新功能

有新功能的想法？太棒了！请通过 [GitHub Issues](https://github.com/bruecezhao1875/awesome-ai-workflows/issues) 提交功能请求。

**好的功能请求应该包含：**
- 功能的详细描述
- 为什么这个功能有用
- 可能的实现方案
- 使用示例

### 3. 提交代码

我们欢迎直接的代码贡献！请按照以下步骤：

#### 开发流程

1. **Fork 项目**
   ```bash
   # Fork 项目到你的 GitHub 账户
   # 然后克隆到本地
   git clone https://github.com/bruecezhao1875/awesome-ai-workflows.git
   cd awesome-ai-workflows
   ```

2. **创建功能分支**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **进行开发**
   - 遵循现有的代码风格
   - 确保代码有适当的注释
   - 测试你的更改

4. **提交更改**
   ```bash
   git add .
   git commit -m "Add your feature description"
   ```

5. **推送分支**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **创建 Pull Request**
   - 在 GitHub 上创建 PR
   - 详细描述你的更改
   - 引用相关的问题编号

### 4. 改进文档

文档是项目的重要组成部分！你可以：
- 修正错误
- 添加更多示例
- 改进说明的清晰度
- 翻译文档到其他语言

## 📋 代码标准

### Shell 脚本规范

- 使用 `#!/bin/bash` 作为 shebang
- 使用 `set -e` 确保错误时退出
- 变量名使用大写字母和下划线
- 函数名使用小写字母和下划线
- 添加适当的注释
- 使用有意义的错误消息

### Markdown 文档规范

- 使用标准的 Markdown 语法
- 标题层级清晰
- 代码块使用语法高亮
- 链接使用相对路径

### 模板文件规范

- 使用 `{{VARIABLE}}` 格式的占位符
- 保持模板的通用性
- 提供清晰的示例

## 🧪 测试

在提交 PR 之前，请确保：

1. **脚本测试**
   ```bash
   # 测试初始化脚本
   chmod +x .pw/scripts/*.sh
   ./pw/scripts/init_project.sh
   
   # 测试阶段切换
   ./pw/scripts/set_stage.sh 1
   ./pw/scripts/show_stage.sh
   ```

2. **模板测试**
   - 确保所有模板文件有效
   - 测试变量替换功能
   - 验证生成的文件格式正确

3. **文档测试**
   - 确保所有链接有效
   - 验证代码示例正确
   - 检查拼写和语法

## 📝 提交信息规范

使用清晰的提交信息格式：

```
类型(范围): 简短描述

详细描述（可选）

相关问题：#issue-number
```

**类型包括：**
- `feat`: 新功能
- `fix`: Bug 修复
- `docs`: 文档更改
- `style`: 代码格式化
- `refactor`: 代码重构
- `test`: 测试相关
- `chore`: 构建或辅助工具的变动

**示例：**
```
feat scripts: add error handling for missing config files

Added comprehensive error handling for cases where config files
are missing or corrupted. Includes user-friendly error messages
and graceful degradation.

Fixes #123
```

## 🎯 项目目标

我们的目标是创建一个：

- ✅ **易于使用**的工作流程模板
- ✅ **高度可配置**的模板系统
- ✅ **文档完善**的开源项目
- ✅ **社区驱动**的持续改进

## 🤝 社区行为准则

请尊重所有项目参与者，保持专业和友好的交流环境。不允许：

- 人身攻击或侮辱性言论
- 歧视性语言
- 垃圾邮件或无关内容
- 侵犯版权的行为

## 📞 联系方式

- GitHub Issues: [项目问题](https://github.com/bruecezhao1875/awesome-ai-workflows/issues)
- Email: your.email@example.com
- Discussions: [GitHub Discussions](https://github.com/bruecezhao1875/awesome-ai-workflows/discussions)

## 🙏 致谢

感谢所有贡献者的时间和努力！你的贡献让这个项目变得更好。

---

**Happy Contributing! 🎉**