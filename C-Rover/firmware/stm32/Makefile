# make          firmware for the board (build/rover.elf, .bin)
# make test     the driving rules, and the whole program with model sensors, on this computer
# make emulate  the board's firmware in QEMU (test/emulate.py)
# make flash    writes it to the board with st-flash
#
# The ARM compiler is looked up in the PATH; otherwise: make PREFIX=/path/to/bin/arm-none-eabi-

PREFIX ?= arm-none-eabi-
SHARED := ../../../A-STM32/firmware/stm32
HAL    := $(SHARED)/Drivers/STM32F4xx_HAL_Driver
CMSIS  := $(SHARED)/Drivers/CMSIS
OUT    ?= build

DRIVE  := logic/link.c logic/drive.c
LOGIC  := $(DRIVE) logic/sensing.c logic/floor.c logic/rover.c
OURS   := $(LOGIC) board/main.c board/board.c
VENDOR := $(SHARED)/Core/Src/system_stm32f4xx.c \
          $(addprefix $(HAL)/Src/stm32f4xx_hal, .c _cortex.c _dma.c _gpio.c _pwr.c _pwr_ex.c _rcc.c _rcc_ex.c \
            _tim.c _tim_ex.c _uart.c) \
          vendor/stm32f4xx_hal_i2c.c
START  := $(SHARED)/Core/Startup/startup_stm32f407vgtx.s

CPU      := -mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=hard
WARNINGS := -Wall -Wextra -Wshadow -Wconversion -Werror
CFLAGS   := $(CPU) -std=gnu11 -O2 -g -ffunction-sections -fdata-sections -DSTM32F407xx -DUSE_HAL_DRIVER $(EXTRA) \
            -Ilogic -Iboard -isystem vendor -isystem $(HAL)/Inc -isystem $(CMSIS)/Include -isystem $(CMSIS)/Device/ST/STM32F4xx/Include
LDFLAGS  := $(CPU) -Tboard/stm32f407vg.ld -nostartfiles -Wl,--gc-sections,--no-warn-rwx-segments,-Map=$(OUT)/rover.map \
            --specs=nano.specs

OBJECTS := $(addprefix $(OUT)/, $(notdir $(OURS:.c=.o) $(VENDOR:.c=.o)) startup.o)
vpath %.c logic board vendor $(SHARED)/Core/Src $(HAL)/Src

.PHONY: all test emulate flash clean
all: $(OUT)/rover.bin

$(OUT)/rover.bin: $(OUT)/rover.elf
	$(PREFIX)objcopy -O binary $< $@
	$(PREFIX)size $<

$(OUT)/rover.elf: $(OBJECTS) board/stm32f407vg.ld
	$(PREFIX)gcc $(LDFLAGS) $(OBJECTS) -o $@

$(addprefix $(OUT)/, $(notdir $(OURS:.c=.o))): CFLAGS += $(WARNINGS)
$(OUT)/%.o: %.c $(wildcard logic/*.h board/*.h) Makefile | $(OUT)
	$(PREFIX)gcc $(CFLAGS) -c $< -o $@
$(OUT)/startup.o: $(START) | $(OUT)
	$(PREFIX)gcc $(CPU) -c $< -o $@

$(OUT):
	mkdir -p $@

# once with every memory and arithmetic check on, then longer runs at full speed
TEST_BUILD := gcc -std=c11 -g -Wall -Wextra -Wshadow -Wconversion -Werror -Ilogic -Itest
CHECKED    := -O1 -fsanitize=address,undefined -fno-sanitize-recover=all
test: | $(OUT)
	$(TEST_BUILD) $(DRIVE) test/test.c $(CHECKED) -o $(OUT)/test-checked
	$(TEST_BUILD) $(DRIVE) test/test.c -O2 -o $(OUT)/test
	$(TEST_BUILD) $(LOGIC) test/bench.c test/test_rover.c $(CHECKED) -o $(OUT)/test-rover
	printf '%s\n' 'test-rover' 'test-checked 4 100000' 'test 2 2000000' 'test 3 2000000' | xargs -P3 -L1 sh -c '$(OUT)/$$0 "$$@"'

emulate:
	$(MAKE) OUT=build/emulated EXTRA=-DEMULATED
	python3 test/emulate.py build/emulated/rover.elf

flash: $(OUT)/rover.bin
	st-flash --reset write $< 0x08000000

clean:
	rm -rf $(OUT)
