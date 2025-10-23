# 5. Debbuging in Lua

## Introspective Information

- `debug.getinfo(number)` - will look the specified number of steps up to the callstack and will return a table containing the found function details.

### Return value strcuture:

- `source` - file name where the function is defined.
- `short_src` - breif function up to 60 characters.
- `linedefined` - the first line where the function was defined.
- `lastlinedefined` - the last line where the function was defined.
- `name` - lua best guess of the function name, because the function can be assigned to many variables.
- `what` - if it is "Lua" or "C"
- `namewhat` - if it is `global`, `local`, `method` or unknown
- `nups` - the number of up values until the function
- `activelines` - loc it contains, whitespace and comments are ignored.
- `func` - the actual function, you can also call this if you wish.

### Filtering the information:

- `debug.getinfo()` is slow the you may wanna filter somethings some times:

- `n` -> name, namewhat
- `f` -> func
- `S` -> source, short_src, linedefined, lastlinedefined
- `l` -> currentline
- `L` -> activelines
- `u` -> nup

You can combine those filter into one single string, just like `debug.getinfo(1, "nfS")`

## Local Variables

- `debug.getlocal(level, local_var_number)` -> level is same as `debug.getinfo`, and number is the number of the var in order they appear is there is nothing then nil will be returned, it returns `name, val`

## Hooks

- `line` - each time a line is executed
- `call` - each time a function is called
- `return` - each tiem a function returns
- `counter` - called every `x` number of instructions, where the caller specifies `x`.

To setup an hook `debug.sethook(function, 'l')`, it only needs the first letter of the hook name. In all cases it takes `1` arg, except for `line` when it should take two. the first will the a strign describing the event and the second the line being executed.

:::tip
After a hook is called you can clean it up by calling `debug.sethook` without arguments.
:::

- we can setup a counter a third argumento under `debug.sethook`.
- you can combine multiple hooks buy passing their initial letters whitespace separated `debug.sethook(function, "l c r")`, is worth telling that the function can have 2 arguments but the second will only be available for the `line` event (you remember it?).
- get the tracebak by using `print(debug.tracebak())`

## Error Handling

- Lua do not built in exception handling, you can use `profile.lua`.
- you can use `pcall` and `error`, pcall receives first the function and then the argument listed as normal normal arguments, inside the functions you can call error with a error message will be the second return of pcall. `local ok, result = pcall(function, arg1, arg2, arg3)`. check here if not ok then result will the error message passed when called `error("some error message")`. calling error() will not cause the program to stop.
- I you want the program to setup use `assert(evaluation, "error message")`, if evaluation evaluates to `false` or `nil` then lua will kill the program and error message will be printed. use this one where errors must kill the program.
