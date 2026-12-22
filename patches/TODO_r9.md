# Future Cleanup & Notes for `r9`

Audit notes captured after full static & on-device verification of **`v6.7.000500.0-hos3-r8`** (2026-12-22).  
None of these items cause bugs or crashes in `r8` — they are safe cleanups and constraints to apply if/when we cut `r9`.

---

## 1. Dead / Leftover Code from `r5` to Remove

1. **`classes6.dex` → `Ei/q.smali` (revert to stock)**
   - Line ~312 currently forces `"cloudfilter/cloud_filter_not_custom.json"` → `"cloudfilter/cloud_filter_custom.json"`.
   - Both JSON assets are untouched stock files; since `r6–r8` wire all 6 custom LUTs directly via `E9/i.smali` (`LeicaLooksFilterConfig`), this patch is unused.
   - **Action:** Revert `Ei/q.smali` to stock and remove `patches/smali/classes6/Ei/q.smali` from the repo (update `patches/README.md`).

2. **`classes.dex` → `com/android/camera/fragment/d.smali` (`customNameForNameId`)**
   - Lines ~158–167 (call site in `z(...)`) and lines ~698–785 (method `customNameForNameId(Ljava/lang/String;)Ljava/lang/String;`) were added in `r5` for string-keyed cloud filters (`color_effect_entry_monsoon`, `color_effect_entry_blackgold`, `color_effect_entry_vivid`, `cinematic_lut_color_effect_fbld`, `cinematic_lut_color_effect_rh`, `cinematic_lut_color_effect_tc`).
   - All 6 custom Leica Looks items use `customNameForRes(I)` instead.
   - **Action:** Remove the `customNameForNameId` hook and method (keep `customNameForRes(I)` intact!). This also frees up method reference slots in `classes.dex`.

---

## 2. Important Technical Constraints for Future Builds

- **`classes.dex` 64K Method Ceiling:** Currently at **`65,536 / 65,536`** method references (0 free slots).
  - Do **not** add any new method references to `classes.dex` unless `customNameForNameId` is removed first.
  - Place any new helper classes/methods in `classes4.dex` (`57,922 / 65,535` — `7,613` free slots) or `classes6.dex` (`4,757 / 65,535` — `60,778` free slots).
- **APK Repacking & Signing:**
  - Always store `classes*.dex` and `res/raw/lut_*.png` uncompressed (`zip -0`).
  - Preserve `META-INF/services/*` (only strip `MANIFEST.MF`, `*.SF`, `*.RSA`, `*.DSA`).
  - Align with `zipalign -P 16 -f 4`.
  - Sign with `--v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --v4-signing-enabled false` and never include `.idsig` files.
- **Video HAL LUTs (`/odm/etc/camera/videofilter/`):**
  - Keep all 6 `512×512` 8-bit RGB LUT PNGs synced between `res/raw/lut_*.png` (Photo) and `odm/etc/camera/videofilter/*.png` (Video HAL) with SELinux context `u:object_r:vendor_configs_file:s0`.
- **Module Version Bump Checklist:**
  - `module/module.prop` (`version`, `versionCode`)
  - `module/post-fs-data.sh` (`.cache_cleared_<versionCode>`)
  - Delete previous `.zip` on both PC (`out/release/YYYY-MM-DD/`) and phone (`/sdcard/Download/`).
