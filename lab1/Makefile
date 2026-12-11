IMAGE ?= stm32-lr1
WOKWI_CLI ?= wokwi-cli

.PHONY: build toolchain build-local flash monitor check clean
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
	test -s build/firmware.hex && test -s build/firmware.elf

clean:
	$(MAKE) -C firmware clean
