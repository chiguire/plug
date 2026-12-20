# Setup

Packages required to build the software, on top of CMake (≥ 3.12) and a C++20-capable compiler (e.g. GCC or Clang).

Unit tests are built by default. End users can disable them with the CMake option `PLUG_UNITTEST` (e.g. `cmake -DPLUG_UNITTEST=OFF ..`), which also avoids the development dependencies below.

## Arch Linux

```sh
sudo pacman -S \
    base-devel \
    cmake \
    libusb \
    qt6-base
```

## Debian / Ubuntu

```sh
sudo apt-get install \
    build-essential \
    cmake \
    pkg-config \
    qt6-base-dev \
    libglx-dev \
    libgl1-mesa-dev \
    libusb-1.0-0-dev
```

## Windows

Requires Visual Studio 2022 or later with the *Desktop development with C++* workload, including the *vcpkg package manager* component. The dependencies are listed in `vcpkg.json` and built automatically on the first configure, which can take a while because of Qt.

In a *x64 Native Tools Command Prompt*:

```bat
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_TOOLCHAIN_FILE="%VCINSTALLDIR%vcpkg\scripts\buildsystems\vcpkg.cmake"
cmake --build build
cmake --build build --target unittest
```

The application is `build\src\plug.exe`. To get a standalone directory including all required libraries:

```bat
cmake --install build --prefix <directory>
```

### USB driver

*libusb* needs the amplifier to use the *WinUSB* driver, which can be assigned with [Zadig](https://zadig.akeo.ie/). Other software relying on the default driver (e.g. FUSE) may not find the amplifier until the original driver is restored in the Device Manager.

## Development dependencies

For development [*Google Test*](https://github.com/google/googletest) (`gtest`) is needed for testing.

It can be installed via the system package manager (Arch: `gtest`, Debian/Ubuntu: `libgtest-dev libgmock-dev`), [Conan](https://conan.io/center/recipes/gtest) or built from source.
