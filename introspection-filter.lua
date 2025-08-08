-- File: tests/introspection-filter.lua
-- This filter inspects the fields of a Para object.

print('DEBUG: Introspection filter is starting.')

local function introspect_block(block)
  print('--- INTROSPECTING BLOCK ---')
  print('Block type reported as: [' .. block.t .. ']')

  print('Available fields in this block object:')
  -- Iterate through all key-value pairs in the block object
  for key, value in pairs(block) do
    -- We print the key (the field name) and the Lua type of its value
    print('  - Key: [' .. key .. '], Value Type: [' .. type(value) .. ']')
  end
  print('--- END INTROSPECTION ---')

  return block
end

function Para(p)
  return introspect_block(p)
end