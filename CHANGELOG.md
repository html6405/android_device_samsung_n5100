# GT-N5100 changelog

## 2026-12-26 — Graphics policy and standby check

Build `1797886721`, LineageOS 23.2, Android 16, SELinux Enforcing.

- Label the Exynos Mali library as a same-process HAL so the radio process can load it under SELinux. A previous build logged a denied read and a phone process crash after waking. The new boot capture contained no matching denial.
- Verified the signed full OTA in TWRP, read back BOOT and checked that recovery and the installed microG/Play Store system files were unchanged on the test tablet.
- The tablet woke by key after nearly 57 minutes with the screen off. The boot ID was unchanged and Wi-Fi was connected at the first USB check. Repeated suspend/resume cycles were logged. Overnight battery drain remains under investigation.

[Download build 1797886721 and verify its SHA-256](https://github.com/html6405/android_device_samsung_n5100/releases/tag/23.2-20261226-n5100)

## 2026-12-21 — Dock calling and USB check

Build `1797840605`, LineageOS 23.2, Android 16, SELinux Enforcing.

- Switch an active call from the earpiece to the loudspeaker when attaching the desk dock. Keep manual Dock selection and return to the loudspeaker when removing the selected dock.
- Expand the call audio route picker when Dock is available and handle the Bluetooth permission result before reopening the picker.
- Hardware testing confirmed docking, manual Dock selection, loudspeaker fallback and audible changes when using the volume keys on loudspeaker.
- USB mode changes through no file transfer, PTP, USB tethering and MTP re-enumerated successfully. The earlier intermittent MTP enumeration failure did not recur in this test.
- TWRP installation, BOOT readback, Enforcing boot and the existing microG/Play Store system files were verified. Legacy TWRP can still hang on adopted-storage metadata.

[ROM, installation instructions and checksums](https://github.com/html6405/android_device_samsung_n5100/releases/tag/23.2-20261221-n5100)
