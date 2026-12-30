# Leica Camera 6.8 (`v6.8.003520.2`) for POCO F7 (`onyx`) — HyperOS 3 / 4 & ColorOS 17

KernelSU / KernelSU-Next / Magisk module porting **Leica MiuiCamera `6.8.003520.2`** to **POCO F7 (`onyx`, SM8735)** running **HyperOS 3 (Android 16)**, **HyperOS 4 (Android 17)**, and **ColorOS 17 / AOSP ports (Android 17)** — complete with **7 recalibrated 3D film/Leica/CCD LUTs** wired across Leica Looks (Photo & Video), Custom Photographic Style, and Leica Essential (`M3`/`M9`/`M10-R`), **99% JPEG quality**, automatic partition & Gallery detection (MIUI Gallery / ColorOS Gallery / AOSP), working Leica watermarks in SELinux Enforcing mode, and automated GitHub Actions builds.

> **Download flashable module `.zip` from the [Releases](https://github.com/AndreGamaliel/JustTheTip-LeicaCamera-onyx/releases) page.**

---

## Features & Patches

### 1. Rebased on Leica MiuiCamera `6.8.003520.2`
- **Android 16 & Android 17 compatible** (`versionCode=680035202`), plus cross-ROM hardening: auto-detects `/product/priv-app/MiuiCamera` (HyperOS 3/4), `/system_ext/priv-app/MiuiCamera` (ColorOS 17 / AOSP), or `/system/priv-app/MiuiCamera` at install time, `system/odm/` Video HAL LUT overlays for Magisk & KernelSU/NoMount, explicit SELinux contexts, and `priv_app` / `priv_app_36` / `priv_app_37` SELinux rules (including COS17 DSP/display access).
- **4K60 realtime filters**, **120Hz UI unlock**, **live watermark preview**, **direct MiSys POSIX I/O**, and natively silenced Chinese R&D Toast.

### 2. Seven Recalibrated `512×512` 3D LUTs (Photo, Video & Leica Essential)
Appended directly after `LEICA BLU` in both **Photo** and **Video** Leica Looks strips (all 13 stock Leica Looks remain intact), backed by both in-APK `res/raw/` Photo LUTs and `/system/odm/etc/camera/videofilter/` Video HAL LUT overlays, with native CandySDK film grain, gentle vignette, White Mist diffusion (`Y2K Dream`), micro-sharpening, custom names, custom `(i)` film-stock descriptions, and matching 2-line Leica-style badges on strip tiles & the bottom-right viewfinder pill. Native **Leica Essential (`M3` / `M9` / `M10-R`)** is also bridged directly to our recalibrated LUTs:

| Filter Name | Tile & Pill Badge | Grain / Vignette / Extra | LUT File | Emulated Look |
| :--- | :--- | :--- | :--- | :--- |
| **Leica M3** | `LEICA / M3` | `0.42` / `0.25` / — | `luts/leica_m3.png` | Silver-gelatin analog B&W (matte charcoal blacks, orthopanchromatic contrast, creamy highlight roll-off) |
| **Leica M9** | `LEICA / M9` | `0.18` / `0.00` / **Sharpen** | `luts/leica_m9.png` | Kodak KAF-18500 CCD (cerulean-teal blues, warm olive-gold foliage, rosy-luminous skin tones, crisp micro-contrast) |
| **Leica M10-R** | `LEICA / M10R` | `0.00` / `0.00` / **Sharpen** | `luts/leica_m10r.png` | Modern Leica full-frame CMOS (grounded tonal weight, natural emerald greens, crisp grain-free clarity) |
| **Portra 400** | `FILM / P400` | `0.35` / `0.18` / — | `luts/portra_400.png` | Kodak Portra 400 (airy pastel highlights, matte sage-lifted shadows, pastel sky blues, soft skin tones) |
| **CineStill 800T** | `FILM / 800T` | `0.55` / `0.25` / — | `luts/cinestill_800t.png` | Tungsten cinema stock (cyan-teal shadows, emerald-teal greens, protected rosy skin, warm amber glow) |
| **Classic Chrome** | `FILM / CHRM` | `0.28` / `0.15` / — | `luts/classic_chrome.png` | Fujifilm Classic Chrome (restrained documentary saturation, deep Fuji shadows, terracotta reds, slate-cyan blues) |
| **Y2K Dream** | `CCD / Y2K` | `0.75` / `0.28` / **White Mist** | `luts/y2k_dream.png` | Early-2000s nostalgic CCD camcorder (milky warm-sepia lifted shadows, dreamy White Mist soft-focus glow, golden tungsten lights, electric cobalt highlights, heavy CCD grain) |

### 3. Photo Processing & Cross-ROM Upgrades (`r10`)
- **99% JPEG Quality (`E1/F3.smali`):** Raised default `HIGH` JPEG compression quality from `96%/95%` to `99%` (`0x63`) for cleaner fine textures and less compression ringing.
- **Custom Photographic Style (`camera.feature.styleVersion=2`):** Unlocks Xiaomi 17 Ultra's live 2D Color/Tone Palette, 8 real-time GPU parameters, and custom preset saving (`+`) on both live viewfinder and saved JPEGs, with deduplicated filter lists (`v2/T.smali`), custom preset names (`K.smali` & `d.smali`), and `FILM / POS` + `FILM / NEG` badges (`B9/e.smali`).
- **CandySDK GPU Micro-Sharpening (`EffectController.L()`):** Enabled subtle native GPU sharpening on **Leica M10-R** and **Leica M9**.
- **Universal Gallery thumbnail resolver (`E1/M3.smali`):** Uses `com.miui.gallery` (`from_MiuiCamera=true`) on HyperOS and package-free `com.android.camera.action.REVIEW` on non-HyperOS ROMs (opening native ColorOS Gallery `com.coloros.gallery3d` on COS17 or default Gallery/Photos on AOSP).
- **Working Leica Watermarks in SELinux Enforcing:** Full MiSys, HypSys AIDL, `/data/vendor/camera/` (`mlstrustedobject`), and COS17 DSP/display SELinux rules for `priv_app`, `priv_app_36` (Android 16), and `priv_app_37` (Android 17), plus audit-spam cleanup.
- **No CorePatch required:** Self-contained `privapp-permissions-miuicamera.xml` (auto-prunes MIUI-only entries on non-HyperOS ROMs), clean `.replace` + `REMOVE` (`oat/`) whiteout + overlayfs opaque xattr, 16 KB page alignment (`zipalign -P 16`), and v1/v2/v3 signing (v4 `.idsig` disabled).

---

## Installation

1. Download the latest `JustTheTip-LeicaCamera-onyx-*.zip` from [Releases](https://github.com/AndreGamaliel/JustTheTip-LeicaCamera-onyx/releases).
2. Flash in **KernelSU-Next** / **KernelSU** / **Magisk** (tested with KernelSU-Next + NoMount v2.4).
3. Reboot your device.
4. Open **Camera → Photo → tap `LEICA STD` (bottom-right)** and scroll past `LEICA BLU` to use the 6 custom filters, or tap the **Style** icon to try Custom Photographic Style.

To revert to stock Camera at any time, disable or uninstall the module and reboot (`uninstall.sh` automatically clears stale package, watermark, and LUT caches).

---

## Repository Layout

- [`.github/workflows/build.yml`](.github/workflows/build.yml) — Automated GitHub Actions pipeline that fetches the verified upstream base APK, applies all Smali + LUT patches, signs, runs full static integrity checks, packages the flashable zip, and publishes GitHub Releases.
- [`module/`](module/) — Complete KernelSU/Magisk module overlay, SELinux rules, permissions, Video HAL LUT overlays (`system/odm/`), and installer scripts.
- [`luts/`](luts/) — All 7 recalibrated `512×512` RGB HaldCLUT PNG files (Xiaomi's 8×8 grid of 64×64 tiles).
- [`patches/`](patches/) — All 15 patched Smali classes across `classes.dex`, `classes3.dex`, and `classes5.dex` with documentation.

---

## Credits & Disclaimer

- **By:** `@penjualgorengan`
- **Credits:** `IRedDragonICY` & `PureCN`

**Disclaimer:**
- Full AI Build; Gemini Neon 4
- Tested on my Poco F7 ID Variant (HyperOS 3 `OS3.0.306.0.WOLCNXM` Android 16 & ColorOS 17 `PLZ110_17.0.2.301` Android 17)
