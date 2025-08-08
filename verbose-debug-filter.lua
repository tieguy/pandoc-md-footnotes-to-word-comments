-- File: tests/verbose-debug-filter.lua
-- This version is safer and will not crash on blocks without inlines.

print('DEBUG: Safer verbose filter is starting.')

local function process_block_verbosely(block)
  -- First, and most importantly, check if inlines exists.
  if not block.inlines then
    print('DEBUG: -> SKIPPING a block of type [' .. block.t .. '] because it has no "inlines" field.')
    return block
  end

  print('DEBUG: -> Processing a block of type ['.. block.t ..'] with ' .. #block.inlines .. ' inline elements...')

  -- Loop through every element in the paragraph
  for i = 1, #block.inlines do
    local el = block.inlines[i]

    if el.t then
      print('DEBUG: --> Found element of type: [' .. el.t .. ']')
    else
      print('DEBUG: --> Found an element with no type field.')
    end
  end

  -- This filter does not change the document at all.
  return block
end

function Para(p)
  return process_block_verbosely(p)
end