# GMS
$(call inherit-product, vendor/google/gms/config.mk)

# Clock styles
PRODUCT_PACKAGES += \
    SystemUIClocks-BigNum \
    SystemUIClocks-Calligraphy \
    SystemUIClocks-Growth \
    SystemUIClocks-Inflate \
    SystemUIClocks-Metro \
    SystemUIClocks-NumOverlap \
    SystemUIClocks-Weather

# Fonts
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*.ttf,vendor/evolution/fonts,$(TARGET_COPY_OUT_PRODUCT)/fonts) \
    vendor/evolution/fonts/fonts_customization.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/fonts_customization.xml

PRODUCT_SOURCE_ROOT_DIRS += \
    -external/google-fonts/google-sans-flex \
    -packages/overlays/Lineage/fonts/etc

# Platform apps
PRODUCT_PACKAGES += \
    SettingsGoogle \
    SystemUIGoogle

ifeq ($(LINEAGE_BUILD),tangorpro)
PRODUCT_PACKAGES += \
    SystemUITitan
endif

PRODUCT_DEXPREOPT_SPEED_APPS += \
    SystemUIGoogle \
    SystemUITitan

PRODUCT_PACKAGE_OVERLAYS += \
    vendor/unbundled_google/packages/SettingsGoogle/overlay/no-rro \
    vendor/unbundled_google/packages/SystemUIGoogle/overlay/no-rro

PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += \
    vendor/unbundled_google/packages/SettingsGoogle/overlay/no-rro \
    vendor/unbundled_google/packages/SystemUIGoogle/overlay/no-rro

# Sounds
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,vendor/evolution/audio,$(TARGET_COPY_OUT_PRODUCT)/media/audio) \
    $(call find-copy-subdir-files,*,vendor/evolution/vibration,$(TARGET_COPY_OUT_PRODUCT)/media/vibration)

PRODUCT_PRODUCT_PROPERTIES += \
    ro.config.alarm_alert?=Fresh_morning.ogg \
    ro.config.notification_sound?=Kernel.ogg \
    ro.config.ringtone?=The_next_adventure.ogg
