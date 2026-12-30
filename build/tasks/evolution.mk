# SPDX-FileCopyrightText: 2017 Unlegacy-Android
# SPDX-FileCopyrightText: 2017, 2020 The LineageOS Project
# SPDX-FileCopyrightText: The Evolution X Project
# SPDX-License-Identifier: Apache-2.0

# Evolution X OTA update package

EVO_TARGET_PACKAGE := $(PRODUCT_OUT)/EvolutionX-$(EVO_VERSION).zip

SHA256 := prebuilts/build-tools/path/$(HOST_PREBUILT_TAG)/sha256sum

$(EVO_TARGET_PACKAGE): $(INTERNAL_OTA_PACKAGE_TARGET)
	$(hide) ln -f $(INTERNAL_OTA_PACKAGE_TARGET) $(EVO_TARGET_PACKAGE)
	$(hide) $(SHA256) $(EVO_TARGET_PACKAGE) | sed "s|$(PRODUCT_OUT)/||" > $(EVO_TARGET_PACKAGE).sha256sum
	$(hide) vendor/evolution/build/tools/ascii_output.sh
	@echo "Package Complete: $(EVO_TARGET_PACKAGE)" >&2

.PHONY: evolution
evolution: $(EVO_TARGET_PACKAGE) $(DEFAULT_GOAL)
