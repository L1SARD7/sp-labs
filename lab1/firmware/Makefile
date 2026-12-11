CROSS_COMPILE ?= arm-none-eabi-
CC := $(CROSS_COMPILE)gcc
OBJCOPY := $(CROSS_COMPILE)objcopy
SIZE := $(CROSS_COMPILE)size
BUILD_DIR := ../build

HAL_DIR := Drivers/STM32C0xx_HAL_Driver
HAL_MODULES := hal hal_adc hal_adc_ex hal_cortex hal_dma hal_flash hal_gpio hal_i2c hal_i2c_ex hal_rcc hal_rcc_ex hal_uart hal_uart_ex
C_SOURCES := Core/Src/main.c Core/Src/app.c Core/Src/syscalls.c Core/Src/stm32c0xx_hal_msp.c Core/Src/system_stm32c0xx.c \
             $(addprefix $(HAL_DIR)/Src/stm32c0xx_,$(addsuffix .c,$(HAL_MODULES)))
ASM_SOURCES := startup_stm32c031xx.s
OBJECTS := $(addprefix $(BUILD_DIR)/,$(C_SOURCES:.c=.o) $(ASM_SOURCES:.s=.o))
LINKER_SCRIPT := STM32C031C6Tx_FLASH.ld

MCU_FLAGS := -mcpu=cortex-m0plus -mthumb
CPPFLAGS := -DSTM32C031xx -DUSE_HAL_DRIVER -ICore/Inc -I$(HAL_DIR)/Inc -I$(HAL_DIR)/Inc/Legacy \
            -IDrivers/CMSIS/Device/ST/STM32C0xx/Include -IDrivers/CMSIS/Include
CFLAGS := $(MCU_FLAGS) -std=c11 -Os -g -Wall -Wextra -ffunction-sections -fdata-sections -MMD -MP
LDFLAGS := $(MCU_FLAGS) --specs=nano.specs --specs=nosys.specs -T$(LINKER_SCRIPT) \
           -Wl,--gc-sections,-Map,$(BUILD_DIR)/firmware.map

.PHONY: all clean
all: $(BUILD_DIR)/firmware.elf $(BUILD_DIR)/firmware.hex $(BUILD_DIR)/firmware.bin

$(BUILD_DIR)/%.o: %.c Makefile
	@mkdir -p "$(dir $@)"
	$(CC) $(CPPFLAGS) $(CFLAGS) -c "$<" -o "$@"

$(BUILD_DIR)/%.o: %.s Makefile
	@mkdir -p "$(dir $@)"
	$(CC) $(MCU_FLAGS) -g -c "$<" -o "$@"

$(BUILD_DIR)/firmware.elf: $(OBJECTS) $(LINKER_SCRIPT) Makefile
	$(CC) $(OBJECTS) $(LDFLAGS) -o "$@"
	$(SIZE) "$@"

$(BUILD_DIR)/firmware.hex: $(BUILD_DIR)/firmware.elf
	$(OBJCOPY) -O ihex "$<" "$@"

$(BUILD_DIR)/firmware.bin: $(BUILD_DIR)/firmware.elf
	$(OBJCOPY) -O binary "$<" "$@"

clean:
	rm -rf "$(BUILD_DIR)"

-include $(OBJECTS:.o=.d)
