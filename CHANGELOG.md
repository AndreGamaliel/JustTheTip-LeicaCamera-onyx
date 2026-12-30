# Changelog

## `v6.8.003520.2-r10.5` (2026-12-30)
- **Added 7th custom filter — `Y2K Dream` (`CCD / Y2K`) with native White Mist soft-focus diffusion & nostalgic CCD grain:**
  - Appended as a brand-new 7th slot (`order=19`, `Lo3/d;->G3` / `LUT_EFFECT_RL` `0xe0`) right after `Classic Chrome` in Photo & Video Leica Looks (`B9/j.smali`) and Custom Photographic Style, keeping all 6 existing custom LUTs and all 13 stock Leica Looks completely intact.
  - Added calibrated `512×512` 3D HaldCLUT (`luts/y2k_dream.png` → `res/raw/lut_effect_rl.png` + Video HAL overlay `module/system/odm/etc/camera/videofilter/143_RedLantern.png`) featuring milky warm-sepia lifted shadows, soft vintage CCD tonal roll-off, glowing golden-amber tungsten mids, vivid electric cobalt-blue cool highlights, warm crimson reds, and muted earthy greens.
  - Wired Xiaomi's native hardware **`WhiteMistEffect`** (`EffectController.y(I)` → `EffectController$c;->c` `WHITE_SOFT`, `LumThresh=0.1, Radius=4.0`) for both live viewfinder preview and MIVI saved JPEGs, paired with heavy native CCD grain (`0.75`), vintage corner vignette (`0.28`), and sharpening OFF (`o3/d.smali` + `EffectController.smali`).
  - Added custom display name (`e.smali`), `(i)` description & `CCD / Y2K` 2-line badge (`B9/e.smali`, expanded badge cache to 9 slots), and bumped `post-fs-data.sh` cache flag (`680035207`) to flush stale MIVI LUT caches on upgrade.

## `v6.8.003520.2-r10.4` (2026-12-28)
- **Fixed duplicate filters & unnamed tiles in Custom Photographic Style (`StyleWorkspace`) and filter strips:**
  - Deduplicated `ComponentRunningFilter` (`v2/T.smali`) in order by filter ID (`d.s`), removing the 6 duplicate stock slots (`0x10039`, `0x10045`, `0x1004c`, `0x10057`, `0x100df`, `0x100e1`) while keeping all 6 custom LUTs plus `Positive` & `Negative`.
  - Added `FILM / POS` (`0x7f1404e7`) and `FILM / NEG` (`0x7f140525`) 2-line badges in `B9/e.smali` and guarded `J.smali` against invalid `<= 0` drawable IDs so no filter tile renders blank/unnamed.
  - Wired `customNameForRes` into `EffectNameTextStyle` (`com/android/camera/fragment/K.smali`) and `BaseCamStyleWorkspace` (`com/android/camera/features/mode/capture/d.smali`) so Custom Style presets save and display under real custom names (`Leica M3`, `Leica M9`, `Leica M10-R`, `Portra 400`, `CineStill 800T`, `Classic Chrome`).
- **Fixed Leica Essential (`mode 256`) missing from main mode bar on 6.7 → 6.8 upgrades:** Automatically resets stale `MiCamStyleRear_official_*` presets, `pref_camera_style_rear_official_loaded_key`, and old 6.7 `pref_camera_sort_modes_key` in `customize.sh` & `post-fs-data.sh` (preserving user-created custom presets).
- **ColorOS 17 SELinux DSP & display rules (`sepolicy.rule`):** Added `vendor_displayfeature_prop`, `adsprpcd_file`, `vendor_xdsp_device`, and `vendor_qdsp_device` rules for `priv_app` / `priv_app_36` / `priv_app_37`.

## `v6.8.003520.2-r10.3` (2026-12-28)
- **Added ColorOS 17 / OxygenOS 17 & AOSP port support (universal HyperOS 3/4 + COS17 module):**
  - **Dynamic partition auto-detection (`customize.sh`):** Detects stock `MiuiCamera` in `/system_ext/priv-app/MiuiCamera` (ColorOS 17 / AOSP), `/product/priv-app/MiuiCamera` (HyperOS 3/4), or `/system/priv-app/MiuiCamera`, relocating the APK, `privapp-permissions-miuicamera.xml`, `REPLACE`, `REMOVE` (`oat/`), and opaque xattr automatically at install time.
  - **Universal Gallery thumbnail resolver (`E1/M3.smali`):** Uses `com.miui.gallery` (`from_MiuiCamera=true`) when MIUI Gallery is installed on HyperOS, and falls back cleanly to package-free `com.android.camera.action.REVIEW` on non-HyperOS ROMs (resolving directly to ColorOS Gallery `com.coloros.gallery3d/com.oppo.gallery3d.app.ViewGallery` on COS17 or default Gallery/Photos on AOSP).
  - **Permissions parity:** Added `mediatek.permission.ACCESS_APU_SYS` to `privapp-permissions-miuicamera.xml` and automatically prunes MIUI-only `com.miui.*` permission entries on non-HyperOS ROMs.

