# <img src="docs/icon.png" width="40" height="40" alt=""> Blood Notes

Blood Notes 是用 Blood 编写的 macOS 浮动 Markdown 笔记应用。切换应用时，笔记留在屏幕上。关掉窗口再打开，接着写同一篇。

<img src="docs/screenshot.png" width="544" alt="浅色模式下的「海边散步」笔记，包含任务列表、引用、格式栏和已保存状态">

- 光标所在行显示 Markdown 标记，移开后自动排版。选中文字，也可以用底部格式栏加粗、倾斜、标为行内代码或插入链接。
- 在行首输入 `[]` 再按空格创建任务。移到另一行后，点击复选框就能勾选或取消勾选。

## 安装

在搭载 Apple 芯片、运行 macOS 15 或更高版本的 Mac 上，用 Homebrew 安装。

```sh
brew install --cask viko16/tap/blood-notes
```

发行版未经 Apple 公证，macOS 可能阻止首次打开。

Blood Notes 没有 Dock 或菜单栏图标。按 ⌘W 关闭窗口后，从 Finder 或 Spotlight 再次打开即可唤回。按 ⌘Q 退出应用。

启动或重新打开窗口时，笔记会出现在鼠标所在的屏幕上。同一块屏幕上会恢复原位，换屏时会尽量保留窗口大小和相对位置。把笔记放在屏幕边上，换屏后也会尽量保持原来的边距。窗口已打开时，再次唤起只会聚焦笔记。

## 笔记存在哪里

笔记自动保存在 `~/Library/Application Support/app.bloodnotes.editor/Note.md`。右下角显示“已保存”才表示写入成功。清空编辑器也会清空文件。

[开发文档](DEVELOPMENT.md) · [MIT](LICENSE) · 编辑交互参考 [Tinycast Notes](https://tinycast.dev/docs/features/notes/)
