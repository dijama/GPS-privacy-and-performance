#!/bin/sh
# ============================================
# SUPL Privacy Module - Boot Service Script
# ============================================
# Should run at boot (late_start service stage)
# Bind mounts privacy-focused gps.conf over system default
#
# NOTE: On some SukiSU setups, this script does not
# auto-run at boot. Use action.sh as manual fallback.
# ============================================

PATH=/data/adb/ap/bin:/data/adb/ksu/bin:/data/adb/magisk:$PATH
MODDIR="/data/adb/modules/supl_privacy"

# Bind mount to all possible gps.conf locations
# Different devices use different paths

if [ -f /vendor/etc/gps.conf ]; then
	mount --bind "$MODDIR/system/vendor/etc/gps.conf" /vendor/etc/gps.conf
	echo "supl_privacy: mounted to /vendor/etc/gps.conf" >> /dev/kmsg
fi

if [ -f /system/vendor/etc/gps.conf ]; then
	mount --bind "$MODDIR/system/vendor/etc/gps.conf" /system/vendor/etc/gps.conf
	echo "supl_privacy: mounted to /system/vendor/etc/gps.conf" >> /dev/kmsg
fi

if [ -f /system/etc/gps.conf ]; then
	mount --bind "$MODDIR/system/vendor/etc/gps.conf" /system/etc/gps.conf
	echo "supl_privacy: mounted to /system/etc/gps.conf" >> /dev/kmsg
fi

# Wait for boot to complete (standard KernelSU pattern)
until [ "$(getprop sys.boot_completed)" = "1" ]; do
	sleep 1
done

echo "supl_privacy: service.sh complete" >> /dev/kmsg
