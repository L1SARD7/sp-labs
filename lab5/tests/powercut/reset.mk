# Overlay for the isolated power-cut image; the product Makefile is unchanged.
$(BUILD_DIR)/App/logger.o: CPPFLAGS += -include ../tests/powercut/reset.h
$(BUILD_DIR)/App/logger.o: ../tests/powercut/reset.h
$(BUILD_DIR)/App/controller.o: CPPFLAGS += -include ../tests/powercut/console.h
$(BUILD_DIR)/App/controller.o: ../tests/powercut/console.h
$(BUILD_DIR)/BSP/bsp.o: CPPFLAGS += -include ../tests/powercut/console.h
$(BUILD_DIR)/BSP/bsp.o: ../tests/powercut/console.h

POWER_RESET_OBJECT := $(BUILD_DIR)/tests/powercut/reset.o
OBJECTS += $(POWER_RESET_OBJECT)
$(BUILD_DIR)/firmware.elf: $(POWER_RESET_OBJECT)
$(POWER_RESET_OBJECT): ../tests/powercut/reset.c ../tests/powercut/reset.mk
	@mkdir -p "$(dir $@)"
	$(CC) $(CPPFLAGS) $(CFLAGS) -Werror -c "$<" -o "$@"
