# GT-N5100 LineageOS 21 changelog

## 2026-12-25 — Galaxy Note 8.0 3G

[Release](https://github.com/html6405/android_device_samsung_n5100/releases/tag/21.0-20261225-n5100) · [ROM](https://github.com/html6405/android_device_samsung_n5100/releases/download/21.0-20261225-n5100/21.0-20261225-HTML6405-n5100.zip) · [SHA-256](https://github.com/html6405/android_device_samsung_n5100/releases/download/21.0-20261225-n5100/21.0-20261225-HTML6405-n5100.zip.sha256) · [Previous public build](https://github.com/html6405/android_device_samsung_n5100/releases/tag/21.0-20261206-n5100)

Build `eng.html64.20261225.151806` for **GT-N5100 only**, Android 14. The security patch level remains **2024-08-05**.

### Changes since December 6

- Added an analog dock option to the call audio picker when a compatible dock is present. The audio HAL keeps the call path and the tablet microphone active on this route. Desk docking preserves the current app's UI mode. Dock and undock sounds are enabled by default.
- Configured the legacy Samsung radio interface to request IPv4 for dual-stack APNs. The narrowband Bluetooth call setting was already present in the December 6 build.
- Increased zRAM from 400 MiB to 1 GiB and shortened the dirty-page expiry interval to five seconds.
- Disabled packed eMMC commands, enabled kernel quota support and removed the serial console from the boot arguments.
- Moved Wi-Fi sleep controls to a dedicated service and prepared WLAN calibration before Android enables Wi-Fi.
- Updated the GPS service's SELinux rules for its lock and FIFO and bounded the length of legacy GNSS sentences before handing them to Android.
- Added a model-specific boot-logo installer. It checks the PARAM layout, keeps a backup before writing and verifies the logo after installation.

### December 25 package checks

- The signed package passed ZIP integrity checks. TWRP upgraded the December 6 installation without wiping data. The installed kernel matched the ZIP, recovery was unchanged and Android booted Enforcing. The kernel reported packed eMMC commands disabled and about 1 GiB of active zRAM swap.
- With SIM: cold start, EDGE data, two-way SMS, normal call audio, Bluetooth audio during a call and analog dock calling passed. The dock option was hidden when disconnected. Removing the dock returned the call to speaker.
- With a SIM, the tablet spent 70 minutes 34 seconds of its 101 minutes 28 seconds of screen-off battery time in suspend. Wi-Fi rejoined after 5.7 seconds and Android validated Internet access after 7.8 seconds. Mobile data remained the default route until Wi-Fi took over. The logs showed no modem restart during wake.
- The package manager stalled during application optimization and triggered a pre-watchdog warning. The tablet recovered without a reboot. App-related SELinux denials were present. Long-term storage reliability, idle battery drain, 3G data and sustained memory pressure remain unverified. No new camera, GPS fix, DT2W, S Pen or external storage validation is claimed.

### 2026-12-06 — Previous public release

[Original release, sources and checksums](https://github.com/html6405/android_device_samsung_n5100/releases/tag/21.0-20261206-n5100). The following notes apply to the December 6 package and its preceding test build only.

#### Changes

- Added double tap to wake. On battery it times out after five minutes. It stays available while charging.
- Restored the Samsung hardware AVC decoder and fixed handling of pending display transactions after rotation.
- Restored legacy GPS and auto-rotation support, and enabled 400 MiB ZRAM.
- Updated analog dock audio routing, Bluetooth call audio, legacy Widevine compatibility and safe block-image OTA installation.
- Updated the Updater links for releases and issue reporting.

#### Known issues

- Prime Video can briefly show a smaller image after rotating to landscape. The tested build recovered to the full video area within about half a second in the recorded case.
- Under sustained memory pressure, the N5100 can become very slow when ZRAM fills. The preceding test build logged repeated low-memory-killer errors while reading the kernel swap-accounting counter.
- Boot logs still contain some SELinux denials. The N5100 test build booted with SELinux Enforcing.
- The common Kona boot-logo installer is pending validation on other layouts. This release does not install a new logo automatically.
- If two tablets fall back to the same Wi-Fi MAC address, test them separately until the hardware MAC selection is resolved.

#### Verification and sources

The final ZIP passed integrity, product, kernel and SELinux policy build
checks. The preceding test build was used for the on-device feature tests.
The final package omits the experimental device-specific MAC override and
the temporary rotation diagnostics.

The attached source supplement contains the exact public source revisions,
the Eleven and unwinding patches, and the vendor build recipes.
