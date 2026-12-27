# 贡献
<p align="center"><a href="CONTRIBUTING.md">English</a> · 中文</p>

感谢帮助。几条规则让这个项目在人们的机器上运行得更安全。

## 环境搭建

```bash
uv venv --python 3.12 .venv
uv pip install --python .venv/bin/python -e ".[dev]"
.venv/bin/python -m pytest
```

### Windows 开发

在检出目录中用 PowerShell：

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -e ".[dev]"
.\.venv\Scripts\python.exe -m pytest
```

Win32 调用放在平台检查之后。用假调度器测试事件编码，使用合成帧，本地测试服务器只绑定回环地址。Swift 应用只能在 macOS 上构建。

## 合并闸门：`make ci`

除非 `make ci` 通过，否则不合并任何东西。CI 对每个拉取请求运行相同的目标，一部分一个作业（macOS 和 Linux；Windows 运行相同的 pytest 与 cargo 命令）。它在第一个问题处停下：

| 部分 | 目标 | 检查内容 |
| --- | --- | --- |
| Lint | `make ci-lint` | `ruff check`、`ruff format --check`、`cargo fmt --check`；mypy 打印其错误计数（目前仅报告） |
| Schema | `make ci-schema` | 协议模式有效，其示例通过校验，大脑的帧与之匹配 |
| Python | `make ci-python` | 每个测试，行覆盖率不低于 Makefile 中的下限（macOS） |
| Rust | `make ci-rust` | `cargo clippy -D warnings`（同样用于 Windows 后端），每个客户端测试 |
| Swift | `make ci-swift` | `swift build` 与 `swift test`（仅 macOS） |
| Security | `make ci-security` | gitleaks 扫全历史；pip-audit 扫每个固定版本与锁文件；cargo-deny（公告、许可证、仅 crates.io）；actionlint、zizmor 与工作流策略；泄漏扫描 |

`make fmt` 格式化 Python 和 Rust，并应用安全的 lint 修复。工具由 `scripts/ci/tools.sh`（`make tools`）固定版本并做校验和验证后装入 `.tools/`；Rust 是 rustup 固定版本工具链（`rustup toolchain install 1.98.1 --component clippy,rustfmt` 与 `rustup target add x86_64-pc-windows-msvc --toolchain 1.98.1`）。

运行 `make tools` 安装全套。单个 CI 目标只安装所需的二进制文件，需要时共享同一个固定版本的 Python 工具环境。独立的 `make ci-leaks` 与 `make ci-conflicts` 扫描使用现有的项目解释器或路径上的 Python 3.11+。`make ci-workflows` 检查工具选择。要离线只跑那项检查，用 `sh scripts/ci/test_tools.sh`。

工作流策略（由 `make ci-workflows` 检查）：不用 `pull_request_target`，每个 action 用完整提交 SHA 固定，默认只读令牌，每个作业有超时，不用 `continue-on-error`。目前在 Windows 上无法通过的测试按名字在 `tests/conftest.py` 中跳过并写明原因与问题编号，绝不跳过整个作业。

运行超过 2 分钟的测试会用每个线程的 traceback 终止 pytest（`tests/hang_guard.py`），于是挂起会很快让作业失败，而不是等到作业的时间上限。需要更长时间的测试用 `@pytest.mark.timeout_s(seconds)` 声明；`FREEFALL_TEST_TIMEOUT_S=0` 为调试器关掉该限制。覆盖率（`make ci-python`）让测试变慢，CI 运行器更慢，所以在 `make ci-python` 下超过 40 s 的测试都要标记（`--durations=40` 会列出它们）。在 Windows 上，每个 asyncio 事件循环打开两个回环 TCP 端口，循环关闭后它们仍被占用数分钟：在调用很多的测试里，共享一个循环（`asyncio.Runner`，如 `tests/test_gate_always_ask.py` 那样），而不是每次调用一个 `asyncio.run`。`tests/conftest.py` 还让这些端口在 Windows 上立即关闭（`tests/loopback_pairs.py`）。


## 我们如何评审贡献

Freefall 能看到你的屏幕并在你的应用中行动，而且很多人提交改动，所以每个改动都经过相同的步骤：

- **维护者阅读。**每个改动落地前都由维护者评审（`.github/CODEOWNERS`）。
- **外部拉取请求会被移植，而不是原样合并**（自 2026 年 12 月 15 日起；最初的 16 个是直接合并的）。当我们从外部拉取请求采纳一个改动时，会连同它的测试写进我们自己的树，在提交中注明拉取请求，并把其作者加为共同作者（`Co-authored-by`），这样你保留署名。
- **合并闸门。**`make ci` 必须通过：lint、每个测试（离线，无真实屏幕或输入），以及上面的安全检查（全历史的密钥扫描、每个固定依赖的已知漏洞审计、许可证与来源检查、工作流策略）。
- **安全闸门始终生效。**它在发送消息或邮件、删除、购买与支付、输入凭据之前先询问。60 秒内没有回答即为否；没有屏幕的客户端除非被告知，否则回答否；当 Freefall 无法确定会按下什么时，Space 或 Return 会询问。即使关闭了确认，退出应用或关闭窗口或标签页也会询问。详情：[SECURITY.md](SECURITY.md)。

## 规则

1. **测试保持离线。**无网络，无真实屏幕注入。使用 `providers/fake.py`、`decide/fake.py`、`httpx.MockTransport` 与合成帧。
2. **Dry-run（预演）保持为默认。**任何注入输入的东西都必须经过 `act/executor.py`、安全闸门与终止开关。
3. **不用厂商 SDK。**提供商适配器直接用 httpx，并遵循 `providers/base.py`（`create(model, config)`、设置 `self.timing`、错误里绝不放密钥）。
4. **绝不用远程遥测或分析。**只写本地 JSONL。
5. **任何新依赖都固定精确版本**，并说明为什么需要它。
6. **代码、测试、夹具或 git 历史中不放密钥。**

## 添加提供商

1. 添加 `src/freefall/providers/<vendor>.py`，带 `create(model, config) -> Provider`。
2. 在 `providers/__init__.py`（`VENDORS`）注册厂商标名。
3. 在 `config.py`（`DEFAULT_KEY_ENVS`）添加密钥环境变量默认值，需要时加 base URL。
4. 在 `tests/test_providers.py` 添加一个模拟流式测试。

## 添加决策器

在 `decide/<name>.py` 实现 `decide/base.py` 的 `Decider` 协议，带 `create(spec_rest, config)`，在 `decide/__init__.py` 注册，并用模拟传输测试。

## Windows 与 Linux 客户端

Windows 与 Linux 客户端是 Rust，位于 `clients/`（共享核心加每个操作系统一个 crate）；每个测试在任何操作系统上用假后端运行：`make test-clients`。线路协议是 `protocol/freefall-protocol.v1.json`；先改它，再改大脑与客户端（`make test-protocol`）。布局、技术选择以及每个操作系统的最初任务：`clients/MONOREPO.md`。

## 风格

Python 3.11+、类型标注、小模块、说明原因的朴素 docstring。发送改动前运行 `make ci`。
