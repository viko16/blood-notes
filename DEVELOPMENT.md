# 从源码构建 Blood Notes

在运行 macOS 15 或更高版本的 Apple 芯片 Mac 上，安装 Xcode Command Line Tools 和 [Blood 0.0.28](https://github.com/anomalyco/blood/releases/tag/v0.0.28)，确保 `blood` 在 `PATH` 中。

在仓库根目录运行测试并构建应用。构建时会自动使用本地临时签名。

```sh
make test
make
```

本地构建和发行版共用同一份笔记。请先退出发行版，再打开本地构建的应用。

```sh
open "build/Blood Notes.app"
```
