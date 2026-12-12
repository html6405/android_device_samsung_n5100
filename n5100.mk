#
# Copyright (C) 2017 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

LOCAL_PATH := device/samsung/n5100

DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Rootdir
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/init.target.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.target.rc

# HIDL
DEVICE_MANIFEST_FILE := $(LOCAL_PATH)/manifest.xml

# RIL
PRODUCT_PACKAGES += \
	libsecril-shim \
	n5100_libsec_ril_compat

# Apply the libcutils ABI fix at build time without modifying the vendor tree.
ifneq ($(wildcard vendor/samsung/n5100/n5100-vendor-blobs.mk),)
include vendor/samsung/n5100/n5100-vendor-blobs.mk
PRODUCT_COPY_FILES := $(filter-out %:vendor/lib/libsec-ril.so,$(PRODUCT_COPY_FILES))
PRODUCT_COPY_FILES := $(filter-out %:vendor/bin/gpsd,$(PRODUCT_COPY_FILES))
LOCAL_PATH := device/samsung/n5100
endif

# Vendor properties
-include $(LOCAL_PATH)/vendor_prop.mk
