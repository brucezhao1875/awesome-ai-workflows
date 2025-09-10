# Awesome AI Workflows

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub stars](https://img.shields.io/github/stars/bruecezhao1875/awesome-ai-workflows?style=social)](https://github.com/bruecezhao1875/awesome-ai-workflows)

一个为各种 AI 辅助任务设计的工作流程模板系统，目前包含开发工作流，未来将扩展到写作、学习等多个领域。

## ✨ 特性

### 🔧 开发工作流（当前）
- 🎯 **四阶段方法论**：产品分析 → 技术设计 → 实现计划 → 代码生成
- 📁 **完全封装**：所有工作流文件集中在 `.dev/` 目录，不污染项目根目录
- 🔧 **即用即配**：交互式初始化，快速适配新项目
- 📋 **模板化**：可复用的阶段模板，支持变量替换
- 🔄 **自动备份**：阶段切换时自动创建备份文件
- 🚀 **AI 优化**：自动在项目根目录创建指令文件供 AI 读取

### 🚀 未来扩展
- 📝 **写作工作流**：文章创作、内容规划、编辑流程
- 🎓 **学习工作流**：知识管理、课程设计、技能提升
- 🔄 **多平台支持**：Claude Code、Cursor、Gemini 等多个 AI 平台

## 🚀 快速开始

### 方式一：直接复制

```bash
# 复制开发工作流到你的项目
cp -r path/to/awesome-ai-workflows/.dev/ your-project/
cd your-project

# 初始化项目
./.dev/scripts/init_project.sh

# 开始第一个阶段
./.dev/scripts/set_stage.sh 1
```

### 方式二：使用安装脚本

```bash
# 下载并运行安装脚本
curl -sSL https://raw.githubusercontent.com/bruecezhao1875/awesome-ai-workflows/main/install.sh | bash
```

### 方式三：Git Clone

```bash
git clone https://github.com/bruecezhao1875/awesome-ai-workflows.git
cd awesome-ai-workflows
cp -r .dev/ path/to/your-project/
```

## 📋 工作流程

### 阶段概览

1. **📝 产品分析** - 分析需求，定义范围，确定 MVP
2. **🎨 技术设计** - 架构设计，技术选型，API 定义
3. **📋 实现计划** - 任务分解，优先级排序，项目规划
4. **💻 代码生成** - 编写代码，单元测试，代码审查

### 使用示例

```bash
# 查看当前状态
./.dev/scripts/show_stage.sh

# 切换到产品分析阶段
./.dev/scripts/set_stage.sh 1

# 切换到技术设计阶段
./.dev/scripts/set_stage.sh 2

# 切换到实现计划阶段
./.dev/scripts/set_stage.sh 3

# 切换到代码生成阶段
./.dev/scripts/set_stage.sh 4
```

## 📁 目录结构

```
.dev/                          # 开发工作流目录
├── config/                    # 配置文件
│   ├── project-config.json    # 项目特定配置
│   └── template-config.json   # 模板配置
├── templates/                 # 模板文件
│   ├── CORE_RULES.md         # 核心工作规则
│   └── stages/               # 阶段模板
│       ├── 01_product_analysis.template.md
│       ├── 02_technical_design.template.md
│       ├── 03_implementation_plan.template.md
│       └── 04_code_generation.template.md
├── scripts/                   # 管理脚本
│   ├── init_project.sh       # 项目初始化
│   ├── set_stage.sh          # 阶段切换
│   └── show_stage.sh         # 阶段查看
├── backups/                   # 备份目录
├── .current_stage            # 当前阶段跟踪
└── CLAUDE.md                 # 当前活动阶段指令

CLAUDE.md                     # 项目根目录（供 Claude 读取）
```

## ⚙️ 配置说明

### 项目初始化配置

运行 `./.dev/scripts/init_project.sh` 时，你需要提供以下信息：

- **项目名称** - 你的项目名称
- **参考产品** - 参考的产品或服务
- **产品描述** - 产品的简要描述
- **产品类型** - web/app/api/tool
- **目标用户** - 目标用户群体
- **项目目标** - 项目的核心目标
- **技术栈偏好** - 偏好的技术栈

### 配置文件示例

```json
{
  "project_name": "VoiceScribe",
  "reference_product": "WriteVoice",
  "product_description": "一款通过语音识别提高工作效率的产品",
  "product_type": "web application",
  "target_users": "开发者、内容创作者",
  "project_goal": "通过高质量的开源贡献来提升个人影响力",
  "tech_stack": "React, Node.js, PostgreSQL",
  "created_date": "2024-01-01",
  "initialized": true
}
```

## 🎯 适用场景

### 📦 开发工作流（当前可用）
- **新产品开发**：从概念到产品的完整开发流程
- **Web 应用开发**：前端、后端、全栈项目
- **移动应用开发**：React Native、Flutter、原生应用
- **API 服务开发**：RESTful API、微服务架构
- **开源项目**：标准化的开源项目管理
- **团队协作**：统一的工作流程和文档标准

### 🚀 未来工作流（规划中）
- **📝 写作工作流**：文章创作、博客管理、内容策划
- **🎓 学习工作流**：技能学习、知识管理、课程设计
- **📊 数据分析工作流**：数据处理、分析报告、可视化
- **🎨 设计工作流**：UI/UX 设计、原型制作、设计系统

特别适合使用 **Claude Code**、**Cursor** 和其他 AI 工具的用户！

## 🛠️ 自定义

### 添加新阶段

1. 在 `.dev/templates/stages/` 创建新的模板文件
2. 更新 `.dev/config/template-config.json`
3. 修改 `.dev/scripts/set_stage.sh` 支持新阶段

### 修改模板

1. 编辑 `.dev/templates/stages/` 中的 `.template.md` 文件
2. 使用 `{{VARIABLE}}` 格式定义可替换变量
3. 重新运行 `init_project.sh` 应用更改

### 自定义核心规则

编辑 `.dev/templates/CORE_RULES.md` 来定义你的工作守则。

## 📝 示例配置

查看 `examples/` 目录中的预设配置：

- `web-app.json` - Web 应用项目配置
- `mobile-app.json` - 移动应用项目配置
- `api-service.json` - API 服务项目配置

## 🤝 贡献

欢迎贡献！请查看 [CONTRIBUTING.md](CONTRIBUTING.md) 了解如何参与项目开发。

## 📄 许可证

本项目采用 MIT 许可证。查看 [LICENSE](LICENSE) 了解详情。

## 🙏 致谢

- 感谢所有贡献者和使用者
- 基于最佳软件工程实践设计
- 为 Claude Code 和 Cursor 优化工作流程

## 📞 支持

- 📧 Email: your.email@example.com
- 💬 Issues: [GitHub Issues](https://github.com/bruecezhao1875/awesome-ai-workflows/issues)
- 📖 Docs: [Wiki](https://github.com/bruecezhao1875/awesome-ai-workflows/wiki)

---

⭐ 如果这个项目对你有帮助，请给它一个星标！