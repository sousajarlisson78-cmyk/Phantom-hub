local BASE="https://raw.githubusercontent.com/sousajarlisson78-cmyk/Phantom-hub/main/"
if _G.SPECTURNE_UNLOAD then pcall(_G.SPECTURNE_UNLOAD) _G.SPECTURNE_UNLOAD=nil end
local P=game:GetService("Players") local LP=P.LocalPlayer local PG=LP:WaitForChild("PlayerGui")
local old=PG:FindFirstChild("SpecKey") if old then old:Destroy() end
local gui=Instance.new("ScreenGui") gui.Name="SpecKey" gui.ResetOnSpawn=false gui.IgnoreGuiInset=true gui.Parent=PG
local bg=Instance.new("Frame") bg.Size=UDim2.new(1,0,1,0) bg.BackgroundColor3=Color3.new(0,0,0) bg.BackgroundTransparency=0.4 bg.Parent=gui
local box=Instance.new("Frame") box.Size=UDim2.new(0,360,0,165) box.Position=UDim2.new(.5,-180,.5,-82) box.BackgroundColor3=Color3.fromRGB(45,45,52) box.Parent=gui Instance.new("UICorner",box).CornerRadius=UDim.new(0,12)
local title=Instance.new("TextLabel") title.Size=UDim2.new(1,-20,0,30) title.Position=UDim2.new(0,10,0,10) title.BackgroundTransparency=1 title.Text="SpecTurne • Key System" title.TextColor3=Color3.new(1,1,1) title.Font=Enum.Font.GothamBold title.TextSize=16 title.Parent=box
local inp=Instance.new("TextBox") inp.Size=UDim2.new(1,-20,0,36) inp.Position=UDim2.new(0,10,0,50) inp.BackgroundColor3=Color3.fromRGB(25,25,30) inp.PlaceholderText="Digite a key..." inp.Text="" inp.TextColor3=Color3.new(1,1,1) inp.Font=Enum.Font.Gotham inp.TextSize=14 inp.Parent=box Instance.new("UICorner",inp).CornerRadius=UDim.new(0,8)
local btn=Instance.new("TextButton") btn.Size=UDim2.new(1,-20,0,36) btn.Position=UDim2.new(0,10,0,100) btn.BackgroundColor3=Color3.fromRGB(78,160,98) btn.Text="Verificar" btn.TextColor3=Color3.new(1,1,1) btn.Font=Enum.Font.GothamBold btn.TextSize=14 btn.Parent=box Instance.new("UICorner",btn).CornerRadius=UDim.new(0,8)
local st=Instance.new("TextLabel") st.Size=UDim2.new(1,-20,0,18) st.Position=UDim2.new(0,10,0,140) st.BackgroundTransparency=1 st.Text="" st.TextColor3=Color3.fromRGB(255,120,120) st.Font=Enum.Font.Gotham st.TextSize=11 st.Parent=box
local function abrir()
 pcall(function() gui:Destroy() end)
 task.spawn(function()
  local ok,err=pcall(function()
   local p1=game:HttpGet(BASE.."SpecturneP1.lua?t="..os.time())
   local p2=game:HttpGet(BASE.."SpecturneP2.lua?t="..os.time())
   if not p1 or not p2 or p1=="" or p2=="" then error("falha ao baixar P1/P2") end
   local fn,le=loadstring(p1.."\n"..p2)
   if not fn then error("syntax: "..tostring(le)) end
   fn()
  end)
  if not ok then
   warn("[SpecTurne] erro:",err)
   st.Text="Erro: "..tostring(err)
  end
 end)
end
btn.MouseButton1Click:Connect(function()
 local k=string.upper(string.gsub(string.gsub(inp.Text,"^%s+",""),"%s+$",""))
 if k=="00SCOP11" then
  st.Text="Key válida! Abrindo..."
  st.TextColor3=Color3.fromRGB(120,240,140)
  task.wait(0.35)
  abrir()
 else
  inp.Text=""
  inp.PlaceholderText="Key inválida"
  st.Text="Key inválida"
 end
end)
