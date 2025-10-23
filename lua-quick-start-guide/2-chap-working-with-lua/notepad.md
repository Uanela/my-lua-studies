# 2. Working With Lua

## Basic Types

- **nil** - absence of data, null.
- **Boolean** - true or false
- **number** - numbers 1, 0, -5, 3.14
- **string** - represents text, must enclosed in quote marks "Just like this cool string"
- **function** - block of code that can be refered by name and can be executed any time
- **table** - a colleciton of key-value, will be covered on chap 3, which talks about tables and objects
- **userdata** - complex data structure defined in C
- **thread** - can be used to execute code in parallel

## Finding Types

- Simply use `type(varName)`
- Use can use `#"some string"` or `string.len("some cool string")` to get its length
- This got string coercion just like JS where `10 + "01"` equals `11`
- Concatenate using `..`
- Strings can be `doubled or single` quotted
- `\t` tabs over the current line and also have others `\n`, `\\`, `\"` checkout [https://lua.org/pil/2.4.html](https://lua.org/pil/2.4.html)

## Console Input

- `io.read()` to trigger a terminal value reader

## Scope

- Scopes defines where a program or variable can be used, just like blocks of code in other language JS for example.
- lua programs are executed in chunks
- use `local varName` to define a local variable to a specific chunk or otherwise it will be gloobalno matter in what chunk it lives
- Functions are `named` chunk of code
- We saw the `do/end` chunk

## Functions

- You can define a function with only 3 arguments and pass 10 arguments and the function will only use what it needs, if you pass less then 3 the missing values will basically get nil.
- Use `tostring(someValue)` to transform to string
- `return` on a function must be followed by `end` down below that's why if you need to return before simply wrap it on a `do/end` chunk
- Can return multiple values simply by `return 1, 2, 3` and then `a, b, c = foo()`, if only `a` is defined, it will only take 1 and rest will discarded.

## Operators

- Arithmetic for maths
- Relational operators: returns boolean, like if 5 > 3
- Logical Operators: complext like or/and
- Misc operators: assignement for example falls here and others
- Operators can be unary or binary, needing 1 value or 2 values to operate. The `-` sign can be used to make `7` `-7` or `14 - 7`.

### Arithmetic Operators: +, -, \*, /, ^, %

### Relational Operators: ==, ~=, >, <, >=

### Logical Operators: and, or, not

- Is worth to note that only falsy values are `false` and `nil`, the rest is thruty, this ain't JS for exapmle.

### Misc Operators: =, `..`, `#`

## Control Structure

- `if elseif else`: can or not take parentheses into the condition

## Loops

- we've `while`, `repeat` and `for` loops. we can also use `break` in order to get out of the loop.
- **while** - just in other language, only execute if the condition is true at least once
- **repeat** - just like `do while`, first execute then check. runs at least once
- **for (numeric version)** - `for i = 0, 10, 1, do end`, `1` can be omitted and lua will assume you want to use 1.
