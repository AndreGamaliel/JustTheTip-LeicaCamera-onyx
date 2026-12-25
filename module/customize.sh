SKIPUNZIP=0

REPLACE="
/system/product/priv-app/MiuiCamera
"

ui_print " "
ui_print "=============================================="
ui_print " Leica Camera 6.8.003520.2 (HyperOS 3/4 - r10)"
ui_print " + Leica M3 / M9 / M10-R / Portra 400 /"
ui_print "   CineStill 800T / Classic Chrome 3D LUTs"
ui_print " + 99% JPEG / Custom Style / 4K60 Filters"
ui_print "=============================================="

DEVICE=$(getprop ro.product.device)
if [ "$DEVICE" != "onyx" ]; then
  ui_print "! Warning: Built for POCO F7 (onyx), detected '$DEVICE'"
fi

ui_print "- Setting permissions..."
set_perm_recursive "$MODPATH/system/product/priv-app/MiuiCamera" 0 0 0755 0644 u:object_r:system_file:s0
set_perm "$MODPATH/system/product/etc/permissions/privapp-permissions-miuicamera.xml" 0 0 0644 u:object_r:system_file:s0
if [ -d "$MODPATH/system/odm/etc/camera/videofilter" ]; then
  set_perm_recursive "$MODPATH/system/odm/etc/camera/videofilter" 0 0 0755 0644 u:object_r:vendor_configs_file:s0
fi
if [ -d "$MODPATH/odm/etc/camera/videofilter" ]; then
  set_perm_recursive "$MODPATH/odm/etc/camera/videofilter" 0 0 0755 0644 u:object_r:vendor_configs_file:s0
fi

ui_print "- Clearing stale MiuiCamera package, watermark, LUT & cloud filter caches..."
rm -rf /data/system/package_cache/*/MiuiCamera* 2>/dev/null || true
rm -rf /data/user/0/com.android.camera/files/watermarks 2>/dev/null || true
rm -rf /data/user/0/com.android.camera/files/video_watermarks 2>/dev/null || true
rm -rf /data/vendor/camera/watermarks 2>/dev/null || true
rm -rf /data/user/0/com.android.camera/files/filter_resource/filter_table/* 2>/dev/null || true
rm -f /data/vendor/camera/lut_normal_p_160nc.png \
      /data/vendor/camera/lut_normal_blackgold.png \
      /data/vendor/camera/lut_normal_lively.png \
      /data/vendor/camera/lut_normal_flower_dream.png \
      /data/vendor/camera/lut_effect_rh.png \
      /data/vendor/camera/lut_effect_tc.png 2>/dev/null || true

ui_print "- Done! Reboot to load Leica Camera 6.8 (r10)."
ui_print " "
