#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

ifeq (aospa_Tetris,$(TARGET_PRODUCT))

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# CMF Phone 1 device configuration, MT6878 vendor files, and prebuilt GKI.
$(call inherit-product, device/nothing/Tetris/device.mk)

# AOSPA configuration. Its Qualcomm-only sections are guarded by
# TARGET_BOARD_PLATFORM, so this product remains MediaTek-compatible.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

PRODUCT_BRAND := Nothing
PRODUCT_DEVICE := Tetris
PRODUCT_MANUFACTURER := Nothing
PRODUCT_MODEL := A015
PRODUCT_NAME := aospa_Tetris

TARGET_BOOT_ANIMATION_RES := 1080
PRODUCT_GMS_CLIENTID_BASE := android-nothing

endif
