CROSS_COMPILE ?= arm-none-eabi-
BUILD_ID ?= $(shell python3 ../tools/build_id.py --flags="$(EXTRA_CPPFLAGS)")
CC := $(CROSS_COMPILE)gcc
OBJCOPY := $(CROSS_COMPILE)objcopy
SIZE := $(CROSS_COMPILE)size
BUILD_DIR ?= ../build
HAL_DIR := Drivers/STM32C0xx_HAL_Driver
HAL_MODULES := hal hal_adc hal_adc_ex hal_cortex hal_dma hal_flash hal_gpio hal_i2c hal_i2c_ex hal_rcc hal_rcc_ex hal_spi hal_uart hal_uart_ex
KERNEL_DIR := Middlewares/FreeRTOS
QPC := Middlewares/qpc
APP_SOURCES := $(wildcard App/*.c BSP/*.c) Devices/mpu6050.c Devices/ntc.c Contracts/transport.c
ifeq ($(PROFILE),diagnostic)
APP_SOURCES := App/console.c App/text.c App/performance.c App/journal.c App/protocol.c Experiments/actors.c $(wildcard BSP/*.c) Contracts/transport.c
PROFILE_FLAGS := -DLR5_DIAGNOSTICS
endif
QP_FILES := qep_hsm.c qep_msm.c qf_act.c qf_defer.c qf_dyn.c qf_mem.c qf_ps.c qf_qact.c qf_qeq.c qf_qmact.c qf_time.c
C_SOURCES := $(APP_SOURCES) Core/Src/syscalls.c Core/Src/system_stm32c0xx.c \
 $(addprefix $(HAL_DIR)/Src/stm32c0xx_,$(addsuffix .c,$(HAL_MODULES))) \
 $(addprefix $(KERNEL_DIR)/,tasks.c queue.c list.c portable/GCC/ARM_CM0/port.c portable/GCC/ARM_CM0/portasm.c) \
 $(addprefix $(QPC)/src/qf/,$(QP_FILES)) $(QPC)/ports/freertos/qf_port.c
ASM_SOURCES := startup_stm32c031xx.s
OBJECTS := $(addprefix $(BUILD_DIR)/,$(C_SOURCES:.c=.o) $(ASM_SOURCES:.s=.o))
LINKER_SCRIPT := STM32C031C6Tx_FLASH.ld
MCU_FLAGS := -mcpu=cortex-m0plus -mthumb
CPPFLAGS := -DLAB5_QPC $(PROFILE_FLAGS) -IBSP -IApp -I$(QPC)/include -I$(QPC)/ports/freertos -I$(KERNEL_DIR)/include -I$(KERNEL_DIR)/portable/GCC/ARM_CM0 \
 -DBUILD_ID=\"$(BUILD_ID)\" -DSTM32C031xx -DUSE_HAL_DRIVER -ICore/Inc -IDevices -IContracts -IPlatform -I$(HAL_DIR)/Inc -I$(HAL_DIR)/Inc/Legacy \
 -IDrivers/CMSIS/Device/ST/STM32C0xx/Include -IDrivers/CMSIS/Include $(EXTRA_CPPFLAGS)
CFLAGS := $(MCU_FLAGS) -std=c11 -Oz -g -Wall -Wextra -ffunction-sections -fdata-sections -fstack-usage -Wstack-usage=512 -flto -MMD -MP $(EXTRA_CFLAGS)
LDFLAGS := $(MCU_FLAGS) -flto -nostartfiles --specs=nano.specs --specs=nosys.specs -T$(LINKER_SCRIPT) \
 -fstack-usage -fcallgraph-info=su -Wl,--gc-sections,--print-memory-usage,--cref,-Map,$(BUILD_DIR)/firmware.map \
 -Wl,--wrap=ulSetInterruptMask,--wrap=vClearInterruptMask,--wrap=vPortEnterCritical,--wrap=vPortExitCritical \
 -Wl,--wrap=vTaskSwitchContext,--wrap=PendSV_Handler,--wrap=QHsm_dispatch_ -lm
.PHONY: all clean
all: $(BUILD_DIR)/firmware.elf $(BUILD_DIR)/firmware.bin $(BUILD_DIR)/firmware.hex
.PHONY: FORCE
FORCE:
$(BUILD_DIR)/BSP/bsp.o: FORCE
$(addprefix $(BUILD_DIR)/,$(APP_SOURCES:.c=.o)): CFLAGS += -Werror
$(addprefix $(BUILD_DIR)/,$(filter Middlewares/FreeRTOS/portable/GCC/ARM_CM0/%,$(C_SOURCES:.c=.o))): CFLAGS += -fno-lto
$(BUILD_DIR)/BSP/rtos_irqmask.o $(BUILD_DIR)/BSP/fault.o $(BUILD_DIR)/BSP/div32.o $(BUILD_DIR)/BSP/div64.o $(BUILD_DIR)/Middlewares/qpc/src/qf/qep_hsm.o: CFLAGS += -fno-lto
# A BSP entry adapter releases the boot mask after SVC, before QP's first get.
$(BUILD_DIR)/Middlewares/qpc/ports/freertos/qf_port.o: CPPFLAGS += -DxTaskCreateStatic=bsp_qp_create_static
$(BUILD_DIR)/BSP/bsp.o: $(APP_SOURCES) $(LINKER_SCRIPT) $(wildcard App/*.h BSP/*.h) ../diagram.json ../wokwi.toml
$(BUILD_DIR)/%.o: %.c Makefile
	@mkdir -p "$(dir $@)"
	$(CC) $(CPPFLAGS) $(CFLAGS) -c "$<" -o "$@"
$(BUILD_DIR)/%.o: %.s Makefile
	@mkdir -p "$(dir $@)"
	$(CC) $(MCU_FLAGS) -Wa,--defsym,LR4_GUARDED_PENDSV=1 -g -c "$<" -o "$@"
$(BUILD_DIR)/firmware.elf: $(OBJECTS) $(LINKER_SCRIPT) Makefile
	$(CC) $(OBJECTS) $(LDFLAGS) -o "$@"
	$(SIZE) "$@"
$(BUILD_DIR)/firmware.bin: $(BUILD_DIR)/firmware.elf
	$(OBJCOPY) -O binary "$<" "$@"
$(BUILD_DIR)/firmware.hex: $(BUILD_DIR)/firmware.elf
	$(OBJCOPY) -O ihex "$<" "$@"
clean:
	rm -rf "$(BUILD_DIR)"
-include $(OBJECTS:.o=.d)
