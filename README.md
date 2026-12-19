<p align="center">
  <img src="Resources/AppIcon.svg" width="128" height="128" alt="Typeback icon">
</p>

<h1 align="center">Typeback</h1>

<p align="center">
  A tiny native macOS menu bar app that switches your input source back to ABC after you stop typing.
</p>

<p align="center">
  <a href="https://github.com/pengpengliu/typeback/releases/latest"><img src="https://img.shields.io/github/v/release/pengpengliu/typeback?sort=semver" alt="Latest release"></a>
  <a href="https://github.com/pengpengliu/typeback/actions/workflows/build.yml"><img src="https://github.com/pengpengliu/typeback/actions/workflows/build.yml/badge.svg" alt="Build"></a>
  <img src="https://img.shields.io/badge/macOS-13%2B-blue" alt="macOS 13+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/pengpengliu/typeback" alt="MIT License"></a>
</p>

<p align="center">
  English · <a href="README.zh-CN.md">简体中文</a>
</p>

---

If you switch between a CJK input method and ABC all day, you know the moment: you come back to the keyboard, type a shortcut or a command, and get Chinese characters instead. Typeback watches global keyboard activity and, once the keyboard has been idle for a few seconds, quietly switches the current input source back to the one you choose (ABC by default).

## Meet the mascot

<img src="docs/assets/mascot.svg" width="200" align="right" alt="Typeback mascot: a swallow landing back on its nest">

Typeback's mascot is a **returning swallow**. Swallows are famous for flying back to the same nest every spring, no matter how far they have travelled. Typeback does the same for your keyboard: wander off to Pinyin, Japanese, or any other input source, and once you pause, it brings you back home to ABC.

The swallow also appears in the app icon. Its source is [`Resources/TypebackMark.svg`](Resources/TypebackMark.svg).

<br clear="right">

## Features

- **Idle reset**: switches back to your target input source after N seconds without a key press (default 10 s, configurable from 1 s to 1 h).
- **Any target**: pick ABC, U.S., or any other enabled keyboard layout or input method.
- **Menu bar only**: no Dock icon; enable or pause it from the menu bar at any time.
- **Launch at login**: optional, synced with macOS Login Items.
- **Native and lightweight**: Swift + AppKit/SwiftUI, universal binary for Apple Silicon and Intel, no network access, no analytics.

## Installation

1. Download `Typeback.zip` from the [latest release](https://github.com/pengpengliu/typeback/releases/latest).
2. Unzip it and move `Typeback.app` to `/Applications`.
3. Open Typeback. The build is ad-hoc signed and not notarized yet, so macOS may block the first launch. Either go to **System Settings → Privacy & Security** and click **Open Anyway**, or run:

   ```bash
   xattr -dr com.apple.quarantine /Applications/Typeback.app
   ```

4. Grant Accessibility permission when prompted (see below).

Requires macOS 13 Ventura or later.

## Usage

Click the Typeback icon in the menu bar to:

- turn automatic switching on or off,
- see the current target input source and idle timeout,
- open **Settings…** to change the idle time, the target input source, and launch at login.

## Permissions

Typeback listens to global `keyDown` events to know when the keyboard is idle, so it needs **Accessibility** permission:

```text
System Settings → Privacy & Security → Accessibility
```

Without it, Typeback stays in the menu bar but does not start monitoring. After granting access, click “重新检查” (Recheck) in the settings window; no restart is needed.

Typeback only records *that* a key was pressed, to reset its timer. It never reads, stores, or sends what you type.

## Building from source

Requirements: macOS 13+, Xcode 15+ (Swift 5.9+).

```bash
git clone https://github.com/pengpengliu/typeback.git
cd typeback

swift test            # run unit tests
swift run Typeback    # run a development build
scripts/build-app.sh  # build dist/Typeback.app

# universal binary (Apple Silicon + Intel)
ARCHS="arm64 x86_64" scripts/build-app.sh
```

## Known limitations

- No per-app input source rules.
- Mouse, trackpad, scrolling, and focus changes do not reset the idle timer.
- Releases are ad-hoc signed; Developer ID signing and notarization are not set up yet.

## Contributing

Bug reports, ideas, and pull requests are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) first, and note that this project follows a [Code of Conduct](CODE_OF_CONDUCT.md). Release history is in [CHANGELOG.md](CHANGELOG.md).

## License

[MIT](LICENSE) © 2026 Liu Pengpeng
