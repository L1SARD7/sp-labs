WASI_CC ?= /opt/wasi-sdk/bin/clang
WASM_FLAGS := --target=wasm32-unknown-wasi -Os -Wall -Wextra -Werror -isystem . -nostartfiles \
              -Wl,--import-memory -Wl,--export-table -Wl,--no-entry -Wl,--strip-all

.PHONY: all
all: w25q64.chip.wasm lab3-source-v5.chip.wasm

%.chip.wasm: %.chip.c wokwi-api.h
	$(WASI_CC) $(WASM_FLAGS) "$<" -o "$@"
