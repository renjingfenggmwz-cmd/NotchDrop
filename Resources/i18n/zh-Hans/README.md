# 挪翅丢 (NotchDrop)

将你的 MacBook 刘海变成一个方便的文件传输区域。

> [!NOTE]
> **这是 [Lakr233](https://github.com/Lakr233) 的 [NotchDrop](https://github.com/Lakr233/NotchDrop) 的分支版本（Fork）。** 原版 App 的全部功劳归原作者。这个分支不是官方版本，和 App Store 上的 App 无关。
>
> **这个分支新增：文字暂存**
> - 把文字拖进刘海，或者点 **粘贴**，就能存成一张文字卡片。
> - 打开 **自动**（默认关闭），复制的每一段文字都会自动保存。密码管理器里的内容永远不会被保存。
> - 点一下文字卡片就能重新复制，刘海保持打开，并显示"已复制"。
> - 右键任意卡片即可删除。

![App Store Icon](./Download_on_the_Mac_App_Store_Badge_CNSC_RGB_blk_092917.svg)

## 👀 预览

![文字暂存版 NotchDrop 的截图](../../preview-text-clips.png)

## 🌟 主要功能

- [x] 应该可以和你喜爱的菜单栏管理器同时使用
- [x] 将文件拖放到挪翅丢便可暂存一天，也可以配置时长
- [x] 将文件拖放到挪翅丢左侧的 AirDrop 便可直接发送
- [x] 点击即可打开文件
- [x] 按住 Option 键并点击 X 按钮删除文件
- [x] 完全开源并注重隐私
- [x] 如果你自己动手编译，那就完全免费

## 🚀 使用方法

这个分支版本暂时没有现成的安装包，需要自己编译（需要安装 Xcode）。如果你已经装了 App Store 版的 NotchDrop，请先退出它，否则两个版本可能会同时占用刘海。

```bash
git clone https://github.com/renjingfenggmwz-cmd/NotchDrop.git
cd NotchDrop
```

之后的编译和安装步骤见英文 README 的 [Building from Source](../../../README.md#-building-from-source)。

原作者 [Releases](https://github.com/Lakr233/NotchDrop/releases) 里的下载是官方版本，没有文字暂存功能。

## 🧑‍⚖️ 许可证

[MIT License](./LICENSE)

## 🥰 致谢

特别感谢 [NotchNook](https://lo.cafe/notchnook) 提供初步的灵感。这个开源项目更专注于我自己的需求，简化了各种配置，并改进了和我喜爱的软件的兼容性问题。

---

版权所有 © 2024 砍砍@标准件厂长。保留所有权利。
