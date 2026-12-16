-- In a blockquote, a paragraph that is one italic span from end to end
-- (written *"..."* in the source) is unwrapped, so the example reads upright.
-- Italics *inside* a sentence (book titles, statistics) are left alone.
local function is_space(el) return el.t == "Space" or el.t == "SoftBreak" end

local function unwrap(para)
  local inl = para.content
  local first, last = 1, #inl
  while first <= last and is_space(inl[first]) do first = first + 1 end
  while last >= first and is_space(inl[last]) do last = last - 1 end
  if first == last and inl[first].t == "Emph" then
    para.content = inl[first].content
  end
  return para
end

function BlockQuote(bq)
  for i, b in ipairs(bq.content) do
    if b.t == "Para" or b.t == "Plain" then bq.content[i] = unwrap(b) end
  end
  return bq
end
