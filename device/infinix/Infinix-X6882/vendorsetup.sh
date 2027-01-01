#!/bin/bash

export OF_DISABLE_OTA_MENU=1
export FOX_AB_DEVICE=1
export FOX_VIRTUAL_AB_DEVICE=1
export OF_DEFAULT_KEYMASTER_VERSION=4.1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_MAINTAINER="Rama982-Javas"
export FOX_VARIANT="HOTFIX"
export OF_FLASHLIGHT_ENABLE=0

export OF_USE_MAGISKBOOT=1
export FOX_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
export OF_ENABLE_FRP_ADDON=1
export FOX_USE_BASH_SHELL=1
export FOX_USE_NANO_EDITOR=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_USE_XZ_UTILS=1
export FOX_ASH_IS_BASH=1
export OF_ENABLE_LPTOOLS=1
export FOX_DELETE_AROMAFM=1
export FOX_ENABLE_APP_MANAGER=1
export OF_SUPPORT_VBMETA_AVB2_PATCHING=1

export FOX_USE_DATA_RECOVERY_FOR_SETTINGS=1

export OF_LOOP_DEVICE_ERRORS_TO_LOG=1

export OF_USE_LZ4_COMPRESSION=true

export OF_FLASHLIGHT_ENABLE=1
export OF_FL_PATH1=/sys/class/torch/torch

export OF_SCREEN_H=2400
export OF_STATUS_H=95
export OF_STATUS_INDENT_LEFT=48
export OF_STATUS_INDENT_RIGHT=48
export OF_ALLOW_DISABLE_NAVBAR=0
export OF_CLOCK_POS=1

export USE_CCACHE=1
export CCACHE_EXEC=/usr/bin/ccache
export CCACHE_MAXSIZE="5G"
export CCACHE_DIR=".ccache"

if [ ! -d ${CCACHE_DIR} ]; then
  mkdir $CCACHE_DIR
fi

export LC_ALL="C"

# Clone to fix build on minimal manifest
if [ ! -d external/gflags ]; then
    git clone https://android.googlesource.com/platform/external/gflags/ -b android-12.1.0_r4 external/gflags
fi

# Patches
P="$PWD/device/infinix/Infinix-X6882/patches/0001-Change-haptics-activation-file-path.patch"
cd bootable/recovery
if git apply --reverse --check --ignore-whitespace "$P" > /dev/null 2>&1; then
    echo "OK: Already patched"
elif git apply --ignore-whitespace "$P" > /dev/null 2>&1; then
    echo "OK: All patched"
else
    echo "ERROR: Patch failed to apply!"
fi
cd ../../
