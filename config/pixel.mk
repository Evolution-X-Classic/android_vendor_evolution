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
