# Exclude cellular GMS apps
WITH_GMS_COMMS_SUITE := false

# Inherit some common lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_handheld_wifionly.mk)

# Inherit some common Evolution X stuff.
$(call inherit-product, vendor/evolution/config/common.mk)
