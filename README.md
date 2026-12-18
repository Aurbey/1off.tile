# NoiseOFF.tangle

NoiseOFF.tangle is a macOS window manager forked from the open-source [Rectangle](https://github.com/rxhanson/Rectangle). It retains Rectangle's keyboard shortcuts and drag-to-edge snapping, with a separate application identity, preferences and URL scheme.

## Build from source

Version 0.0.1 is an internal development build. Settings → About shows the product version, Rectangle base and license. See [Build and validation](docs/BUILD.md) for the Xcode commands and local signing checks. This fork does not use Rectangle's installer, Homebrew cask or update channel.

For the first run, quit other window managers and grant NoiseOFF.tangle access only to the apps you want it to move. Do not grant a blanket system protection override for testing.

## URL commands

The fork uses the `noiseoff-tangle` scheme and the `pro.1off.noiseoff.tangle` preference domain. Open a window in an app you have individually authorized before running a window action:

```sh
open -g 'noiseoff-tangle://execute-action?name=left-half'
```

See [Terminal commands](TerminalCommands.md) for fork-specific examples.

## Development

- `main` is the product branch.
- `upstream-sync` mirrors Rectangle without fork changes.
- Branch `feature/*`, `fix/*` and `integration/*` from `main`.

See the [upstream sync procedure](docs/UPSTREAM.md) and [roadmap](docs/ROADMAP.md).

## License

Copyright and MIT license notices from [Rectangle](https://github.com/rxhanson/Rectangle) are preserved in [LICENSE](LICENSE). Rectangle Pro is a separate project.
