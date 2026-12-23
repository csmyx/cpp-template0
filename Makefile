# COMPILER: gcc (libstdc++ only) or clang
# STDLIB: libstdc++ or libc++ (libc++ requires COMPILER=clang)
COMPILER ?= gcc
STDLIB ?= libstdc++
TARGET ?= __PROJECT_NAME__

ifeq ($(STDLIB),libc++)
  ifneq ($(COMPILER),clang)
    $(error STDLIB=libc++ requires COMPILER=clang)
  endif
  PRESET_SUFFIX := -libcxx
else ifeq ($(STDLIB),libstdc++)
  PRESET_SUFFIX :=
else
  $(error Unsupported STDLIB=$(STDLIB); use libstdc++ or libc++)
endif

.PHONY: config config-release debug release run run-debug clean clean-debug clean-release 

######## config ########
config:
	cmake --preset debug-$(COMPILER)$(PRESET_SUFFIX)

config-release:
	cmake --preset release-$(COMPILER)$(PRESET_SUFFIX)


######## build ########
debug: config
	cmake --build --preset debug-$(COMPILER)$(PRESET_SUFFIX)

release: config-release
	cmake --build --preset release-$(COMPILER)$(PRESET_SUFFIX)


######## run ########
run: debug
	./build/debug-$(COMPILER)$(PRESET_SUFFIX)/$(TARGET)

run-debug: release
	./build/release-$(COMPILER)$(PRESET_SUFFIX)/$(TARGET)


######## clean ########
clean:
	rm -rf build compile_commands.json

clean-debug:
	rm -rf build/debug-$(COMPILER)$(PRESET_SUFFIX) compile_commands.json

clean-release:
	rm -rf build/release-$(COMPILER)$(PRESET_SUFFIX) compile_commands.json
