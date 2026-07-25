LOCAL_PATH := $(call my-dir)

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/system/etc/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery/root/system/etc/twrp.flags:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/twrp.flags

PRODUCT_DEVICE := x1q
PRODUCT_NAME := omni_x1q
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G981U
PRODUCT_MANUFACTURER := samsung
