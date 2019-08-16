LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE_TAGS := optional
LOCAL_C_INCLUDES := \
    system/vold \
    $(LOCAL_PATH)/../experimental_gles3
LOCAL_CFLAGS := -Wall
LOCAL_SRC_FILES := \
	vold_msm8974.cpp \
	../experimental_gles3/init_gles_version.cpp
LOCAL_MODULE := libvold_msm8974

include $(BUILD_STATIC_LIBRARY)
