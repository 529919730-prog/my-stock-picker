# 低位科技困境反转选股法（`my-stock-picker`）

个人专属 Antigravity 选股与持仓排雷插件（当前版本：`v1.1.0`）。

- **GitHub 私有仓库**：`https://github.com/529919730-prog/my-stock-picker`

## 核心功能

- **13 条一票否决排雷清单**：市值 30–100 亿、股价 ≤20 元且 >2–3 元、上市满 2 年、全历史低位、排斥出名明牌题材与 300%–500% 旧妖股、ST/退市、立案/审计非标、连年巨亏与净资产缩水、高负债、高质押、以及 **G 端垫资白条陷阱**。
- **100 分五维打分卡**：科技困境反转 5 大信号、全历史底部、3%–8% 换手率 + 30%–50% 异动后回踩起涨点、大市恐慌窗口、财务安全垫。
- **三层防暴雷护甲**：买前硬排雷 + 跌破 -10% 强制体检/-20% 硬止损 + 存量深套持仓红黄绿灯批量清雷。
- **默认优先规则**：股票名称与代码不一致时一律以股票代码为准；选股/分析个股时先跑本技能，需要深挖时按需叠加 `ai-berkshire` 四大师深度分析。

---

## 在任何新电脑上下载与持续更新（2 种方式任选）

### 方式一：免装 Git（推荐 · 搭配 Antigravity 官方 GitHub 插件）
1. 在新电脑的 Antigravity 中添加并登录官方 **GitHub 插件**（同一账号 `529919730-prog`）；
2. 直接对 Antigravity 说一句：
   - **首次安装 / 拉取最新版**：`从我的 GitHub 私有仓库 529919730-prog/my-stock-picker 同步最新版选股技能到本机`
   - **升级后推送云端**：`把本机修改后的 my-stock-picker 选股技能推送更新到 GitHub`
3. 也可直接运行目录内的免 Git 脚本：`sync-from-github.ps1`（拉取最新） / `sync-to-github.ps1`（推送最新）。

### 方式二：标准 Git 方式（适合已安装 Git 的电脑）
```powershell
# 首次克隆直接到插件真实运行目录（Windows PowerShell）
git clone https://github.com/529919730-prog/my-stock-picker.git "$env:USERPROFILE\.gemini\config\plugins\my-stock-picker"
```
后续更新直接双击 `update.bat`（拉取最新）或 `push.bat`（推送最新）。
也可网页 `Code → Download ZIP` 解压后双击 `install.bat`（macOS/Linux 运行 `bash install.sh`）。

## 目录结构

```text
my-stock-picker/
├── plugin.json                     # 插件清单
├── rules/AGENTS.md                 # 全局默认优先触发规则与代码优先铁律
├── skills/my-stock-picker/SKILL.md # 完整选股法与排雷打分技能 (v1.1.0)
├── sync-from-github.ps1            # 免装 Git 一键拉取最新版脚本
├── sync-to-github.ps1              # 免装 Git 一键推送最新版脚本
├── install.bat / install.sh        # ZIP 解压后一键安装脚本
├── update.bat / push.bat           # Git 版一键拉取与推送脚本
└── README.md
```
