#!/bin/sh
# ============================================
# SUPL Privacy Module - Manual Action Script
# ============================================
# Triggered via Action button in KernelSU/SukiSU app
# Use this to manually activate GPS privacy config
# after each reboot (until auto-boot is fixed)
#
# Updates module description to show current status
# ============================================

PATH=/data/adb/ap/bin:/data/adb/ksu/bin:/data/adb/magisk:$PATH
MODDIR="/data/adb/modules/supl_privacy"

echo "[*] supl_privacy manual trigger"

mounted=0

# Bind mount to all possible gps.conf locations
# Different devices use different paths

if [ -f /vendor/etc/gps.conf ]; then
	mount --bind "$MODDIR/system/vendor/etc/gps.conf" /vendor/etc/gps.conf
	echo "[+] mounted to /vendor/etc/gps.conf"
	mounted=1
fi

if [ -f /system/vendor/etc/gps.conf ]; then
	mount --bind "$MODDIR/system/vendor/etc/gps.conf" /system/vendor/etc/gps.conf
	echo "[+] mounted to /system/vendor/etc/gps.conf"
	mounted=1
fi

if [ -f /system/etc/gps.conf ]; then
	mount --bind "$MODDIR/system/vendor/etc/gps.conf" /system/etc/gps.conf
	echo "[+] mounted to /system/etc/gps.conf"
	mounted=1
fi

# Update module description to show status in app UI
if [ $mounted -eq 1 ]; then
	# Verify mount actually applied by checking for GrapheneOS config
	if grep -q "grapheneos" /vendor/etc/gps.conf 2>/dev/null || \
	   grep -q "grapheneos" /system/vendor/etc/gps.conf 2>/dev/null; then
		sed -i "s/^description=.*/description=Status: ACTIVE - GrapheneOS SUPL proxy enabled/" "$MODDIR/module.prop"
		echo "[+] Status: ACTIVE"
	else
		sed -i "s/^description=.*/description=Status: FAILED - mount did not apply/" "$MODDIR/module.prop"
		echo "[-] Status: FAILED - mount did not apply"
	fi
else
	sed -i "s/^description=.*/description=Status: FAILED - no gps.conf found/" "$MODDIR/module.prop"
	echo "[-] Status: FAILED - no gps.conf found"
fi

echo "[+] done"
