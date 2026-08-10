# 哪吒网络安全 SIEM — 跨平台 Makefile
#    make              → 编译 (桌面端)
#    make run          → 编译并运行
#    make clean        → 清理构建产物
#    make build-android → 构建 Android APK
#    make help         → 显示帮助

BUILD_DIR := build
BIN       := $(BUILD_DIR)/NezhaGuard
CMAKE     := cmake

# ---- Android 配置 ------------------------------------------------------------
ANDROID_SDK_ROOT  ?= $(HOME)/Library/Android/sdk
ANDROID_NDK_ROOT  ?= $(ANDROID_SDK_ROOT)/ndk/28.2.13676358
# Android 构建需要 JDK 17 (Gradle 8.0 不支持 21+)
ANDROID_JDK := $(shell /usr/libexec/java_home -v 17 2>/dev/null)
ifeq ($(ANDROID_JDK),)
  ANDROID_JDK := $(ANDROID_JDK)
endif
QT_ANDROID        ?= $(HOME)/Qt/6.5.3/android_arm64_v8a
QT_HOST           ?= $(HOME)/Qt/6.5.3/macos
ANDROID_ABI       ?= arm64-v8a
ANDROID_BUILD_DIR := cmake-build-buildandroidapk

# ---- 平台检测 ----------------------------------------------------------------
UNAME_S := $(shell uname -s 2>/dev/null || echo Windows)

ifeq ($(UNAME_S),Darwin)
  CMAKE_FLAGS := -DCMAKE_BUILD_TYPE=Release -DCLI_ONLY=OFF
  RUN_PREFIX  :=
else ifeq ($(UNAME_S),Linux)
  CMAKE_FLAGS := -DCMAKE_BUILD_TYPE=Release -DCLI_ONLY=ON
  RUN_PREFIX  := sudo
else
  CMAKE_FLAGS := -DCMAKE_BUILD_TYPE=Release -DCLI_ONLY=OFF
  RUN_PREFIX  :=
  BIN         := $(BUILD_DIR)/NezhaGuard.exe
endif

# ---- 生成器选择 --------------------------------------------------------------
GENERATOR := $(shell $(CMAKE) --help 2>/dev/null | grep -q Ninja && echo Ninja || echo "Unix Makefiles")
ifeq ($(GENERATOR),Ninja)
  CMAKE_FLAGS += -G Ninja
endif

# ---- 目标 --------------------------------------------------------------------
.PHONY: all build run clean help build-android install-apk

all: build

help:
	@echo "哪吒网络安全 SIEM — Makefile 使用说明"
	@echo ""
	@echo "  桌面端:"
	@echo "    make              编译桌面版"
	@echo "    make run          编译并运行"
	@echo "    make clean        清理桌面构建产物"
	@echo ""
	@echo "  Android:"
	@echo "    make build-android  构建 Android APK"
	@echo "    make install-apk    安装 APK 到已连接设备"
	@echo "    make android-clean  清理 Android 构建产物"
	@echo ""
	@echo "  其他:"
	@echo "    make help          显示此帮助"
	@echo ""
	@echo "  Android 环境变量 (可按需覆盖):"
	@echo "    ANDROID_SDK_ROOT = $(ANDROID_SDK_ROOT)"
	@echo "    ANDROID_NDK_ROOT = $(ANDROID_NDK_ROOT)"
	@echo "    JAVA_HOME        = $(ANDROID_JDK)"
	@echo "    QT_ANDROID       = $(QT_ANDROID)"
	@echo "    QT_HOST          = $(QT_HOST)"

build:
	@$(CMAKE) -B $(BUILD_DIR) $(CMAKE_FLAGS)
	@$(CMAKE) --build $(BUILD_DIR)

run: build
	$(RUN_PREFIX) ./$(BIN) -v

clean:
	@rm -rf $(BUILD_DIR)
	@echo "已清理 $(BUILD_DIR)/"

# ---- Android 目标 ------------------------------------------------------------

