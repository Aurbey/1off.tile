[English](README.md) | 简体中文

# 1off.tile

1off.tile 是基于开源 [Rectangle 2.0.6](https://github.com/rxhanson/Rectangle/releases/tag/v2.0.6) 的 macOS 窗口管理器，由 Denis Pervov（Aurbey）维护。可用快捷键移动和调整窗口大小，也可以把窗口拖到屏幕边缘进行吸附。

## 从源代码构建

0.0.1（构建号 1）是开发版本，目前没有公开的 1off.tile 安装包。请参阅[构建与验证指南](docs/BUILD.md)。本项目不使用 Rectangle 的安装包、Homebrew cask 或自动更新通道。

开发版本的界面仅支持英语。首次运行时，请按照 macOS 的提示授权。如果可以选择单个应用，请只选择需要管理窗口的应用。请勿为了测试关闭系统保护。

## URL 命令和配置

```sh
open -g 'oneoff-tile://execute-action?name=left-half'
```

偏好设置域为 `pro.1off.tile`，与 Rectangle 独立。请参阅[配置路径](docs/BUILD.md#configuration-paths)和[终端命令](TerminalCommands.md)。

## 路线图与许可

[路线图](docs/ROADMAP.md)中的未来版本尚未实现。[LICENSE](LICENSE) 保留了 Rectangle 和 Spectacle 的原始版权及 MIT 许可声明。
上游原版的 Big Sur 图标由 Giovanni Maria Cusaro（@gmcusaro）设计，Liquid Glass 图标由 Alexander Käßner（@alexkaessner）设计。
