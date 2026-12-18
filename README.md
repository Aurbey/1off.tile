# 1off.tile

English | [简体中文](README.zh-Hans.md)

1off.tile is a macOS window manager forked from the open-source [Rectangle](https://github.com/rxhanson/Rectangle). It retains Rectangle's keyboard shortcuts and drag-to-edge snapping, with a separate application identity, preferences and URL scheme.

## Build from source

1off.tile **0.0.1 (1)** is a build-from-source development version maintained by Denis Pervov (Aurbey). Settings → About shows the product version, the [Rectangle 2.0.6 base](https://github.com/rxhanson/Rectangle/releases/tag/v2.0.6) and the license. There is no public 1off.tile release. See [Build and validation](docs/BUILD.md) for the Xcode commands and local signing checks. This fork does not use Rectangle's installer, Homebrew cask or update channel.

The development interface is English only. Quit other window managers before testing. In System Settings → Privacy & Security, follow the access panel shown by macOS. If you can choose individual apps, select only those you want to manage. Review broader access separately. See [permissions](docs/BUILD.md#permissions).

## Help

Open the menu bar icon to find Help. Keyboard Shortcuts opens Settings → Shortcuts. To reserve space for one app, enable Show Pin Mode in menu under Behavior. Bring the app to the front, choose Use [Application] as Pinned App, then Enable Pin Mode. Other window actions use the remaining area.

Use [GitHub Issues](https://github.com/Aurbey/1off.tile/issues) for ordinary bugs and feature requests. Keep security reports private and follow [SECURITY.md](SECURITY.md).

## URL commands

The fork uses `oneoff-tile://` and the `pro.1off.tile` preference domain. Its configuration files are separate from Rectangle’s; see [configuration paths](docs/BUILD.md#configuration-paths). Open a window in an app that macOS allows 1off.tile to manage before running a window action:

```sh
open -g 'oneoff-tile://execute-action?name=left-half'
```

See [Terminal commands](TerminalCommands.md) for fork-specific examples.

## Development

- `main` is the product branch.
- `upstream-sync` mirrors Rectangle without fork changes.
- Branch `feature/*`, `fix/*` and `integration/*` from `main`.

See the [upstream sync procedure](docs/UPSTREAM.md) and [roadmap](docs/ROADMAP.md).

## License

Copyright and MIT license notices from [Rectangle](https://github.com/rxhanson/Rectangle) are preserved in [LICENSE](LICENSE). Rectangle Pro is a separate project.
