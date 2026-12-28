<div align="center">

# ⚡ ShadowX Kernel

**Custom Linux 4.19 kernel for the Redmi 9A / 9i family (`blossom`)**

[![Release](https://img.shields.io/github/v/release/pogopro7542-star/ShadowX_r_kernel_xiaomi_blossom?include_prereleases&style=for-the-badge&label=release&color=7c3aed)](https://github.com/pogopro7542-star/ShadowX_r_kernel_xiaomi_blossom/releases)
[![Build](https://img.shields.io/github/actions/workflow/status/pogopro7542-star/ShadowX_r_kernel_xiaomi_blossom/build.yml?style=for-the-badge&label=build)](https://github.com/pogopro7542-star/ShadowX_r_kernel_xiaomi_blossom/actions/workflows/build.yml)
[![Downloads](https://img.shields.io/github/downloads/pogopro7542-star/ShadowX_r_kernel_xiaomi_blossom/total?style=for-the-badge&color=0ea5e9)](https://github.com/pogopro7542-star/ShadowX_r_kernel_xiaomi_blossom/releases)
[![License](https://img.shields.io/badge/license-GPL--2.0-16a34a?style=for-the-badge)](COPYING)

[**Download**](https://github.com/pogopro7542-star/ShadowX_r_kernel_xiaomi_blossom/releases) · [**Install**](#-install) · [**Gaming module**](#-gaming-module) · [**Build your own**](#️-build-your-own)

</div>

> [!IMPORTANT]
> **This kernel only works on Android 11 to Android 16 (A11 - A16).** Check your Android version before flashing.

---

## ✨ Highlights

| | Feature | Stock | ShadowX |
|---|---|---|---|
| 🧠 | CPU, cores 0-3 | 2.0 GHz | **2.2 GHz** (measured) |
| 🧠 | CPU, cores 4-7 | 1.5 GHz | **1.7 GHz** (measured) |
| 🎮 | GPU | 650 MHz | **680 MHz** (measured) |
| 🖥️ | Display | 60 Hz | **69 Hz**, seen by apps |
| 🔋 | Charging current | 2048 mA | Set at build time |
| 🔐 | Root | none | **ReSukiSU + SUSFS** (optional variant) |

Also: Clang LTO build, LZ4 ZRAM default and BBR TCP.

Measurements come from one Redmi 9i. Other units may behave differently.

## 📱 Devices

The installer accepts `blossom`, `dandelion`, `angelica` and `cattail`. Testing has been done on a **Redmi 9i** with crDroid 12.1 only.

## 📦 Install

1. **Back up your current boot image.** Keep it somewhere outside the phone too.
2. Download the zip from [Releases](https://github.com/pogopro7542-star/ShadowX_r_kernel_xiaomi_blossom/releases).
3. Flash it in your custom recovery or a kernel flasher.
4. Reboot.

If the phone does not boot, flash your backed-up boot image.

## 🎮 Gaming module

A small KernelSU / ReSukiSU module in [`module/shadowx-gaming`](module/shadowx-gaming).

- **Every boot:** LZ4 ZRAM sized to 75% of RAM, for better multitasking.
- **Action button:** turns gaming mode on or off. It holds the CPU, GPU and RAM at their top speeds.

Zip the three files inside that folder (not the folder itself) and install the zip from your root manager. Gaming mode uses much more battery, and a reboot turns it off.

## 🛠️ Build your own

Open **Actions → Build ShadowX Kernel Blossom → Run workflow**.

| Input | What it does | Tested value |
|---|---|---|
| `variant` | `RSKSU-SusFS`, `Vanilla` or both | `RSKSU-SusFS` |
| `cpu_l_khz` / `cpu_ll_khz` | CPU top speeds | `2200000` / `1700000` |
| `gpu_khz` | GPU top speed. The hardware refuses 683000 and up | `680000` |
| `gpu_volt` | GPU voltage, applied up to 87500 | `80000` |
| `refresh_hz` / `h_trim` | Display refresh rate | `69` / `30` |

> [!NOTE]
> At 70 Hz touch can drop out, and at 75 Hz and above it stops working on the tested panel.

## ⚠️ Warning

Overclocking and higher voltage can cause crashes, data loss, extra heat, battery drain and shorter hardware life. You flash this at your own risk. This project is not affiliated with Xiaomi or MediaTek.

## 🙏 Credits

- [madaraKernel](https://github.com/zexxadev) by @zexxadev, the base of this kernel
- [ReSukiSU](https://github.com/ReSukiSU/ReSukiSU) and [SUSFS](https://github.com/fabiannabil1/susfs-4.19-nongki)
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) by osm0sis
- [Proton Clang](https://github.com/kdrag0n/proton-clang)
- The Linux kernel developers
