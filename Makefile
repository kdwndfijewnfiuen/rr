include $(THEOS)/makefiles/common.mk

TWEAK_NAME = PuniYWP
PuniYWP_FILES = Tweak.xm
PuniYWP_CFLAGS = -fobjc-arc
PuniYWP_LDFLAGS += r16Menu/libr16Menu.dylib
PuniYWP_FRAMEWORKS = UIKit Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
