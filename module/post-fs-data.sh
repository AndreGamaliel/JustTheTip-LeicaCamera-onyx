#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.cache_cleared_680035206"
if [ ! -f "$FLAG" ]; then
  rm -rf /data/system/package_cache/*/MiuiCamera* 2>/dev/null || true
  rm -rf /data/dalvik-cache/arm64/*MiuiCamera* 2>/dev/null || true
  rm -rf /data/misc/profiles/ref/com.android.camera* 2>/dev/null || true
  rm -rf /data/misc/profiles/cur/*/com.android.camera* 2>/dev/null || true
  rm -rf /data/user/0/com.android.camera/files/filter_resource/filter_table/* 2>/dev/null || true
  rm -rf /data/user/0/com.android.camera/files/Workspace/MiCamStyleRear/MiCamStyleRear_official_* 2>/dev/null || true
  rm -rf /data/vendor/camera/watermarks /data/vendor/camera/video_watermarks 2>/dev/null || true
  rm -f /data/vendor/camera/lut_*.png /data/vendor/camera/Test.txt 2>/dev/null || true
  GLOBAL_XML="/data/user/0/com.android.camera/shared_prefs/camera_settings_global.xml"
  if [ -f "$GLOBAL_XML" ]; then
    if grep -v 'pref_camera_style_rear_official_loaded_key\|pref_camera_sort_modes_key\|pref_user_edit_modes' "$GLOBAL_XML" > "$GLOBAL_XML.tmp" && [ -s "$GLOBAL_XML.tmp" ]; then
      cat "$GLOBAL_XML.tmp" > "$GLOBAL_XML"
    fi
    rm -f "$GLOBAL_XML.tmp"
  fi
  touch "$FLAG" 2>/dev/null || true
fi
