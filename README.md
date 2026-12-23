# Leica Camera 6.7 (`v6.7.000500.0`) for POCO F7 (`onyx`) — HyperOS 3

KernelSU / KernelSU-Next / Magisk module porting **Xiaomi 17 Ultra (`nezha`) Leica MiuiCamera `6.7.000500.0`** to **POCO F7 (`onyx`, SM8735)** running **HyperOS 3 (Android 16)** — complete with **6 custom calibrated 3D film/Leica LUTs** wired directly into the Leica Looks filter strip, native MIUI Gallery support, working Leica watermarks in SELinux Enforcing mode, and zero CorePatch requirement.

> **Download flashable module `.zip` from the [Releases](https://github.com/AndreGamaliel/JustTheTip-LeicaCamera-onyx/releases) page.**

---

## Features & Patches

### 1. Six Custom Calibrated `512×512` 3D LUTs in Leica Looks (Photo & Video)
Appended directly after `LEICA BLU` in both **Photo** and **Video** Leica Looks strips (all 13 stock Leica Looks remain intact), backed by both in-APK `res/raw/` Photo LUTs and `/odm/etc/camera/videofilter/` Video HAL LUT overlays, with native per-filter film grain & gentle vignette (preview + saved photos/video), custom names, custom `(i)` film-stock info descriptions, and matching 2-line Leica-style badges on both strip tiles and the bottom-right viewfinder pill:

| Filter Name | Tile & Pill Badge | Film Grain / Vignette | LUT File | Emulated Look |
| :--- | :--- | :--- | :--- | :--- |
| **Leica M3** | `LEICA / M3` | `0.42` / `0.25` | `luts/leica_m3.png` | Silver-gelatin analog B&W (matte charcoal blacks, orthopanchromatic contrast, creamy highlight roll-off) |
| **Leica M9** | `LEICA / M9` | `0.18` / `0.00` | `luts/leica_m9.png` | Kodak KAF-18500 CCD (cerulean-teal blues, warm olive-gold foliage, rosy-luminous skin tones) |
| **Leica M10-R** | `LEICA / M10R` | `0.00` / `0.00` | `luts/leica_m10r.png` | Modern Leica full-frame CMOS (grounded tonal weight, natural emerald greens, clean neutral highlights) |
| **Portra 400** | `FILM / P400` | `0.35` / `0.18` | `luts/portra_400.png` | Kodak Portra 400 (airy pastel highlights, matte sage-lifted shadows, pastel sky blues, soft skin tones) |
| **CineStill 800T** | `FILM / 800T` | `0.55` / `0.25` | `luts/cinestill_800t.png` | Tungsten cinema stock (cyan-teal shadows, emerald-teal greens, protected rosy skin, warm amber glow) |
| **Classic Chrome** | `FILM / CHRM` | `0.28` / `0.15` | `luts/classic_chrome.png` | Fujifilm Classic Chrome (restrained documentary saturation, deep Fuji shadows, terracotta reds, slate-cyan blues) |

### 2. HyperOS 3 Compatibility & Bug Fixes
- **Native MIUI Gallery thumbnail fix:** Reverted AOSP Google Photos compatibility override so tapping the shutter thumbnail opens native `com.miui.gallery` (`from_MiuiCamera=true`).
- **Working Leica Watermarks in SELinux Enforcing:** Includes full MiSys & HypSys AIDL SELinux policy rules (`sepolicy.rule`) plus benign camera property & `migt_dev` audit cleanup for zero `avc: denied` spam.
- **Silenced Chinese R&D Toast:** Patched `权限受限，请联系研发` (`0x7f140ce3`) launch popup cleanly.
- **Disabled non-functional Leica Essential M3/M9 HAL toggle:** Removed broken `nezha`-only HAL vendor-tag UI (`Onyx.smali -> i5()Z = 0`) and replaced it with working GPU-rendered 3D LUT emulations in Leica Looks.
- **Front camera pipeline cleanup:** Reverted non-stock `FRONT` QuickShot ZSL and `front_mfnr` overrides to match `onyx`'s stock front camera ISP behavior.
- **No CorePatch required:** Self-contained `privapp-permissions-miuicamera.xml`, clean `.replace` whiteout hiding stale stock `oat/`, and v1/v2/v3 APK signing (v4 `.idsig` disabled for overlayfs/NoMount compatibility).

---

## Installation

1. Download the latest `JustTheTip-LeicaCamera-onyx-HOS3-*.zip` from [Releases](https://github.com/AndreGamaliel/JustTheTip-LeicaCamera-onyx/releases).
2. Flash in **KernelSU-Next** / **KernelSU** / **Magisk** (tested with KernelSU-Next + NoMount v2.4).
3. Reboot your device.
4. Open **Camera → Photo → tap `LEICA STD` (bottom-right)** and scroll past `LEICA BLU` to use the 6 custom filters.

To revert to stock HyperOS Camera at any time, simply disable or uninstall the module and reboot (`uninstall.sh` automatically clears stale package & watermark caches).

---

## Repository Layout

- [`module/`](module/) — Complete KernelSU/Magisk module overlay, SELinux rules, permissions, and installer scripts (`MiuiCamera.apk` binary is shipped in [Releases](https://github.com/AndreGamaliel/JustTheTip-LeicaCamera-onyx/releases)).
- [`luts/`](luts/) — All 6 calibrated `512×512` RGB HaldCLUT PNG files (Xiaomi's 8×8 grid of 64×64 tiles).
- [`patches/`](patches/) — All patched Smali classes across `classes.dex`, `classes4.dex`, `classes6.dex`, and `classes10.dex` with documentation.

---

## Credits & Disclaimer

- **By:** `@penjualgorengan`
- **Base APK & Credits:** `IRedDragonICY` (`Yasvara-Devices/android_vendor_xiaomi_onyx-miuicamera`) & `PureCN` (watermark SELinux policy reference).

**Disclaimer:**
- Full AI Build; Gemini Neon 4
- Tested on my Poco F7 ID Variant (HyperOS 3 `OS3.0.306.0.WOLCNXM`, Android 16)
