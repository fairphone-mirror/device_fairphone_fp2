LOCAL_PATH := $(call my-dir)

#----------------------------------------------------------------------
# Compile (L)ittle (K)ernel bootloader and the nandwrite utility
#----------------------------------------------------------------------
ifneq ($(strip $(TARGET_NO_BOOTLOADER)),true)

TARGET_BOOTLOADER_PLATFORM_OVERRIDE := $(TARGET_PRODUCT)

# Compile
include bootable/bootloader/lk/AndroidBoot.mk

$(INSTALLED_BOOTLOADER_MODULE): $(TARGET_EMMC_BOOTLOADER) | $(ACP)
	$(transform-prebuilt-to-target)
INSTALLED_RADIOIMAGE_TARGET += $(TARGET_EMMC_BOOTLOADER)
$(BUILT_TARGET_FILES_PACKAGE): $(INSTALLED_BOOTLOADER_MODULE)

droidcore: $(INSTALLED_BOOTLOADER_MODULE)
endif

#----------------------------------------------------------------------
# Compile Linux Kernel
#----------------------------------------------------------------------
ifneq (,$(filter userdebug eng,$(TARGET_BUILD_VARIANT)))
ifeq ($(KERNEL_DEFCONFIG),)
    KERNEL_DEFCONFIG := fairphone_defconfig
endif
else
ifeq ($(KERNEL_DEFCONFIG),)
    KERNEL_DEFCONFIG := fairphone-perf_defconfig
endif
endif

include kernel/AndroidKernel.mk

$(INSTALLED_KERNEL_TARGET): $(TARGET_PREBUILT_KERNEL) | $(ACP)
	$(transform-prebuilt-to-target)

#Create symbolic links
$(shell mkdir -p $(TARGET_OUT_ETC)/firmware/wlan/prima; \
	ln -sf /persist/WCNSS_qcom_wlan_nv.bin \
	$(TARGET_OUT_ETC)/firmware/wlan/prima/WCNSS_qcom_wlan_nv.bin; \
	ln -sf /data/misc/wifi/WCNSS_qcom_cfg.ini \
	$(TARGET_OUT_ETC)/firmware/wlan/prima/WCNSS_qcom_cfg.ini)

#----------------------------------------------------------------------
# Radio files
#----------------------------------------------------------------------
ifeq ($(TARGET_ADD_RADIO_FILES), true)

# radio_dir := $(LOCAL_PATH)/radio
# RADIO_FILES := $(shell cd $(radio_dir) ; ls)
# $(foreach f, $(RADIO_FILES), \
#     $(call add-radio-file,radio/$(f)))


# These are called radio files for historical reasons; they may have nothing to do with the device
# radio (if present). They are simply opaque blobs of data the build system copies into the target
# device.

radio_files = $(wildcard $(LOCAL_PATH)/radio/*)
$(foreach f, $(radio_files), $(call add-radio-file,radio/$(f)))
endif

# TODO remove?
#----------------------------------------------------------------------
# extra images
#----------------------------------------------------------------------
# ifeq (, $(wildcard vendor/qcom/build/tasks/generate_extra_images.mk))
# include device/qcom/common/generate_extra_images.mk
# endif
