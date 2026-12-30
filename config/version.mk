# SPDX-FileCopyrightText: The Evolution X Project
# SPDX-License-Identifier: Apache-2.0

EVO_PLATFORM_VERSION := 17.2
EVO_BUILD_TYPE ?= Unofficial

ifneq ($(WITH_GMS),true)
EVO_VERSION_SUFFIX := Vanilla-$(EVO_BUILD_TYPE)
else
EVO_VERSION_SUFFIX := $(EVO_BUILD_TYPE)
endif

EVO_VERSION := $(EVO_PLATFORM_VERSION)-$(shell date -u +%Y%m%d)-$(LINEAGE_BUILD)-$(EVO_VERSION_SUFFIX)

# Evolution X version properties
PRODUCT_PRODUCT_PROPERTIES += \
    ro.evolution.version=$(EVO_VERSION) \
    ro.evolution.build.version=$(EVO_PLATFORM_VERSION) \
    ro.evolution.build.type=$(EVO_BUILD_TYPE) \
    ro.evolution.device=$(LINEAGE_BUILD)
