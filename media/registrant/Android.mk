LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := libmedia_codecserviceregistrant
LOCAL_MODULE_TAGS := optional
LOCAL_SRC_FILES := CodecServiceRegistrant.cpp
LOCAL_SHARED_LIBRARIES := \
	libbase \
	liblog \
	libutils \
	libstagefright_omx \
	libstagefright_xmlparser \
	android.hardware.media.omx@1.0

LOCAL_VENDOR_MODULE := true
LOCAL_CFLAGS := -Wall -Werror

include $(BUILD_SHARED_LIBRARY)
