<p align="center"><a href="README.md">English</a> · 中文</p>

<h1 align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/freefall-logo-dark.png">
    <source media="(prefers-color-scheme: light)" srcset="assets/freefall-logo-light.png">
    <img src="assets/freefall-logo-light.png" alt="Freefall" width="320">
  </picture>
</h1>

<p align="center">
  <a href="https://github.com/walidboulanouar/freefall/actions/workflows/ci.yml"><img src="https://github.com/walidboulanouar/freefall/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="License: MIT"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-black?logo=apple" alt="macOS 14 或更新">
  <img src="https://img.shields.io/badge/Windows-preview-0078D4" alt="Windows 预览">
  <img src="https://img.shields.io/badge/Linux-preview-555555" alt="Linux 预览">
</p>

<p align="center"><b>开源阵营里 OpenAI Skydive 的头号替代。说一声,它就动手。</b></p>

<p align="center">
  <img src="assets/freefall-hook-talk-small.gif" alt="Freefall 运行演示:你说出要做什么,Freefall 伴侣光标飞到屏幕上的正确位置并执行。" width="420">
</p>

Freefall 是 Mac、Windows 和 Linux(Windows 与 Linux 为预览)上的语音 + 屏幕代理,搭配任何模型都能用:OpenAI、Anthropic、Google Gemini、OpenRouter,或跑在你自己机器上的模型。它流式接收你的屏幕和语音,趁你话没说完就开始执行,并把快速判断交给一个快的决策模型,大模型只负责规划。

## 安装

