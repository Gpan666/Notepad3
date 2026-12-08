# Notepad3（标签栏版 / Tabbed Edition）

**一款快速、轻量的 Windows 文本编辑器（基于 Scintilla），本分支新增多标签页编辑**

[![许可证](https://img.shields.io/badge/许可证-BSD%203--Clause-blue.svg?style=flat-square)](https://opensource.org/licenses/BSD-3-Clause)
[![CI](https://img.shields.io/github/actions/workflow/status/Gpan666/Notepad3/build.yml?style=flat-square&label=CI&branch=tabs)](https://github.com/Gpan666/Notepad3/actions/workflows/build.yml)
[![发布版](https://img.shields.io/github/v/release/Gpan666/Notepad3?style=flat-square&label=Release&color=0e7490)](https://github.com/Gpan666/Notepad3/releases/tag/tabs-latest)

[下载安装包](https://github.com/Gpan666/Notepad3/releases/tag/tabs-latest) · [上游项目](https://github.com/rizonesoft/Notepad3) · [使用文档](https://rizonesoft.com/documents/notepad3/) · [常见问题](readme/faq/FAQ.md)

---

## 致上游

本项目基于 [rizonesoft/Notepad3](https://github.com/rizonesoft/Notepad3) 上游的最新代码，完整保留了上游的全部功能与特性。**衷心感谢上游作者 Rizonesoft 及所有 Notepad3 贡献者**多年来的维护与开源精神，才使得这个分支得以实现。同时感谢 [Notepad2](https://www.flos-freeware.ch/notepad2.html)、[Notepad2-mod](https://xhmikosr.github.io/notepad2-mod/)、[Scintilla](https://www.scintilla.org/) 等前人项目，以及标签栏交互所参考的 [Notepad--](https://github.com/cxasm/notepad--)。

本分支仅在上游基础上增加了标签栏相关功能，除特别说明外，上游文档（[readme/](readme/) 目录）均适用。

---

## 本版本修改（标签栏版）

本仓库是上游最新 master 的一个分支（`tabs`），在**完整保留上游全部功能**（grepWin、TinyExpr++、拖放、编码检测等）的基础上，增加了多标签页编辑。标签栏的交互方式参考了 [Notepad--](https://github.com/cxasm/notepad--)。

主要改动：

- **多标签页编辑**：在标签栏中同时打开多个文档，点击标签切换；支持右键菜单（关闭当前 / 关闭其他 / 关闭全部 / 移到新窗口）。
- **单窗口**：从资源管理器或命令行打开多个文件时，全部作为标签进入同一个窗口，不再弹出多个窗口。
- **会话历史**：退出时把打开的文档列表保存到 `%APPDATA%\Notepad3\session.ini`，下次启动自动恢复上次未手动关闭的标签。
- **标签标题字体**：使用 Notepad3 自身的界面字体（与菜单/对话框一致），而非固定字体。
- **可设为默认应用**：安装程序注册了 App Paths、ProgID 与常见文本类型的 OpenWithProgids，安装后可在 Windows「选择应用」中选中 Notepad3 并设为默认。
- **「新建」也开标签**：`Ctrl+N` 新建空文档同样会保留已有标签。
- **CI 自动发布**：`tabs` 分支每次 push 都会由 GitHub Actions 重新编译，并把安装包自动更新到[发布页](https://github.com/Gpan666/Notepad3/releases/tag/tabs-latest)。

下载安装包：[Notepad3 标签栏版（最新）](https://github.com/Gpan666/Notepad3/releases/tag/tabs-latest)。

---

Notepad3 是一款免费、开源、支持语法高亮的 Windows 文本编辑器，基于 [Scintilla](https://www.scintilla.org/) 编辑组件与 [Lexilla](https://www.scintilla.org/Lexilla.html) 词法分析库。它内存占用小，同时足以胜任专业编程与日常文本编辑。

> Notepad3 基于 Florian Balmer 的 [Notepad2](https://www.flos-freeware.ch/notepad2.html) 和 XhmikosR 的 [Notepad2-mod](https://xhmikosr.github.io/notepad2-mod/) 代码；MiniPath 基于 Florian Balmer 的 metapath。

## 功能特性

### 编辑

- **代码折叠**，支持全部展开/折叠
- **书签**，便于在文件内快速跳转
- **单词自动补全**，可配置填充字符
- **标记所有匹配项**，并显示出现次数
- **查找与替换**，基于 [PCRE2](https://github.com/PCRE2Project/pcre2) 正则表达式引擎
- **[专注视图](readme/focusedview/FocusedView.md)** —— 只显示与当前单词/选区匹配的行（Ctrl+Alt+V），支持折叠、书签与高亮模式
- **[TinyExpr++](readme/tinyexprcpp/TinyExprPP.md)** —— 内联数学表达式求值，80 多个函数（输入 `expression=?` 就地求值，行号中使用 `${expr}`）
- **撤销/重做**，保留选区状态
- **Visual Studio 风格**的整行复制/粘贴（未选中内容时）
- **虚拟空格**矩形选择（Alt+拖动）
- **加速单词导航**，可配置分隔符
- **插入 GUID** 到文档中
- **[剪贴板监听模式](readme/config/ClipboardMonitoring.md)**（`/b` 命令行开关）—— 自动把复制的文本粘贴到光标处，可配置分隔符、时间戳与启动最小化延迟；通过「编辑 → 切换剪贴板监听」关闭，无需关闭编辑器

### 语法高亮

支持 55 种以上语言，包括：

> ANSI Art、ANSYS APDL、Apache 配置、汇编、AutoHotkey、AutoIt3、AviSynth、Awk、批处理、C/C++、C#、CMake、CoffeeScript、CSS、CSV、D、Dart、Diff、F77/Fortran、Go、HTML/XML、Java、JavaScript、JSON、Julia、Kotlin、KiXtart、LaTeX、Lua、Makefile、Markdown、MATLAB、Nim、NSIS、Pascal、Perl、PHP、PowerShell、Python、R/S-Plus、注册表、资源脚本、Ruby、Rust、Shell 脚本、SQL、SystemVerilog、Tcl、TOML、VBScript、VHDL、Verilog、Visual Basic、YAML 等。

### 文件处理

- **[AES-256 Rijndael](readme/encryption/Encryption.md)** 加密/解密（软件内与命令行批处理工具）
- **[编码检测](readme/uchardet/EncodingDetection.md)**，由 [uchardet](https://www.freedesktop.org/wiki/Software/uchardet/) 驱动
- **文件变动监控**，可配置检查间隔
- **[`.LOG` 自动时间戳](readme/config/FileContentFlags.md#log-auto-timestamp)** —— 首行为 `.LOG` 的文件在打开时追加当前日期时间，与经典记事本一致
- **[Emacs 文件变量](readme/config/FileContentFlags.md#emacs-file-variables)** 支持（编码、模式、制表符宽度等）
- **文件历史**，保留光标位置与编码
- **便携设计** —— 可从 U 盘运行，使用相对路径存储

### 搜索

- **grepWin** —— 集成的文件内搜索工具，支持正则（**Ctrl+Shift+F**）
- **超链接热点高亮** —— Ctrl+点击在浏览器打开，Alt+点击在编辑器中加载

### 用户界面

- **高 DPI 感知**，配备高清工具栏图标
- **深色模式**，可自定义颜色
- **可自定义状态栏**，16 个可配置字段（行、列、编码、[TinyExpr++](readme/tinyexprcpp/TinyExprPP.md) 求值、Unicode 码点等）
- **可自定义工具栏标签** —— 在图标旁显示功能名称
- **缩放** 10% 到 1000%（Ctrl+滚轮或工具栏按钮）
- **透明窗口模式**，可配置不透明度

### 本地化

26 种语言翻译：

> 南非荷兰语、白俄罗斯语、中文（简体与繁体）、荷兰语、英语（美国与英国）、芬兰语、法语、德语、希腊语、印地语、匈牙利语、印尼语、意大利语、日语、韩语、波兰语、葡萄牙语（巴西与葡萄牙）、俄语、斯洛伐克语、西班牙语、瑞典语、土耳其语、越南语

### 配套工具

- **[MiniPath](minipath/)** —— 快速文件浏览插件（Ctrl+M）
- **[grepWin](grepWin/)** —— 强大的跨文件搜索替换工具

## 系统要求

- **操作系统**：Windows 8.1、10 或 11
- **架构**：x86（Win32）、x64、x64（AVX2）、ARM64

## 下载与安装

本标签栏版：[GitHub 发布页](https://github.com/Gpan666/Notepad3/releases/tag/tabs-latest)（安装程序与便携版）

上游官方版本：

| 渠道 | 链接 |
|------|------|
| **稳定版** | [rizonesoft.com/downloads/notepad3](https://rizonesoft.com/downloads/notepad3/) |
| **GitHub Releases** | [github.com/rizonesoft/Notepad3/releases](https://github.com/rizonesoft/Notepad3/releases) |

Notepad3 完全**便携**，无需安装，解压后运行 `Notepad3.exe` 即可，设置保存在可执行文件旁的 `Notepad3.ini` 中。若需替换 Windows 记事本，请参见[官方文档](https://rizonesoft.com/documents/notepad3/)。

## 从源码编译

Notepad3 使用 **Visual Studio 2022**（工具集 v143）与 Windows SDK 编译。

```powershell
# 还原 NuGet 包（只需一次）
nuget restore Notepad3.sln

# 编译指定平台
Build\Build_x64.cmd Release

# 编译所有平台（Win32、x64、x64_AVX2、ARM64）
Build\BuildAll.cmd Release

# 或直接使用 MSBuild
msbuild Notepad3.sln /m /p:Configuration=Release /p:Platform=x64
```

编译前请运行 `Version.ps1`，从 `Versions\` 目录的模板生成版本头文件。

## 配置

Notepad3 使用便携的 INI 文件保存所有设置。按 **Ctrl+F7** 可直接在编辑器中打开它。

- **界面设置**（`[Settings]`）—— 通过「菜单 → 设置」管理
- **高级设置**（`[Settings2]`）—— 手动编辑，多数需重启生效
- **状态栏**（`[Statusbar Settings]`）—— 自定义字段布局、顺序与宽度
- **工具栏标签**（`[Toolbar Labels]`）—— 在图标旁显示功能名称

📖 **完整配置参考：** [readme/config/Configuration.md](readme/config/Configuration.md)

🎨 **方案、样式与主题：** [readme/schema/CustomSchema.md](readme/schema/CustomSchema.md) —— 分层覆盖模型、样式迷你语言、「视图 → 自定义方案」（**F12**），以及如何导出/导入/收集自定义主题

📄 **文件内容标记**（`.LOG`、Emacs 文件变量、编码标签、shebang 词法提示）：[readme/config/FileContentFlags.md](readme/config/FileContentFlags.md) —— 可写入文件内以控制 Notepad3 的打开或高亮方式

## 命令行选项

Notepad3 支持继承自 Notepad2 / Notepad2-mod 的大量命令行开关，以及若干 Notepad3 专属扩展。所有开关不区分大小写，可用 `/` 或 `-` 作为前缀。

```bat
Notepad3.exe /utf8sig /crlf d:\temp\Test.txt        :: 以 UTF-8 BOM + CRLF 打开
Notepad3.exe /g 250,5 src\Notepad3.c                :: 跳转到第 250 行第 5 列
Notepad3.exe /m TODO main.c                         :: 打开并查找第一个 "TODO"
Notepad3.exe /b /i                                  :: 剪贴板模式，从托盘启动
                                                     ::（在短暂的最小化前窗口中
                                                     ::  按住 Ctrl 可保持编辑器可见）
Notepad3.exe /v report.log                          :: 静默打印并退出
Notepad3.exe /?                                     :: 内置帮助对话框
```

开关概览：

- **文件参数与多文件** —— 位置路径、`+`、`-`、`/y`、`/z`
- **编码** —— `/ansi`、`/unicode`、`/unicodebe`、`/utf8`、`/utf8sig`、`/e <name>`
- **换行符** —— `/crlf`、`/cr`、`/lf`
- **导航与搜索** —— `/g`、`/m`（支持正则/大小写/反斜杠修饰符）
- **文件监控** —— `/l`、`/l0`、`/l1`
- **新建文档** —— `/q`、`/qs`、`/c`
- **剪贴板收集器** —— `/b`（与 `/i` 合用时支持延迟最小化与 Ctrl 跳过）
- **词法分析器** —— `/s`、`/d`、`/h`、`/x`
- **窗口位置与行为** —— `/p`（含预设）、`/t`、`/i`、`/o`
- **窗口复用 / 单实例** —— `/n`、`/ns`、`/r`、`/rs`、`/rp`
- **打印** —— `/v`、`/vd`
- **INI 与提权** —— `/f`、`/f0`、`/u`
- **Shell 集成** —— `appid=`、`sysmru=`

⌨️ **完整参考：** [readme/cmdln/CmdLnOptions.md](readme/cmdln/CmdLnOptions.md) —— 每个开关的参数、示例、持久化说明及与 Notepad2/Notepad2-mod 的兼容性

## 菜单与命令

以贴近软件内菜单树的结构，介绍 Notepad3 菜单与右键菜单中每一项的用户可见说明，涵盖文件、编辑、搜索、视图、外观、设置、帮助，以及四个右键菜单，并标注每个命令的快捷键、行为说明与深入文档链接。

📋 **菜单参考：** [readme/MenuEntriesAndCmds.md](readme/MenuEntriesAndCmds.md)

## 文件路径处理

介绍 Notepad3 如何把可点击链接、选中文本与路径形状的标记转换为真实文件 —— 包括带行号的裸路径（`file.c:42`、`file.c(42)`）、`file:///` URL、相对路径锚定规则（当前文档目录 → 工作目录）、环境变量展开，以及两个新的选区命令「打开选区所在文件夹」/「从选区打开文件」。

🗂️ **文件路径参考：** [readme/paths/FilePathHandling.md](readme/paths/FilePathHandling.md)

## 键盘快捷键

列出 Notepad3 支持的全部按键组合 —— 文件、编辑、视图、搜索、自定义，按菜单分组，并标注 Notepad2 → Notepad3 的改动。

⌨️ **Notepad3 快捷键：** [readme/KeyboardShortcuts.md](readme/KeyboardShortcuts.md)
🗂️ **MiniPath 快捷键：** [readme/minipath/KeyboardShortcuts.md](readme/minipath/KeyboardShortcuts.md)

## 常见问题

继承自 Notepad2 / Notepad2-mod 并针对 Notepad3 更新的常见问题 —— 安装、便携设置、正则（PCRE2）、编码、文件变更通知、`.LOG` 与 Emacs 文件变量、替换 Windows 记事本等。

❓ **常见问题：** [readme/faq/FAQ.md](readme/faq/FAQ.md)

## 参与贡献

欢迎贡献！参与方式：

1. **报告问题** —— [提交 issue](https://github.com/rizonesoft/Notepad3/issues)，附上复现步骤
2. **提交拉取请求** —— Fork 仓库，创建功能分支，向 `master` 提交 PR
3. **翻译** —— 在 `language\` 目录新增或改进翻译
4. **帮忙推广** —— 给仓库点星并分享给他人

如需支持，请访问 [rizonesoft.com/contact-us](https://rizonesoft.com/contact-us)。

## 致谢

Notepad3 建立在以下项目的工作之上：

| 项目 | 作者 | 作用 |
|------|------|------|
| [Notepad2](https://www.flos-freeware.ch/notepad2.html) | Florian Balmer | 原始编辑器 |
| [Notepad2-mod](https://xhmikosr.github.io/notepad2-mod/) | XhmikosR | 扩展分支 |
| [Scintilla](https://www.scintilla.org/) 5.5.8 | Neil Hodgson | 编辑组件 |
| [Lexilla](https://www.scintilla.org/Lexilla.html) 5.4.6 | Neil Hodgson | 语法高亮 |
| [PCRE2](https://github.com/PCRE2Project/pcre2) 10.47 | PCRE2 Project | 正则引擎 |
| [TinyExpr++](https://blake-madden.github.io/tinyexpr-plusplus/) | Blake Madden | 表达式求值 |
| [uchardet](https://www.freedesktop.org/wiki/Software/uchardet/) | Mozilla / freedesktop | 编码检测 |
| Fugue 图标 | Yusuke Kamiyamane | 工具栏图标 |

特别感谢上游 [rizonesoft/Notepad3](https://github.com/rizonesoft/Notepad3) 团队，以及标签栏交互参考项目 [Notepad--](https://github.com/cxasm/notepad--)。

## 评测

- [Notepad3 是一款支持众多编程语言的高级文本编辑器](https://www.ghacks.net/2020/08/11/notepad3-is-an-advanced-text-editor-that-supports-many-programming-languages/) —— gHacks
- [Nsane 论坛上的 Notepad3 评测](https://www.nsaneforums.com/topic/382910-guidereview-notepad3-is-an-advanced-text-editor-that-supports-many-programming-languages/) —— Nsane Forums

## 许可证

Notepad3 采用 [BSD 3-Clause 许可证](License.txt)。

版权所有 © 2008–2026 [Rizonesoft](https://rizonesoft.com)。保留所有权利。

---

[![赞助](https://img.shields.io/badge/赞助-%E2%9D%A4-ea4aaa?style=flat-square&logo=github)](https://github.com/sponsors/rizonesoft)
[![捐赠](https://img.shields.io/badge/捐赠-PayPal-blue.svg?style=flat-square&logo=paypal)](https://www.paypal.com/donate/?hosted_button_id=7UGGCSDUZJPFE)
