BOARDS := $(dir $(wildcard fpga/board/*/Makefile))

.PHONY: check clean

check:
	veryl test

clean:
	for b in $(BOARDS); do $(MAKE) -C $$b clean || exit 1; done
	$(MAKE) -C sim/modelsim clean
	$(RM) -rf dependencies *.f target
