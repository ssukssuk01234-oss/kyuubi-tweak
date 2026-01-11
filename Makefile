THEOS_DEVICE_IP = 127.0.0.1
TARGET = iphone:clang:latest:11.0
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = KyuubiTweak
KyuubiTweak_FILES = Tweak.xm
KyuubiTweak_FRAMEWORKS = UIKit Foundation
KyuubiTweak_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
