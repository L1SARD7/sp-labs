WASM_CC ?= clang
WASM_FLAGS := --target=wasm32-wasi -std=c11 -Os -Wall -Wextra -Werror \
              -nostdlib -Wl,--import-memory -Wl,--export-table \
              -Wl,--no-entry -Wl,--strip-all -Wl,-z,stack-size=16384

.PHONY: all
all: lr5-auto-probe.chip.wasm

lr5-auto-probe.chip.wasm: lr5-auto-probe.chip.c ../../chips/wokwi-api.h
	$(WASM_CC) $(WASM_FLAGS) -isystem ../../chips $< -o $@
