# Contributing to Typeback

Thanks for your interest in Typeback! Issues and pull requests are welcome, in English or 中文.

By participating, you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Reporting bugs and requesting features

- Search [existing issues](https://github.com/pengpengliu/typeback/issues) first.
- Use the issue templates. For bugs, include your macOS version, Typeback version, the input sources you use, and steps to reproduce.
- For security problems, do **not** open a public issue; see [SECURITY.md](SECURITY.md).

## Development setup

Requirements: macOS 13+, Xcode 15+ (Swift 5.9+). Xcode 26+ on macOS 26 is needed to compile the Liquid Glass icon (`Resources/Typeback.icon`); older Xcode falls back to the flat `AppIcon.icns`.

```bash
swift test            # unit tests (TypebackCore)
swift run Typeback    # development build
scripts/build-app.sh  # dist/Typeback.app
```

Project layout:

| Path | Purpose |
| --- | --- |
| `Sources/TypebackCore` | Testable logic: idle monitor, input source switching, preferences, permissions, launch at login |
| `Sources/Typeback` | AppKit/SwiftUI app: menu bar, settings window, app lifecycle |
| `Tests/TypebackCoreTests` | Unit tests |
| `Resources` | `Info.plist`, app icon (`.icns` and editable `.svg`) |
| `scripts/build-app.sh` | Builds and ad-hoc signs `dist/Typeback.app` |

The global keyboard monitor needs Accessibility permission. When you run a development build, macOS asks for permission for the binary (or your terminal), not for an installed `Typeback.app`.

## Pull requests

1. Fork the repo and create a branch from `main`.
2. Keep changes focused; one topic per pull request.
3. Add or update tests in `Tests/TypebackCoreTests` for logic changes, and make sure `swift test` passes.
4. For UI changes, include a screenshot or a short recording.
5. Add a line under `## [Unreleased]` in [CHANGELOG.md](CHANGELOG.md) for user-visible changes.
6. Write commit messages in the imperative mood. [Conventional Commits](https://www.conventionalcommits.org/) prefixes such as `feat:`, `fix:`, `docs:` are encouraged.

CI (GitHub Actions, `macos-15`) runs the tests and builds a universal app for every pull request.

## Releasing (maintainers)

1. Move the `## [Unreleased]` entries in `CHANGELOG.md` into a new `## [X.Y.Z] - YYYY-MM-DD` section, update the compare links, and bump `CFBundleShortVersionString` in `Resources/Info.plist`.
2. Merge to `main`.
3. Tag and push:

   ```bash
   git tag -a vX.Y.Z -m "Typeback X.Y.Z"
   git push origin vX.Y.Z
   ```

4. The `Build` workflow sets the version from the tag, builds `Typeback.zip` and its SHA-256 checksum, and creates the GitHub Release with notes from the changelog.

## License

By contributing, you agree that your contributions will be licensed under the [MIT License](LICENSE).
