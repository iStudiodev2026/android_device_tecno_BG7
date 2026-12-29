#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from FULL-64 device
$(call inherit-product, device/tecno/BG7/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := BG7
PRODUCT_NAME := lineage_BG7
PRODUCT_BRAND := TECNO
PRODUCT_MANUFACTURER := tecno

PRODUCT_GMS_CLIENTID_BASE := android-transsion

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="sys_tssi_64_tecno-user 13 TP1A.220624.014 980772 release-keys" \
    BuildFingerprint=TECNO/TSSI/FULL-64:13/TP1A.220624.014/260121V1686:user/release-keys

# Built-in MindTheGapps (arm64)
$(call inherit-product-if-exists, vendor/gapps/arm64/arm64-vendor.mk)
