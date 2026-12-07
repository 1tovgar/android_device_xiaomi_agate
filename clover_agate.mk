#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from agate device
$(call inherit-product, device/xiaomi/agate/device.mk)

# Inherit some common Clover stuff.
$(call inherit-product, vendor/clover/config/common_full_phone.mk)

PRODUCT_DEVICE := agate
PRODUCT_NAME := clover_agate
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := 21081111RG
PRODUCT_SYSTEM_NAME := amber
PRODUCT_MANUFACTURER := Xiaomi

CLOVER_MAINTAINER := tovgar

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildFingerprint=Xiaomi/amber_global/amber:12/SP1A.210812.016/V816.0.17.0.UKWMIXM:user/release-keys \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)
