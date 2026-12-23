# C++ Project Template

C++23 project template with CMake presets (Ninja generator) for GCC/Clang and Debug/Release builds, supporting both libstdc++ and libc++.

## Create a new project

```bash
new-cpp-demo my_app
cd my_app
make debug
make run
```

Choose Clang:

```bash
make debug COMPILER=clang
```

Choose Clang with libc++ (requires clang++ and libc++ installed):

```bash
make debug COMPILER=clang STDLIB=libc++
```

## Install the generator

```bash
mkdir -p ~/.local/bin
cp scripts/new-cpp-demo ~/.local/bin/new-cpp-demo
chmod +x ~/.local/bin/new-cpp-demo
```

## Template source

The generator supports two modes.

### Local template directory

Use a local checkout of this repository instead of cloning on every run. Set
`CPP_TEMPLATE_DIR` in your shell (Fish example):

```fish
set -gx CPP_TEMPLATE_DIR /path/to/cpp-template
```

Or create a persistent config file:

```bash
mkdir -p ~/.config/new-cpp-demo
cat > ~/.config/new-cpp-demo/config <<'EOF'
template_dir=/path/to/cpp-template
EOF
```

`template_dir` also supports `~/` paths.

### Remote repository

If `CPP_TEMPLATE_DIR` and `template_dir` are not set, the script clones the
template from the remote repository on every run:

```bash
git@github.com:csmyx/cpp-template0.git
```

You can override the repository and branch with environment variables:

```bash
CPP_TEMPLATE_REPO=git@github.com:user/repo.git \
CPP_TEMPLATE_BRANCH=main \
new-cpp-demo my_app
```

Priority: `CPP_TEMPLATE_DIR` > `template_dir` in config file > remote clone.

## Presets

All presets use the Ninja generator.

| Preset | Build type | Compiler | Standard library |
| --- | --- | --- | --- |
| `debug-gcc` | Debug | GCC | libstdc++ |
| `debug-clang` | Debug | Clang | libstdc++ |
| `debug-clang-libcxx` | Debug | Clang | libc++ |
| `release-gcc` | Release | GCC | libstdc++ |
| `release-clang` | Release | Clang | libstdc++ |
| `release-clang-libcxx` | Release | Clang | libc++ |

```bash
cmake --preset debug-clang
cmake --build --preset debug-clang

cmake --preset debug-clang-libcxx
cmake --build --preset debug-clang-libcxx
```

## Make targets

```bash
make debug              # configure and build Debug (GCC)
make release            # configure and build Release (GCC)
make run                # build Debug and run the executable
make debug COMPILER=clang
make run COMPILER=clang
make debug COMPILER=clang STDLIB=libc++
make run COMPILER=clang STDLIB=libc++
make clean
```

`STDLIB` defaults to `libstdc++`. Setting `STDLIB=libc++` requires `COMPILER=clang`; GCC only supports libstdc++.
fuck
