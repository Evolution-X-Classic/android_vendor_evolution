# Common Evolution X stuff.

# Boot animation
TARGET_BOOTANIMATION ?= vendor/evolution/bootanimation/bootanimation.zip

# Charger
PRODUCT_SOURCE_ROOT_DIRS += -vendor/lineage/charger
WITH_LINEAGE_CHARGER := false

ifneq ($(WITH_EVO_CHARGER),false)
PRODUCT_PACKAGES += \
    evolution_charger_animation \
    evolution_charger_animation_vendor
endif

# Pixel additions
WITH_GMS ?= true
ifeq ($(WITH_GMS),true)
include vendor/evolution/config/pixel.mk
endif

# Version
include vendor/evolution/config/version.mk
