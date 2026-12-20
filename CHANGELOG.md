# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- New app icon: a white swallow on black, made with Icon Composer so it gets Liquid Glass and the light, dark and tinted styles on macOS 26. macOS 13–15 show a flat version of the same icon.
- Building the app now needs Xcode 26 on macOS 26 to include the new icon; older Xcode builds still work and use the flat icon.

## [0.1.2] - 2026-12-19

### Added

- New app icon and mascot: a swallow returning to its nest, standing for “typing back” to your default input source.
- New menu bar icon: a keyboard with a reset badge, drawn as a template image so it follows light and dark menu bars.
- MIT license, bilingual README (English and 简体中文), contributing guide, code of conduct, security policy, and issue and pull request templates.
- Release builds now ship a `Typeback.zip.sha256` checksum, and release notes are taken from this changelog.

## [0.1.1] - 2026-12-19

### Fixed

- A blank “Typeback 设置” window no longer appears when switching screens or Spaces ([#1](https://github.com/pengpengliu/typeback/pull/1)).

## [0.1.0] - 2026-10-28

### Added

- First public release: a menu bar app that switches the input source back to a chosen target (ABC by default) after the keyboard has been idle for a configurable number of seconds.
- Settings window for idle time, target input source, enable/disable, and launch at login.
- Accessibility permission detection and guidance.
- Universal (Apple Silicon + Intel) build and GitHub Actions release workflow.

[Unreleased]: https://github.com/pengpengliu/typeback/compare/v0.1.2...HEAD
[0.1.2]: https://github.com/pengpengliu/typeback/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/pengpengliu/typeback/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/pengpengliu/typeback/releases/tag/v0.1.0
