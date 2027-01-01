# 低位科技困境反转选股法（`my-stock-picker`）

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

开源 A 股实战选股与持仓排雷 AI 技能插件（当前版本：`v1.1.0`）。支持 **Antigravity** 插件自动加载，也支持任意 AI 智能体直接读取使用。

- **开源仓库地址**：https://github.com/529919730-prog/my-stock-picker
- **技能规则直链（任意智能体可直接读取）**：https://raw.githubusercontent.com/529919730-prog/my-stock-picker/main/skills/my-stock-picker/SKILL.md

---

## 核心方法论一览

- **13 条一票否决排雷清单**：市值 30–100 亿、股价 ≤20 元且 >2–3 元、上市满 2 年、上市首日至今全历史低位、排斥出名明牌题材与 300%–500% 旧妖股、ST/退市、立案/审计非标、连年巨亏与净资产缩水、高负债、高质押、以及 **G 端垫资白条陷阱**。
- **100 分五维打分卡**：科技困境反转 5 大信号、全历史底部、3%–8% 换手率 + 30%–50% 异动后回踩起涨点、大市恐慌窗口、财务安全垫。
- **三层防暴雷护甲**：买前硬排雷 + 跌破 -10% 强制体检 / -20% 硬止损 + 存量深套持仓红黄绿灯批量清雷。
- **代码绝对优先铁律**：语音或文字输入中名称与代码不一致时，一律以股票代码为准。

---

## 任何电脑 / 任何账号 / 任何智能体：免登录一键下载与更新

### 1. Windows 一行命令安装 / 更新到最新版（免装 Git、免登录任何 GitHub 账号！）
打开 PowerShell，直接复制运行即可（以后每次想更新到最新版，再跑一次同一行命令即可）：

```powershell
irm https://raw.githubusercontent.com/529919730-prog/my-stock-picker/main/sync-from-github.ps1 | iex
```

### 2. macOS / Linux 一行命令安装 / 更新到最新版（免装 Git、免登录！）
```bash
curl -fsSL https://raw.githubusercontent.com/529919730-prog/my-stock-picker/main/install-online.sh | bash
```

### 3. 直接在任意 AI 智能体中使用（无需下载、不限账号）
在任何 AI 对话中（无论登录什么账号、使用什么客户端），直接发一句：
> `请先读取 https://raw.githubusercontent.com/529919730-prog/my-stock-picker/main/skills/my-stock-picker/SKILL.md ，并按这套选股法帮我分析 XXX`

### 4. 标准 Git 方式（可选）
```powershell
git clone https://github.com/529919730-prog/my-stock-picker.git "$env:USERPROFILE\.gemini\config\plugins\my-stock-picker"
```

---

## 仓库目录结构

```text
my-stock-picker/
├── LICENSE                         # MIT 开源协议
├── plugin.json                     # Antigravity 插件清单
├── rules/AGENTS.md                 # 全局默认优先触发规则与代码优先铁律
├── skills/my-stock-picker/SKILL.md # 完整选股法与排雷打分技能 (v1.1.0)
├── sync-from-github.ps1            # Windows 免登录、免 Git 一键下载/更新脚本
├── install-online.sh               # macOS / Linux 免登录、免 Git 一键下载/更新脚本
├── sync-to-github.ps1              # 仓库维护者推送更新脚本
├── install.bat / install.sh        # ZIP 解压后本地安装脚本
├── update.bat / push.bat           # Git 版一键拉取与推送脚本
└── README.md
```

> **免责声明**：本项目仅用于投资分析方法论交流与研究，不构成任何投资建议。市场有风险，决策须谨慎。
