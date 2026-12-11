# Failure-only diagnostics; no change to pools, priorities, timing or AO code.
PROBE_BSP_SOURCE := $(BUILD_DIR)/probe-bsp.c
$(PROBE_BSP_SOURCE): BSP/bsp.c ../tests/frequency-probe/prepare_bsp.py ../tests/frequency-probe/probe.mk FORCE
	python3 ../tests/frequency-probe/prepare_bsp.py "BSP/bsp.c" "$@"
$(BUILD_DIR)/BSP/bsp.o: CPPFLAGS += -include ../tests/frequency-probe/compact.h
$(BUILD_DIR)/BSP/bsp.o: $(PROBE_BSP_SOURCE) ../tests/frequency-probe/compact.h
	@mkdir -p "$(dir $@)"
	$(CC) $(CPPFLAGS) $(CFLAGS) -c "$(PROBE_BSP_SOURCE)" -o "$@"
$(BUILD_DIR)/App/controller.o: CPPFLAGS += -include ../tests/frequency-probe/compact.h
$(BUILD_DIR)/App/controller.o: ../tests/frequency-probe/compact.h
