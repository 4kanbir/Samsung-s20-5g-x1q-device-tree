LOCAL_PATH := $(call my-dir)

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/system/etc/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery/root/system/etc/twrp.flags:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/twrp.flags \
    $(LOCAL_PATH)/recovery/root/default.prop:$(TARGET_COPY_OUT_RECOVERY)/root/default.prop \
    $(LOCAL_PATH)/recovery/root/prop.default:$(TARGET_COPY_OUT_RECOVERY)/root/prop.default \
    $(LOCAL_PATH)/recovery/root/init.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.qcom.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.qcom.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.usb.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.usb.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.service.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.service.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.ldconfig.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.ldconfig.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.hlthchrg.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.hlthchrg.rc \
    $(LOCAL_PATH)/recovery/root/ueventd.rc:$(TARGET_COPY_OUT_RECOVERY)/root/ueventd.rc

PRODUCT_DEVICE := x1q
PRODUCT_NAME := omni_x1q
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G981U
PRODUCT_MANUFACTURER := samsung
