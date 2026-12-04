#!/bin/sh
# Builds XRStore.apk signed with the release key and creates a DRAFT GitHub release
# (publish it on GitHub after checking it).
#   tools/release.sh 1.0
# The key stays out of git: $XRSTORE_KEYSTORE (default .scratch/release-key/xrstore-release.p12,
# git-ignored through ~/.gitignore_global), password in the macOS Keychain under
# "rokidxrstore-release". Every update must be signed with this same key; back it up.
set -e
cd "$(dirname "$0")/.."
VERSION=${1:?usage: tools/release.sh <version>}
export XRSTORE_KEYSTORE=${XRSTORE_KEYSTORE:-$(pwd)/.scratch/release-key/xrstore-release.p12}
export XRSTORE_KEYSTORE_PASS=$(security find-generic-password -w -s rokidxrstore-release)
grep -q "android:versionName=\"$VERSION\"" app/AndroidManifest.xml \
	|| { echo "app/AndroidManifest.xml versionName isn't $VERSION"; exit 1; }
./build.sh
cp build/XRStore.apk build/XRStore-$VERSION.apk
(cd build && shasum -a 256 XRStore-$VERSION.apk > XRStore-$VERSION.apk.sha256)
gh release create "v$VERSION" --draft --title "XR Store $VERSION" \
	--notes "Install XRStore-$VERSION.apk on a Rokid Station 2, open it and follow the Setup tab. See the README." \
	build/XRStore-$VERSION.apk build/XRStore-$VERSION.apk.sha256
