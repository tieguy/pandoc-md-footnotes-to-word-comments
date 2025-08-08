-- File: pandoc/note-to-word-comment.lua
-- Final version with extra-defensive checks for content fields.

local function attach_note_to_previous_word(block)
  -- Use .content for the list of inline elements
  if not block.content or #block.content == 0 then
    return block
  end

  local new_content = {}

  for i = 1, #block.content do
    local current_el = block.content[i]

    -- Use .tag for the element's type
    if current_el.tag == "Note" then
      local comment_text = pandoc.utils.stringify(current_el.content)
      local attached = false

      for j = #new_content, 1, -1 do
        local target_el = new_content[j]

        -- THE FIX: Add an explicit check for `target_el.content` before using it.
        -- This prevents errors when the target is a Space or other contentless element.
        if target_el.tag == "Str" and target_el.content and target_el.content:match("%S") then
          local text = target_el.content
          local start_pos, end_pos = text:find("%S+$")

          if start_pos then
            local before_word = text:sub(1, start_pos - 1)
            local last_word = text:sub(start_pos, end_pos)

            new_content[j] = pandoc.Str(before_word)
            table.insert(new_content, pandoc.Span({pandoc.Str(last_word)}, {comment = comment_text}))
            attached = true
            break
          end
        end
      end

      if not attached then
        table.insert(new_content, pandoc.Span({pandoc.Str('')}, {comment = comment_text}))
      end

    else
      table.insert(new_content, current_el)
    end
  end

  block.content = new_content
  return block
end

function Para(p)
  return attach_note_to_previous_word(p)
end

function Plain(p)
  return attach_note_to_previous_word(p)
end