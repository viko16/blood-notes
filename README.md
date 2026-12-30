# Blood Notes

一个用 [Blood](https://github.com/anomalyco/blood) 写的 macOS 浮动 Markdown 编辑器。只有一篇随手记。切换应用时它留在屏幕上，关掉窗口再打开，接着写同一篇笔记。

<img src="docs/screenshot.png" width="400" alt="深色模式下的随手记，包含标题、任务列表、引用和底部格式栏">

## 安装

需要 Apple Silicon Mac 和 macOS 15 或更高版本。从 [Releases](https://github.com/viko16/blood-notes/releases) 下载 `Blood-Notes-macOS-arm64.zip`，解压后将 `Blood Notes.app` 拖到“应用程序”。

发行包使用本地临时签名，未经 Apple 公证。macOS 可能阻止首次打开，也可以按下文从源码构建。

## 使用

- 光标所在行显示 Markdown 标记，离开后恢复排版。选中一段文字，用左下角的按钮加粗、倾斜、标为行内代码或插入链接。
- 在行首输入 `[]` 再按空格创建任务。移到另一行后，点击复选框切换完成状态。列表和引用按回车续写，空项再按回车退出。Tab 和 ⇧Tab 调整列表缩进。
- 拖动标题栏移动窗口，拖动边缘调整大小。⌘W 或红色按钮关闭窗口，⌘Q 退出。Esc 保留给原生编辑和输入法。
- 应用没有 Dock 或菜单栏图标。从 Finder 或 Spotlight 再次打开，就能唤回窗口。

| 快捷键 | 功能 |
| --- | --- |
| ⌘B、⌘I、⇧⌘X | 粗体、斜体、删除线 |
| ⌘E、⌥⌘C | 行内代码、代码块 |
| ⇧⌘B、⌘K | 引用、链接 |
| ⇧⌘7、⇧⌘8、⇧⌘9 | 有序、无序、任务列表 |
| ⌥⌘1、⌥⌘2、⌥⌘3、⌥⌘0 | 设置一至三级标题或取消标题 |

支持一至六级标题、分割线和常用行内格式。可点击 HTTP 和 HTTPS 链接。图片、表格和复杂嵌套语法不保证按网页效果显示。全屏应用上方能否显示浮窗取决于 macOS 和目标应用。

## 笔记存在哪里

正文以 UTF-8 纯文本保存在 `~/Library/Application Support/app.bloodnotes.editor/Note.md`。停笔约 300 毫秒后自动保存，右下角显示“已保存”才表示写入成功。清空编辑器也会清空文件。

保存失败时，窗口保留草稿。检查权限和磁盘空间后，继续编辑或再次关闭即可重试。要用其他工具修改文件，请先退出 Blood Notes，避免覆盖外部修改。

## 从源码构建

安装 Xcode Command Line Tools 和 [Blood 0.0.28](https://github.com/anomalyco/blood/releases/tag/v0.0.28)，确保 `blood` 在 PATH 中。在仓库根目录运行以下命令。

```sh
make test
make
open "build/Blood Notes.app"
```

## 许可

[MIT](LICENSE) · [Blood 运行时声明](notices/Blood.txt) · 编辑交互参考 [Tinycast Notes](https://tinycast.dev/docs/features/notes/)
