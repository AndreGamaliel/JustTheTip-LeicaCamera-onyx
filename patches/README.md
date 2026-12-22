# Smali & LUT Patch Map

Base APK: `MiuiCamera.apk` (`6.7.000500.0`) from `Yasvara-Devices/android_vendor_xiaomi_onyx-miuicamera` (`yasvara-17.0`).

## Patched Smali Classes

| DEX | Class File | Purpose |
| :--- | :--- | :--- |
| `classes.dex` | `F1/i3.smali` | Restore native `com.miui.gallery` intent when tapping camera thumbnail |
| `classes.dex` | `com/android/camera/a$c.smali` | Silence Chinese R&D Toast (`0x7f140ce3`, `:pswitch_1` → `return-void`) |
| `classes.dex` | `com/android/camera/fragment/d.smali` | Add `customNameForNameId` and `customNameForRes` filter display name mappers |
| `classes.dex` | `com/android/camera/fragment/G.smali` | Hook `EffectNameImageStyle.m()` to render crisp 2-line badges on custom Leica Looks tiles |
| `classes.dex` | `com/android/camera/features/mode/capture/Z0.smali` | Hook viewfinder bottom-right pill icon to render matching 2-line badges (`LEICA M3`, `FILM 800T`, etc.) with Leica active tinting |
| `classes.dex` | `p3/d.smali` | Attach per-filter `float[6]` native CandySDK film grain & soft vignette parameters to the 5 grained custom filters |
| `classes4.dex` | `Onyx.smali` (`臱臽臿膼臿臻膼臶臷臤臻臱臷膼臝臼臫自.smali`) | Disable broken `nezha`-only Leica Essential (`i5=0`), revert front QuickShot ZSL (`F8="ULTRA_WIDE"`) & `front_mfnr` (`G7=0`) |
| `classes4.dex` | `E9/i.smali` | Append all 6 custom `Lj3/b` entries (`order=13..18`) right after `LEICA BLU` in both Photo (`c()`) and Video (`d()`) Leica Looks using native HAL video filter IDs (`0xa1`, `0x6e`, `0xa0`, `0x9f`, `0x90`, `0x92`) |
| `classes4.dex` | `S9/g.smali` | Resolve custom filter display names in above-strip title (`nt()`) & accessibility labels |
| `classes4.dex` | `E9/e.smali` | Unified cached 2-line badge renderer (`getCustomBadgeBitmap`/`bindCustomBadge`/`customBadgeDrawable`) + custom `(i)` film-stock descriptions (`customDescForRes`) |
| `classes4.dex` | `Dc/N.smali` | Hook secondary pill badge renderer to use `E9/e.customBadgeDrawable` |
| `classes6.dex` | `Ei/q.smali` | Keep local `assets/cloudfilter/cloud_filter_custom.json` fallback offline |
| `classes6.dex` | `com/xiaomi/camera/effect/EffectController.smali` | Enable native film grain (`K(I)Z`) and soft vignette (`J(I)Z`) for the custom film stocks |
| `classes10.dex` | `bn/g.smali` | Restore native `com.miui.gallery` intent helper (`from_MiuiCamera=true`) |

## Injected `512×512` 3D LUT Mapping (`res/raw/` & `odm/etc/camera/videofilter/`)

| Filter | `Lp3/d` Enum | Ordinal | `nameResId` | Photo `res/raw/` Path | Video `/odm/etc/camera/videofilter/` Overlay |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Leica M3 | `Lp3/d;->b1` (`N_KP_160`) | `0x57` | `0x7f140522` | `res/raw/lut_normal_p_160nc.png` | `161_KP160.png` (`0xa1`) |
| Leica M9 | `Lp3/d;->Q0` (`N_BLACKGOLD`) | `0x4c` | `0x7f1404de` | `res/raw/lut_normal_blackgold.png`, `lut_video_blackgold.png` | `110_BlackGold.png` (`0x6e`) |
| Leica M10-R | `Lp3/d;->J0` (`N_LIVELY`) | `0x45` | `0x7f140540` | `res/raw/lut_normal_lively.png` | `160_Vivid.png` (`0xa0`) |
| Portra 400 | `Lp3/d;->x0` (`N_FLOWER_DREAM`) | `0x39` | `0x7f14049c` | `res/raw/lut_normal_flower_dream.png`, `lut_effect_fbld.png` | `159_Flowers.png` (`0x9f`) |
| CineStill 800T | `Lp3/d;->H3` (`LUT_EFFECT_RH`) | `0xdf` | `0x7f14049f` | `res/raw/lut_effect_rh.png` | `144_RedHero.png` (`0x90`) |
| Classic Chrome | `Lp3/d;->J3` (`LUT_EFFECT_TC`) | `0xe1` | `0x7f1404a2` | `res/raw/lut_effect_tc.png` | `146_TactileGreen.png` (`0x92`) |

> **Important Packaging Notes:**
> - Store `classes*.dex` and `res/raw/lut_*.png` uncompressed (`zip -0`) and preserve `META-INF/services/*`.
> - Align with `zipalign -P 16 -f 4` (16 KB page alignment).
> - Sign with `--v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --v4-signing-enabled false` (never ship `.idsig` sidecar files on overlayfs priv-apps).
