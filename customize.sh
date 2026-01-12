#!/bin/sh
# ============================================
# SUPL Privacy Module - Installation Script
# ============================================
# Runs during module installation via KernelSU/Magisk
# Sets executable permissions on module scripts
# ============================================

PATH=/data/adb/ap/bin:/data/adb/ksu/bin:/data/adb/magisk:$PATH

echo "[+] supl_privacy installing"

# Make scripts executable (required for KernelSU)
chmod +x "$MODPATH/service.sh"
chmod +x "$MODPATH/action.sh"

echo "[+] Installation complete"
