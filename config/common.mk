# Common Evolution X stuff.

# Boot animation
TARGET_BOOTANIMATION ?= vendor/evolution/bootanimation/bootanimation.zip

# Pixel additions
WITH_GMS ?= true
ifeq ($(WITH_GMS),true)
include vendor/evolution/config/pixel.mk
endif

# Version
include vendor/evolution/config/version.mk
