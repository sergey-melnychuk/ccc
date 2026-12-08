[![C++ Crash Course](http://ccc.codes/cppcc.png "C++ Crash Course")](http://ccc.codes/)

# Get the Book

[C++ Crash Course is currently available at No Starch Press.](https://nostarch.com/cppcrashcourse)

This is a fork of [JLospinoso/ccc](https://github.com/JLospinoso/ccc), updated to build with current toolchains (CMake 3.16–4.x, Boost 1.69+, recent Clang/GCC/MSVC).

# Install Software

1. Follow the instructions in Chapter 1 for setting up a development environment.
2. [Download and install CMake](https://cmake.org/download/) 3.16 or newer.
3. [Download and install Boost](https://www.boost.org/doc/user-guide/getting-started.html) 1.69 or newer:
   - macOS: `brew install boost`
   - Debian/Ubuntu: `sudo apt install libboost-all-dev`
4. [Download and install Git](https://git-scm.com/downloads)

# Build the Examples

Clone this repository with its submodules (Catch2, GoogleTest and Origin):

```
git clone --recurse-submodules git@github.com:sergey-melnychuk/ccc
```

Next, perform an [out-of-source CMake build](https://cmake.org/cmake/help/latest/manual/cmake.1.html) and run the tests:

```
cd ccc
cmake -S . -B build
cmake --build build -j
ctest --test-dir build
```

On Windows this generates a Visual Studio solution; on macOS/Linux, Makefiles.

One test, `catch_min` (`chapter_10/catch/minimal.cpp`), is expected to fail: the book uses it to show a failing test caused by an uninitialized member. Similarly, the `std::array` case in `sequential_containers` (`chapter_13`) checks that an uninitialized array holds garbage, so it may pass or fail depending on the compiler.

Listings 6-21 and 6-22 use the pre-C++20 Concepts TS syntax and are only built with GCC 14 or older.

Alternatively, build and test in Docker:

```
docker build -t ccc .
docker run --rm ccc
```
