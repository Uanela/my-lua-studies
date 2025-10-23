4. Lua Libraries

## Dealing with undeclared variables

- map the decalred ones into the global table and rewrite the `__index` and `__newindex` to check if the variable trying to read/written is declared

## Environments

- your declare `_ENV = {print=print}` and can ovewrite many other things from `_G`, by doing this any next var will be registered on `_ENV` and no longer on `_G`.

## Maths

### Trigonometry

- `math.acos(v)` -> the inverse cosine of a number in radians.
- `math.asin(v)` -> the inverse sine of a number in radians.
- `math.atan(v)` -> the inverse tangent of a number, `v` is assumed to be `x/y`.
- `math.atan(x, y)` -> the inverse tangent of a number in radians.
- `math.cos(v)` -> the cosine of a number in radians.
- `math.sine(v)` -> the sine of a number in radians.
- `math.tan(v)` -> the tangent of a number in radians.

### Changing numbers

- `math.deg(v)` -> the number (radians) in degree.
- `math.rad(v)` -> the number (degree) in radians.
- `math.abs(v)` -> the absolute of the provided number.
- `math.tointeger(v)` -> value converted to integer (if it convertable), otherwise `nil`.

### Comparing numbers

- `math.max(x, y)`
- `math.min(x, y)`
- `math.ult(x, y)` -> true if `x > y`. both treated as unsigned integers.

### randomness

- `math.random()` -> from 0 to 1.
- `math.random(max)` -> from 0 to `max`.
- `math.random(min, max)` -> from `min` to `max`.
- `math.randomseed(os.time())` -> to get a different sequnce of random numbers each time app runs (Just lua things for now).

### Constants

- `math.pi`
- `math.huge` - positive infinity.
- `math.mininteger` - the smallest integer (non-decimal).
- `math.maxinteger` - the largest integer (non-decimal).

### Everything Else

- `math.ceil(v)` -> rounds up to nearest integer.
- `math.floor(v)` -> rounds down to nearest integer.
- `math.fmod(x, y)` -> reminder of `x / y`.
- `math.modf(v)` -> 2 values, the interger part of `v` and the factorial part of `f`.
- `math.sqrt(v)` -> square root.
- `math.type(variable)` -> strings `integer`, `float` or `nil`.

## File IO

- `io.open(filepath, "mode")` - if `mode` not passed default is `r` (read-only), if the file do not exists `nil` is returned.

### Availabe Modes

- `r` -> file or nil (if file not exists).
- `w` - writes to existing file or creates a new one.
- `a` - appends to existing file or creates a new one, if it exists data remains untouched and it apppends to the end.
- `r+` - read and write mode, if file not exists `nil` is returned.
- `w+` - same as `w`, but this one allows reading as well.
- `a+` - same as `a`, but this one allows reading as well.

### Operations with file

- `file:write()`
- `file:lines()` -> array of file lines

### Reading bits of data

- `file:read()` - will read from current posistion to end of line.
- If you pass a number it will, read from the current position until numbers position (in characters).
- arg `*n` - will read the next number, is the only situation where a type of `number` is returned.
- arg `*a` - from current position to end of file, if in the end of file returns empty string.
- arg `*l` - reads current position to end of line and jumps to beggining of next line.

- VERY IMPORTANT - always remmeber to `file:close()` otherwise there will be a leak until you restart your pc.

### Interfacing with the OS

- `os.clock()` -> seconds since the program started running.
- `os.date("%H:%M")` -> as date since it started running, argument passed is the same as `strftime` in `C`.
- `os.difftime(startTime, endTime)` -> both args must be in second, it will return the difference.

### Interfacing with the shell

- `os.execute("your command here")`
- `os.getenv("PATH")` - the environment varialbe PATH present in Windows, macOS and Linuex.

### Working with files

- `io.open(filepath)`
- `os.rename(filepath, new_filepath)`
- `os.remove(filepath)` - deletes it
- `os.execute("mkdir new-folder")` - it cannot operate with folder in the same it operates with files so you may end up needing to execute some commands. (no support for create, rename, enumerate or delete folders).

### More of Strings

- `string.find(str, pattern_or_str)` -> index of where it first appears.
- `string.substring(str, pattern_or_str)` -> same as `.find()`
- `string.sub(str, start_index, end_index)` -> the text between start and end, if there is not end provided it will go to the end of the string.
- `string.lower()`
- `string.upper()`

### Creating and Loading Modules

- just export a table from a file and then `require` on another one with filepath. -`require` just loads the module once, you can reload it by `package.loaded.module_name = nil` and then `require` again or use `dofile` which will load it whenenver it is called (this one will treat the filepath as relative to current file location).
