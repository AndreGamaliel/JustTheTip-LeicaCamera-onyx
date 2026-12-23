# Planned Enhancements for `r10`

Verified plan captured after shipping **`v6.7.000500.0-hos3-r9`** (2026-12-24).  
Not yet built — staged as a clean checklist for when we cut `r10` after testing `r9`.

---

## 1. Option 1 — Raise Default JPEG Quality (`classes.dex` → `F1/Y2.smali`)
- Currently `pref_camera_jpegquality_default` resolves to `"high"` (`F1/Y2;->d`), which encodes at **`96%` / `95%`** (`0x60` / `0x5f`), while `"normal"` is `87%` / `89%` and `"super"` is `100%` (`0x64`).
- **Patch for `r10`:**
  - In `F1/Y2.smali` (lines ~78–80), raise `HIGH` from `0x60` / `0x5f` (`96%` / `95%`) → **`0x63` / `0x63` (`99%`)** or **`0x64` / `0x64` (`100%`)** (zero new method refs in `classes.dex` — constant-only edit!).
  - Preserves finer micro-detail on foliage, text, and CandySDK film grain with zero HAL risk.

---

## 2. Option 2a — Selective CandySDK GPU Micro-Sharpening (`classes6.dex` → `EffectController.smali`)
- `EffectController.L(I)Z` (lines ~5262–5318) toggles `LVu/d;->h` (**`NeedSharpen`** — CandySDK's native GPU clarity/micro-sharpening pass, used by stock filters `0x53` `N_F_50` and `0x7e` `BI_F_50`).
- **Patch for `r10`:**
  - Add **`0x45` (`Leica M10-R`)** — and optionally **`0x4c` (`Leica M9`)** — to `EffectController.L(I)Z` for crisp digital/CCD micro-contrast while keeping film stocks (`M3`, `Portra 400`, `800T`, `Classic Chrome`) unsharpened so grain stays soft and organic.
  - Note: Check `p3/d.smali` `float[6]` element `[5]` (`0.0f` vs sharpen weight) if needed for tuning strength.

---

## 3. Option 2b — Unlock Xiaomi 17 Ultra Custom Photographic Style (`module/system.prop`) — **LIVE-VERIFIED!**
- **Tested live on POCO F7 (`onyx`) on 2026-12-24:**
  - Setting `camera.feature.styleVersion=2` unlocks **`MCAM_FragmentCamPictureStyleNewCustom`** right on `LEICA STD` ("Tap to adjust parameters"):
    - 2D interactive **Palette** pad (`Tone` × `Saturation`)
    - **Parameters** tab with 8 live GPU sliders (`PictureStyleRendererAttribute`): **Saturation, Tone, Soft light, Cold/Warm, Cyan/Magenta, Noise (grain), Sharpness (clarity), Vignette**
    - **`+` Custom Presets** to save reusable camera recipes
  - **Verified on BOTH live viewfinder AND saved JPEG:**
    - Baseline JPEG: `L[p5=0.068, p50=0.254, p95=0.568]`, `mean_sat=0.333`
    - Styled JPEG (`Saturation +40`, `Tone +45`): `L[p5=0.046, p50=0.197, p95=0.607]`, `mean_sat=0.383`
- **Patch for `r10`:**
  - Add `camera.feature.styleVersion=2` to `module/system.prop`.

---

## 4. Option 3 — Disabled `/odm/etc/camera/aisp.json` Modes — **SKIPPED (Verified Not Supported on `onyx`)**
- Inspected `/odm/lib64/libmialgo_aisp.so` & `/odm/etc/camera/`:
  - `AISP_NR` / `AISP_NR_LL` → requires `/odm/etc/camera/ainr_v1.bin` *(missing)*
  - `AISP_NR_50M` → requires `/odm/etc/camera/aiur50M.bin` *(missing)*
  - `AISP_ELL` → requires `/odm/etc/camera/ellc.bin` *(missing)*
  - `AISP_SNSC` / `AISP_SNSC_HDR` → requires `/odm/etc/camera/snsc.bin` *(missing)*
- Models from Xiaomi 15/17 Ultra (`SM8750`, Hexagon HTP v79, different sensors) are incompatible with `onyx`'s `SM8735` (HTP v73, QNN 2.29.0, IMX882).
- `onyx` already runs ArcSoft's IMX882-tuned `AISP_HDR`, `AISP_SE`, `AISP_SN`, `AISP_SR`, `AISP_HDSR`, `AISP_NR_LL_50M`, and `AISP_DEPTH` natively — do **not** alter `aisp.json`.
