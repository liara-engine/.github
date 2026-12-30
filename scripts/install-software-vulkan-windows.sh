#!/usr/bin/env bash
# Gives a Windows runner, which has no GPU, a Vulkan it can run: the Khronos loader, the validation layer that debug
# builds require, and lavapipe, Mesa's CPU driver. Runs under Git Bash, as administrator.
#
# The driver and the layer are declared in the registry because that is the only way in: runner jobs are elevated, and
# the loader then ignores VK_DRIVER_FILES and VK_LAYER_PATH. The same rule makes every later process of the job see the
# driver, so the tests that check what happens without one have to run before this script.
#
# Versions are pinned with the hash of each archive. LunarG and Mesa publish theirs, except for the runtime components,
# whose hash was computed from the download. The layer is taken straight out of the SDK installer, a 7-Zip archive behind
# an executable stub, which avoids installing 1.2 GB for one library.
set -euo pipefail

SDK_VERSION=1.4.370.0
SDK_SHA256=05b984f7279c82b5e4cee9db326ade1f759230fa07a37f5f1f486f158f3a4102
RUNTIME_SHA256=c6da9e9a9cd77302e93fa4d1c5e1bbe7587abad80108d5dbebebe0d9ee9dd82f
MESA_VERSION=26.3.3
MESA_SHA256=13e1eac06eae95235d9fc539479e76249aae620073db2a9f3724c25a4d92f48c

dest="${1:?usage: install-software-vulkan-windows.sh <destination directory>}"
downloads="$(mktemp -d)"
trap 'rm -rf "$downloads"' EXIT
mkdir -p "$dest"
dest="$(cd "$dest" && pwd)"

fetch() {
  local url="$1" sha256="$2" file="$downloads/$3"
  curl --fail --silent --show-error --location --retry 3 --output "$file" "$url"
  echo "$sha256  $file" | sha256sum --check --quiet
}

sdk_url="https://sdk.lunarg.com/sdk/download/$SDK_VERSION/windows"
fetch "$sdk_url/vulkansdk-windows-X64-$SDK_VERSION.exe" "$SDK_SHA256" sdk.exe
fetch "$sdk_url/vulkan-runtime-components.zip" "$RUNTIME_SHA256" runtime.zip
fetch "https://github.com/pal1000/mesa-dist-win/releases/download/$MESA_VERSION/mesa3d-$MESA_VERSION-release-msvc.7z" \
  "$MESA_SHA256" mesa.7z

# 7z succeeds when a name matches nothing, hence the check that follows.
7z e -y -bso0 -o"$dest" "$downloads/sdk.exe" 'Bin/VkLayer_khronos_validation.dll' 'Bin/VkLayer_khronos_validation.json'
7z e -y -bso0 -o"$dest" "$downloads/runtime.zip" '*/x64/vulkan-1.dll' '*/x64/vulkaninfo.exe'
7z e -y -bso0 -o"$dest" "$downloads/mesa.7z" 'x64/vulkan_lvp.dll' 'x64/lvp_icd.x86_64.json'
for file in VkLayer_khronos_validation.dll VkLayer_khronos_validation.json vulkan-1.dll vulkaninfo.exe \
            vulkan_lvp.dll lvp_icd.x86_64.json; do
  [ -f "$dest/$file" ] || { echo "error: $file is missing from the archives" >&2; exit 1; }
done

# Where a GPU driver's installer puts the loader, and where the renderer's LoadLibrary("vulkan-1.dll") finds it.
cp "$dest/vulkan-1.dll" "$(cygpath -S)/vulkan-1.dll"

# Git Bash would rewrite /v, /t, /d and /f into Windows paths.
register() {
  MSYS2_ARG_CONV_EXCL='*' reg add "HKLM\\SOFTWARE\\Khronos\\Vulkan\\$1" /v "$(cygpath -w "$dest/$2")" \
    /t REG_DWORD /d 0 /f /reg:64
}
register Drivers lvp_icd.x86_64.json
register ExplicitLayers VkLayer_khronos_validation.json

summary="$("$dest/vulkaninfo.exe" --summary)"
echo "$summary"
for expected in llvmpipe VK_LAYER_KHRONOS_validation; do
  grep -q "$expected" <<< "$summary" || { echo "error: the loader does not report $expected" >&2; exit 1; }
done
