#!/bin/bash
# SPDX-License-Identifier: MIT
set -euo pipefail
cd "$(dirname "$0")/.."
url=https://github.com/duskybacon-lab/Mineville-Releases/releases/download/v5.0.3-beta/Mineville-macOS.zip
hash=577435eb18545999eb492784219a4b395d6a759cde73a4578c3ed5fef710bfc2
mkdir input out
curl -fLsS --retry 3 "$url" -o input/mac.zip
echo "$hash  input/mac.zip" | shasum -a 256 -c -
ditto -x -k input/mac.zip input
app=input/Mineville.app
exe=Contents/MacOS/Mineville
# ZIP tools on Windows can leave the Unix execute bit unset.
chmod 755 "$app/$exe"
plutil -lint "$app/Contents/Info.plist"
lipo "$app/$exe" -verify_arch arm64 x86_64
cp -R input/licenses "$app/Contents/Resources/"
cp LICENSE.md "$app/Contents/Resources/Mineville-Licence.md"
# Ad hoc signing for the local app bundle. This is not a Developer ID signature.
codesign --force --sign - --timestamp=none "$app"
codesign --verify --strict "$app"
mkdir input/root
mv "$app" input/root/
pkgbuild --analyze --root input/root input/components.plist
plutil -replace 0.BundleIsRelocatable -bool NO input/components.plist
plutil -replace 0.BundleOverwriteAction -string upgrade input/components.plist
pkgbuild --root input/root --component-plist input/components.plist \
  --identifier com.duskybaconlab.mineville.pkg --version 5.0.3 \
  --install-location /Applications --ownership recommended out/Mineville-Setup.pkg
pkgutil --payload-files out/Mineville-Setup.pkg | grep 'Contents/MacOS/Mineville$'
if [[ "${GITHUB_ACTIONS:-}" == true ]]; then
  sudo installer -pkg out/Mineville-Setup.pkg -target /
  installed=/Applications/Mineville.app
  codesign --verify --strict "$installed"
  cmp "input/root/Mineville.app/Contents/Resources/Mineville.pck" "$installed/Contents/Resources/Mineville.pck"
  "$installed/$exe" --headless --quit-after 10 > input/startup.log 2>&1 || { cat input/startup.log; exit 1; }
  cat input/startup.log
  grep -q 'Godot Engine' input/startup.log
  if grep -q 'ERROR:' input/startup.log; then exit 1; fi
  echo 'Installation, code integrity and headless startup passed.'
fi
