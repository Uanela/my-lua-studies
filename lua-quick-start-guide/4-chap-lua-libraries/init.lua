-- -- Explicitly variables
-- _G.declared = {}
-- setmetatable(_G, _G)

-- _G.declare = function(key, value)
--   _G.declared[key] = true
-- end

-- _G.__index = function(table, key)
--   if not _G.declared[key] then
--     print("Cannot read undeclared variable: " .. key)
--     return nil
--   end
--   return rawget(table, key)
-- end

-- _G.__newindex = function(table, key, value)
--   if not _G.declared[key] then
--     print ("Can't write undeclared variable: " .. key)
--   else
--     rawset(table, key, value)
--   end
-- end

-- declare("name")
-- name = "Uanela Como"

-- ENVIRONMENTS
-- function SayHelloCustomEnv()
--   local _ENV = { print = print }
--   local foo = "hello"
--   local bar = "world"
--   print(foo .. " " .. bar)
-- end

-- -- foo and bar are not in _G
-- SayHelloCustomEnv();
-- print(foo)
-- print(bar)

-- MATHS
-- just some basic things bro
--
-- File IO
local file = io.open("./love-letter.md", "r")

-- file:write("I Love You My Darling\n")
-- file:write("With Love. Docinho de PC")
file:read(11)
local name = file:read(7)

file:read("*l")
file:read(11)

local signature = file:read("*l")

file:read(11)
local written_in = file:read("*n")

print("Letter written for " .. name .. " by " .. signature .. " on the year of " .. written_in)
