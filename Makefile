COMPILER ?= gcc
TARGET ?= __PROJECT_NAME__

.PHONY: debug release run clean

preset:
	cmake --preset debug-$(COMPILER)

preset-release:
	cmake --preset release-$(COMPILER)

debug:
	cmake --preset debug-$(COMPILER)
	cmake --build --preset debug-$(COMPILER)

release:
	cmake --preset release-$(COMPILER)
	cmake --build --preset release-$(COMPILER)

run: debug
	./build/debug-$(COMPILER)/$(TARGET)

run: release
	./build/release-$(COMPILER)/$(TARGET)

clean:
	rm -rf build compile_commands.json
