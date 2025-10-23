-- table = {}
-- print(type(table))
-- table.name = "Uanela"
-- print(table.name)
-- table.spouse = "Sheuzia"
-- print(table.spouse)
-- table['son'] = "Miracle"
-- print(table['son'])
-- table[0] = "First thing"
-- print(table[1])

-- Table Constructor
-- colors = {
--   red = "#ff0000",
--   green = "#00ff00",
--   blue = "#0000ff", -- each key will be assumed to be string
--   [7] = "Siuuu" -- can be used non-strint inside the constructor if brace notation is there
-- }
-- print(#colors) -- 0 because it have no length

-- for key, value in pairs(colors) do
--   print("key is " .. key .. " and value is " .. value )
-- end

-- -- Arrays
-- array = {}

-- for i = 0, 10 do
--   array[i] = i
-- end

-- print(#array)

-- -- Array Constructor
-- newArray = { "monday", "tuesday", "wednesday" }
-- print(newArray[2])

-- for i, value in ipairs(newArray) do
--   print("index is " .. i .. " and value is " .. value)
-- end

-- function first()
--   local counter = 0
--   return function ()
--     counter = counter + 1
--     return counter
--   end
-- end

-- second = first()
-- print(second())
-- print(second())
-- print(second())

-- days = { "monday", "tuesday", "wednesday", "thursday" }
-- function walk(array)
--   local index = 0
--   return function()
--     index = index + 1
--     return array[index]
--   end
-- end

-- for day in walk(days) do
--   print (day)
-- end
--
-- Meta Tables
-- meta = {
--   __index = function(table, key)
--     print('on index', key)
--     if key == "hello" then
--       return "inline world"
--     end
--     return nil
--   end,
--   __newindex = function(table, key, value)
--     meta[key] = value
--   end,
--   __call = function(table, val1, val2)
--     return "Hello, from functor: " .. (val1 + val2)
--   end
-- }

-- meta.__add = function(left, right)
--   return left.value + right -- left is assumed to be a table
-- end

-- container = {
--   value = 5
-- }

-- setmetatable(container, meta)
-- print(container + 4)
-- print(rawget(container, "hello"))
-- container.siuuu = 10
-- print(meta.siuuu)

-- -- RAWSET AND RAWGET
-- rawset(container, "jesus", "Is The King")
-- print(meta.jesus)
-- print(container.jesus)
-- container.theLordJesus = "Is the greatest of all time"
-- print(meta.theLordJesus)
-- print(container.value)
-- setmetatable(meta, meta)
-- print(meta(10, 20))

-- CLASSES
-- Enemy = {}
-- Enemy.health = 200
-- Enemy.attack = 4
-- Enemy.defense = 20

-- Enemy.new = function(self, object)
--   object = object or {} -- Use provided table, or create new one
--   setmetatable(object, self) -- Assign meta table
--   self.__index = self
--   return object
-- end

-- grunt = Enemy.new(Enemy)
-- miniBoss = Enemy.new(Enemy)
-- boss = Enemy.new(Enemy, { health = 500, defense = 100 })

-- grunt.health = 50
-- print(grunt.health)
-- print(Enemy.health)

-- Enemy.hit = function(self, damage)
--   damage = damage - self.defense
--   print(damage)
--   if damage < 0 then
--     damage = 0
--   end
--   self.health = self.health - damage
-- end

-- -- Enemy.hit(grunt, 30)
-- grunt:hit(50)
-- print(grunt.health)
--
-- TABLES INSIDE OF OBJECTS
Character = {
  alive = true
}

Character.position = {
  x = 10, y = 30, z = 50
}

function deep_assign(source, target, seen)
  seen = seen or {}
  if seen[source] then
    target = seen[source]
    return
  end
  seen[source] = target

  for key, value in pairs(source) do
    if type(value) == 'table' then
      target[key] = {}
      deep_assign(value, target[key], seen)
    else
      target[key] = value
    end
  end
end

Character.new = function(self, obj)
  obj = obj or {}
  deep_assign(self, obj)
  setmetatable(obj, self)
  self.__index = self
  return obj
end

player1 = Character:new()
player2 = Character:new()

player1.position.x = 250
print(player1.position.x)
print(player2.position.x)


