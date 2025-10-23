# 3. Tables and Objects

- Tables are key-value pairs, if keys are numbers it is array if not it is dictinoary.
- Anything but `nil` can be a key, everything including `nil` can be value.
- The only data structure it offers are `tables`, but is powerful and can be used to build other data types such as `objects`, `lists`, `queues` and so on.
- Tables can be used to extended lua with a class system, or even mixin system, which is an alternative to class-based composition.
- Can create matrix by using a `table` as key or value of another table `table`
- Tables are stored by reference just like objects in JS, if you assign the tables' value to some variable and later on change it, it will change for all.
- To have an array, index the table only with numbers
- Arrays are 1 based and not zero-bases as in most of programming languages
- Using the length `#` operator to find the length of the array is unreliable, because if it is sparsed this will only count the valid values until the first nil value is found. e.g: 1, 2, nil, 4, 5. `#` will return `2` instead of 5 or at least 4.
- Supports matrix by creating table of table.

## Iterating

### pairs: which is for table

- gives access to key and value, just like Object.entries in js
- goes randomly as far as a can know

### ipairs: which is for array

- gives access to the index and value

## Closures

- Just as in another language make the returned function created on the first called function (chunk)
- We can build custom iterators

## Meta Tabels

- Used to modify the behavior of tables, `setmetatable(table, meta)`.
- You can even self assign table itself as metatable only add for example the `__add` method, `setmetatable(table, table)`.
- `getmetatable` gets the metatable as it states
- `__index(table, key)`, serves to modify the indexing return value of a table
- `__newindex(table, key)`, servers to modify the assignment of a new index of a table, if `table` have no prop being set then lua will check if there is `__newindex` on the metatable

### rawget and rawset

- even with `__index` and `__newindex`, values in that table can still be set directly.
- `rawget(table, key)`
- `rawset(table, key, value)`

### \_\_call: let's make a table into a function, called functables, and functor on other languages

### Operators in Meta tables

- \_\_add
- \_\_sub
- \_\_mul
- \_\_div
- \_\_mod
- \_\_pow
- \_\_eq
- \_lt
- \_\_le
- \_\_tostring - receives only the table trying to be converted to string
- \_\_len - receives only the table trying to get the length
- \_\_concat - the 2 tables trying to be concatenated

### Classes

- Lua does not have this natively, but with table we can built a class system just like.

### The : Operator

- Colon operator assgins the table as the first parameter when it calls a function
- It works just like this keyword on javascript

### Tables inside of objects

- There is also the refence problem which must be fixed by making sure that each instance must have it's only unique table that inherited from the class.
- Solution pass the values of the table to the new object before the `setmetatable` and `__index`.

### Single Inheratence

- Let's a child class inherit from one single Class. just `Dog = Animal.new()` and instanciate dog, you can also override values and methods.
