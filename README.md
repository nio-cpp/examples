<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/nio-cpp/logo/main/svg/nio-logo-dark-transparent.svg">
    <img alt="nio" src="https://raw.githubusercontent.com/nio-cpp/logo/main/svg/nio-logo-light-transparent.svg" height="88">
  </picture>
</p>

<h3 align="center">nio-examples</h3>

<p align="center">How to add the nio libraries to a project</p>

<p align="center">
  <img alt="C++23" src="https://img.shields.io/badge/C%2B%2B-23-A3A3A3">
  <img alt="Linux, macOS, Windows" src="https://img.shields.io/badge/Linux%20%7C%20macOS%20%7C%20Windows-22C55E">
  <img alt="MIT or Apache 2.0" src="https://img.shields.io/badge/license-MIT%20%7C%20Apache--2.0-FBBF24">
</p>

## Examples

| Example | What it shows |
|---|---|
| [one-line](one-line) | a library is added with one `CPMAddPackage`, its dependencies come with it |
| [own-provider](own-provider) | a project with its own dependency provider which calls `nio_provide()` for the nio libraries |
| [own-dependencies](own-dependencies) | the provider takes everything itself and the nio libraries only call `find_package()` (`NIO_FETCH_DEPENDENCIES=OFF`); Boost has to be installed |

## Run

```sh
cmake -S one-line -B build/one-line && cmake --build build/one-line
```
