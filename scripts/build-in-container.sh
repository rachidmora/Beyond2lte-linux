#!/bin/bash
# Runs INSIDE quay.io/droidian/build-essential. Layout: /buildd (packages out), /buildd/sources (kernel git tree).
set -euxo pipefail
cd /buildd/sources
apt-get update
apt-get install -y linux-packaging-snippets
mkdir -p debian/source
cp /template/kernel-info.mk debian/kernel-info.mk
echo 13 > debian/compat
echo "3.0 (native)" > debian/source/format
cat > debian/rules <<'RULES'
#!/usr/bin/make -f
include /usr/share/linux-packaging-snippets/kernel-snippet.mk
%:
	dh $@
RULES
chmod +x debian/rules
# Merge Halium config fragment into the defconfig
DEFCONFIG=$(sed -n 's/^KERNEL_DEFCONFIG *= *\([^ #]*\).*/\1/p' debian/kernel-info.mk)
cat /template/halium.config >> "arch/arm64/configs/${DEFCONFIG}"
git config user.email ci@example.invalid; git config user.name ci
git add -A && git commit -qm "droidian packaging" || true
rm -f debian/control
debian/rules debian/control
RELENG_HOST_ARCH=arm64 releng-build-package
