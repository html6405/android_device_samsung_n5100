# LineageOS 23.2 for Samsung Galaxy Note 8.0 (3G)

Device tree for **GT-N5100**. See [GitHub releases](https://github.com/html6405/android_device_samsung_n5100/releases) for model-specific ROM downloads, checksums, installation instructions and known issues. Back up your data and verify at least 2 GiB of physical SYSTEM capacity before installing.

USB detection can be delayed after boot. MTP file transfer was verified on the first experimental release, and switching to File transfer may take a second attempt.

## Optional app stores

For new LineageOS 23.2 builds, Aurora Store is installed separately. Download [Aurora Store from F-Droid](https://f-droid.org/packages/com.aurora.store/) if you want to use it on Vanilla or with microG Companion. If you prefer the original Google Play Store, use the matching [Exynos4 microG add-on](https://github.com/html6405/exynos4-microg-installer/releases) listed for your device and ROM.

## Optional microG

The ROM is Vanilla. See [Kona installation guidance](https://github.com/html6405/android_device_samsung_kona-common/tree/lineage-23.2#optional-microg) and the [microG installer releases](https://github.com/html6405/exynos4-microg-installer/releases) for Companion and original Google Play Store variants.

The [GT-N5100 microG preview](https://github.com/html6405/exynos4-microg-installer/releases/tag/v0.1.0-n5100-preview) provides both variants with SHA-256 files. App installs from the original Play Store worked on GT-N5100. The Companion variant passed host checks and awaits device validation.

## Sources

The [shared Kona device tree](https://github.com/html6405/android_device_samsung_kona-common) holds the configuration common to the Galaxy Note 8.0 variants. The target branch for this release series is `lineage-23.2`.
