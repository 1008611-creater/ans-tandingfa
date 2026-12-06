<p align="right">
  <strong>简体中文</strong> · <a href="./README.en.md">English</a>
</p>

<p align="center">
  <img src="./assets/hero-banner.jpg" width="100%" alt="ANS PeakFirst (ANS 探顶法) — 用 1 套正向工作法把 AI 从 60 分均值逼到 9.5 分">
</p>

# ANS 探顶法（ANS PeakFirst · V3.2）

<p align="left">
  <a href="https://github.com/1008611-creater/ans-tandingfa/actions/workflows/ci.yml"><img src="https://github.com/1008611-creater/ans-tandingfa/actions/workflows/ci.yml/badge.svg" alt="Verify CI"></a>
  <a href="https://1008611-creater.github.io/ans-tandingfa/"><img src="https://img.shields.io/badge/在线体验页-1秒复制提示词-FF5722" alt="Live Playground"></a>
  <a href="./skills/ans-peakfirst/SKILL.md"><img src="https://img.shields.io/badge/SKILL.md-%E2%89%A4%206%20KB-15803D" alt="Skill <= 6 KB"></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-111318" alt="MIT License"></a>
</p>

**别再往提示词里堆 20 条严禁了：用 1 套正向工作法，把 AI 从 60 分均值逼到 9.5 分。**

**ANS 探顶法（ANS PeakFirst）** 是由 **ANS (AI Never Stops)** 开源的一套极简正向提示词与 Agent 工作流。它通过「先刹车锁买单人 → 实查外部真顶流 → 500 字拍板选路 → 干净重写 → 独立零前史盲审」把人类最值钱的判别力与大模型的执行力精准解耦。MIT 协议开源，适用于 Claude Code、Antigravity、Codex CLI、Cursor 以及任意网页聊天框。

