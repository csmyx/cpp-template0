COMPILER ?= gcc

.PHONY: debug release clean

debug:
	cmake --preset debug-$(COMPILER)
	cmake --build --preset debug-$(COMPILER)

release:
	cmake --preset release-$(COMPILER)
	cmake --build --preset release-$(COMPILER)

clean:
	rm -rf build compile_commands.json
