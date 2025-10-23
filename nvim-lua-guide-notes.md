# From :help lua-guide

- The Vim API inherited from Ex-comamnds and builtin-functions as well as user-functions, are accessed through `vim.cmd()` and `vim.fn`
- The Nvim API written in C for use in remote plugins can be accessed through `vim.api`
- Nvim API functions always requires all arguments to be passed even if lua allows omitting arguments
- Vim API functions can use 0-based indexing even if Lua arraya are 1-indexed by default
- You can map Lua functions directly through `nvim_create_autocmd()`

## Using Lua

- `:lua print("Hello!")` - run lua
- `:lua =package` - to print varialbe or a table
- `:source ~/programs/baz/myluafile.lua` - to run lua file
- To run lua code inside `.vim` files:
    ```vim
    lua << EOF
        local tbl = {1, 2, 3}
        for k, v in ipairs(tbl) do
            print(v)
        end
    EOF
    ```

## Using Lua files on startup

- Nvim supports both `init.vim` and `init.lua` confiugrations which will be automatically executed
- `:echo stdpath('config')` - to where is your config path
- `plugin/` - define lua files to be loaded automatically at startup also in your `'runtimepath'`:
  then on your Lua file: `require("myluaplugin.file")`
- Requiring nonexistent modules or with errors will aborts the script execution, you can use `pcall()` to catch errors:
    ```lua
    local ok, mymod = pcall(require, 'module_with_error')
    if not ok then
        print("Module x had an error")
    else
        mymod.func()
    end
    ```
- When a module is loaded it is cached in order to load it again:
    ```lua
    package.loaded['myluamodule'] = nil
    rqeuire('myluamodule')
    ```

## Using Vim commands and functions from Lua

All Vim commands and functions are accessible from Lua.

### Vim Commands

- To run a Vim Command from lua:

    ```lua
    vim.cmd("colorscheme habamax")
    ```

- Special characters needs to be escaped with backslashes:
    ```lua
    vim.cmd("%s/\\Vfoo/bar/g")
    ```
- An alternative is to use literal string delimited by double brackets [[]]:
    ```lua
    vim.cmd("[[%s/\Vfoo/bar/g]]")
    ```
- Another benefit of using literal strings is being able to pass multiple lines of commands:
    ```lua
    vim.cmd([[
        highlight Error guibg=red
        highlight link Warning Error
    ]])
    ```
- If wants to build your Vim command programatically, the code above is useful (each line relates to examples above):
    ```lua
    vim.cmd.colorscheme("habamax")
    vim.cmd.highlight({ "Error", "guibg=red" })
    vim.cmd.highlight({ "link", "Warning", "Error" })
    ```

### Vim Functions

Use `vim.fn` to call Vimscript functions from Lua. the data types between Lua and Vimscript are automatically converted
