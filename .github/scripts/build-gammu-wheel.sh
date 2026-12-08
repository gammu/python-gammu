#!/usr/bin/env bash
#
# Build the deliberately minimal Gammu libraries used by Linux and macOS wheels.

set -euo pipefail

# renovate: datasource=github-release-attachments depName=gammu/gammu versioning=loose
readonly GAMMU_VERSION="1.45.3"
readonly GAMMU_SHA256="b5c3122ee0384e4a53d7e0a569a8010737ade3b0815fd6b19a34c514ca693e1b"
readonly GAMMU_PREFIX="${GAMMU_PATH:-/opt/python-gammu-gammu}"
readonly GAMMU_ARCHIVE="Gammu-${GAMMU_VERSION}.tar.gz"
readonly GAMMU_URL="https://github.com/gammu/gammu/releases/download/${GAMMU_VERSION}/${GAMMU_ARCHIVE}"

if ! command -v cmake >/dev/null 2>&1; then
    if command -v apk >/dev/null 2>&1; then
        apk add --no-cache cmake
    elif command -v dnf >/dev/null 2>&1; then
        dnf install -y cmake
    else
        echo "CMake is required to build Gammu" >&2
        exit 1
    fi
fi

build_root="$(mktemp -d /tmp/python-gammu-wheel.XXXXXX)"
trap 'rm -rf "$build_root"' EXIT

curl --fail --location --silent --show-error \
    --output "${build_root}/${GAMMU_ARCHIVE}" \
    "$GAMMU_URL"
if command -v sha256sum >/dev/null 2>&1; then
    checksum=(sha256sum)
else
    checksum=(shasum -a 256)
fi
# BSD sha256sum does not accept "-" as a checksum list in check mode.
archive_checksum=$("${checksum[@]}" "${build_root}/${GAMMU_ARCHIVE}")
if [[ "${archive_checksum%% *}" != "$GAMMU_SHA256" ]]; then
    echo "SHA-256 mismatch for $GAMMU_ARCHIVE" >&2
    exit 1
fi
tar -xzf "${build_root}/${GAMMU_ARCHIVE}" -C "$build_root"

cmake \
    -S "${build_root}/Gammu-${GAMMU_VERSION}" \
    -B "${build_root}/build" \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON \
    -DBUILD_SHARED_LIBS=OFF \
    -DWITH_BLUETOOTH=OFF \
    -DWITH_USB=OFF \
    -DWITH_IRDA=OFF \
    -DWITH_MySQL=OFF \
    -DWITH_ODBC=OFF \
    -DWITH_Postgres=OFF \
    -DWITH_LibDBI=OFF \
    -DWITH_CURL=OFF \
    -DWITH_Glib=OFF \
    -DWITH_GObject=OFF \
    -DWITH_SystemD=OFF \
    -DWITH_Libintl=OFF \
    -DWITH_Iconv=OFF \
    -DWITH_Gettext=OFF \
    -DWITH_Doxygen=OFF \
    -DWITH_BashCompletion=OFF
cmake --build "${build_root}/build" \
    --parallel \
    --target libGammu gsmsd

install -d "${GAMMU_PREFIX}/include/gammu" "${GAMMU_PREFIX}/lib"
install -m 0644 "${build_root}/build/include/"*.h \
    "${GAMMU_PREFIX}/include/gammu/"
install -m 0644 "${build_root}/build/libgammu/libGammu.a" \
    "${build_root}/build/smsd/libgsmsd.a" \
    "${GAMMU_PREFIX}/lib/"