> **安全:** 唯一的官方下载是 [releases 页](https://github.com/walidboulanouar/freefall/releases) 的 release 资产,以及 [freefall 主页](https://walidboulanouar.github.io/freefall/) 的一行安装命令(下面的 `install.sh`)或 [freefall.run](https://freefall.run)。安装前用 release 的 `SHA256SUMS` 校验每个下载。别处的 README 副本可能指向别的文件:见到形似的仓库或站点请在 [issue](https://github.com/walidboulanouar/freefall/issues) 里报告。

0.3.0 版(2026-12-17)起支持 Mac、Windows、Linux。Mac:Apple silicon + macOS 14 或更新;不支持 Intel Mac([见下](#intel-mac))。Windows 与 Linux 为预览:Windows MSI(尚未签名)与 Linux AppImage 在 [releases 页](https://github.com/walidboulanouar/freefall/releases/latest)。

<p>
  <a href="https://github.com/walidboulanouar/freefall/releases/latest/download/Freefall-macOS.dmg"><img src="https://img.shields.io/badge/Download-Freefall%20for%20macOS-black?style=for-the-badge&logo=apple" alt="下载 macOS 版 Freefall(DMG)"></a>
</p>

<p align="center">
  <sub>特别感谢</sub><br>
  <a href="https://looot.ai/?utm_source=freefall&utm_medium=readme&utm_campaign=sponsor&utm_content=readme-top">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="assets/sponsors/looot-banner-dark.png">
      <source media="(prefers-color-scheme: light)" srcset="assets/sponsors/looot-banner-light.png">
      <img src="assets/sponsors/looot-banner-light.png" width="640" alt="looot:给代理一个钱包,4,500+ 个 API 随它花,送 $2 起步。">
    </picture>
  </a><br>
  <a href="https://github.com/loootai/looot">在 GitHub 上 star looot</a>
</p>

Terminal 里一行(安装前先校验 SHA-256,不用 sudo):

```bash
curl -fsSL https://walidboulanouar.github.io/freefall/install.sh | sh
```

Homebrew 还没发布。用上面的一行安装或 DMG。

源码安装(需要 Command Line Tools,`xcode-select --install`,不需要 Xcode,以及 Python 3.11+ 或 [uv](https://docs.astral.sh/uv/)):

```bash
git clone https://github.com/walidboulanouar/freefall && cd freefall
make app                      # .venv 里的 Python brain + Freefall.app,一条命令
open app/build/Freefall.app
```

**首次启动。** 会打开 Freefall 窗口,按步骤来:

1. 选一个模型并粘贴它的 key,或选 **Demo**(免 key)或 **Local**(本机的 Ollama)。
2. 读一遍会发送什么、发给谁,然后接受。
3. 在 系统设置 > 隐私与安全性 > 屏幕与系统音频录制 里打开 **Freefall**,然后是 Accessibility(macOS 27.3 及更新上该页叫 System & App Protection Override),再然后是麦克风。录屏授权后选 **Quit & Reopen**。
4. 按住 talk 快捷键(默认 ⌃Space)说话,或点菜单栏图标打字。

然后代理会检查 Freefall.app 自身还缺什么:

```bash
cat ~/Library/Application\ Support/Freefall/readiness.json   # 就绪时 problems 列表为空
make doctor                                                  # 仅源码检出
```

app 打开时和每次请求都会写 `readiness.json`(权限、模型 key 是否已存、talk 快捷键;永远不含 key 或你的文本)。`make doctor` 里 **Freefall.app's own permissions** 那一节才算数;顶部的权限属于终端,只影响在那儿跑的 `freefall run`。某次请求没反应时,答案卡会点名缺的权限和去哪开。

**Linux x86_64 预览。** 一行安装把 AppImage 放进 `~/.local/bin/freefall`。不带参数运行会检查连接后退出。自己下载的 AppImage 先 `chmod +x Freefall-linux-x86_64.AppImage`,再把下面的 `freefall` 换成 `./Freefall-linux-x86_64.AppImage`。

用模拟屏幕跑离线演示:开两个终端,且确保没有别的 Freefall brain 在跑。

1. 第一个终端跑 `freefall brain --provider fake:demo --decider local`,等到 `brain listening` 且写着 `provider=fake:demo`。
2. 第二个终端跑 `freefall client --fake --mode dry-run --text hi`,看 `ok=true` 与一条 dry-run 消息。`--fake` 模拟桌面;第一条命令选离线模型。
3. 第一个终端 Ctrl+C 停 brain。

**Python CLI。** 装好后跑 `freefall run --provider fake:demo --decider local --text hi`。演示的常规点击若落在截图外,会改用中心点。

只用终端、不要 app:

```bash
make demo                     # 脚本化 dry run,免 key
make doctor                   # 缺什么、怎么修,说人话
```

测 provider 连通性:跑 `freefall doctor --ping`。它会向每个存了 key 的受支持 provider 发一条短文本请求,可能计费;匹配的文本 provider 用你配置的模型,其余用默认值。只测一个模型用 `freefall doctor --ping --ping-spec gemini:YOUR_MODEL_ID`。20 个 token 内没回文本的 ping 对模型连通不算结论,会记为失败检查。

## 工作原理

<p align="center">
  <img src="assets/freefall-feature-how-it-works.png" alt="Freefall 如何工作:屏幕流与语音喂给规划模型,它每行写一条命令;快的决策模型回答快速问题;每行命令过安全门后送到你 Mac 上的执行器;新帧流回。Esc 两次停一切;碰鼠标或键盘暂停。">
</p>

```mermaid
flowchart LR
    S[屏幕流<br/>变化门控、带时间戳] --> P
    V[语音<br/>部分转录] --> D
    D{决策模型<br/>是给我的?完了?有风险?} --> P
    P[规划模型<br/>每行一条命令] -->|写完一行即发| G
    D --> G
    G[安全门<br/>规则、风险、确认] --> E[执行器<br/>鼠标与键盘]
    E --> M[你的 Mac]
    M -->|新帧| S
    U[你:Esc 两次,<br/>鼠标或键盘] -.->|停或暂停| E
```

## 功能

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/freefall-readme-hero-dark.png">
    <source media="(prefers-color-scheme: light)" srcset="assets/freefall-readme-hero-light.png">
    <img src="assets/freefall-readme-hero-light.png" alt="说一声就动手。一句语音请求「在通讯录里找 Jev」,Freefall 光标移到 Mac 上通讯录应用的搜索框。">
  </picture>
</p>

- **原生 macOS app。** 菜单栏应用,按住 talk 快捷键(默认 ⌃Space)说话;屏幕上的伴侣光标指出它即将操作的位置;四种输入模式:Dry-run、Background(在别的 app 里干活而你的指针不动)、Drive、Guide(只讲解、指、画,从不动手)。见 [macOS app](#the-macos-app)。
- **语音回复,默认关。** 回复写在屏幕上。打开 Speak replies(Settings > Voice)后每条回复边到边读,在本机完成、免 key 免网络。OpenAI 语音可选。talk 快捷键(默认 ⌃Space)或 Esc 立即停。
- **任何模型。** 一个 `vendor:model` 串选规划模型:OpenAI、Anthropic、Gemini、OpenRouter、Ollama、LM Studio、vLLM 或任何 OpenAI 兼容服务;或你的 ChatGPT 套餐、免 API key,走你已经登录的 Codex CLI。没有厂商 SDK;每个适配器都是薄 HTTP 客户端。
- **默认选最佳模型。** 首次启动时 Freefall 从公开基准([BENCHMARKS.zh.md](BENCHMARKS.zh.md))挑一个通过全部安全检查的最佳可用模型并记住它。你手选的模型永远优先。
- **ChatGPT 登录(Mac)。** 一键跑 Codex 登录、切到你的 ChatGPT 套餐,先做常规披露。
- **全双工 Live 语音(可选)。** Google 的 gemini-live-duplex-1 边说边听:你插话,它的语音和正在跑的动作就停;说 "stop" 活就停。见 [Live 模式](#live-mode-preview)。
- **Windows 与 Linux 首帧前同意。** 客户端点名每个会收到你屏幕的托管服务,同意之前什么都不发。
- **连续屏幕。** ScreenCaptureKit 捕获,只发变化帧,缩放并打时间戳。Retina 与多屏感知。`--exclude-app <bundle id>` 把任何 app 排除在捕获外。
- **语音输入。** 实时麦克风或 WAV 文件。边说边检查部分转录,请求一完整代理就开始。
- **留在 Mac 上的语音。** `--stt whisper-local`(Settings > Voice > "Voice stays on this Mac")在本机 127.0.0.1 的 Whisper 服务上把语音转成文本;其他 host、重定向与代理一律拒绝。见 [留在 Mac 上的语音](#voice-that-stays-on-your-mac)。
- **说你的语言。** `--stt-language es`(或 fr、de、pt-BR、ar、hi、zh、ja、ko、ru ...)传给语音转文本,并告诉规划模型怎么读你;命令仍是英文。
- **即时命令,免模型。** "Scroll down"、"next tab"、"zoom in"、"press cmd+t"、"click"、"type hello"、"open Safari",以及滚动之后的 "again" 或 "a little more",约一毫秒完成,免模型调用免 key,走与其他命令相同的安全门与模式。其余交给模型。见 [命令语法](#command-grammar)。
- **命令流式执行。** 规划模型每行写一条命令(`click`、`type`、`press`、`drag`、`scroll` ...),写完一行立刻执行。
- **快决策模型。** 有界问题(这段语音是给我的吗、这步完了吗、这个动作有风险吗、计划过期了吗)交给带类型的决策后端:OpenAI Decisions、任意 provider 的结构化输出、TypeSafe,或离线启发式。
- **实时与 computer-use 模型。** OpenAI Realtime、Gemini Live、Gemini Computer Use 都是受支持的 provider。
- **Live 模式(预览)。** 常开的语音 + 屏幕会话:一个实时模型边听你说、边看屏幕、边用工具执行。见 [Live 模式](#live-mode-preview)。
- **六个时钟。** 每个动作记录观察、传输、推理、dispatch、app 响应与反馈时间到本地 JSONL。`freefall replay` 打表;`freefall bench` 测捕获与 provider 延迟。
- **MCP server。** `freefall mcp` 让其他 agent(Claude Code、Codex、Cursor)看屏幕、起任务、经同一安全门发命令。见 [从其他 agent 使用](#use-it-from-other-agents-mcp)。
- **Brain server。** `freefall serve` 把规划模型、决策模型、安全门与任务列表放在本地 WebSocket 后面。macOS app 向它流帧与音频。
- **不碍事。** app 默认 Background 模式,只在发送、删除、付款或输密码前问一句。Esc 两次停一切。命令行默认 dry-run,除非传 `--live`。见 [安全](#safety)。

## 命令行

`make app`(或 `make brain-only` 跳过 app)把 `freefall` 命令放进 `.venv`。手装的话:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -e ".[dev]"            # 加 ,voice 得麦克风: ".[dev,voice]"
```

只用命令行时,给运行它的终端授权 Screen Recording、Accessibility 和 Input Monitoring(Mac app 需要 Freefall 自身拥有这三项),然后检查配置。`doctor` 显示终端的权限与 Freefall.app 自身的权限、它能看到哪些 API key(只名字、不值)、选中的模型及其 key 是否可用(这里与 app 内)、哪些模型应答,然后列出要修什么,并给出要打开的系统设置页:

```bash
freefall doctor
```

在你的真屏上 dry run:打印命令与它们将产生的 OS 事件,不注入任何东西:

```bash
export OPENROUTER_API_KEY=...       # 决策模型还要 OPENAI_API_KEY
freefall run --dry-run --text "search for Jev in the browser" \
  --provider openrouter:anthropic/claude-haiku-5.5 --decider openai:gpt-6-luna
```

dry run 看着对了就上真格。Freefall 会先要你确认。一秒内按 **Esc 两次** 停一切;碰鼠标或键盘暂停代理。

```bash
freefall run --live --text "search for Jev in the browser" \
  --provider openrouter:anthropic/claude-haiku-5.5 --decider openai:gpt-6-luna
```

说话代替打字:

```bash
freefall run --voice --provider gemini:gemini-3.1-flash-lite           # 麦克风
freefall run --voice-file hello.wav --provider gemini:gemini-3.1-flash-lite
freefall run --voice-file hola.wav --stt whisper-local --stt-language es   # 语音留本机(见下)
freefall replay runs/                                                  # 上次运行的时间表
```

<a id="voice-that-stays-on-your-mac"></a>
### 留在 Mac 上的语音

`--stt whisper-local`(app 里:Settings > Voice > "Voice stays on this Mac")在本机这台 Mac 的 Whisper 服务上把语音转成文本。Freefall 只把音频发给字面的回环地址(127.0.0.1 或 ::1),不跟重定向,这一次调用忽略代理设置,也不带 key。开着它时 Live 模式会被拒绝,因为 Live 要把麦克风流给它的模型。你请求的文本仍然发给你选的模型。不捆绑模型;服务装一次即可(在 whisper.cpp v1.9.5、commit `d1be6fde11ac6e0407606b4e42fe72d34add8037` 上测过):

```bash
git clone --depth 1 --branch v1.9.5 https://github.com/ggml-org/whisper.cpp
cmake -S whisper.cpp -B whisper.cpp/build -DCMAKE_BUILD_TYPE=Release -DWHISPER_BUILD_SERVER=ON -DWHISPER_SDL2=OFF -DWHISPER_CURL=OFF
cmake --build whisper.cpp/build -j 8 --target whisper-server
curl -L --fail -o whisper.cpp/models/ggml-base.bin \
  https://huggingface.co/ggerganov/whisper.cpp/resolve/5359861c739e955e79d9a303bcbc70fb988958b1/ggml-base.bin
shasum -a 256 whisper.cpp/models/ggml-base.bin   # 60ed5bc3dd14eea856493d334349b405782ddcaf0028d4b5df4088345fba2efe
whisper.cpp/build/bin/whisper-server --host 127.0.0.1 --port 8178 \
  --inference-path /v1/audio/transcriptions -l auto -m whisper.cpp/models/ggml-base.bin
freefall doctor --stt whisper-local --stt-language es   # 本地服务应答吗?
```

其他语言用多语模型(不要 `.en`),并加 `-l auto`(服务默认是英文)。换端口:`FREEFALL_WHISPER_LOCAL_BASE_URL=http://127.0.0.1:PORT/v1`。`--stt-language` 接 ISO 639-1 码(`es`、`fr`、`de`、`pt-BR`、`ar`、`hi`、`zh`、`ja`、`ko`、`ru` ...)。

Per-app notes 是只在某一个 app 里生效的指令。只有当该 app 是目标 app 或在前台时才随请求发送,其他 app 不发,也永远不关确认。最多 10 个 app、每个 5 条;存在 `~/.freefall/app-notes.json`。app 里:Settings > Privacy > Notes for one app,按你 Mac 给的名字列运行中的 app(法语 Mac 上 Mail 叫 Courrier)。配置里 `app_notes = false` 就永远不发:

```bash
freefall notes add Mail "Sign emails with 'Best, Sam'"
freefall notes                                                         # 列出来
freefall notes remove Mail                                             # 或:freefall notes clear
```

<a id="live-mode-preview"></a>
## Live 模式(预览)

Live 模式保持一个实时多模态模型连接:它持续听你、看屏幕变化(你说话时约每秒一帧,空闲时更少),趁你话没说完就用工具调用执行。它与 `--live` 标志无关,后者只关 dry-run。

- **工具。** `act` 跑命令行;`find` 先从目标 app 的 accessibility 树解析描述的目标,退回到 grounding 模型;`check` 问决策模型某事是否完成;`say` 在气泡里显示文本;`task` 把更长的多步活交给常规规划器。
- **同一套安全。** 每个动作走 Freefall 其余部分相同的安全门:发送、删除、付款与凭据要确认,Dry-run、Background、Drive 模式照旧,Esc 两次照旧。裸坐标只接受 `find` 返回目标附近的。
- **隐私。** Live 开着时把你的语音和整个屏幕流给 Live 模型。Private 模式只捕获并读取你选的那个 app:accessibility 查询只读它,它窗口外的东西在帧里被遮掉。两种模式下密码框的值都不读。
- **Provider。** `freefall.toml` 里的 `live_provider`:`gemini-live:<model>`(默认)或 `openai-realtime:<model>`。`qwen:<model>`(Qwen Omni realtime)是实验性、未测:CLI 能用,app 不提供。`fake:fixture` 离线跑测试。

在 app 弹层里用 **Live** 打开,或无头:`app/build/freefall-client connect --target-app FixtureApp --mode background --live`。无头客户端不发麦克风音频:Live 看得见屏幕但听不见你,所以它用于测试与基准,其可选 overlay 永远不显示 Listening。要跟 Live 说话,用 app。`freefall bench live` 在 `FixtureApp` 上比较 Live 模式与规划循环,报告运行次数、成功率与中位、p95 延迟;对首个动作还把时间拆成捕获到模型响应、模型响应到输入投递、投递到结果返回。加 `--clients headless,overlay` 用 app 显示的伴侣 overlay 跑同样的请求。每次运行、含失败,都进 `results.json`。

Live 模式是预览。真实模型的结果还在测,OpenAI Realtime 后端还没对着 live API 跑过。

<a id="the-macos-app"></a>
## macOS app

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/freefall-app-popover-dark.png">
    <source media="(prefers-color-scheme: light)" srcset="assets/freefall-app-popover-light.png">
    <img src="assets/freefall-app-popover-light.png" alt="Freefall 菜单栏弹层:一个请 Freefall 做事的输入框(带 Control-Space 提示)、Dry-run/Background/Drive 模式开关,以及一个运行中的任务 Search for Jev:已完成的步骤、一个等 3 秒的 Press Search 步骤、一个 Stop 按钮。" width="360">
  </picture>
  <img src="assets/freefall-app-onboarding-light.png" alt="Freefall 引导第 4 步(共 6 步):选模型,带 provider 菜单、模型名、把 key 粘进 Keychain 的输入框,以及改用 Demo 模型的链接。" width="440">
</p>

Mac 版 Freefall 是 `app/` 里的菜单栏应用(Swift,macOS 14 或更新)。它捕获屏幕、连同你的语音流给 Freefall brain,并执行 brain 的命令。用 Command Line Tools 构建;不需要 Xcode。

```bash
make app                             # .venv brain + app/build/Freefall.app,ad-hoc 签名
make app-debug                       # 同样的东西,更快的 debug 构建
```

每次 ad-hoc 构建都是新签名,而 macOS 把 Screen Recording、Accessibility、Input Monitoring、Microphone 绑在签名上,所以重建后这些权限会悄悄失效(系统设置里仍显示开着,那是旧构建的)。经常重建就用 `make app-stable`:首跑时在它自己的 keychain 里建一个自签名 identity(`app/scripts/local-identity.sh`),之后每次构建都用它签,你授过的权限就保住了。identity 留在你的 Mac 上,不是 Developer ID。已有安装从 ad-hoc 切到 `make app-stable` 需要最后再授一轮。

brain URL(`ws://127.0.0.1:8765/v1/session`,默认)无人应答时,app 会用本文件夹的 `.venv`(或 `uv run`)以你选的模型拉起 brain,你退出时停掉它。引导或 Settings 里粘的 key 存进登录 Keychain,只以环境变量形式交给那个 brain 进程:不过网络、不进文件或日志。存 key 或换模型会重启该 brain,所以粘完即用。缺什么时弹层会说跑什么。brain 的日志在 `~/Library/Logs/Freefall/brain.log`。

想自己跑 brain(别的端口、远程机器、环境里的 key),先起它,app 原样使用;或在 Settings 里关掉 "Start the brain automatically"。app 里存的 key 不会发给自起的 brain;`freefall serve` 前先 export:

```bash
freefall serve --provider openrouter:anthropic/claude-haiku-5.5 --decider openai:gpt-6-luna
```

**Talk:从任何 app 按住 ⌃Space**(Control + Space),说完松开。多于一个键盘布局的 Mac 上默认是 ⌃⇧Space(Control+Shift+Space),因为那种 Mac 上 ⌃Space 会切输入源。或在弹层里打字。快捷键显示在引导最后一屏、弹层输入框下方与 Settings > Shortcuts。还没有模型 key 时,从引导的 dry run 试一条即时命令,如 "scroll down"。

短促的 push-to-talk 片段转写出错语言时,在 brain 的 `~/.config/freefall/config.toml` 顶层加一个 ISO 639-1 语言码(法语 `fr`、中文 `zh` 等):

```toml
stt_language = "fr"
```

重启 brain 生效(app 替你起 brain 的话,退出重开)。自起的 brain 也可以设 `FREEFALL_STT_LANGUAGE=fr`。这个码送给语音转文本(OpenAI、Groq、兼容服务、whisper-local 或 Gemini)并告诉规划模型怎么读你;Live 模式自己检测语言。留空或不设保持自动检测。

端上 Canary 模型对英语(`en`)、法语(`fr`)、德语(`de`)、西语(`es`)用这个设置。`auto` 或其他语言时 Canary 保持 usual 语言偏好。端上 Parakeet 与 Whisper 仍自己检测语言。

**权限。** 引导会逐项带你走并打开对的系统设置页。

<a id="intel-mac"></a>
| 权限 | 为什么 |
|---|---|
| Screen Recording | 给模型的帧 |
| Accessibility | 按按钮、聚焦输入框、插入文本;投递输入;察觉你碰鼠标或键盘 |
| Microphone | push to talk,只在按住 talk 快捷键(默认 ⌃Space)期间打开 |
| Input Monitoring | 仅当 macOS 没有它就拒绝只读输入 tap 时才需要 |

屏幕捕获起不来时,overlay 会说原因。去 系统设置 > 隐私与安全性 检查 Freefall 的 Screen Recording;授权后退出重开 Freefall,macOS 只对新启动应用该权限。Private 模式下选一个 app 并保持它的窗口在当前桌面可见,再重连。Private 模式永不退化为共享整个显示器。

**四种模式。** 在弹层里选。

<p align="center">
  <img src="assets/freefall-feature-modes.png" alt="三种模式。Dry-run 显示它会做什么、什么都不点。Background 在目标 app 里干活而你的指针不动。Drive 用你的真鼠标真键盘,你一动就接管。Esc 两次停一切。">
</p>

| 模式 | 做什么 | 你的指针 | 你碰鼠标或键盘时 |
|---|---|---|---|
| Dry-run | 规划输入并把伴侣光标移到目标处。什么都不投递。 | 不动 | 当前命令停 |
| Background(app 默认) | 通过 Accessibility 在它干活的 app 里动作(按、聚焦、插文本),否则只把输入送给该 app。别的 app 可以在前面。 | 从不动 |  nothing:你在别的 app 里继续干 |
| Drive | 用真鼠标真键盘,像人一样。需要在 Settings 里开 "Allow Drive mode"。 | 会动 | 你接管:命令停,按住的键与按钮释放 |
| Guide | 出声回答 "how do I...?",然后把伴侣光标飞到正确位置并带标签,可以圈、高亮、画箭头。从不点击或打字:此模式拒绝每条动作命令。 | 从不动 | nothing:你本就是跟着做 |

Drive 与 Dry-run 里,模型还在规划时动鼠标或打字可能打断一个请求。Freefall 要批准时正常用确认提示。

每种模式下,**Esc 两次**(一秒内)停一切。需要确认的动作显示带 Cancel 与 Now 的倒计时胶囊:

<p align="center">
  <img src="assets/freefall-app-confirm-light.png" alt="Directory 窗口上的确认胶囊:Press Search in 30 seconds,带 Cancel 与 Now 按钮,暂停中的 Freefall 伴侣等在 Search 按钮上。" width="600">
</p>

伴侣光标一眼显示 Freefall 在做什么:

<p align="center">
  <img src="assets/freefall-app-states-dark.png" alt="Freefall 伴侣的七种状态:Idle 跟着你的光标;Listening 显示随语音走的环;Thinking  shimmer;Working 飞着留轨迹;Paused 琥珀色静止;Error 抖一下并给一句人话;Done 落地并验证。">
</p>

Background 模式下,Freefall 会先确认 Cmd+A 确实选了整个文本框,再替换其内容。

Background 模式对着 `FixtureApp`(包里的一个小测试 app)做过端到端测试:Freefall 在它的搜索框里打字并按 Search,结果标签经 Accessibility 读回 "Results for Jev",最前 app 保持不变。

脚本与 CI 有无头客户端,同一套栈、没有 UI:

```bash
app/build/freefall-client doctor           # 权限、显示器、键盘布局
app/build/freefall-client connect --brain ws://127.0.0.1:8765 --mode background --target-app FixtureApp
```

Swift 测试离线跑(不捕获、不麦克风、不投递输入;一个测试在存在时用 `.venv` 从空闲本地端口起 brain):

```bash
cd app && ./scripts/test.sh                # 用这个,而不是只有 Command Line Tools 时的裸 swift test
```

<a id="use-it-from-other-agents-mcp"></a>
## 从其他 agent 使用(MCP)

`freefall mcp` 经 stdio 提供 MCP。走 HTTP 时,把 `FREEFALL_MCP_TOKEN` 设成 `openssl rand -hex 32` 生成的随机 secret,起 `freefall mcp --http 127.0.0.1:8766`,每个请求向 `http://127.0.0.1:8766/mcp` 带 `Authorization: Bearer <token>`。provider key 放进服务启动时的环境。客户端找不到 `freefall` 时用 `command -v freefall` 的完整路径。

Claude Code:

```bash
claude mcp add freefall -- freefall mcp
```

Codex(`~/.codex/config.toml`):

```toml
[mcp_servers.freefall]
command = "freefall"
args = ["mcp"]
```

Cursor(`.cursor/mcp.json`):

```json
{ "mcpServers": { "freefall": { "command": "freefall", "args": ["mcp"] } } }
```

工具:

| 工具 | 做什么 |
|---|---|
| `freefall_observe` | 最新屏幕帧加标签、模式与任务 |
| `freefall_run_task` | 起一个任务(`text`、`mode`、可选 `provider` 与 `decider`);返回 task id |
| `freefall_task_status`、`freefall_tasks` | 跟踪一个任务或列全部 |
| `freefall_act` | 发命令行,校验并过安全门 |
| `freefall_decide` | 问决策模型关于当前帧的带类型问题 |
| `freefall_point` | 把一步鼠标(`Click the "Apply" button`)交给可选的 pointer lane |
| `freefall_stop` | 停规划器并取消待发的命令 |
| `freefall_set_mode` | 空闲时切 `dry-run`、`background`、`drive`、`guide` |

带着连接中的 app 跑 `freefall serve`,MCP server 就经同一个 brain 驱动 app。没有 app 连接时它自己捕获屏幕,只跑 dry-run。

## 用任何模型

| Provider 串 | 用什么 |
|---|---|
| `openai:<model>` | OpenAI Responses API,流式 |
| `openai-realtime:<model>` | OpenAI Realtime over WebSocket |
| `anthropic:<model>` | Anthropic Messages API,流式 |
| `gemini:<model>` | Google Gemini,流式 |
| `gemini-live:<model>` | Gemini Live API(音频与帧入) |
| `gemini-computer-use:<model>` | Gemini Computer Use,动作转命令 |
| `openrouter:<model id>` | OpenRouter 上任何模型,如 `openrouter:anthropic/claude-haiku-5.5` |
| `deepseek:<model>` | DeepSeek Chat Completions,流式、thinking 关,如 `deepseek:deepseek-flash`(`deepseek-v4-pro` 读不了图) |
| `ollama:<model>`、`lmstudio:<model>`、`vllm:<model>`、`openai-compatible:<model>` | 本地或自托管服务 |
| `chatgpt:` 或 `chatgpt:<model>` | 你的 ChatGPT 套餐、免 API key:跑你装好并登录的 Codex CLI(`codex login`),锁死(无 shell、apps、web 搜索或 MCP server,只读、临时)成一个返回命令行的工具。app 里:Settings > Models > Use my ChatGPT plan |

决策模型(`--decider`):`openai:gpt-6-luna`(OpenAI Decisions API)、`structured:<provider 串>`(上面任意 provider 的 JSON 答案)、`jev`(TypeSafe)、`jev:openrouter:typesafe/jev-1.14`(Jev 走 OpenRouter 的 Decisions API,与规划器同一把 OpenRouter key)、`nemotron`(NVIDIA Nemotron 3.5 Decision 8B,跑在你自己的 vLLM 或 SGLang 服务上,免 key、仅文本:不发帧,安全门保留离线检查兜底,畸形或空回复改为询问而非执行,且 Live 的 `check` 工具与 MCP `decide` 不工作;`FREEFALL_NEMOTRON_BASE_URL`,默认 `http://127.0.0.1:8000/v1`)、`local`(离线启发式,没设 key 时用)。

`run --voice` 时,若语音转文本失败或决策模型分不清你是否在跟它说话,Freefall 继续听。等首个请求期间,每类失败报告一次并指向 `--stt` 或 `--decider`。

`run --voice-file` 时,决策模型检查你是否在跟 Freefall 说话。模型无答案时 Freefall 跳过该 utterance 继续听。文件结束而没有接受的请求时:转写或决策失败退出码 3,仅静音或背景语音退出码 1。

push to talk 的语音转文本(`--stt`):默认 `openai:gpt-4o-mini-transcribe`,另有 `deepseek:asr`、`gemini:<model>`,或本机免 key(下表)。模型是 DeepSeek 且没存 OpenAI key 时,`freefall serve` 与 app 自动用 `deepseek:asr`。

| 模型 | 下载 | 备注 |
|---|---|---|
| `parakeet:v3` | 670 MB | 推荐,25 种欧洲语言 |
| `canary:180m-flash` | 580 MB | 英、法、德、西语,用 `stt_language` 或系统偏好选 |
| `whisper:small` | 250 MB | 99 种语言,单词较弱 |
| `whisper:turbo` | 1.1 GB | 99 种语言,Intel Mac 慢 |

app 里在 Settings > Voice 下载并选一个。命令行:`freefall speech-model install parakeet:v3`,然后 `freefall serve --stt parakeet:v3`。语音引擎(ONNX Runtime,约 121 MB)随 Freefall.dmg 发布;源码安装在其 Python 为 3.12 或 3.13 时加上(`make app`,或 `pip install -e '.[local-stt]')。之后不再装 Python 包:Settings > Voice 只下载模型。本机模型在用期间,你的语音留在 Mac 上、Live 模式关着。文件来自 Hugging Face,钉 revision 并 SHA-256 校验;Handy 下过的副本复用。之后转写离线。Parakeet 与 Canary 出自 NVIDIA(CC BY 4.0),Whisper 出自 OpenAI;ONNX 文件出自 istupakov 与 onnx-community。

删除已下模型:`freefall speech-model remove <model>`,如 `freefall speech-model remove parakeet:v3`。Windows 说文件占用时,关掉用它的程序再试。模型文件夹没了后命令打印 `missing`。

key 在调用时从环境变量读(`OPENAI_API_KEY`、`ANTHROPIC_API_KEY`、`GEMINI_API_KEY`、`OPENROUTER_API_KEY`、`DEEPSEEK_API_KEY` ...),永不写盘。换变量名用 `--key-env anthropic=MY_CLAUDE_KEY`。见 `.env.example`。

Pointer lane(可选):`FREEFALL_POINTER=dexter` 且 `FREEFALL_DEXTER_URL=ws://host:port/ws` 指向运行中的 Dexter-1 服务时,规划模型可以写 `point "Click the \"Apply\" button"`,由一个小指针模型找目标。它返回的点击、滚动、拖拽走同一安全门与模式。它只看见客户端目标那一个 app 的帧。M1 Pro(MLX)上一步约 0.95 s;4090 级 GPU 约 0.13 s。`freefall doctor` 检查连接。指令文本与 app 的帧发给该服务:远程服务用 `wss://` 或 SSH 隧道并设 `DEXTER_SERVER_KEY`(服务端)与 `FREEFALL_DEXTER_KEY`(Freefall 端);到别的 host 的 `ws://` 被拒,除非 `FREEFALL_DEXTER_ALLOW_CLEARTEXT=1`。

## 为什么感觉快

- **连续屏幕,不是一帧一帧截。** 帧随屏幕变化流进来,规划模型永远看到近况,不等捕获步骤。
- **命令逐行 dispatch。** 模型写第二行时第一下点击已经跑完。
- **快速判断交给决策模型。** 是/否与单选问题给为它们造的模型,而不是规划器。一张截图上,五个带类型判断在 OpenAI Decisions API 上 736 ms,Responses API 首文本 2,619 ms(单次运行,非基准)。
- **风险检查与流式重叠。** 每行命令到达即评估,安全不等整条回复。

### 延迟

从松开 talk 键到首个被确认的动作,Apple M1 Pro 上各 20 次运行,离线,模拟 app 以 20 ms 确认:

| 请求 | 仅 Freefall(模型即时答) | 带实测模型时间 |
|---|---:|---:|
| 即时命令("scroll down"),免模型 | 23 ms p50,27 ms p95 | 24 ms p50,33 ms p95 |
| 往输入框打字(元素命令) | 46 ms p50,56 ms p95 | 1,232 ms p50,1,408 ms p95 |
| 点一个像素(等安全决策) | 45 ms p50,49 ms p95 | 1,678 ms p50,1,816 ms p95 |

模型加上它的首 token 时间:我们 live 运行里经 OpenRouter 的 Gemini 3.1 Flash Lite 中位 1.2 s。点像素还要等一次安全决策,OpenAI Decisions API 上约 0.4 s 中位;往普通文本框打一行纯文本改为本地检查,微秒级。语音转文本不含在内:加上你选的语音模型的时间。Live 模式(默认 Gemini Live)在一个会话里听、看、答,不在这些数字里。原始运行与完整表:[BENCHMARKS.zh.md](BENCHMARKS.zh.md) "Push to talk"。

从说完到反馈、首个动作与首个答案的实测:[BENCHMARKS.zh.md](BENCHMARKS.zh.md)。基准离线跑、免模型免网络(`make bench-speed`),页面由提交的原始运行渲染。

## Freefall 对比

<p align="center">
  <img src="assets/freefall-feature-compare.png" alt="Freefall 与下表中两个产品在开源、模型、平台与价格上的对比。Freefall:MIT、任何模型、macOS,除模型用量外免费。">
</p>

| | Freefall | OpenAI Skydive | HeyClicky |
|---|---|---|---|
| 开源 | 是,MIT | 否 | 否(有一份旧 MIT 快照) |
| 模型 | 任何:OpenAI、Anthropic、Gemini、OpenRouter、本地 | 仅 OpenAI | 厂商指定 |
| 平台 | macOS、Windows、Linux(后两者预览) | macOS | macOS 与 Windows |
| 价格 | 免费,只付模型用量 | ChatGPT Pro,每月 $100 起 | 免费档,$20 与 $100 档 |

其他产品的细节截至 2026 年 12 月。

## 命令语法

```
move X Y            click X Y [left|right|middle] [xN]     double X Y
drag X1 Y1 X2 Y2    scroll X Y DX DY                        type "text"
press KEY[+KEY]     hold KEY | release KEY                  wait MS
hold mouse [left|right|middle] | release mouse
inspect X Y W H     say "short spoken reply"                done "summary"
task add "..." | task activate ID | task done ID | note "..."
point "Click the \"Apply\" button"   (pointer lane,配置后)
press #N            type #N "text"      focus #N             (accessibility 元素 N)
open "Safari"       open "Downloads"                        (开 app 或文件夹)
open "https://example.com"   open "mailto:hello@example.com"  (Mac app,网页或邮件草稿)
point X Y ["label"] | point #N ["label"]                     (Guide 模式:只展示不动手)
circle X Y R        arrow X1 Y1 X2 Y2   highlight X Y W H    clear   (overlay 上的墨迹)
```

**即时命令。** 这些请求跳过模型:brain 先匹配它们,把上面的行经同一安全门与模式发出。

| 说或打 | 跑什么 |
|---|---|
| scroll up / down [N],scroll down a bit | 在指针处(push to talk)或屏幕中心 `scroll` |
| next tab,previous tab | `press control+tab`、`press control+shift+tab` |
| zoom in,zoom out | `press cmd+=`、`press cmd+-` |
| press cmd+t,press return | `press ...` |
| click,double click,right click | 松开 talk 快捷键(默认 ⌃Space)时在指针处 |
| type hello,type "see you at 5, ok" | `type "..."`(读起来像任务的文本加引号) |
| open Safari,open the Downloads folder | `open "..."`:Background 开而不移焦点,Drive 把它带到前面,Dry-run 只查名字 |
| open example.com,open github.com/trending | Mac app 给带真实顶级域的裸域加 `https://` 并在默认浏览器打开。口语里的一个句号会被丢掉("Open Amazon.com.");"Open Notes." 这样的 app 名仍开 app。Private 模式要求共享浏览器。 |
| open mailto:hello@example.com?subject=Hello%20there | 在默认邮件 app 起草稿。只支持 `subject` 与 `body`。Private 模式拒绝邮件草稿。 |
| again,a little more | 15 秒内重复上次滚动(或一半) |

macOS 上 `open` 可以使用 app 的本地化显示名,即使你的 Mac 用别的语言。试过文件名与运行中的 app 后,Freefall 检查常规 Applications 文件夹里的名字与 bundle identifier。翻译名永远赢不过另一个 app 的文件名、bundle identifier 或 Info.plist 名。多个已装 app 同级匹配时什么都不开:用精确文件名或 bundle identifier。Private 模式下 `open` 仍只开共享的那个 app,无论用它的哪个名字。

坐标是截图像素;执行器映射到屏幕点。app 限定单个目标 app 时,每回合还会列出该 app 的 accessibility 元素为 `#N`,模型可以按编号对元素动作而不猜像素。app 在动作前再查一次元素,变了就拒绝。

用 0–1000 网格的模型,Guide 把笔或马克笔笔画的每一点缩放到截图。框、高亮、椭圆与橡皮标记的边界裁到帧内。线或箭头的两端落在同一像素时 Guide 拒绝。

<a id="what-leaves-your-computer"></a>
## 什么离开你的电脑

Freefall 运行期间,它像其他屏幕代理一样把屏幕流给你选的模型。第一次,有一屏在任何帧发出前先说明:"Freefall sends your screen, your voice and the text of the app you are using to <provider>, while it is running." 你接受一次。连接期间菜单栏显示什么去哪:干活时 "Screen → OpenAI",空闲时 "Shared with OpenAI when you ask",router 转请求时 "OpenRouter (Google model)"。

Windows 与 Linux 预览在终端里做同样的事。带 `--text` 的运行打印 brain 报告的托管服务并等 Enter 才发首帧;`--yes` 在命令行接受。答案存在 `~/.freefall/client-consent.json`;点名未接受服务的运行再问一次。不带 `--text` 的运行只检查连接、不发帧。`--fake` 发测试图、不发你的屏幕、不问。

| 什么 | 整屏(默认) | Private 模式(单 app) |
|---|---|---|
| 屏幕帧 | 所用显示器上的每个窗口 | 只该 app 的窗口,其余全黑 |
| 语音 | 按住 talk 快捷键(默认 ⌃Space)期间,或 Live 开着时一直 | 同左 |
| Accessibility 文本 | 被操作的 app;密码框永不 | 只该 app;密码框永不 |

| 谁收到 | 什么 | 频率 |
|---|---|---|
| 你的模型(OpenRouter、OpenAI、Anthropic、Google、DeepSeek) | 最新帧、任务、accessibility 文本、你对在用 app 的 notes | 每个规划回合一帧 |
| Live 模型(默认 Google,或 OpenAI) | 语音与屏幕 | Live 开着时:你说话约每秒一帧 |
| DeepSeek(若它是你的模型、没存 OpenAI key、没选本机语音模型) | push-to-talk 音频 | 每次 push to talk |
| OpenAI(若存了它的 key) | push-to-talk 音频(除非选了本机语音模型);安全检查看的动作与帧 | 每次 push to talk;每次点击或打文本 |

本地模型把它全留在 Mac 上。Settings > Privacy 在整屏与 Private 模式间切换。

<a id="safety"></a>
## 安全

Freefall 替你动手又不碍事,你随时能停它:

- **app 里默认 Background。** 它在你 app 里动作而你的指针不动。Dry-run(只规划不投递)与 Drive(真鼠标真键盘,Settings 里单独开)一键可切。命令行默认 dry-run,除非 `--live` 并确认。
- **只在你 undo 不了的事前问。** 发消息或邮件、删除、购买与付款、输凭据先问,退出 app 与关窗口或标签也问。Settings > Safety 可以关掉这些确认;退出 app 与关窗口或标签仍问。
- **Esc 两次停一切。** 一秒内按两次;按住的键释放。听不到这个时 `--live` 拒绝启动。
- **你的输入赢。** CLI 与 app 的 Drive、Dry-run 模式里,动鼠标或打字停代理。Background 模式你在别的 app 里继续干而它动作,Esc 两次仍停。游戏手柄、head pointer 或其他辅助指针时,把 Settings > Safety > Pointer tolerance 设 Assistive:指针漂移不算接管,刻意移动、点击或按键仍算。
- **密码不外出。** 密码与 secure 框的值永不读或发。Mac app 与 Windows、Linux X11 客户端把密码管理器桌面 app(1Password、Bitwarden、KeePassXC、Dashlane、LastPass、Proton Pass、Keychain Access 与系统密码窗口)可见部分在送出的帧里涂黑,除非你关掉。浏览器扩展弹层与 Linux Wayland 不覆盖。
- **打出的文本不记日志。** Freefall 打的内容(密码、卡号、回复)只留在内存里供当前任务;每个日志与历史文件只留长度与种类,如 `[typed 12 chars: password]`。
- **无遥测。** 计时日志留在你机器上的 `runs/`。帧只去你选的模型 provider;不接受就用本地模型。
- **MCP 留在本地。** HTTP 绑 `127.0.0.1` 并要求 bearer token。拿 token 的人能用同一 brain 看屏幕图。只分享给信得过的客户端。

漏洞私下报告;见 [SECURITY.zh.md](SECURITY.zh.md)。

## FAQ

**要 API key 吗?** 试玩不要:Demo 模型是脚本化、离线跑的,本地模型经 Ollama 免 key。真干活时一把 OpenRouter key 给你大多数模型;OpenAI、Anthropic、Gemini 的 key 直连。

**我的 key 去哪了?** app 把它们存在登录 Keychain,把 brain 需要的(你的模型的 key、Live 模型的 key、语音用的 OpenAI key)以环境变量形式交给它起的 brain,只给那一个进程。自起的 brain 与命令行读你的环境。key 永不写文件或日志,provider 错误回显 key 时先擦再显示或记日志。

**我的 Ollama 兼容端点要 Bearer key。** 在起 brain 的进程环境里设 `OLLAMA_API_KEY`,并把网关 URL 写进 brain 的配置(`~/.config/freefall/config.toml`):

```toml
[base_urls]
ollama = "http://127.0.0.1:12345/v1"
```

示例 URL 换成你的网关 URL;别的 host 上的网关用 HTTPS。key 只去那个地址;`openai-compatible:<model>` 保留自己的 `OPENAI_COMPATIBLE_API_KEY`。从别的变量读 key 就在 `[keys]` 里命名,如 `ollama = "OPENAI_COMPATIBLE_API_KEY"`。Freefall.app 起的 brain 只拿 app 里存的 key,而 app 还没有 Ollama key 栏:自起 brain 并在 Settings > Brain 关掉 "Start the brain automatically"。

**什么离开我的 Mac?** Freefall 运行期间你的整屏(或 Private 模式下一个 app 的窗口)、按住 talk 快捷键(默认 ⌃Space)或 Live 开着时的语音、以及你在用 app 的文本,发给你选的 provider。见 [什么离开你的电脑](#what-leaves-your-computer)。没有遥测。什么都不想让它出去就选本地模型。

**它会抢我的鼠标吗?** 只有 Drive 模式,而你要在 Settings 里允许。Dry-run 什么都不投递,Background 在你 app 里动作而你的指针不动。Esc 两种模式下都停一切。

**`freefall models` 里的 `network (cache write failed)` 是什么?** 列表是新的,但 Freefall 存不下离线副本。检查配置 `data_dir` 下的 `catalog` 文件夹可写,再 `--refresh` 重试。

**要 Xcode 吗?** 不要。Command Line Tools 构建并测试一切。

**app 说找不到它的 brain。** 在 Freefall 文件夹里跑 `make app`(它会记下 brain 在哪),然后点 Retry。别的缺什么 `make doctor` 会解释。

**Windows 或 Linux?** 有,预览。Mac app 旁边,v0.3.0 发了 Windows 安装器(MSI,尚未签名)与 Linux AppImage(X11 与 Wayland),在 [releases 页](https://github.com/walidboulanouar/freefall/releases/latest)。两者在你同意点名的服务前都不捕获不发送。都还需要更多真机测试,预期有毛边,欢迎报告。

<a id="intel-mac"></a>**Intel Mac?** 不支持也没测过;Freefall 直说而不是失败。`Freefall-macOS.dmg` 只为 Apple silicon 构建。源码安装(`make app`)停在 `cryptography` 包:49 版起不再为 Intel Mac 发预编译 wheel,pip 要自己编,需要 Rust 工具链与 OpenSSL 3(macOS 只有 LibreSSL)。Freefall 不钉旧版 `cryptography`,因为那些版本有已知安全公告。偏要试、自担风险:用 [rustup](https://rustup.rs) 装 Rust 与 OpenSSL 3(如 Homebrew 的 `openssl@3`),再 `export OPENSSL_DIR="$(brew --prefix openssl@3)"` 并 `make app`([cryptography 安装文档](https://cryptography.io/en/latest/installation/#building-cryptography-on-macos)有细节)。其他部分在 Intel Mac 上可能仍不工作。

## 路线图

- 签名与公证的 app 下载,省得自己构建。
- MCP server:更多工具与远程 brain。
- 更多 provider 与决策后端。
- 基准里更多模型。[BENCHMARKS.zh.md](BENCHMARKS.zh.md) 有三个规划器的任务成功率与中位任务时间、离线速度测试与原始运行;Anthropic、Gemini、ChatGPT 与 Ollama 路线还没测。

## 贡献

欢迎 pull request。测试离线跑、免网络免真输入。装法与让它在别人机器上安全跑 rules 见 [CONTRIBUTING.zh.md](CONTRIBUTING.zh.md)。

**我们怎么审贡献。** 每个改动落地前由维护者审。2026-12-15 起,外部 PR 不原样合:我们把改动连同测试移植进自己的树,在 commit 里点名 PR 并把作者加为 co-author。`make ci` 不过什么都不落地(全部测试离线、secret 扫描、依赖审计、workflow 政策)。安全门仍在发送、删除、购买、付款与凭据前问,没答案就是否。细节见 [CONTRIBUTING.zh.md](CONTRIBUTING.zh.md#how-we-review-contributions)。

```bash
make test                     # Python 测试,然后 Swift 测试(CI 在 macOS 上跑同样的)
```

## 许可证

MIT。见 [LICENSE](LICENSE)。

可选的 pointer lane 与 Steelman Labs 的 [Dexter-1 0.8B](https://huggingface.co/SteelmanLabs/Dexter-1-0.8B) 对话,其模型与 [服务代码](https://github.com/Steelman-Labs/dexter) 按 Apache 2.0 许可。两者都不捆绑;服务你自己跑。
