local BASE="https://raw.githubusercontent.com/sousajarlisson78-cmyk/Phantom-hub/main/"

if _G.SPECTURNE_UNLOAD then
 pcall(_G.SPECTURNE_UNLOAD)
 _G.SPECTURNE_UNLOAD=nil
end

local P=game:GetService("Players")
local LP=P.LocalPlayer
local PG=LP:WaitForChild("PlayerGui")

local old=PG:FindFirstChild("SpecKey")
if old then old:Destroy() end

local gui=Instance.new("ScreenGui")
gui.Name="SpecKey"
gui.ResetOnSpawn=false
gui.Parent=PG

local bg=Instance.new("Frame")
bg.Size=UDim2.new(1,0,1,0)
bg.BackgroundColor3=Color3.new(0,0,0)
bg.BackgroundTransparency=0.4
bg.Parent=gui

local box=Instance.new("Frame")
box.Size=UDim2.new(0,360,0,150)
box.Position=UDim2.new(.5,-180,.5,-75)
box.BackgroundColor3=Color3.fromRGB(45,45,52)
box.Parent=gui
Instance.new("UICorner",box).CornerRadius=UDim.new(0,12)

local title=Instance.new("TextLabel")
title.Size=UDim2.new(1,-20,0,30)
title.Position=UDim2.new(0,10,0,10)
title.BackgroundTransparency=1
title.Text="SpecTurne • Key System"
title.TextColor3=Color3.new(1,1,1)
title.Font=Enum.Font.GothamBold
title.TextSize=16
title.Parent=box

local inp=Instance.new("TextBox")
inp.Size=UDim2.new(1,-20,0,36)
inp.Position=UDim2.new(0,10,0,50)
inp.BackgroundColor3=Color3.fromRGB(25,25,30)
inp.PlaceholderText="Digite a key..."
inp.Text=""
inp.TextColor3=Color3.new(1,1,1)
inp.Font=Enum.Font.Gotham
inp.TextSize=14
inp.Parent=box
Instance.new("UICorner",inp).CornerRadius=UDim.new(0,8)

local btn=Instance.new("TextButton")
btn.Size=UDim2.new(1,-20,0,36)
btn.Position=UDim2.new(0,10,0,100)
btn.BackgroundColor3=Color3.fromRGB(78,160,98)
btn.Text="Verificar"
btn.TextColor3=Color3.new(1,1,1)
btn.Font=Enum.Font.GothamBold
btn.TextSize=14
btn.Parent=box
Instance.new("UICorner",btn).CornerRadius=UDim.new(0,8)

local function abrir()
 pcall(function() gui:Destroy() end)
 local ok,err=pcall(function()
  local url=BASE.."SpecturneMain1.lua?t="..os.time()
  local src=game:HttpGet(url)
  local fn,le=loadstring(src)
  if not fn then error(le) end
  fn()
 end)
 if not ok then
  warn("[SpecTurne] erro:",err)
 end
end

btn.MouseButton1Click:Connect(function()
 local k=inp.Text
 if k=="00SCOP11" then
  abrir()
 else
  inp.Text=""
  inp.PlaceholderText="Key inválida"
 end
end)
