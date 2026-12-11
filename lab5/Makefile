PYTHON ?= python3
CROSS_COMPILE ?= arm-none-eabi-
.PHONY: all variants test audit scenarios diagrams references
all:
	$(PYTHON) tools/build_lr5.py --cross "$(CROSS_COMPILE)" --only normal
variants:
	$(PYTHON) tools/build_lr5.py --cross "$(CROSS_COMPILE)"
test:
	$(PYTHON) tools/test_lr5_host.py
	$(PYTHON) tests/host/test_analysis.py
audit:
	$(PYTHON) tools/check_qp.py --cross "$(CROSS_COMPILE)"
scenarios:
	$(PYTHON) tools/make_scenarios.py
diagrams:
	$(PYTHON) tools/make_diagrams.py
references:
	$(PYTHON) tools/rebuild_references.py --cross "$(CROSS_COMPILE)"
