#!/bin/bash
# 哪吒网络安全 · Android 构建脚本
# 依赖: Qt 6.8+ with Android, Android NDK r26+, Android SDK 34

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# ── 配置 ──────────────────────────────────────────────────────────────────────
ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$HOME/Android/Sdk}"
ANDROID_NDK_ROOT="${ANDROID_NDK_ROOT:-$ANDROID_SDK_ROOT/ndk/26.1.10909125}"
QT_HOST_PATH="${QT_HOST_PATH:-$HOME/Qt/6.8.0/macos}"
QT_ANDROID_PATH="${QT_ANDROID_PATH:-$HOME/Qt/6.8.0/android_arm64_v8a}"
ABI="${ABI:-arm64-v8a}"
BUILD_DIR="${SCRIPT_DIR}/build-${ABI}"

echo "=== 哪吒网络安全 Android 构建 ==="
echo "ABI:           ${ABI}"
echo "Android SDK:   ${ANDROID_SDK_ROOT}"
echo "Android NDK:   ${ANDROID_NDK_ROOT}"
echo "Qt Host:       ${QT_HOST_PATH}"
echo "Qt Android:    ${QT_ANDROID_PATH}"
echo "Build Dir:     ${BUILD_DIR}"
echo ""

# ── 检查环境 ──────────────────────────────────────────────────────────────────
if [ ! -d "$ANDROID_SDK_ROOT" ]; then
    echo "错误: 未找到 Android SDK，请设置 ANDROID_SDK_ROOT 环境变量"
    exit 1
fi

if [ ! -d "$QT_ANDROID_PATH" ]; then
    echo "错误: 未找到 Qt for Android，请设置 QT_ANDROID_PATH 环境变量"
    exit 1
fi

# ── 配置 CMake ────────────────────────────────────────────────────────────────
echo "[1/3] 配置 CMake …"

"${QT_ANDROID_PATH}/bin/qt-cmake" \
    -S "${SCRIPT_DIR}" \
    -B "${BUILD_DIR}" \
    -DCMAKE_BUILD_TYPE=Release \
    -DANDROID_SDK_ROOT="${ANDROID_SDK_ROOT}" \
    -DANDROID_NDK_ROOT="${ANDROID_NDK_ROOT}" \
    -DANDROID_ABI="${ABI}" \
    -DQT_HOST_PATH="${QT_HOST_PATH}" \
    -GNinja

# ── 编译 ──────────────────────────────────────────────────────────────────────
echo "[2/3] 编译 …"
cmake --build "${BUILD_DIR}" --parallel "$(nproc 2>/dev/null || sysctl -n hw.ncpu)"

# ── 打包 APK ──────────────────────────────────────────────────────────────────
echo "[3/3] 打包 APK …"
cmake --build "${BUILD_DIR}" --target apk --parallel 1

APK_PATH="${BUILD_DIR}/android-build/build/outputs/apk/release/android-build-release-unsigned.apk"
if [ -f "$APK_PATH" ]; then
    echo ""
    echo "✓ APK 已生成: ${APK_PATH}"
    echo "  安装: adb install ${APK_PATH}"
else
    echo ""
    echo "✓ 构建完成，使用 Android Studio 或 Qt Creator 运行项目"
fi
