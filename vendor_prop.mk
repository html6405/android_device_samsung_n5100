#
# Copyright (C) 2020 The LineageOS Project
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

#
# vendor_prop for n5100
#
PRODUCT_PROPERTY_OVERRIDES += \
	vendor.rild.libpath=/vendor/lib/libsecril-shim.so \
    ro.ril.telephony.mqanelements=5 \
	ro.ril.telephony.nstrings=4

# Request IPv4 for dual-stack APNs on the legacy Samsung RIL.
PRODUCT_VENDOR_PROPERTIES += ro.vendor.ril.ipv4_only=true

# Samsung call audio uses narrowband SCO.
PRODUCT_VENDOR_PROPERTIES += bluetooth.hfp.wbs.supported=false
