# AI Agent Skills 分享包（31 個標準 `SKILL.md` 技能）

這是一套整理好的個人 AI Agent Skills，全部採用標準 `SKILL.md` YAML frontmatter 格式，可直接安裝到 **Claude Code**、**Antigravity / Gemini** 以及任何支援 `SKILL.md` 規格的 AI 工具。

---

## 核心工作思維（已內建於 `rules/AGENTS.md` 與 `rules/CLAUDE.md`）

1. **先對齊想法與規格，再寫第一行程式**：需求模糊或改動大時，先討論目標、邊界與介面，避免邊寫邊返工。
2. **把好習慣寫成制度，不靠每次重打 Prompt**：重複提醒 AI 的事寫進路由表或 skill，每次安裝新工具順手登記，讓工作流持續累積。
3. **證據先於宣稱，修 Bug 先抓根因再改**：先重現定位根因 → 補測試 → 做最小精準修改 → 實際跑驗證看輸出才結案。
4. **把 Context 當成最貴的資源在管**：技能按需載入、平常不用的外掛先關閉、大輸出攔截處理、長對話適時壓縮。
5. **守住審美與人味**：前端設計與文案／文章避免公版 AI 模板味，遵循現代 Web 與設計規範、保持自然語氣。
6. **保持隔離習慣與授權邊界**：大改動用 worktree 隔離、合併前過審查與安全檢查；資安與清理工具僅用於自有或獲授權目標。

---

## 快速安裝

### 1. 下載此專案

```bash
git clone https://github.com/mila8584/my-ai-skills.git
cd my-ai-skills
```

### 2. 執行安裝腳本

#### Windows（PowerShell）

```powershell
# 安裝到 Claude Code（~/.claude/skills/）
.\install.ps1 -Target claude

# 安裝到 Claude Code 並一併設定自動觸發路由規則（~/.claude/CLAUDE.md）
.\install.ps1 -Target claude -WithRules

# 安裝到 Antigravity / Gemini（~/.gemini/config/skills/）
.\install.ps1 -Target antigravity -WithRules

# 安裝到 ~/.agents/skills/（通用目錄）
.\install.ps1 -Target agents

# 一次裝到全部位置
.\install.ps1 -Target all -WithRules

# 只裝特定幾個 skills
.\install.ps1 -Target claude -Only humanizer-zh-tw,code-review-and-quality
```

#### macOS / Linux（Bash）

```bash
chmod +x install.sh

# 安裝到 Claude Code
./install.sh --target claude --with-rules

# 安裝到 Antigravity / Gemini
./install.sh --target antigravity --with-rules

# 只裝特定幾個 skills
./install.sh --target claude --only humanizer-zh-tw,code-review-and-quality
```

> 若原本已有 `CLAUDE.md` 或 `AGENTS.md`，安裝腳本加上 `-WithRules` / `--with-rules` 時會先自動備份成 `.bak.<時間戳>` 再覆寫，不會直接蓋掉原本設定。

### 3. 手動安裝（只挑幾個用）

把 `skills/<skill-name>/` 整個資料夾複製到你的工具對應目錄即可：

| 工具 | 全域 Skills 目錄 | 單一專案 Skills 目錄 |
| :--- | :--- | :--- |
| Claude Code | `~/.claude/skills/` | `<project>/.claude/skills/` |
| Antigravity / Gemini | `~/.gemini/config/skills/` | — |
| 通用 Agent Skills | `~/.agents/skills/` | — |

---

## 收錄清單（共 31 個 Skills）

### 軟體開發、架構與品質

| Skill | 說明 |
| :--- | :--- |
| `brainstorming` | 開始寫程式前，先透過結構化討論釐清點子與設計方向 |
| `spec-driven-development` | 新專案或大改動前先產出規格 / PRD |
| `domain-modeling` | 領域模型、術語表（`GLOSSARY.md`）與 ADR 設計 |
| `codebase-design` | 設計深模組（deep modules）與清晰的介面邊界 |
| `improve-codebase-architecture` | 掃描整個 codebase 找出架構深化機會並產出 HTML 報告（需手動讀取 / 呼叫） |
| `graphify` | 分析 codebase 架構、檔案關聯與知識圖譜 |
| `karpathy-guidelines` | 減少常見 LLM 寫程式失誤的行為準則 |
| `using-git-worktrees` | 用 git worktree 隔離功能開發與實作計畫 |
| `test-driven-development` | 先寫失敗的行為測試，再進行實作與重構 |
| `debugging-and-error-recovery` | 系統化的 root-cause 除錯流程 |
| `verification-before-completion` | 宣稱完成／修復前必須先跑驗證並確認結果 |
| `code-review-and-quality` | 合併前的多維度程式碼審查 |
| `security-and-hardening` | OWASP Top Ten、輸入驗證、認證／Session 安全、套件漏洞與隱私合規加固 |
| `api-and-interface-design` | REST / GraphQL API、模組邊界與前後端型別契約設計 |
| `finishing-a-development-branch` | 開發完成且測試通過後的分支整合決策 |
| `webapp-testing` | 使用 Python Playwright 測試本機 Web 應用 |

### 設計、前端與視覺

| Skill | 說明 |
| :--- | :--- |
| `design-taste-frontend` | 網站、Landing Page、Dashboard 的設計與實作指南（含素材，約 114 MB） |
| `ui-ux-pro-max` | 在地 UI/UX 參考資料庫（配色、字型配對、圖表、無障礙檢核） |
| `react-bits` | React 動畫背景、文字揭示、互動卡片與微互動元件 |
| `apple-liquid-glass` | Apple Liquid Glass（iOS 26 / macOS 26）毛玻璃與折射設計語言 |
| `apple-hig-layout` | Apple HIG 介面佈局、安全區域、Size Classes 與響應式規範 |
| `m3-canonical-layouts` | Material Design 3 響應式多欄佈局（List-Detail、Feed、摺疊機適配） |
| `mobile-design` | iOS / Android / PWA 行動端優先 UX、導覽模式、拇指熱區與離線同步 |
| `taste-copywriting` | 自然、不浮誇的網站與 UI 文案撰寫 |
| `diagram-design` | 產出架構圖、流程圖、時序圖、ER 圖、Sankey 等 HTML/SVG/PNG 圖表 |

### 寫作、清理與 Agent 文件

| Skill | 說明 |
| :--- | :--- |
| `humanizer` | 英文文章去 AI 味潤飾 |
| `humanizer-zh-tw` | 繁體中文文章去 AI 味潤飾 |
| `text-watermark-cleaner-zh-tw` | 檢查與清理授權文字中的不可見 Unicode / zero-width 字元與文字型浮水印 |
| `writing-for-agents` | 撰寫給 AI Agent 讀的 `SKILL.md`、`AGENTS.md`、`CLAUDE.md` |

### 資安測試（僅限授權目標）

| Skill | 說明 |
| :--- | :--- |
| `api-security-testing` | REST / GraphQL API 安全測試流程 |
| `sql-injection-testing` | SQL Injection 風險評估與輸入驗證檢查 |

---

## 注意事項

- 本 repo 總容量約 **131 MB**（其中 `design-taste-frontend/assets/` 佔約 103 MB），沒有超過 GitHub 單檔 100 MB 上限，但首次 `git clone` 可能需要一點時間。
- 資安測試類（`api-security-testing`、`sql-injection-testing`）與浮水印清理（`text-watermark-cleaner-zh-tw`）僅適用於**你自己擁有或獲明確授權**的系統與內容。
- 各個 skill 若包含第三方素材或程式碼，請依其子目錄內的授權條款（`LICENSE`）使用。
