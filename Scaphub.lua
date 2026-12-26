local B="https://raw.githubusercontent.com/"
  .."sousajarlisson78-cmyk/"
  .."Phantom-hub/main/"

if _G.SPECTURNE_UNLOAD then
  pcall(_G.SPECTURNE_UNLOAD)
  _G.SPECTURNE_UNLOAD=nil
end

local P=game:GetService("Players")
local LP=P.LocalPlayer
local PG=LP:WaitForChild("PlayerGui")

local old=PG:FindFirstChild("SpecKey")
if old then old:Destroy() end

local g=Instance.new("ScreenGui")
g.Name="SpecKey"
g.ResetOnSpawn=false
g.IgnoreGuiInset=true
g.Parent=PG

local bg=Instance.new("Frame")
bg.Size=UDim2.new(1,0,1,0)
bg.BackgroundColor3=Color3.new(0,0,0)
bg.BackgroundTransparency=0.4
bg.Parent=g

local box=Instance.new("Frame")
box.Size=UDim2.new(0,300,0,150)
box.Position=UDim2.new(.5,-150,.5,-75)
box.BackgroundColor3=Color3.fromRGB(45,45,52)
box.Parent=g
Instance.new("UICorner",box).CornerRadius=UDim.new(0,10)

local t=Instance.new("TextLabel")
t.Size=UDim2.new(1,-20,0,30)
t.Position=UDim2.new(0,10,0,10)
t.BackgroundTransparency=1
t.Text="SpecTurne - Key"
t.TextColor3=Color3.new(1,1,1)
t.Font=Enum.Font.GothamBold
t.TextSize=16
t.Parent=box

local inp=Instance.new("TextBox")
inp.Size=UDim2.new(1,-20,0,36)
inp.Position=UDim2.new(0,10,0,48)
inp.BackgroundColor3=Color3.fromRGB(25,25,30)
inp.PlaceholderText="Digite a key..."
inp.Text=""
inp.TextColor3=Color3.new(1,1,1)
inp.Font=Enum.Font.Gotham
inp.TextSize=14
inp.Parent=box
Instance.new("UICorner",inp).CornerRadius=UDim.new(0,6)

local btn=Instance.new("TextButton")
btn.Size=UDim2.new(1,-20,0,36)
btn.Position=UDim2.new(0,10,0,96)
btn.BackgroundColor3=Color3.fromRGB(78,160,98)
btn.Text="Verificar"
btn.TextColor3=Color3.new(1,1,1)
btn.Font=Enum.Font.GothamBold
btn.TextSize=14
btn.Parent=box
Instance.new("UICorner",btn).CornerRadius=UDim.new(0,6)

local st=Instance.new("TextLabel")
st.Size=UDim2.new(1,-20,0,16)
st.Position=UDim2.new(0,10,0,134)
st.BackgroundTransparency=1
st.Text=""
st.TextColor3=Color3.fromRGB(255,120,120)
st.Font=Enum.Font.Gotham
st.TextSize=10
st.Parent=box

local function abrir()
  pcall(function() g:Destroy() end)
  task.spawn(function()
    local ok,err=pcall(function()
      local u1=B.."SpecturneP1.lua?t="..os.time()
      local u2=B.."SpecturneP2.lua?t="..os.time()
      local s1=game:HttpGet(u1)
      local s2=game:HttpGet(u2)
      if not s1 or s1=="" then
        error("P1 vazio")
      end
      if not s2 or s2=="" then
        error("P2 vazio")
      end
      local fn,le=loadstring(s1.."\n"..s2)
      if not fn then
        error(le)
      end
      fn()
    end)
    if not ok then
      warn("[SpecTurne]",err)
      st.Text="Erro: "..tostring(err)
    end
  end)
end

btn.MouseButton1Click:Connect(function()
  local k=string.upper(inp.Text)
  k=string.gsub(k,"^%s+","")
  k=string.gsub(k,"%s+$","")
  if k=="00SCOP11" then
    st.Text="Key valida! Abrindo..."
    st.TextColor3=Color3.fromRGB(120,240,140)
    task.wait(0.3)
    abrir()
  else
    inp.Text=""
    inp.PlaceholderText="Key invalida"
    st.Text="Key invalida"
  end
end)
