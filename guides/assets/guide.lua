-- Pandoc Lua filter for the course guides.
--
-- Fenced divs in the Markdown sources become labelled boxes:
--   ::: goals      Learning goals
--   ::: keyidea    Key idea
--   ::: case       Running case
--   ::: example    Worked example        (optional title="...")
--   ::: exercise   Exercise              (optional title="...")
--   ::: solution   Solution: <details> in HTML, always open in the print build
--   ::: pitfalls   Common pitfalls
--   ::: reading    Reading
--   ::: note       Note
-- Print build: pandoc -M print=true  (solutions open, used for the PDF).

local labels = {
  goals = "Learning goals",
  keyidea = "Key idea",
  case = "Running case",
  example = "Worked example",
  exercise = "Exercise",
  pitfalls = "Common pitfalls",
  reading = "Reading",
  note = "Note",
}

local is_print = false

local function box(div)
  for cls, label in pairs(labels) do
    if div.classes:includes(cls) then
      local title = div.attributes["title"]
      local text = title and (label .. ": " .. title) or label
      div.attributes["title"] = nil
      div.classes:insert("box")
      local head = pandoc.RawBlock("html", '<p class="box-label">' .. text .. "</p>")
      div.content:insert(1, head)
      return div
    end
  end
  if div.classes:includes("solution") then
    if is_print then
      -- PDF: plain block (details elements do not fragment well across pages)
      local blocks = pandoc.List({ pandoc.RawBlock("html", '<div class="solution"><p class="solution-label">Solution</p>') })
      blocks:extend(div.content)
      blocks:insert(pandoc.RawBlock("html", "</div>"))
      return blocks
    end
    local blocks = pandoc.List({
      pandoc.RawBlock("html", '<details class="solution"><summary>Solution</summary>'),
      pandoc.RawBlock("html", '<div class="solution-body">'),
    })
    blocks:extend(div.content)
    blocks:insert(pandoc.RawBlock("html", "</div></details>"))
    return blocks
  end
  return nil
end

function Pandoc(doc)
  is_print = doc.meta.print == true or pandoc.utils.stringify(doc.meta.print or "") == "true"
  return doc:walk({ Div = box })
end
