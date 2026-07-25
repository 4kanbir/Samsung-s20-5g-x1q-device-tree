$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

$(call inherit-product, device/samsung/x1q/device.mk)

PRODUCT_DEVICE := x1q
PRODUCT_NAME := omni_x1q
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G981U
PRODUCT_MANUFACTURER := samsung

PRODUCT_BUILD_PROP_OVERRIDES += \
    TARGET_DEVICE=x1q \
    PRODUCT_DEVICE=x1q
