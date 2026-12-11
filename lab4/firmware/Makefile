CROSS_COMPILE ?= arm-none-eabi-
BUILD_ID ?= $(shell python3 ../tools/build_id.py --flags="$(EXTRA_CPPFLAGS)")
CC := $(CROSS_COMPILE)gcc
OBJCOPY := $(CROSS_COMPILE)objcopy
SIZE := $(CROSS_COMPILE)size
BUILD_DIR ?= ../build

HAL_DIR := Drivers/STM32C0xx_HAL_Driver
HAL_MODULES := hal hal_adc hal_adc_ex hal_cortex hal_dma hal_flash hal_gpio hal_i2c hal_i2c_ex hal_rcc hal_rcc_ex hal_spi hal_uart hal_uart_ex
APP_SOURCES := Core/Src/main.c $(wildcard App/*.c Devices/*.c Contracts/*.c Platform/*.c RTOS/*.c)
C_SOURCES := $(APP_SOURCES) Core/Src/syscalls.c Core/Src/system_stm32c0xx.c \
             $(addprefix $(HAL_DIR)/Src/stm32c0xx_,$(addsuffix .c,$(HAL_MODULES)))
KERNEL_DIR := Middlewares/FreeRTOS
C_SOURCES += $(addprefix $(KERNEL_DIR)/,tasks.c queue.c list.c portable/GCC/ARM_CM0/port.c portable/GCC/ARM_CM0/portasm.c)
ifeq ($(DYNAMIC_HEAP),1)
C_SOURCES += $(KERNEL_DIR)/portable/MemMang/heap_4.c
endif
ASM_SOURCES := startup_stm32c031xx.s
OBJECTS := $(addprefix $(BUILD_DIR)/,$(C_SOURCES:.c=.o) $(ASM_SOURCES:.s=.o))
LINKER_SCRIPT := STM32C031C6Tx_FLASH.ld

MCU_FLAGS := -mcpu=cortex-m0plus -mthumb
CPPFLAGS := -DLAB4_RTOS -IRTOS -I$(KERNEL_DIR)/include -I$(KERNEL_DIR)/portable/GCC/ARM_CM0 -DBUILD_ID=\"$(BUILD_ID)\" -DSTM32C031xx -DUSE_HAL_DRIVER -ICore/Inc -IApp -IDevices -IContracts -IPlatform -I$(HAL_DIR)/Inc -I$(HAL_DIR)/Inc/Legacy \
            -IDrivers/CMSIS/Device/ST/STM32C0xx/Include -IDrivers/CMSIS/Include $(EXTRA_CPPFLAGS)
CFLAGS := $(MCU_FLAGS) -std=c11 -Oz -g -Wall -Wextra -ffunction-sections -fdata-sections -fstack-usage -Wstack-usage=512 -flto -MMD -MP $(EXTRA_CFLAGS)
LDFLAGS := $(MCU_FLAGS) -flto -fstack-usage --specs=nano.specs --specs=nosys.specs -T$(LINKER_SCRIPT) \
           -Wl,--gc-sections,--print-memory-usage,--cref,-Map,$(BUILD_DIR)/firmware.map \
           -Wl,--wrap=ulSetInterruptMask,--wrap=vClearInterruptMask,--wrap=vPortEnterCritical,--wrap=vPortExitCritical \
           -Wl,--wrap=vTaskSwitchContext,--wrap=PendSV_Handler -lm

.PHONY: all clean
all: $(BUILD_DIR)/firmware.elf $(BUILD_DIR)/firmware.hex $(BUILD_DIR)/firmware.bin

$(addprefix $(BUILD_DIR)/,$(APP_SOURCES:.c=.o)): CFLAGS += -Werror

# Keep the Cortex-M0 naked assembly separate from the LTO translation units;
# retain per-object kernel accounting in the linker map as well.
$(addprefix $(BUILD_DIR)/,$(filter Middlewares/FreeRTOS/portable/GCC/ARM_CM0/%,$(C_SOURCES:.c=.o))): CFLAGS += -fno-lto
$(BUILD_DIR)/RTOS/rtos_irqmask.o: CFLAGS += -fno-lto

# The embedded source identity must change when another source/config changes.
$(BUILD_DIR)/Platform/metrics_stm32.o: $(APP_SOURCES) $(LINKER_SCRIPT) \
    $(wildcard App/*.h Devices/*.h Contracts/*.h Platform/*.h ../chips/*.c ../chips/*.h ../chips/*.json) \
    ../diagram.json ../wokwi.toml

$(BUILD_DIR)/%.o: %.c Makefile
	@mkdir -p "$(dir $@)"
	$(CC) $(CPPFLAGS) $(CFLAGS) -c "$<" -o "$@"

$(BUILD_DIR)/%.o: %.s Makefile
	@mkdir -p "$(dir $@)"
	$(CC) $(MCU_FLAGS) -Wa,--defsym,LR4_GUARDED_PENDSV=1 -g -c "$<" -o "$@"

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
