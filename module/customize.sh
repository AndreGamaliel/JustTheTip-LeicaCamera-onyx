SKIPUNZIP=0

# Auto-detect ROM MiuiCamera partition:
#   - /system_ext/priv-app/MiuiCamera -> ColorOS 17 / OxygenOS / AOSP ports
#   - /product/priv-app/MiuiCamera    -> HyperOS 3 / HyperOS 4 (stock)
#   - /system/priv-app/MiuiCamera     -> Legacy AOSP
if [ -d /system_ext/priv-app/MiuiCamera ]; then
  CAM_PART="system_ext"
  CAM_REL="system/system_ext/priv-app/MiuiCamera"
  PERM_REL="system/system_ext/etc/permissions/privapp-permissions-miuicamera.xml"
elif [ -d /product/priv-app/MiuiCamera ]; then
  CAM_PART="product"
  CAM_REL="system/product/priv-app/MiuiCamera"
  PERM_REL="system/product/etc/permissions/privapp-permissions-miuicamera.xml"
elif [ -d /system/priv-app/MiuiCamera ]; then
  CAM_PART="system"
  CAM_REL="system/priv-app/MiuiCamera"
  PERM_REL="system/etc/permissions/privapp-permissions-miuicamera.xml"
else
  CAM_PART="product"
  CAM_REL="system/product/priv-app/MiuiCamera"
  PERM_REL="system/product/etc/permissions/privapp-permissions-miuicamera.xml"
fi

REPLACE="
/$CAM_REL
"

REMOVE="
/$CAM_REL/oat
"

ui_print " "
ui_print "=============================================="
ui_print " Leica Camera 6.8.003520.2 (HOS3/4 & COS17 r10.5)"
ui_print " + Leica M3 / M9 / M10-R / Portra 400 /"
ui_print "   CineStill 800T / Classic Chrome / Y2K Dream"
ui_print " + 99% JPEG / Custom Style / 4K60 Filters"
ui_print "=============================================="

DEVICE=$(getprop ro.product.device)
if [ "$DEVICE" != "onyx" ]; then
  ui_print "! Warning: Built for POCO F7 (onyx), detected '$DEVICE'"
fi

ui_print "- Detected MiuiCamera partition: /$CAM_PART"

if [ "$CAM_PART" != "product" ]; then
  ui_print "- Relocating overlay from /product -> /$CAM_PART..."
  mkdir -p "$(dirname "$MODPATH/$CAM_REL")" "$(dirname "$MODPATH/$PERM_REL")"
  mv "$MODPATH/system/product/priv-app/MiuiCamera" "$MODPATH/$CAM_REL"
  mv "$MODPATH/system/product/etc/permissions/privapp-permissions-miuicamera.xml" "$MODPATH/$PERM_REL"
  rm -rf "$MODPATH/system/product"
fi

# On non-HyperOS ROMs (e.g., ColorOS 17 / AOSP without MIUI Gallery),
# prune MIUI-only privapp permission entries so PackageManager never warns.
if [ ! -d /product/priv-app/MiuiGallery ] && [ ! -d /system_ext/priv-app/MiuiGallery ] && [ ! -d /system/priv-app/MiuiGallery ]; then
  ui_print "- Non-HyperOS ROM detected: pruning MIUI-only privapp permissions"
  if grep -v 'com\.miui\.' "$MODPATH/$PERM_REL" > "$MODPATH/$PERM_REL.tmp" && [ -s "$MODPATH/$PERM_REL.tmp" ]; then
    mv "$MODPATH/$PERM_REL.tmp" "$MODPATH/$PERM_REL"
  else
    rm -f "$MODPATH/$PERM_REL.tmp"
  fi
fi

ui_print "- Setting permissions and hiding stock oat/..."
set_perm_recursive "$MODPATH/$CAM_REL" 0 0 0755 0644 u:object_r:system_file:s0
set_perm "$MODPATH/$PERM_REL" 0 0 0644 u:object_r:system_file:s0
for CAM_DIR in "$MODPATH/$CAM_REL" "$MODPATH/${CAM_REL#system/}"; do
  if [ -d "$CAM_DIR" ]; then
    touch "$CAM_DIR/.replace" 2>/dev/null || true
    setfattr -n trusted.overlay.opaque -v y "$CAM_DIR" 2>/dev/null || true
  fi
done
if [ -d "$MODPATH/system/odm/etc/camera/videofilter" ]; then
  set_perm_recursive "$MODPATH/system/odm/etc/camera/videofilter" 0 0 0755 0644 u:object_r:vendor_configs_file:s0
fi
if [ -d "$MODPATH/odm/etc/camera/videofilter" ]; then
  set_perm_recursive "$MODPATH/odm/etc/camera/videofilter" 0 0 0755 0644 u:object_r:vendor_configs_file:s0
fi

ui_print "- Clearing stale ART, package, watermark, LUT, StyleWorkspace & filter caches..."
rm -rf /data/system/package_cache/*/MiuiCamera* 2>/dev/null || true
rm -rf /data/dalvik-cache/arm64/*MiuiCamera* 2>/dev/null || true
rm -rf /data/misc/profiles/ref/com.android.camera* 2>/dev/null || true
rm -rf /data/misc/profiles/cur/*/com.android.camera* 2>/dev/null || true
rm -rf /data/user/0/com.android.camera/files/watermarks 2>/dev/null || true
rm -rf /data/user/0/com.android.camera/files/video_watermarks 2>/dev/null || true
rm -rf /data/vendor/camera/watermarks /data/vendor/camera/video_watermarks 2>/dev/null || true
rm -rf /data/user/0/com.android.camera/files/filter_resource/filter_table/* 2>/dev/null || true
rm -rf /data/user/0/com.android.camera/files/Workspace/MiCamStyleRear/MiCamStyleRear_official_* 2>/dev/null || true
rm -f /data/vendor/camera/lut_*.png /data/vendor/camera/Test.txt 2>/dev/null || true
GLOBAL_XML="/data/user/0/com.android.camera/shared_prefs/camera_settings_global.xml"
if [ -f "$GLOBAL_XML" ]; then
  if grep -Ev 'pref_camera_style_rear_official_loaded_key|pref_camera_sort_modes_key|pref_user_edit_modes' "$GLOBAL_XML" > "$GLOBAL_XML.tmp" && [ -s "$GLOBAL_XML.tmp" ]; then
    cat "$GLOBAL_XML.tmp" > "$GLOBAL_XML"
  fi
  rm -f "$GLOBAL_XML.tmp"
fi

ui_print "- Done! Reboot to load Leica Camera 6.8 (r10.5)."
ui_print " "
