#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.cache_cleared_680035204"
if [ ! -f "$FLAG" ]; then
  rm -rf /data/system/package_cache/*/MiuiCamera* 2>/dev/null || true
  rm -rf /data/dalvik-cache/arm64/*MiuiCamera* 2>/dev/null || true
  rm -rf /data/misc/profiles/ref/com.android.camera* 2>/dev/null || true
  rm -rf /data/misc/profiles/cur/*/com.android.camera* 2>/dev/null || true
  rm -rf /data/user/0/com.android.camera/files/filter_resource/filter_table/* 2>/dev/null || true
  rm -rf /data/vendor/camera/watermarks /data/vendor/camera/video_watermarks 2>/dev/null || true
  rm -f /data/vendor/camera/lut_*.png /data/vendor/camera/Test.txt 2>/dev/null || true
  touch "$FLAG" 2>/dev/null || true
fi
