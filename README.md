# NotchDrop

Transform your MacBook's notch into a convenient file drop zone.

> [!NOTE]
> **This is a fork of [NotchDrop](https://github.com/Lakr233/NotchDrop) by [Lakr233](https://github.com/Lakr233).** All credit for the original app goes to its author. This fork is not the official version, and is not related to the App Store app.
>
> **What this fork adds: text clips**
> - Drag text into the notch, or click **Paste**, to keep it as a text card.
> - Turn on **Auto** (off by default) to keep everything you copy. Items from password managers are always skipped.
> - Click a text card to copy it again. The notch stays open and shows "Copied".
> - Right-click any card to delete it.
>
> 这是 Lakr233 的 NotchDrop 的分支版本，增加了"文字暂存"功能：复制的文字也能放进刘海里，随时点一下重新复制。
>
> To use it, build it from source with the steps in [Building from Source](#-building-from-source) below.

[简体中文 🇨🇳](./Resources/i18n/zh-Hans/README.md)

[![App Store Icon](./Resources/Download_on_the_App_Store_Badge_US-UK_RGB_blk_092917.svg)](https://apps.apple.com/app/notchdrop/id6529528324)

For Developers: You can use [NotchNotification](https://github.com/Lakr233/NotchNotification) in your app, powered by NotchDrop.

## 👀 Preview

![Screenshot of NotchDrop with text clips](./Resources/preview-text-clips.png)

## 🌟 Key Features

- [x] Should work with your menu bar managers
- [x] Drag and drop files to the notch
- [x] Open AirDrop directly from the notch
- [x] Automatically save files for 1 day, can be configured
- [x] Open files with a simple click
- [x] Delete files by holding the option key and clicking the x mark
- [x] Fully open source and privacy-focused
- [x] Free of charge if you do it yourself

## 🚀 Usage

This fork has no ready-made download yet. Build it yourself with the steps in [Building from Source](#-building-from-source) below.

The download in the [original Releases](https://github.com/Lakr233/NotchDrop/releases) is the official version, without text clips.

## 🔨 Building from Source

### Prerequisites
- macOS with Xcode installed
- Xcode Command Line Tools

### Build Instructions

#### For Personal Daily Use (Production Build)

This creates a production-optimized build that you can use daily on your Mac.

> [!TIP]
> If you already have NotchDrop from the App Store, quit it first. Otherwise both versions may try to use the notch at the same time.

1. Clone the repository:
```bash
git clone https://github.com/renjingfenggmwz-cmd/NotchDrop.git
cd NotchDrop
```

2. Build the app in Release configuration:
```bash
xcodebuild -project NotchDrop.xcodeproj \
  -scheme NotchDrop \
  -configuration Release \
  clean build \
  CODE_SIGN_IDENTITY="-" \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGNING_ALLOWED=NO
```

3. Copy the built app to your Applications folder:
```bash
cp -R ~/Library/Developer/Xcode/DerivedData/NotchDrop-*/Build/Products/Release/NotchDrop.app ~/Applications/
```

4. Launch the app:
```bash
open ~/Applications/NotchDrop.app
```

**Note:** On first launch, macOS may show a security warning. To open:
- Right-click on `NotchDrop.app` in Applications
- Select "Open"
- Click "Open" in the security dialog

After the first time, the app will open normally.

#### What This Build Does

- **Release Configuration**: Builds with optimizations enabled for better performance
- **Self-Signed**: Uses ad-hoc code signing (no Apple Developer account needed)
- **Production Ready**: Suitable for daily use on your Mac
- **Binary Size**: ~5.1MB
- **Location**: `~/Applications/NotchDrop.app`

#### For Development

For development work, open the project in Xcode:
```bash
open NotchDrop.xcodeproj
```

Then build and run using Xcode (⌘R).

## 🧑‍⚖️ License

[MIT License](./LICENSE)

## 🥰 Acknowledgements

Special thanks to [NotchNook](https://lo.cafe/notchnook) for providing the initial inspiration. This open-source project focuses more on my own needs, simplifies various configurations, and improves compatibility with the software I prefer.

## Sponsor

[LookInside](https://lookinside-app.com/) helps you inspect a running iOS or macOS app UI from your Mac.

---

Copyright © 2024 Lakr Aream. All Rights Reserved.
