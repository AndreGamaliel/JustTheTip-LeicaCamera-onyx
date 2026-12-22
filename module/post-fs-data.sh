#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.cache_cleared_670005006"
if [ ! -f "$FLAG" ]; then
  rm -rf /data/system/package_cache/*/MiuiCamera* 2>/dev/null || true
  rm -rf /data/user/0/com.android.camera/files/filter_resource/filter_table/* 2>/dev/null || true
  touch "$FLAG" 2>/dev/null || true
fi
