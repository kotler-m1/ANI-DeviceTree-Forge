# Inherit from common AOSP/TWRP configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/lava/lxx521/device.mk)

PRODUCT_DEVICE := lxx521
PRODUCT_NAME := twrp_lxx521
PRODUCT_BRAND := LAVA
PRODUCT_MODEL := LAVA LXX521
PRODUCT_MANUFACTURER := lava

BUILD_FINGERPRINT := LAVA/LXX521/LXX521:16/BP2A.250605.031.A3/261104:user/release-keys
