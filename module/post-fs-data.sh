#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.cache_cleared_670005008"
if [ ! -f "$FLAG" ]; then
  rm -rf /data/system/package_cache/*/MiuiCamera* 2>/dev/null || true
  rm -rf /data/user/0/com.android.camera/files/filter_resource/filter_table/* 2>/dev/null || true
  rm -f /data/vendor/camera/lut_normal_p_160nc.png \
        /data/vendor/camera/lut_normal_blackgold.png \
        /data/vendor/camera/lut_normal_lively.png \
        /data/vendor/camera/lut_normal_flower_dream.png \
        /data/vendor/camera/lut_effect_rh.png \
        /data/vendor/camera/lut_effect_tc.png 2>/dev/null || true
  touch "$FLAG" 2>/dev/null || true
fi
