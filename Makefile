# use gcc or clang
COMPILER ?= gcc
TARGET ?= __PROJECT_NAME__

.PHONY: config config-release debug release run run-debug clean clean-debug clean-release 

######## config ########
config:
	cmake --preset debug-$(COMPILER)

config-release:
	cmake --preset release-$(COMPILER)


######## build ########
debug: config
	cmake --build --preset debug-$(COMPILER)

release: config-release
	cmake --build --preset release-$(COMPILER)


######## run ########
run: debug
	./build/debug-$(COMPILER)/$(TARGET)

run-debug: release
	./build/release-$(COMPILER)/$(TARGET)


######## clean ########
clean:
	rm -rf build compile_commands.json

clean-debug:
	rm -rf build/debug-$(COMPILER) compile_commands.json

clean-release:
	rm -rf build/release-$(COMPILER) compile_commands.json
