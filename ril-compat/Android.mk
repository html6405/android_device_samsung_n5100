# Copyright (C) 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),n5100)
include $(CLEAR_VARS)
LOCAL_MODULE := n5100_libsec_ril_compat
LOCAL_MODULE_STEM := libsec-ril
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_TARGET_ARCH := arm
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := smdk4412_libcutils_compat

_n5100_ril_input := vendor/samsung/n5100/proprietary/system/lib/libsec-ril.so
_n5100_ril_patchelf := prebuilts/extract-tools/linux-x86/bin/patchelf-0_18
_n5100_ril_output := $(call intermediates-dir-for,SHARED_LIBRARIES,$(LOCAL_MODULE))/fixed/libsec-ril.so
$(_n5100_ril_output): PRIVATE_PATCHELF := $(_n5100_ril_patchelf)
$(_n5100_ril_output): $(_n5100_ril_input) $(_n5100_ril_patchelf)
	@mkdir -p $(dir $@)
	cp $< $@
	$(PRIVATE_PATCHELF) --replace-needed libcutils-v29.so smdk4412_libcutils_compat.so $@

LOCAL_PREBUILT_MODULE_FILE := $(_n5100_ril_output)
include $(BUILD_PREBUILT)
endif