## `v6.8.003520.2-hos3-r10.2` (2026-12-26)
- **Fixed HyperOS 4 (Android 17) & overlayfs `LogUploadFileProvider` launch crash (`ClassNotFoundException` from stale stock 6.7 `oat/` & `dalvik-cache`):**
  - Added explicit overlayfs opaque xattr (`setfattr -n trusted.overlay.opaque -v y`), KernelSU `REMOVE="/system/product/priv-app/MiuiCamera/oat"`, and `.replace` in `customize.sh` so stock `oat/arm64/MiuiCamera.{odex,vdex}` is reliably hidden across KernelSU, KernelSU-Next, APatch, NoMount, meta-overlayfs, and Magisk.
  - Added `/data/dalvik-cache/arm64/*MiuiCamera*` and `/data/misc/profiles/{ref,cur}/*com.android.camera*` cleanup in `customize.sh`, `post-fs-data.sh`, and `uninstall.sh` so ART always compiles fresh 6.8 bytecode on install/upgrade/uninstall.
- **HyperOS 4 privileged permissions parity:** Added `android.permission.SCHEDULE_EXACT_ALARM` to `privapp-permissions-miuicamera.xml`.

## `v6.8.003520.2-hos3-r10.1` (2026-12-25)
- **Fixed `Leica M10-R` shutter capture failure (both Leica Essential & Leica Looks):** Attached a non-null `float[6]` CandySDK parameter array (`:jtt_arr_leica_m10r`, `SharpenIntensity=0.35`) to `Lo3/d;->H0` (`N_LIVELY`) in `o3/d.smali` to prevent `NullPointerException` in `MIVIRenderTag$TagForCandy.getFilterCandyParams` at capture time, and set `Leica M9` (`:jtt_arr_leica_m9`) sharpening intensity to `0.35`.
- **Fixed offline MIVI LUT & watermark writes in SELinux Enforcing (`sepolicy.rule`):** Added `typeattribute vendor_camera_data_file mlstrustedobject` plus `priv_app` / `priv_app_36` / `priv_app_37` & `cameraserver` permissions for `6.8`'s direct POSIX writes into `/data/vendor/camera/` (`MIVILutSaver` & `OnyxPortHelper`), so Leica Essential (`M3`/`M9`/`M10-R`), custom LUTs, Custom Photographic Style, and watermarks apply to saved photos reliably.
- **Sticky-bit ownership cleanup (`customize.sh`, `post-fs-data.sh`, `uninstall.sh`):** Clears all legacy `system:camera`-owned `/data/vendor/camera/lut_*.png`, `Test.txt`, and `watermarks/` on install/upgrade so `com.android.camera` recreates them cleanly under its own UID.

## `v6.8.003520.2-hos3-r10` (2026-12-25)
- **Rebased onto Leica MiuiCamera `6.8.003520.2`** (`versionCode=680035202`, Android 16 & Android 17 / HyperOS 4 compatible):
  - Brings upstream 4K60 realtime filters, 120Hz UI unlock, live watermark preview, direct MiSys POSIX I/O, and natively silenced Chinese R&D Toast.
  - Preserves **100% of our recalibrated `r9` 3D LUTs** across Photo (`res/raw/`), Video (`/system/odm/etc/camera/videofilter/`), 2-line tile & viewfinder pill badges, custom `(i)` info descriptions, and native CandySDK film grain / soft vignette.
  - Bridged `6.8`'s native **Leica Essential (`M3` / `M9` / `M10-R`)** directly to our recalibrated `M3`, `M9`, and `M10-R` 3D LUTs (`Camera2Module.smali`).
  - Restored native **HyperOS MIUI Gallery** thumbnail intent (`E1/M3.smali` → `com.miui.gallery`, `from_MiuiCamera=true`).
