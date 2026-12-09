# Droidian for Galaxy S10+ (Exynos, beyond2lte / SM-G975F)

Experimental, UNTESTED scaffold for building a Droidian (Halium) kernel/boot image on GitHub Actions.
Nothing here has been booted on a device yet. Expect several debug rounds.

## How it works
Droidian runs on Halium: a Halium-compliant Android kernel + the generic Droidian rootfs/system image.
Because the S10 launched with Android 9 (has a vendor partition), only the kernel/boot image is device-specific.

1. `.github/workflows/build-kernel.yml` clones the kernel source, applies `configs/halium.config`,
   and builds Debian kernel packages inside `quay.io/droidian/build-essential` (per the Droidian porting guide).
2. The boot image is attached as a workflow artifact.
3. Then you flash it (Heimdall / TWRP) together with the Droidian generic rootfs.

## Before the first build (needs your phone)
Fill in `debian-template/kernel-info.mk` TODO values from the STOCK boot.img of your phone:
`./scripts/inspect-bootimg.sh boot.img` (uses unpackbootimg / mkbootimg tooling, run locally or on any Linux box).

## Run
Actions tab -> "Build kernel" -> Run workflow. Inputs: kernel repo URL and branch.

## Known unknowns
- Which kernel branch is the best Halium base (LineageOS exynos9820 kernel is the default guess).
- Boot header values, cmdline, Samsung prebuilt DT / vbmeta handling.
- Whether the kernel needs patches for Halium (see Droidian "Kernel adaptation" and the Halium config checker).
