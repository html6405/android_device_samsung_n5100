# Samsung Galaxy Note 8.0 (3G) — GT-N5100

Unofficial **LineageOS 21 / Android 14** for the GT-N5100, maintained by [html6405](https://github.com/html6405). **GT-N5110 and GT-N5120 require different packages.** Select the correct model and Android version from the [shared Kona overview](https://github.com/html6405/android_device_samsung_kona-common/tree/lineage-21.0-2026).

## December 25, 2026 release

- [Release notes](https://github.com/html6405/android_device_samsung_n5100/releases/tag/21.0-20261225-n5100) · [Download the ROM](https://github.com/html6405/android_device_samsung_n5100/releases/download/21.0-20261225-n5100/21.0-20261225-HTML6405-n5100.zip) · [SHA-256 file](https://github.com/html6405/android_device_samsung_n5100/releases/download/21.0-20261225-n5100/21.0-20261225-HTML6405-n5100.zip.sha256)
- [Changes since December 6](CHANGELOG.md) · [Previous release](https://github.com/html6405/android_device_samsung_n5100/releases/tag/21.0-20261206-n5100) · [All releases](https://github.com/html6405/android_device_samsung_n5100/releases)

`21.0-20261225-HTML6405-n5100.zip` (692,366,948 bytes) · `eng.html64.20261225.151806`

```text
14d466258fe69643c239be307e7d1f7abb7442ca6f137e86ac56a147e664fde1
```

This experimental build reports the **August 5, 2024** security patch level. Android booted with SELinux Enforcing. The policy allows permissive domains for `backuptool` and `su`.

## Installation

Back up personal data, EFS and the original PARAM partition before installing. Keep these backups off the tablet. Check the ZIP checksum and partition layout in a GT-N5100 recovery. The package writes a **1,536 MiB SYSTEM** image, a **500 MiB vendor** image on HIDDEN and the boot image. It does not repartition the tablet.

We updated an existing December 6 LineageOS 21 installation through TWRP 3.7.0 without wiping user data. The test tablet had a 2.5 GiB SYSTEM partition and a 560 MiB HIDDEN partition. The first boot took about five minutes. Allow time for application optimization. A subsequent cold boot took about two minutes. This update can change the boot logo on recognized PARAM layouts.

## Device checks and limitations

- The installed kernel matched the signed ZIP. The existing Magisk installation and microG module survived this update on the test tablet. This does not establish compatibility with other add-ons or automatic OTA delivery.
- A cold boot with a SIM, mobile web access over EDGE, incoming and outgoing SMS, and normal calls passed. A Bluetooth headset connected during a live call. The analog dock was selectable while connected and removal switched the call to speaker.
- With a SIM inserted, the tablet spent about 70½ minutes in suspend across multiple intervals out of 101½ minutes of screen-off time on battery. After waking, mobile data was the default route until Android validated Wi-Fi about eight seconds later.

The standby run included app installation activity and a Package Manager delay. It does not establish idle battery life. Heavy memory pressure, occasional Prime Video display issues and duplicate fallback Wi-Fi addresses remain worth checking. See the [changelog](CHANGELOG.md) for prior results and outstanding checks.
