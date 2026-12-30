# Examples of using the nio libraries

- `one-line` — the library is added with one `CPMAddPackage`, its dependencies come with it
- `own-provider` — a project with its own dependency provider which calls `nio_provide()` for the nio libraries
- `own-dependencies` — the provider takes everything itself, the nio libraries only call `find_package()` (`NIO_FETCH_DEPENDENCIES=OFF`); Boost has to be installed

```sh
cmake -S one-line -B build/one-line && cmake --build build/one-line
```
