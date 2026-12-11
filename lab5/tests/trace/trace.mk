# Trace-only BSP translation unit; normal/tick200/diagnostic sources stay frozen.
TRACE_BSP_SOURCE := $(BUILD_DIR)/trace-bsp.c
$(TRACE_BSP_SOURCE): BSP/bsp.c ../tests/trace/prepare_bsp.py ../tests/trace/trace.mk FORCE
	python3 ../tests/trace/prepare_bsp.py "BSP/bsp.c" "$@"
$(BUILD_DIR)/BSP/bsp.o: $(TRACE_BSP_SOURCE)
	@mkdir -p "$(dir $@)"
	$(CC) $(CPPFLAGS) $(CFLAGS) -c "$(TRACE_BSP_SOURCE)" -o "$@"
