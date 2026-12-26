local B="https://raw.githubusercontent.com/sousajarlisson78-cmyk/Phantom-hub/main/"
local a=game:HttpGet(B.."SpecA.lua?t="..os.time())
local b=game:HttpGet(B.."SpecB.lua?t="..os.time())
loadstring(a.."\n"..b)()