build-android:
	@echo "=== 哪吒网络安全 · Android APK 构建 ==="
	@echo "ABI:            $(ANDROID_ABI)"
	@echo "Android SDK:    $(ANDROID_SDK_ROOT)"
	@echo "Qt Android:     $(QT_ANDROID)"
	@echo "Build Dir:      $(ANDROID_BUILD_DIR)"
	@echo ""
	@# 检查必要目录
	@test -d "$(ANDROID_SDK_ROOT)" || { echo "错误: 未找到 Android SDK → $(ANDROID_SDK_ROOT)"; exit 1; }
	@test -d "$(QT_ANDROID)" || { echo "错误: 未找到 Qt for Android → $(QT_ANDROID)"; exit 1; }
	@test -d "$(ANDROID_JDK)" || { echo "错误: 未找到 JDK → $(ANDROID_JDK)"; exit 1; }
	@# 确保只用 Android 34 (AGP 7.4.1 兼容)
	@for p in $(ANDROID_SDK_ROOT)/platforms/android-3[5-9]*; do \
		[ -d "$$p" ] && mv "$$p" /tmp/ 2>/dev/null || true; \
	done
	@for b in $(ANDROID_SDK_ROOT)/build-tools/3[5-9]*; do \
		[ -d "$$b" ] && mv "$$b" /tmp/ 2>/dev/null || true; \
	done
	@export JAVA_HOME="$(ANDROID_JDK)" && \
	 export PATH="$$JAVA_HOME/bin:$$PATH" && \
	 cmake -S android -B $(ANDROID_BUILD_DIR) \
	   -DCMAKE_TOOLCHAIN_FILE="$(ANDROID_NDK_ROOT)/build/cmake/android.toolchain.cmake" \
	   -DANDROID_ABI=$(ANDROID_ABI) \
	   -DANDROID_PLATFORM=34 \
	   -DANDROID_SDK_ROOT="$(ANDROID_SDK_ROOT)" \
	   -DCMAKE_PREFIX_PATH="$(QT_ANDROID)" \
	   -DCMAKE_FIND_ROOT_PATH="$(QT_ANDROID)" \
	   -DQT_HOST_PATH="$(QT_HOST)" \
	   -DCMAKE_BUILD_TYPE=Debug \
	   -GNinja && \
	 cmake --build $(ANDROID_BUILD_DIR) --parallel $$(sysctl -n hw.ncpu 2>/dev/null || nproc) && \
	 cmake --build $(ANDROID_BUILD_DIR) --target apk
	@# 恢复 SDK 平台
	@for d in /tmp/android-35 /tmp/android-36 /tmp/35.0.0 /tmp/36.0.0 /tmp/36.1.0; do \
		[ -d "$$d" ] && mv "$$d" "$(ANDROID_SDK_ROOT)/$$(dirname $$(echo $$d | sed 's|/tmp/||'))/" 2>/dev/null || true; \
	done
	@echo ""
	@APK=$$(find $(ANDROID_BUILD_DIR)/android-build/build/outputs/apk/debug -name "*.apk" 2>/dev/null | head -1); \
	if [ -n "$$APK" ]; then \
		echo "✓ APK 构建成功: $$APK"; \
		ls -lh "$$APK"; \
	else \
		echo "✗ APK 构建失败，请检查上面的错误信息"; \
		exit 1; \
	fi

install-apk:
	@APK=$$(find $(ANDROID_BUILD_DIR)/android-build/build/outputs/apk/debug -name "*.apk" 2>/dev/null | head -1); \
	if [ -z "$$APK" ]; then \
		APK=$$(find $(ANDROID_BUILD_DIR)/android-build/build/outputs/apk -name "*-signed.apk" 2>/dev/null | head -1); \
	fi; \
	if [ -z "$$APK" ]; then \
		echo "未找到 APK，请先运行 make build-android"; \
		exit 1; \
	fi; \
	echo "安装: $$APK"; \
	adb install -r "$$APK"

android-clean:
	@rm -rf $(ANDROID_BUILD_DIR)
	@echo "已清理 $(ANDROID_BUILD_DIR)/"
