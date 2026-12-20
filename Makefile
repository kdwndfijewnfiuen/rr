TARGET := iphone:clang:latest:14.0
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = PuniYWP

PuniYWP_FILES = Tweak.xm

PuniYWP_CFLAGS = -fobjc-arc
PuniYWP_CCFLAGS = -std=c++17

PuniYWP_FRAMEWORKS = UIKit Foundation CoreGraphics

PuniYWP_LDFLAGS += $(THEOS_PROJECT_DIR)/r16menu/libr16Menu.dylib

include $(THEOS_MAKE_PATH)/tweak.mk