- **Photo Processing Upgrades:**
  - **99% Default `HIGH` JPEG Quality (`E1/F3.smali`):** Bumped default `HIGH` JPEG quality from `96%/95%` to `99%` (`0x63`).
  - **CandySDK GPU Micro-Sharpening (`EffectController.L()`):** Enabled native GPU micro-sharpening on **Leica M10-R** (`0x45`) and **Leica M9** (`0x4c`).
  - **Xiaomi 17 Ultra Custom Photographic Style (`system.prop`):** Enabled `camera.feature.styleVersion=2` unlocking the 2D Color/Tone Palette, 8 live GPU parameters, and custom presets (`+`) on both live viewfinder and saved photos.
- **HyperOS 4 (Android 17) & Magisk/KSU Compatibility Hardening:**
  - Added `priv_app_37` alongside `priv_app` & `priv_app_36` in `sepolicy.rule`.
  - Moved Video HAL LUT overlay from `module/odm/` → `module/system/odm/` so both Magisk and KernelSU/NoMount mount it cleanly.
  - Added explicit `u:object_r:system_file:s0` contexts in `customize.sh` and automatic `/data/vendor/camera/lut_*.png` cache cleanup on install/upgrade/uninstall.
- **Automated GitHub Actions CI/CD:** Added `.github/workflows/build.yml` to fetch the SHA-256-verified base APK, apply all Smali + LUT patches, sign with v1/v2/v3 (v4 disabled), run full integrity verification, package the module zip, and publish GitHub Releases automatically.

## `v6.7.000500.0-hos3-r9` (2026-12-24)
- **Recalibrated all 6 custom `512×512` 3D LUTs** (both Photo `res/raw/` and Video `/odm/etc/camera/videofilter/`) against real camera/film reference samples and controlled POCO F7 (`Leica Authentic` & `Leica Vibrant`) test shots:
  - **All 6 LUTs:** Added smooth film highlight shoulder roll-off so bright light sources (bulbs, street lamps, neon) stay tight without blooming.
  - **Leica M3:** Lifted matte charcoal black floor (`~0.042`) preserving shadow texture, orthopanchromatic B&W contrast, creamy highlight roll-off, archival silver-gelatin warmth.
  - **Leica M9:** Rich Kodak CCD cerulean-teal blues, warm golden-olive greens/wood, rosy-peachy skin tones & reds, crisp shadows.
  - **Leica M10-R:** Deeper full-frame midtone weight (`gamma 1.07`), rich natural emerald/forest greens, clean neutral highlights & shadows.
  - **Portra 400:** Airy lifted midtones, matte cool-sage shadow lift, pastel cyan-sky blues, soft terracotta reds, clean creamy whites.
  - **CineStill 800T:** Replaced purple-blue shadows with authentic **cinema cyan-teal shadows**, emerald-teal foliage, protected rosy daylight skin tones, soft warm amber highlight glow.
  - **Classic Chrome:** Restrained documentary saturation (`~0.74×`), hard deep Fuji shadows, dense muted terracotta/ochre reds & browns, slate-cyan blues, clean neutral whites.
- **Auto-clear stale `/data/vendor/camera/lut_*.png` MIVI snapshot cache on upgrade** (`post-fs-data.sh`) so offline Photo shots immediately use the recalibrated LUTs after flashing.
- **Dead-code cleanup from `r5` (`TODO_r9.md` resolved):**
  - Reverted unused `Ei/q.smali` (`cloud_filter_not_custom.json`) back to stock.
  - Removed unused `d.smali -> customNameForNameId` string mapper, freeing method reference headroom in `classes.dex`.

## `v6.7.000500.0-hos3-r8` (2026-12-22)
- **Fixed Video mode black screen on `Leica M3`, `Leica M9`, and `Leica M10-R`:**
  - Remapped Video mode `tagUniqueFilterId` values in `E9/i.smali` from nonexistent `177`/`178`/`179` to valid native `/odm/etc/camera/videofilter/` HAL slots (`161` → `161_KP160.png`, `110` → `110_BlackGold.png`, `160` → `160_Vivid.png`; dropped unnecessary `Ii/q0.smali` patch).
- **Overlaid all 6 custom `512×512` 3D LUT PNGs into `odm/etc/camera/videofilter/`** (mounted with SELinux context `u:object_r:vendor_configs_file:s0` via `customize.sh` & KernelSU/NoMount):
  - `161_KP160.png` (`Leica M3`), `110_BlackGold.png` (`Leica M9`), `160_Vivid.png` (`Leica M10-R`), `159_Flowers.png` (`Portra 400`), `144_RedHero.png` (`CineStill 800T`), `146_TactileGreen.png` (`Classic Chrome`)
  - All 6 custom filters now render their real custom LUT color grades in **Video mode** too (no black screen and no stock Xiaomi `/odm/` LUT fallback).

