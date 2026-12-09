# Droidian kernel packaging info for Galaxy S10+ (beyond2lte). Values marked TODO must come from the stock boot.img.
KERNEL_BASE_VERSION = 4.14.XXX   # TODO: from kernel Makefile VERSION.PATCHLEVEL.SUBLEVEL
KERNEL_DEFCONFIG = exynos9820-beyond2lte_defconfig   # TODO: confirm name in arch/arm64/configs
KERNEL_ARCH = arm64
DEB_BUILD_FOR = arm64
BUILD_CC = clang
KERNEL_IMAGE_WITH_DTB = 0
KERNEL_PREBUILT_DT = # TODO: Samsung prebuilt DT / dtbo handling
KERNEL_BOOTIMAGE_VERSION = 1   # TODO: confirm from unpackbootimg (Android 9 launch)
KERNEL_BOOTIMAGE_CMDLINE = # TODO: stock cmdline + console=tty0 droidian.lvm.prefer, minus system partition entry
KERNEL_BOOTIMAGE_PAGE_SIZE = # TODO
KERNEL_BOOTIMAGE_BASE_OFFSET = # TODO
KERNEL_BOOTIMAGE_KERNEL_OFFSET = # TODO
KERNEL_BOOTIMAGE_INITRAMFS_OFFSET = # TODO
KERNEL_BOOTIMAGE_SECONDIMAGE_OFFSET = # TODO
KERNEL_BOOTIMAGE_TAGS_OFFSET = # TODO
DEVICE_VBMETA_IS_SAMSUNG = 1
FLASH_ENABLED = 0
FLASH_INFO_MANUFACTURER = Samsung
FLASH_INFO_MODEL = SM-G975F
FLASH_INFO_CPU = Samsung Exynos 9820
