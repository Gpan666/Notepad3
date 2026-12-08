# Notepad3 标签栏功能（Tabbed Edition）

本分支在 Notepad3 中引入多标签编辑。标签栏核心实现位于：

- `src/TabDoc.c` / `src/TabDoc.h` — 标签条的创建、布局、绘制、切换、关闭与会话恢复
- `src/Notepad3Util.c` / `src/Notepad3Util.h` — 标签相关工具函数
- `language/*/menu_*.rc` — 各语言的「Close Tab」菜单项

标签栏原作来自 [LdotJdot/LumPad](https://github.com/LdotJdot/LumPad)（BSD-3-Clause），版权归 LdotJdot 所有；Notepad3 上游版权归 Rizonesoft 所有。

## 功能

| 功能 | 说明 |
|------|------|
| 多标签打开 | 同一主窗口内打开多个文档，标签显示文件名，悬停提示完整路径 |
| 标签切换 | 点击标签切换；用命令行或拖放再次打开已打开的文件时自动切到对应标签 |
| 修改标记 | 文档的修改状态同步显示在标签标题上 |
| 关闭标签 | 点击标签关闭按钮，或使用 `Ctrl+F4` |
| 标签右键菜单 | 关闭当前标签 / 关闭其他标签 / 关闭全部标签 / 拆分标签到新窗口 |
| 会话恢复 | 退出时把打开的文档写入 INI 的 `[Session]` 段，启动时恢复 |
| 外部改动提示 | 切回磁盘上已变动的标签时提示 |
| 深色模式 | 标签栏随主题切换配色 |

## 快捷键

| 快捷键 | 功能 |
|--------|------|
| `Ctrl+F4` | 关闭当前标签 |

## 构建

1. `nuget restore Notepad3.sln`（一次即可）
2. 在仓库根目录运行 `Version.ps1` 生成 `src\VersionEx.h` 与清单片段
3. 构建，例如：

```
msbuild Notepad3.sln /m /p:Configuration=Release /p:Platform=x64
```

Release x64 产物通常位于 `Bin\Release_x64_v145\Notepad3.exe`。

也可直接运行 `CompileNotepad3_x64_Release.bat` 快速编译主程序。

## 实现来源与致谢

标签栏代码基于 [LdotJdot/LumPad](https://github.com/LdotJdot/LumPad)（v7.26.507.11），其 BSD-3-Clause 版权声明保留在 About 对话框与 `src/Dialogs.c` 中。上游 Notepad3 的 BSD-3-Clause 声明见 `Build/Docs/License.txt`。