**快速跳转：** [在线 1 秒复制页（手机/微信友好）](https://1008611-creater.github.io/ans-tandingfa/) · [10 秒直接复制](#快速开始一10-秒直接复制使用v32-正向纯净版) · [1 行零克隆安装](#快速开始二1-行命令零克隆安装支持-5-端--claude-原生插件) · [前后实测对比](#为什么它有效反制大模型的-5-条结构性弱点) · [四阶段架构](#四阶段工作流谋干分离--干净重写--零前史盲审) · [37 小时实测数据](#37-小时真实生产实测数据)

---

## 快速开始（一）：10 秒直接复制使用（V3.2 正向纯净版）

不想装任何脚本？直接复制下面这段完整提示词，粘贴到任意对话（Claude / ChatGPT / Gemini / Cursor / Codex 皆可），前面可以顺手加 1 句你对当前成品的吐槽：

```text
先只做调研和出方案，等我选完再动手改文件。内部思考和调研往最深处挖透，呈给我的内容分成上下两区：

【上半部分 · 拍板区（500 字左右，像当面聊天一样说完整好懂的大白话，15 秒能看懂选路）】
1）锁买单人 + 查顶流 + 说实话（最多 3 句话）：先帮我看看思路有没有盲区，先明确「谁拍板、谁掏钱、吃哪一套」（信息不够就先标「假设买单人=X，不对随时改」，太模糊就先只问我 1 句买单人）；再按他的胃口去实查 1–2 个对应顶流的真图或真源码（实事求是，查到啥说啥）；最后 1 句按外部 10 分标准报真实水平（素材或模型到顶直接喊停）。
2）给 3 个方向短卡（每张 2–3 句大白话，说清：借谁的招、为什么能涨分、要守住什么底线、怎么验货、能不能 1+2 并行）：
- 方向 1（推荐 · 直接拉高上限的破局做法）
- 方向 2（跨界或零包袱换轨，直冲 9.5+）
- 方向 3（发客户收钱 / 验货 / 止损；如果当前已有 8.5 分且超过两天没发给真客户或公域，直接告诉我今天发给谁、怎么收钱或拿真反馈）

---

【下半部分 · 配套可复制提示词（画一条分隔线放在最下面，不占上面字数）】
对应上面 3 个方向，各附 1 段放进代码块里、复制就能直接发给新窗口 / Claude Code / Codex / Antigravity / ChatGPT 干活的完整提示词（把刚锁定的买单人口味、真参照、底线和验货标准全带齐）。

【我回 1/2/3 或 1+2 后的干活标准】
如果连两轮还不满意或旧底子拖后腿，直接另起新目录或新路由从零重写一版再对照替换；大活交给干净子代理（或提醒我新开干净窗口）只带目标和真参照去干；干完真机实测，再请独立零前史子代理（没有就提醒我开新窗）挑出最丑 3 处修完再交，汇报时列出「原毛病 → 改后实测」3 条证据；我顺手提的新口味，干完自动 1 行记进 ./taste-log.md。
```

> **纯网页聊天框用法**：在网页版 ChatGPT / Claude / Gemini 里无本地文件与子代理工具时，直接让 AI 额外输出「可复制到新空白窗口的盲审提示词」和「1 行 `taste-log.md` 记录」手动粘贴即可。
>
> **0.5 秒提速小技巧（29:0 实测结论）**：37 小时实测里，聊天框顺手粘贴 29 次、侧边栏插件 0 次。直接在系统「键盘 → 文本替换」里把上面全文绑成 3 字母短码 **`xby`**（取「下一步」拼音首字母，不与日常词冲突），以后敲 `xby + 空格` 0.5 秒出全文。完整独立版及常驻规则见 [`prompts/ans-peakfirst-v3.2.zh.md`](./prompts/ans-peakfirst-v3.2.zh.md)（英文版见 [`prompts/ans-peakfirst-v3.2.en.md`](./prompts/ans-peakfirst-v3.2.en.md)）。

<p align="center">
  <img src="./assets/shortcut-xby.jpg" width="100%" alt="X B Y + 空格：用系统文本替换 0.5 秒呼出 ANS 探顶法完整提示词">
  <br>
  <sub><em>用系统自带「文本替换」绑定 <code>xby + Space</code>，在任意聊天框 0.5 秒呼出全套正向标准。</em></sub>
</p>

---

## 快速开始（二）：1 行命令零克隆安装（支持 5 端 + Claude 原生插件）

安装后，在 Claude Code、Antigravity、Codex CLI、Cursor 中直接说 **`下一步最优`**（或英文 `PeakFirst` / `Next best move`）即可触发 V3.2 标准。

### 方式 A · Claude Code 原生插件市场（推荐）

```text
/plugin marketplace add 1008611-creater/ans-tandingfa
/plugin install ans-peakfirst@ans-tandingfa
```

### 方式 B · 零克隆 1 行安装（macOS / Linux / Windows）

```bash
# macOS / Linux（自动探测已装工具，默认安全复制）
curl -fsSL https://raw.githubusercontent.com/1008611-creater/ans-tandingfa/main/install.sh | bash -s -- --all
```

```powershell
# Windows PowerShell（自动探测已装工具，默认安全复制）
irm https://raw.githubusercontent.com/1008611-creater/ans-tandingfa/main/install.ps1 | iex
```

```bash
# 或使用 Agent Skills CLI（Claude Code / Codex / Cursor 通用）
npx skills add 1008611-creater/ans-tandingfa
```

### 方式 C · 本地克隆自定义安装（可选软链 / 预览 / 卸载）

```bash
git clone https://github.com/1008611-creater/ans-tandingfa.git
cd ans-tandingfa
./install.sh --claude --agents      # 只装 Claude Code 与 Agent Skills (~/.agents)
./install.sh --force-all            # 无条件写入全部 5 个客户端目录
./install.sh --all --link           # 改用软链接（需保留本地仓库目录）
./install.sh --all --dry-run        # 仅预览，不改动任何文件
./install.sh --all --uninstall      # 一键干净卸载（软链/Junction 仅解绑不删源码）
```

> **常驻规则 & Cursor 规则**：想要每轮自动生效可直接复制约 `1 KB` 的常驻精简版 [`prompts/always-on-snippet.md`](./prompts/always-on-snippet.md) 到 `CLAUDE.md` / `AGENTS.md` / `GEMINI.md`；Cursor 用户也可直接复用 [`.cursor/rules/ans-peakfirst.mdc`](./.cursor/rules/ans-peakfirst.mdc)。Windows PowerShell 支持 `-All`、`-ForceAll`、`-Claude`、`-Antigravity`、`-Codex`、`-Agents`、`-Cursor`、`-Link`、`-DryRun`、`-Uninstall`（所有 Junction 卸载均在 GitHub Actions 真 Windows 环境下自动回归验证）。

### 安装脚本会修改你机器上的什么？

零后台常驻进程、零依赖包、零联网上报：
- 仅将 `skills/ans-peakfirst/` 复制（或经 `--link`/`-Link` 链接）到你选中或检测到的标准 Skill 目录：
  - Claude Code：`$HOME/.claude/skills/ans-peakfirst`
  - Antigravity：`$HOME/.gemini/config/skills/ans-peakfirst`
  - Codex CLI：`$HOME/.codex/skills/ans-peakfirst`
  - Agent Skills 标准：`$HOME/.agents/skills/ans-peakfirst`
  - Cursor：`$HOME/.cursor/skills/ans-peakfirst`
- 可选：把 [`examples/taste-log.example.md`](./examples/taste-log.example.md) 复制到你的项目根目录改名为 `taste-log.md`，开始积累个人品味账本。

---

## 为什么它有效：反制大模型的 5 条结构性弱点

<p align="center">
  <img src="./assets/stilllife-contrast.jpg" width="100%" alt="左：20 条负向严禁与黄铜发报机缠死纸卷；右：1 套正向标准与水晶棱镜精准聚焦">
  <br>
  <sub><em>左：满屏「严禁/不准」与死字数把模型逼成电报机 · 右：腾空桌面后用 1 套正向清晰标准直锁 9.5+。</em></sub>
</p>

<details>
  <summary>展开查看：37 小时实测前后对比数据图（瑞士网格版）</summary>
  <p align="center">
    <img src="./assets/before-after.png" width="100%" alt="旧法 45 字加密电报体 vs ANS 探顶法 V3.2 正向上下分区实测对比">
  </p>
</details>

绝大多数人用 AI 做不出 9 分成品，不是模型不够强，而是写法顺着大模型的 5 个天然惯性一路滑进了 60 分均值区。ANS 探顶法的每一句都对应一条硬机制：

| # | 大模型的结构性弱点 | 常见翻车现象 | ANS 探顶法的正向破法 |
|---|---|---|---|
| **1** | **平均数引力**<br>模型默认采样海量语料的 60 分均值 | 堆 20 条“严禁丑/严禁敷衍”，结果模型怕踩雷反而缩回平庸安全区 | **先锁买单人 + 实查 1–2 个垂类真顶流**（真图或真源码），用 9.5 分真品直接重写采样起点 |
| **2** | **先写后想的惯性锁死**<br>自回归模型一旦先铺出烂骨架，后面全在圆谎 | 一句需求直接开写，改了 10 轮还在修补错误方向 | **先刹车先调研再动手**，物理拆开「广度调研选路」与「深度执行」，让你 15 秒挑最高上限方向 |
| **3** | **脏上下文污染**<br>长对话里越改越糊，旧垃圾把天花板死死拽住 | 在翻车 3 轮的旧文件里反复打补丁，越修越丑 | **常驻规则瘦身到 `< 6 KB` + 连卡 2 轮强制新目录从零重写**，大活派干净子代理切断旧惯性 |
| **4** | **作者自嗨与苦劳滤镜**<br>刚调通 30 轮的模型会把 `测试全绿` 当成 `9.5 分` | 模型自评 9 分，你打开一看丑得劝退 | **裁判与选手物理分离**：请独立零前史子代理并排外部 10 分真图挑最丑 3 处，修完必亮 3 条实测证据 |
| **5** | **每次新开窗口都失忆**<br>同一套审美和底线每天重复教，关窗口就归零 | 换个线程又犯上周刚骂过的毛病 | **1 行沉淀进 `./taste-log.md`**：你随口一句吐槽自动落盘，跨窗口永久继承成复利资产 |

---

## 四阶段工作流：谋干分离 × 干净重写 × 零前史盲审

<p align="center">
  <img src="./assets/bauhaus-4stage.jpg" width="100%" alt="01 刹车锁买单人、02 三向扇面拍板、03 破壳干净重写、04 光学盲审锁死 9.5+ 靶心">
  <br>
  <sub><em><code>01</code> 刹车立靶 · <code>02</code> 三向扇面 15 秒选路 · <code>03</code> 破壳干净重写 · <code>04</code> 外人光学盲审锁顶。</em></sub>
</p>

<details>
  <summary>展开查看：四阶段文字细则与各步产出对照图（瑞士网格版）</summary>
  <p align="center">
    <img src="./assets/peakfirst-flow.png" width="100%" alt="ANS PeakFirst V3.2 四阶段执行架构：刹车锁买单人、上下两区 15 秒拍板、干净重写破旧壳、零前史盲审亮 3 证与 taste-log.md 沉淀">
  </p>
</details>

### 三个最反直觉的执行硬招

<table width="100%">
  <tr>
    <td width="58%" align="center">
      <img src="./assets/papersculpture-cleanroom.jpg" width="100%" alt="玻璃钟罩困死打满补丁的揉皱旧稿 vs 螺旋折纸阶梯轻盈登顶">
    </td>
    <td width="42%" valign="middle">
      <strong>01 · 破旧壳，干净重写</strong><br><br>
      连改两轮还不满意，继续在翻车五次的旧文件里打补丁只会越修越丑。直接扔掉玻璃钟罩里的脏旧稿，换新目录从零重写一版再对照替换。
    </td>
  </tr>
  <tr>
    <td width="58%" align="center">
      <img src="./assets/hopper-blind-audit.jpg" width="100%" alt="磨砂玻璃隔开暖暗熬夜工作台与清冷美术馆盲审室，悬吊放大镜与 3 个红激光点落在模型上">
    </td>
    <td width="42%" valign="middle">
      <strong>02 · 零前史，独立盲审</strong><br><br>
      选手与裁判物理隔墙：刚调通报错的模型自带苦劳滤镜，完工必须另请不知前情的新窗口或独立子代理并排 10 分真图，硬挑最丑 3 处修完并亮 3 条「原毛病 → 改后实测」证据。
    </td>
  </tr>
  <tr>
    <td width="58%" align="center">
      <img src="./assets/washi-gold-strata.jpg" width="100%" alt="数百层和纸、木版与 24K 金箔日复一日叠印成个人审美峰层">
    </td>
    <td width="42%" valign="middle">
      <strong>03 · 跨窗口，品味复利</strong><br><br>
      告别每次新开窗口从零调教。平时随口提的一句审美或底线，干完自动用 1 行记入 <code>./taste-log.md</code>，日复一日叠印成跨会话继承的个人品味峰层。
    </td>
  </tr>
</table>

### 真实一次端到端互动长什么样（脱敏示例：升级某 B 端产品官网）

```text
你：首屏看起来像套模板，没说服力。下一步最优
AI：[立刻刹车，零改文件]
    [实查 2 个同类顶流真实官网源码与首屏结构]

    【上半部分 · 拍板区（~500 字大白话）】
    1）假设买单人 = 采购决策老板（最吃“真实案例 + 30 秒看懂省多少钱”，不吃虚概念）；
       实看了两家顶流首屏结构；当前页按外部 10 分尺大约 6.2 分，症结在旧模板骨架锁死。
    2）3 个方向短卡：
       - 方向 1（推荐·破局）：首屏改“30 秒真机交互演示 + 真实对比表”，不删现有预约链路…
       - 方向 2（换轨·直冲 9.5）：新开独立路由零包袱重写首屏与定价区，对照实测后替换旧页…
       - 方向 3（发客户验货）：先把可交互对比页发给 3 位意向客户测停留和留资率…
    ---
    【下半部分 · 3 段放进代码块的可复制提示词】

你：1+2
AI：[派干净子代理在独立新路由重写] → [真实浏览器桌面/手机实测]
    → [派独立零前史子代理并排顶流真图挑出最丑 3 处并修完]
    → 汇报 3 条「原毛病 → 改后实测」证据，并自动把新偏好 1 行写入 ./taste-log.md
```

---

## 37 小时真实生产实测数据

> **观测口径**：连续 `37` 小时真实跨项目工作流记录（涵盖某 B 端产品官网、某 3D 交互场景、某工业宣传短视频矩阵、某评审答辩 PPT、某移动端落地页等，共 `29` 次主动触发），对比上线前 7 天基线（`843` 条消息）。所有数字来自本机真实时间戳日志统计，不含人工估算。

| 实测指标 | 上线前 7 天基线 | V1 实测（20.5h · 21 次） | V3 + 规则瘦身（16.5h · 8 次） | 真实变化与 V3.2 演进 |
|---|---|---|---|---|
| **先刹车 + 实查外部真顶流** | — | `21 / 21`（`100%`） | **`8 / 8`（`100%`）** | `29 / 29` 零擅自改代码、零凭空编造标杆 |
| **方案区阅读负担（均长）** | — | `2,272` 字 | **`797` 字**（中位 `800`） | **直降 `65%`**；V3.2 进一步拆上下两区，把拍板区压向 `~500` 字 |
| **监工追问率**<br>（追问做完没/同步没/漏同类错） | `2.6%`（`22/843`） | `0.6%`（`1/162`） | **`0.0%`（`0/91`）** | 16.5 小时零次人工监工催促（小样本待 7 天复核） |
| **干净子代理 & 零前史盲审**<br>（V3 实际执行的 `7` 轮*） | 无此机制 | 无此机制 | **`6/7`（`86%`）派干净子代理**<br>**`4/7`（`57%`）跑零前史盲审** | **最硬对照证据**：跑了零前史盲审的 4 条线全部一次跳级；没跑盲审、在旧壳修补的某移动端落地页连遭 2 次打回 → V3.2 升级为强制换新目录 + 必亮 3 条证据 |
| **品味库自动沉淀** | `0` 条 | `0` 条 | **`6+` 条 / 天** | 随口纠偏自动 1 行入账至 `./taste-log.md` |
| **常驻全局规则体积** | `17.1 KB` | `17.1 KB` | **`5.9 KB`**（`-65%`） | 规则体积实测砍掉三分之二（见下方小样本 token 附注） |

<sub>*说明：V3 共触发 `8` 次，其中 `1` 次停留在调研待选阶段，实际进入执行阶段为 `7` 轮，故子代理与盲审分母为 `7`。附注：全局规则从 `17.1 KB` 压到 `5.9 KB` 后，新窗口首轮 Context 中位数观测到 `28,940 → 25,754` tokens（`-11%`），但当前 `n=3` 样本过小，需 7 天长窗口复核。</sub>

> **未验证项（诚实标注）**
> 1. **商业转化归因**：`37` 小时时间窗尚短，上述数据量化的是**决策清晰度、上下文隔离度、返工下降与工程交付速度**，尚不能直接归因到营收、留资率或成交率。
> 2. **V3.2 新增机制**：V3.2 新加入的「上下两区拆分（上区 `~500` 字 + 下区可复制提示词）」以及「`≥ 8.5` 分超 48 小时未发真客户自动止磨提醒」刚刚定版，仍需新一轮 7 天实测验证。

---

## 仓库结构

```text
ans-tandingfa/
├── README.md                        # 中文主文档（本页）
├── README.en.md                     # English README
├── CHANGELOG.md                     # 版本更新日志
├── CONTRIBUTING.md                  # 贡献指南与提 PR 自查表
├── install.sh                       # macOS / Linux 零克隆与本地安装脚本
├── install.ps1                      # Windows PowerShell 零克隆与 Junction 安全脚本
├── .claude-plugin/                  # Claude Code 原生插件与市场清单
├── .antigravity-plugin/             # Antigravity 原生插件清单
├── .cursor-plugin/                  # Cursor 原生插件清单
├── .cursor/rules/ans-peakfirst.mdc  # Cursor 开箱规则
├── .github/workflows/ci.yml         # Linux + Windows 双平台自动化验证 CI
├── docs/
│   ├── index.html                   # 零依赖交互式在线复制页（GitHub Pages）
│   └── og-preview.png               # 1280×640 OpenGraph 分享预览图
├── assets/
│   ├── hero-banner.jpg / .en.jpg    # 中英双语建筑天光首屏大图（Turrell × Barragán）
│   ├── stilllife-contrast.jpg       # 概念静物摄影：负向严禁 vs 正向清晰标准
│   ├── bauhaus-4stage.jpg           # 四色孔版包豪斯：01–04 四阶段探顶
│   ├── papersculpture-cleanroom.jpg # 博物馆纸雕：扔掉脏旧壳 · 干净重写
│   ├── hopper-blind-audit.jpg       # 霍珀式双室分镜：零前史盲审物理隔墙
│   ├── shortcut-xby.jpg             # 工业微距雕塑：xby + Space 0.5 秒呼出
│   ├── washi-gold-strata.jpg        # 和纸金箔装帧：taste-log.md 跨窗审美复利
│   ├── peakfirst-flow.png / .en.png # 中英双语瑞士网格四阶段细图
│   ├── before-after.png / .en.png   # 中英双语瑞士网格 37h 实测对比图
│   ├── og-preview.png               # GitHub Social Preview 封面（翡翠石柱铬球 · 1280×640）
│   └── logo.svg                     # 品牌瑞士几何矢量图标
├── prompts/
│   ├── ans-peakfirst-v3.2.zh.md     # 中文独立完整提示词 + 常驻模式
│   ├── ans-peakfirst-v3.2.en.md     # English standalone prompt + autopilot mode
│   └── always-on-snippet.md         # ~1 KB 常驻规则精简版（中/英）
├── skills/
│   └── ans-peakfirst/
│       └── SKILL.md                 # 通用便携 Skill（≤ 6 KB，零私有路径）
├── examples/
│   ├── taste-log.example.md         # 中文脱敏品味库示例与模板
│   └── taste-log.example.en.md      # English taste-log examples & template
└── LICENSE                          # MIT License
```

---

## 开源协议与参与贡献

本项目基于 [MIT License](./LICENSE) 开源，由 **ANS (AI Never Stops)** 维护。查看 [CHANGELOG.md](./CHANGELOG.md) 了解演进记录，欢迎按 [CONTRIBUTING.md](./CONTRIBUTING.md) 提交你在真实场景里的脱敏前后对比实证与改进建议。
