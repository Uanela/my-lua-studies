# 6. Embedding Lua

## Working with C API

Important file headers before writing any C code.

- `lua.h` - provides all the functions needed to work with lua. they all must be prefixed with `lua_`
- `luaxlib.h` - uses the public API exposed at `lua.h`, to provide high level of abstraction for common tasks. All prefixed wit `LuaL_`.
- `lualib.h` - Provide the standard lua libraries, all prefixed with `LuaL_`.
