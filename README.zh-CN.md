<p align="center">
  <img src="Resources/AppIcon.svg" width="128" height="128" alt="Typeback 图标">
</p>

<h1 align="center">Typeback</h1>

<p align="center">
  一个原生 macOS 菜单栏小工具：停止打字一会儿后，自动把输入法切回 ABC。
</p>

<p align="center">
  <a href="https://github.com/pengpengliu/typeback/releases/latest"><img src="https://img.shields.io/github/v/release/pengpengliu/typeback?sort=semver" alt="最新版本"></a>
  <a href="https://github.com/pengpengliu/typeback/actions/workflows/build.yml"><img src="https://github.com/pengpengliu/typeback/actions/workflows/build.yml/badge.svg" alt="构建状态"></a>
  <img src="https://img.shields.io/badge/macOS-13%2B-blue" alt="macOS 13+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/pengpengliu/typeback" alt="MIT 许可证"></a>
</p>

<p align="center">
  <a href="README.md">English</a> · 简体中文
</p>

---

经常在中文输入法和 ABC 之间来回切换的人一定遇到过：回到键盘前敲一个快捷键或命令，结果打出来一串中文。Typeback 监听全局键盘活动，键盘闲置指定秒数后，自动把当前输入源切换回你选择的输入源（默认 ABC）。

## 吉祥物

<img src="docs/assets/mascot.svg" width="200" align="right" alt="Typeback 吉祥物：一只落回巢上的燕子">

Typeback 的吉祥物是一只**归燕**。燕子不管飞多远，每年春天都会回到同一个巢。Typeback 对你的键盘做的也是同一件事：你可以切去拼音、日文或任何输入法，一旦停下来，它就把你带回 ABC 这个“家”。

这只燕子也是 App 图标的主角，源文件在 [`Resources/TypebackMark.svg`](Resources/TypebackMark.svg)。

<br clear="right">

## 功能

- **闲置自动切回**：N 秒没有按键后切回目标输入源（默认 10 秒，可设 1 秒到 1 小时）。
- **任意目标输入源**：ABC、美式英文，或任何已启用的键盘布局和输入法。
- **只在菜单栏**：不占 Dock，随时在菜单栏开启或暂停。
- **开机自动启动**：可选，与系统“登录项”同步。
- **原生轻量**：Swift + AppKit/SwiftUI，Apple Silicon 与 Intel 通用，不联网，无统计。

## 安装

1. 从 [最新 Release](https://github.com/pengpengliu/typeback/releases/latest) 下载 `Typeback.zip`。
2. 解压后把 `Typeback.app` 拖进“应用程序”（`/Applications`）。
3. 打开 Typeback。目前版本是 ad-hoc 签名、尚未公证，首次打开可能被 macOS 拦截。可以到 **系统设置 → 隐私与安全性** 点击 **仍要打开**，或者在终端执行：

   ```bash
   xattr -dr com.apple.quarantine /Applications/Typeback.app
   ```

4. 按提示授予“辅助功能”权限（见下文）。

系统要求：macOS 13 Ventura 及以上。

## 使用

点击菜单栏的 Typeback 图标可以：

- 开启或关闭自动切换；
- 查看当前目标输入源和闲置时间；
- 打开 **设置...**，修改闲置时间、目标输入源和开机自动启动。

## 权限

Typeback 通过全局 `keyDown` 事件判断键盘是否闲置，因此需要 **辅助功能（Accessibility）** 权限：

```text
系统设置 → 隐私与安全性 → 辅助功能
```

未授权时应用会继续常驻菜单栏，但不会启动键盘监听。授权后在设置窗口点击“重新检查”即可生效，无需重启。

Typeback 只关心“有没有按键”来重置计时器，不会读取、保存或上传你输入的任何内容。

## 从源码构建

环境要求：macOS 13+，Xcode 15+（Swift 5.9+）。

```bash
git clone https://github.com/pengpengliu/typeback.git
cd typeback

swift test            # 运行单元测试
swift run Typeback    # 运行开发版
scripts/build-app.sh  # 生成 dist/Typeback.app

# 通用二进制（Apple Silicon + Intel）
ARCHS="arm64 x86_64" scripts/build-app.sh
```

### 手动验证清单

- 启动 `dist/Typeback.app` 后，菜单栏出现 Typeback 图标，Dock 不显示图标。
- 未授予辅助功能权限时，菜单和设置窗口显示权限缺失。
- 授权后点击“重新检查”，监听无需重启即可生效。
- 切换到非 ABC 输入源，停止输入 10 秒后自动切回 ABC。
- 修改闲置秒数后，新的计时立即生效；修改目标输入源后，下一次切换使用新目标。
- 关闭“启用自动切换”后，不再监听和切换输入源。
- 开机自动启动开关能同步系统登录项状态。

## 当前限制

- 不支持按应用设置不同的输入法规则。
- 鼠标、触控板、滚动和窗口焦点变化不会重置闲置计时。
- 发布包为 ad-hoc 签名，尚未配置 Developer ID 签名与公证。

## 参与贡献

欢迎提交 Bug、建议和 PR。提交前请先阅读 [CONTRIBUTING.md](CONTRIBUTING.md)，并遵守 [行为准则](CODE_OF_CONDUCT.md)。版本历史见 [CHANGELOG.md](CHANGELOG.md)。

## 许可证

[MIT](LICENSE) © 2026 Liu Pengpeng
