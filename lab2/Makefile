IMAGE ?= stm32-lr2
WOKWI_CLI ?= wokwi-cli
HOST_CC ?= gcc
PYTHON ?= python3
HOST_DIR := build/host
PORTABLE := $(wildcard firmware/Contracts/*.c firmware/Devices/*.c firmware/App/*.c)
HEADERS := $(wildcard firmware/Contracts/*.h firmware/Devices/*.h firmware/App/*.h)
HOST_FLAGS := -std=c11 -O0 -g -Wall -Wextra -Werror --coverage \
              -Ifirmware/Contracts -Ifirmware/Devices -Ifirmware/App

.PHONY: build toolchain build-local flash monitor check clean check-layers test coverage test-trace
build:
	docker run --rm --user "$(shell id -u):$(shell id -g)" \
	  -v "$(CURDIR):/workspace" -w /workspace $(IMAGE) make -C firmware all

toolchain:
	docker build -t $(IMAGE) docker

build-local:
	$(MAKE) -C firmware all

flash: monitor

monitor: check
	$(WOKWI_CLI) . --interactive --timeout 0

check:
	test -s build/firmware.hex && test -s build/firmware.elf && test -s chips/w25q64.chip.wasm

check-layers:
	$(PYTHON) tools/check_layers.py

$(HOST_DIR)/tests: tests/test_lab2.c $(PORTABLE) $(HEADERS) Makefile
	@mkdir -p "$(HOST_DIR)"
	rm -f $(HOST_DIR)/*.gcda
	$(HOST_CC) $(HOST_FLAGS) tests/test_lab2.c $(PORTABLE) -lm -o "$@"

test: check-layers $(HOST_DIR)/tests
	$(HOST_DIR)/tests

test-trace: check-layers $(HOST_DIR)/tests
	test -n "$(VECTOR)"
	$(HOST_DIR)/tests "$(VECTOR)"

coverage: $(HOST_DIR)/tests
	rm -f $(HOST_DIR)/*.gcda
	$(HOST_DIR)/tests $(if $(VECTOR),"$(VECTOR)")
	cd $(HOST_DIR) && gcov -n tests-*.gcno

clean:
	$(MAKE) -C firmware clean
