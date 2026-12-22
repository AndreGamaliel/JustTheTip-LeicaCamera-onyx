SKIPUNZIP=0

REPLACE="
/system/product/priv-app/MiuiCamera
"

ui_print " "
ui_print "=============================================="
ui_print " Leica Camera 6.7.000500.0 (HyperOS 3 - r8)"
ui_print " + Leica M3 / M9 / M10-R / Portra 400 /"
ui_print "   CineStill 800T / Classic Chrome 3D LUTs"
ui_print "=============================================="

DEVICE=$(getprop ro.product.device)
if [ "$DEVICE" != "onyx" ]; then
  ui_print "! Warning: Built for POCO F7 (onyx), detected '$DEVICE'"
fi

ui_print "- Setting permissions..."
set_perm_recursive "$MODPATH/system/product/priv-app/MiuiCamera" 0 0 0755 0644
set_perm "$MODPATH/system/product/etc/permissions/privapp-permissions-miuicamera.xml" 0 0 0644
if [ -d "$MODPATH/odm/etc/camera/videofilter" ]; then
  set_perm_recursive "$MODPATH/odm/etc/camera/videofilter" 0 0 0755 0644 u:object_r:vendor_configs_file:s0
fi

ui_print "- Clearing stale MiuiCamera package, watermark & cloud filter caches..."
rm -rf /data/system/package_cache/*/MiuiCamera* 2>/dev/null || true
rm -rf /data/user/0/com.android.camera/files/watermarks 2>/dev/null || true
rm -rf /data/user/0/com.android.camera/files/video_watermarks 2>/dev/null || true
rm -rf /data/vendor/camera/watermarks 2>/dev/null || true
rm -rf /data/user/0/com.android.camera/files/filter_resource/filter_table/* 2>/dev/null || true

ui_print "- Done! Reboot to load Leica Camera 6.7 (r8)."
ui_print " "
