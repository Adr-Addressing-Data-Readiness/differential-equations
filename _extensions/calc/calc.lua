-- Usage: {{< calc tool="slope" f="y^2" win="0,2,-1,5" ic="0,1" title="Blow-up" >}}
-- Add src="my-file.html" to use a calculator other than base.html.
local function enc(s)
  return (s:gsub("[^%w%-%._~,:]", function(c) return string.format("%%%02X", string.byte(c)) end))
end
return {
  ["calc"] = function(args, kwargs)
    local q, title, src = {"embed=1"}, "Calculator", "base.html"
    for k, v in pairs(kwargs) do
      local s = pandoc.utils.stringify(v)
      if k == "title" then title = s elseif k == "src" then src = s
      elseif s ~= "" then table.insert(q, k .. "=" .. enc(s)) end
    end
    table.sort(q)
    local base = (quarto.project.offset or ".") .. "/calculators/" .. src
    return pandoc.RawBlock("html", '<iframe class="calc" sandbox="allow-scripts" loading="lazy" title="' ..
      title:gsub('"', "&quot;") .. '" src="' .. base .. "#" .. table.concat(q, "&amp;") .. '"></iframe>')
  end
}
