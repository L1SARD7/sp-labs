PYTHON ?= python3
CROSS_COMPILE ?= arm-none-eabi-
.PHONY: all build-local variants mask-probe mask-paths test memory clean
all: build-local
build-local:
	$(MAKE) -C firmware CROSS_COMPILE="$(CROSS_COMPILE)"
variants:
	$(PYTHON) tools/build_variants.py --cross "$(CROSS_COMPILE)"
mask-paths:
	$(PYTHON) tools/build_mask_paths.py --cross "$(CROSS_COMPILE)"
mask-probe:
	$(PYTHON) tools/build_mask_probe.py --cross "$(CROSS_COMPILE)"
test:
	$(PYTHON) tools/test_host.py
memory:
	$(PYTHON) tools/memory_lr4.py --cross "$(CROSS_COMPILE)"
clean:
	$(MAKE) -C firmware clean
