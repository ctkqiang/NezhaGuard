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
ANDROID_JDK := $(shell /usr/libexec/java_home -v 17 2>/dev/null)
ifeq ($(ANDROID_JDK),)
  ANDROID_JDK := $(JAVA_HOME)
endif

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

build:
	@$(CMAKE) -B $(BUILD_DIR) $(CMAKE_FLAGS)
	@$(CMAKE) --build $(BUILD_DIR)

run: build
	$(RUN_PREFIX) ./$(BIN) -v

clean:
	@rm -rf $(BUILD_DIR)
	@echo "已清理 $(BUILD_DIR)/"

# ---- Android 目标 (Kotlin + Compose + NDK) -----------------------------------

build-android:
	@echo "=== 哪吒网络安全 · Android APK 构建 (Kotlin/Compose) ==="
	@export JAVA_HOME="$(ANDROID_JDK)" && \
	 export ANDROID_SDK_ROOT="$(ANDROID_SDK_ROOT)" && \
	 export ANDROID_NDK_ROOT="$(ANDROID_NDK_ROOT)" && \
	 cd android && ./gradlew assembleDebug
	@echo ""
	@APK=$$(find android/app/build/outputs/apk/debug -name "*.apk" 2>/dev/null | head -1); \
	if [ -n "$$APK" ]; then \
		echo "✓ APK 构建成功: $$APK"; \
		ls -lh "$$APK"; \
	else \
		echo "✗ APK 构建失败"; exit 1; \
	fi

install-apk:
	@APK=$$(find android/app/build/outputs/apk/debug -name "*.apk" 2>/dev/null | head -1); \
	if [ -z "$$APK" ]; then \
		echo "未找到 APK，请先运行 make build-android"; exit 1; \
	fi; \
	echo "安装: $$APK"; \
	adb install -r "$$APK"

android-clean:
	@cd android && ./gradlew clean 2>/dev/null || true
	@rm -rf android/app/build android/.gradle
	@echo "已清理 Android 构建产物"
