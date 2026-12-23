# C++ Project Template

C++23 project template with CMake presets for GCC/Clang and Debug/Release builds.

## Create a new project

```bash
./scripts/new-cpp-demo my_app
cd my_app
make debug
```

Choose Clang:

```bash
make debug COMPILER=clang
```

## Install the generator

```bash
ln -s "$(pwd)/scripts/new-cpp-demo" ~/.local/bin/new-cpp-demo
new-cpp-demo my_app
```

## Presets

| Preset | Build type | Compiler |
| --- | --- | --- |
| `debug-gcc` | Debug | GCC |
| `debug-clang` | Debug | Clang |
| `release-gcc` | Release | GCC |
| `release-clang` | Release | Clang |

```bash
cmake --preset debug-clang
cmake --build --preset debug-clang
```
