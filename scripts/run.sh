#!/usr/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="${ROOT_DIR}/build"
TARGET="ACC"

BUILD_TYPE="Debug"
CLEAN=0
RUN=1

for arg in "$@"; do
    case "${arg}" in
        --release)    BUILD_TYPE="Release" ;;
        --clean)      CLEAN=1 ;;
        --build-only) RUN=0 ;;
        -h|--help)
            sed -n '2,12p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
            exit 0
            ;;
        *)
            echo "error: unknown option '${arg}'" >&2
            exit 1
            ;;
    esac
done

if [[ "${CLEAN}" -eq 1 ]]; then
    echo "==> Cleaning ${BUILD_DIR}"
    rm -rf "${BUILD_DIR}"
fi

echo "==> Configuring (${BUILD_TYPE})"
cmake -S "${ROOT_DIR}" -B "${BUILD_DIR}" -DCMAKE_BUILD_TYPE="${BUILD_TYPE}"

echo "==> Building ${TARGET}"
cmake --build "${BUILD_DIR}" --target "${TARGET}" --parallel "$(nproc)"

if [[ "${RUN}" -eq 1 ]]; then
    echo "==> Running ${TARGET} (Ctrl+C to stop)"
    exec "${BUILD_DIR}/${TARGET}"
fi