## `v6.7.000500.0-hos3-r7` (2026-12-22)
- Added **native per-filter film grain & gentle vignette** (`p3/d.smali` + `EffectController.smali`, rendered by Xiaomi's CandySDK on both live preview and saved photos/video):
  - **Leica M3:** grain `0.42`, soft vignette `0.25` *(replaces harsh `1.00` default vignette)*
  - **Leica M9:** fine CCD grain `0.18`, no vignette
  - **Leica M10-R:** clean digital `0.00`
  - **Portra 400:** smooth film grain `0.35`, soft vignette `0.18`
  - **CineStill 800T:** authentic ISO 800T street grain `0.55`, subtle vignette `0.25`
  - **Classic Chrome:** fine documentary grain `0.28`, light vignette `0.15`
- Unlocked all **6 custom LUTs in Video mode** (`E9/i.smali -> d()` + `Ii/q0.smali`).
- Added **matching 2-line badges on the bottom-right viewfinder pill** (`Z0.smali`, `Dc/N.smali`, `E9/e.smali`, `E9/i.smali`) so the closed pill displays `LEICA M3`, `LEICA M9`, `LEICA M10R`, `FILM P400`, `FILM 800T`, `FILM CHRM` with Leica active color tinting.
- Added **custom `(i)` info sheet film-stock descriptions** (`E9/e.smali`) for all 6 custom filters.

## `v6.7.000500.0-hos3-r6` (2026-12-22)
- Wired all **6 custom calibrated 3D LUTs** (`Leica M3`, `Leica M9`, `Leica M10-R`, `Portra 400`, `CineStill 800T`, `Classic Chrome`) directly into the Leica Looks filter strip (`E9/i.smali` — `LeicaLooksFilterConfig`) right after `LEICA BLU`, keeping all 13 stock Leica Looks intact.
- Added dynamic 2-line Leica-style tile badges (`LEICA / M3`, `LEICA / M9`, `LEICA / M10R`, `FILM / P400`, `FILM / 800T`, `FILM / CHRM`) in `G.smali`, `d.smali`, and `E9/e.smali`, plus custom filter titles in `S9/g.smali` and `E9/e.smali`.
- Preserved `META-INF/services/*` during APK repacking and disabled APK Signature Scheme v4 (`.idsig`) so Android PackageManager cleanly loads the priv-app over overlayfs/NoMount.

## `v6.7.000500.0-hos3-r5`
- Generated and injected 6 custom calibrated `512×512` RGB 3D HaldCLUT PNGs (`leica_m3`, `leica_m9`, `leica_m10r`, `portra_400`, `cinestill_800t`, `classic_chrome`) into `res/raw/lut_*.png`.
- Added offline guard for `cloud_filter_custom.json` (`Ei/q.smali`) and custom filter display name mapper (`d.smali`).

## `v6.7.000500.0-hos3-r4`
- Disabled non-functional `nezha`-only Leica Essential (M3/M9 HAL vendor-tag) UI (`Onyx.smali -> i5()Z = 0`).
- Reverted non-stock `FRONT` QuickShot ZSL (`F8() -> "ULTRA_WIDE"`) and `front_mfnr` (`G7()Z = 0`) to clean up front camera preview/capture haze.

## `v6.7.000500.0-hos3-r3`
- Merged PureCN's 20 MiSys & HypSys AIDL SELinux rules (`priv_app` / `priv_app_36` ↔ `hal_misys_vendor_default` / `hypsys_ssi_default`) into `sepolicy.rule` — Leica watermarks work cleanly in SELinux Enforcing mode.

## `v6.7.000500.0-hos3-r2`
- Silenced Chinese R&D Toast (`权限受限，请联系研发`, `0x7f140ce3`) in `com/android/camera/a$c.smali`.
- Added 7 SELinux audit-cleanup rules (`vendor_frc_prop`, `system_prop`, `migt_dev`, `vendor_camera_sensor_prop`).

## `v6.7.000500.0-hos3-r1`
- Initial HyperOS 3 KernelSU module packaging Xiaomi 17 Ultra (`nezha`) Leica MiuiCamera `6.7.000500.0` ported for POCO F7 (`onyx`).
- Patched thumbnail gallery intent (`F1/i3.smali`, `bn/g.smali`) to open native `com.miui.gallery`.
- Added `privapp-permissions-miuicamera.xml` and `.replace` whiteout so no CorePatch is required.
