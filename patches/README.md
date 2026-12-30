# Smali & LUT Patch Map (`6.8.003520.2`)

Base APK: `MiuiCamera.apk` (`6.8.003520.2_IRedDragonICY`, commit `049cd98`) from `Yasvara-Devices/android_vendor_xiaomi_onyx-miuicamera` (`yasvara-17.0`).
- Base SHA-256: `429ee43cc2fd3908e80986339564dd3cf330c1c3cc5b4a3d8a29012dfa7b149a`

## Patched Smali Classes (15 files across 3 DEXes)

| DEX | Class File | Purpose |
| :--- | :--- | :--- |
| `classes.dex` | `E1/M3.smali` | Auto-detect Gallery on thumbnail tap (`com.miui.gallery` + `from_MiuiCamera=true` on HyperOS; package-free `REVIEW` intent resolving directly to ColorOS Gallery `com.coloros.gallery3d` on COS17 or default Gallery on AOSP) |
| `classes.dex` | `E1/F3.smali` | Bump default `HIGH` JPEG quality from `96%/95%` (`0x60`/`0x5f`) to `99%` (`0x63`/`0x63`) |
| `classes.dex` | `com/android/camera/module/Camera2Module.smali` | Bridge Leica Essential `M3`/`M9`/`M10-R` directly to our recalibrated LUTs (`0x10057`, `0x1004c`, `0x10045`) |
| `classes.dex` | `o3/d.smali` | Attach per-filter `float[6]` native CandySDK film grain & soft vignette parameters to the custom filters (including `Y2K Dream` `G3`) |
| `classes.dex` | `v2/T.smali` | Deduplicate `ComponentRunningFilter` items in order by filter ID (`d.s`) so custom LUT slots never appear twice in `StyleWorkspace` or filter strips |
| `classes.dex` | `com/android/camera/features/mode/capture/d.smali` | Resolve custom filter names via `customNameForRes` when saving official `StyleWorkspace` (`MiCamStyleRear`) presets |
| `classes.dex` | `com/android/camera/fragment/e.smali` | Hook `u(I)` and add `customNameForRes(I)` custom filter display name mapper |
| `classes.dex` | `com/android/camera/fragment/J.smali` | Hook `EffectNameImageStyle` tile icon to render crisp 2-line badges via `LB9/e;->customBadgeDrawable` (and guard invalid `<= 0` icon IDs) |
| `classes.dex` | `com/android/camera/fragment/K.smali` | Hook `EffectNameTextStyle` to display custom filter names via `customNameForRes` and fallback to `d.p` |
| `classes.dex` | `I2/i.smali` | Hook secondary pill badge renderer to use `LB9/e;->customBadgeDrawable` |
| `classes.dex` | `com/android/camera/features/mode/capture/Z0.smali` | Hook closed bottom-right viewfinder pill icon to render matching 2-line badges (`LEICA M3`, `FILM 800T`, etc.) |
| `classes3.dex` | `B9/j.smali` | Append all 7 custom entries (`order=13..19`) after `LEICA BLU` in Photo (`c()`) and Video (`d()`) Leica Looks with native HAL video filter IDs (`0xa1`, `0x6e`, `0xa0`, `0x9f`, `0x90`, `0x92`, `0x8f`) |
| `classes3.dex` | `B9/e.smali` | Unified cached 2-line badge renderer (`getCustomBadgeBitmap`/`bindCustomBadge`/`customBadgeDrawable` including `FILM POS`/`FILM NEG` & `CCD Y2K`), custom titles, and custom `(i)` film-stock descriptions (`customDescForRes`) |
| `classes3.dex` | `P9/k.smali` | Resolve custom filter display names in above-strip title (`nt()`) & accessibility labels |
| `classes5.dex` | `com/xiaomi/camera/effect/EffectController.smali` | Enable native film grain (`K(I)Z`), soft vignette (`J(I)Z`), GPU micro-sharpening (`L(I)Z` on `Leica M10-R` `0x45` & `Leica M9` `0x4c`), and native White Mist soft-focus glow (`y(I)` `WHITE_SOFT` on `Y2K Dream` `0xe0`) |

## Injected `512×512` 3D LUT Mapping (`res/raw/` & `system/odm/etc/camera/videofilter/`)

| Filter | `Lo3/d` Enum | Ordinal | `6.8` `nameResId` | `6.8` `iconResId` | Photo `res/raw/` Path | Video `/odm/etc/camera/videofilter/` Overlay |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Leica M3 | `Lo3/d;->Z0` (`N_KP_160`) | `0x57` | `0x7f140524` | `0x7f080151` | `res/raw/lut_normal_p_160nc.png` | `161_KP160.png` (`0xa1`) |
| Leica M9 | `Lo3/d;->O0` (`N_BLACKGOLD`) | `0x4c` | `0x7f1404e0` | `0x7f080152` | `res/raw/lut_normal_blackgold.png`, `lut_video_blackgold.png` | `110_BlackGold.png` (`0x6e`) |
| Leica M10-R | `Lo3/d;->H0` (`N_LIVELY`) | `0x45` | `0x7f140542` | `0x7f080153` | `res/raw/lut_normal_lively.png` | `160_Vivid.png` (`0xa0`) |
| Portra 400 | `Lo3/d;->v0` (`N_FLOWER_DREAM`) | `0x39` | `0x7f14049e` | `0x7f080154` | `res/raw/lut_normal_flower_dream.png`, `lut_effect_fbld.png` | `159_Flowers.png` (`0x9f`) |
| CineStill 800T | `Lo3/d;->F3` (`LUT_EFFECT_RH`) | `0xdf` | `0x7f1404a1` | `0x7f080155` | `res/raw/lut_effect_rh.png` | `144_RedHero.png` (`0x90`) |
| Classic Chrome | `Lo3/d;->H3` (`LUT_EFFECT_TC`) | `0xe1` | `0x7f1404a4` | `0x7f080156` | `res/raw/lut_effect_tc.png` | `146_TactileGreen.png` (`0x92`) |
| Y2K Dream | `Lo3/d;->G3` (`LUT_EFFECT_RL`) | `0xe0` | `0x7f1404a7` | `0x7f080157` | `res/raw/lut_effect_rl.png` | `143_RedLantern.png` (`0x8f`) |

> **Important Packaging Notes (enforced automatically by `.github/workflows/build.yml`):**
> - Store `classes*.dex` and `res/raw/lut_*.png` uncompressed (`zip -0`) and preserve all 6 `META-INF/services/*` entries.
> - Align with `zipalign -P 16 -f 4` (16 KB page alignment).
> - Sign with `--v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --v4-signing-enabled false` (never ship `.idsig` sidecar files on overlayfs priv-apps).
