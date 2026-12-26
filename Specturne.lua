-- specturne.lua — SpecTurne Key System + Main (completo)
-- Loader: loadstring(game:HttpGet("https://raw.githubusercontent.com/SEU_USER/SEU_REPO/main/specturne.lua"))()

local CONFIG={
 KEY_LIST_URL="https://raw.githubusercontent.com/SEU_USER/SEU_REPO/main/keys.txt",
}

if _G.SPECTURNE_UNLOAD then
 pcall(_G.SPECTURNE_UNLOAD)
 _G.SPECTURNE_UNLOAD=nil
end

local function httpGet(url)
 local ok,res=pcall(function()
  if game.HttpGet then return game:HttpGet(url) end
  if syn and syn.request then
   local r=syn.request({Url=url,Method="GET"})
   return r.Body
  end
  if request then
   local r=request({Url=url,Method="GET"})
   return r.Body
  end
  return nil
 end)
 if ok then return res end
 return nil
end

local function saveKey(key)
 pcall(function()
  if writefile then writefile("specturne_key.txt",key) else _G.SPECTURNE_SAVED_KEY=key end
 end)
end

local function loadKey()
 local ok,res=pcall(function()
  if readfile and isfile and isfile("specturne_key.txt") then return readfile("specturne_key.txt") end
  return _G.SPECTURNE_SAVED_KEY
 end)
 if ok and res then return res end
 return nil
end

local LOCAL_KEYS={"00SCOP11","SPEC-TURNE-2025","VIP-SPECTURNE"}

local function validateKey(key)
 if not key or key=="" then return false end
 local trimmed=string.gsub(key,"^%s+","")
 trimmed=string.gsub(trimmed,"%s+$","")
 if trimmed=="" then return false end
 for _,k in ipairs(LOCAL_KEYS) do
  if string.upper(k)==string.upper(trimmed) then return true end
 end
 local list=httpGet(CONFIG.KEY_LIST_URL)
 if not list or list=="" then return false end
 for line in string.gmatch(list.."\n","([^\r\n]+)") do
  local clean=string.gsub(line,"%s+","")
  if clean~="" and string.upper(clean)==string.upper(trimmed) then return true end
 end
 return false
end

local TS=game:GetService("TweenService")
local UIS=game:GetService("UserInputService")
local P=game:GetService("Players")
local LP=P.LocalPlayer
local PG=LP:WaitForChild("PlayerGui")

local oldKeyUI=PG:FindFirstChild("SpecTurneKey")
if oldKeyUI then pcall(function() oldKeyUI:Destroy() end) end

local keyGui=Instance.new("ScreenGui")
keyGui.Name="SpecTurneKey"
keyGui.ResetOnSpawn=false
keyGui.IgnoreGuiInset=true
keyGui.DisplayOrder=9998
keyGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
keyGui.Parent=PG

local keyBG=Instance.new("Frame")
keyBG.Size=UDim2.new(1,0,1,0)
keyBG.BackgroundColor3=Color3.fromRGB(0,0,0)
keyBG.BackgroundTransparency=0.35
keyBG.BorderSizePixel=0
keyBG.Parent=keyGui

local keyShadow=Instance.new("Frame")
keyShadow.Size=UDim2.new(0,478,0,282)
keyShadow.Position=UDim2.new(0.5,-239,0.5,-141)
keyShadow.BackgroundColor3=Color3.fromRGB(0,0,0)
keyShadow.BackgroundTransparency=0.65
keyShadow.BorderSizePixel=0
keyShadow.Parent=keyGui
Instance.new("UICorner",keyShadow).CornerRadius=UDim.new(0,16)

local keyPanel=Instance.new("Frame")
keyPanel.Size=UDim2.new(0,460,0,264)
keyPanel.Position=UDim2.new(0.5,-230,0.5,-132)
keyPanel.BackgroundColor3=Color3.fromRGB(46,46,54)
keyPanel.BorderSizePixel=0
keyPanel.ClipsDescendants=true
keyPanel.Parent=keyGui
Instance.new("UICorner",keyPanel).CornerRadius=UDim.new(0,14)

local kGrad=Instance.new("UIGradient",keyPanel)
kGrad.Color=ColorSequence.new({
 ColorSequenceKeypoint.new(0, Color3.fromRGB(72,72,84)),
 ColorSequenceKeypoint.new(1, Color3.fromRGB(34,34,42)),
})
kGrad.Rotation=105

local kStroke=Instance.new("UIStroke",keyPanel)
kStroke.Color=Color3.fromRGB(255,255,255)
kStroke.Thickness=1.8
kStroke.Transparency=0.15
local kStrokeGrad=Instance.new("UIGradient",kStroke)
kStrokeGrad.Color=ColorSequence.new({
 ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,128)),
 ColorSequenceKeypoint.new(0.25, Color3.fromRGB(168,85,247)),
 ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0,200,255)),
 ColorSequenceKeypoint.new(0.75, Color3.fromRGB(85,255,130)),
 ColorSequenceKeypoint.new(1, Color3.fromRGB(255,60,60)),
})
kStrokeGrad.Rotation=0

task.spawn(function()
 while keyGui and keyGui.Parent do
  task.wait(0.05)
  if kStrokeGrad then kStrokeGrad.Rotation=(kStrokeGrad.Rotation+4)%360 end
 end
end)

local kTitle=Instance.new("TextLabel")
kTitle.Size=UDim2.new(1,-40,0,44)
kTitle.Position=UDim2.new(0,20,0,10)
kTitle.BackgroundTransparency=1
kTitle.Text="SpecTurne  •  Key System"
kTitle.TextColor3=Color3.fromRGB(255,255,255)
kTitle.TextXAlignment=Enum.TextXAlignment.Left
kTitle.Font=Enum.Font.GothamBlack
kTitle.TextSize=22
kTitle.Parent=keyPanel
local kTitleGrad=Instance.new("UIGradient",kTitle)
kTitleGrad.Color=ColorSequence.new({
 ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,128)),
 ColorSequenceKeypoint.new(0.25, Color3.fromRGB(168,85,247)),
 ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0,200,255)),
 ColorSequenceKeypoint.new(0.75, Color3.fromRGB(85,255,130)),
 ColorSequenceKeypoint.new(1, Color3.fromRGB(255,60,60)),
})

local kSub=Instance.new("TextLabel")
kSub.Size=UDim2.new(1,-40,0,18)
kSub.Position=UDim2.new(0,20,0,52)
kSub.BackgroundTransparency=1
kSub.Text="insira sua key para continuar"
kSub.TextColor3=Color3.fromRGB(170,170,182)
kSub.TextXAlignment=Enum.TextXAlignment.Left
kSub.Font=Enum.Font.GothamMedium
kSub.TextSize=11
kSub.Parent=keyPanel

local kLine=Instance.new("Frame")
kLine.Size=UDim2.new(1,-40,0,2)
kLine.Position=UDim2.new(0,20,0,76)
kLine.BackgroundColor3=Color3.fromRGB(255,255,255)
kLine.BorderSizePixel=0
kLine.Parent=keyPanel
local kLineGrad=Instance.new("UIGradient",kLine)
kLineGrad.Color=kStrokeGrad.Color

local kBox=Instance.new("Frame")
kBox.Size=UDim2.new(1,-40,0,42)
kBox.Position=UDim2.new(0,20,0,96)
kBox.BackgroundColor3=Color3.fromRGB(26,26,32)
kBox.BorderSizePixel=0
kBox.Parent=keyPanel
Instance.new("UICorner",kBox).CornerRadius=UDim.new(0,9)
local kBoxStroke=Instance.new("UIStroke",kBox)
kBoxStroke.Color=Color3.fromRGB(255,255,255)
kBoxStroke.Thickness=1
kBoxStroke.Transparency=0.82

local kInput=Instance.new("TextBox")
kInput.Size=UDim2.new(1,-20,1,0)
kInput.Position=UDim2.new(0,14,0,0)
kInput.BackgroundTransparency=1
kInput.PlaceholderText="Digite sua key aqui..."
kInput.PlaceholderColor3=Color3.fromRGB(120,120,132)
kInput.Text=""
kInput.TextColor3=Color3.fromRGB(245,245,250)
kInput.Font=Enum.Font.GothamMedium
kInput.TextSize=14
kInput.TextXAlignment=Enum.TextXAlignment.Left
kInput.ClearTextOnFocus=false
kInput.Parent=kBox

local kStatus=Instance.new("TextLabel")
kStatus.Size=UDim2.new(1,-40,0,20)
kStatus.Position=UDim2.new(0,20,0,144)
kStatus.BackgroundTransparency=1
kStatus.Text=""
kStatus.TextColor3=Color3.fromRGB(255,110,110)
kStatus.TextXAlignment=Enum.TextXAlignment.Left
kStatus.Font=Enum.Font.GothamMedium
kStatus.TextSize=11
kStatus.Parent=keyPanel

local function mkBtn(txt,x,w,bg)
 local b=Instance.new("TextButton")
 b.Size=UDim2.new(0,w,0,40)
 b.Position=UDim2.new(0,x,0,176)
 b.BackgroundColor3=bg or Color3.fromRGB(88,88,98)
 b.BorderSizePixel=0
 b.Text=txt
 b.TextColor3=Color3.fromRGB(245,245,250)
 b.Font=Enum.Font.GothamBold
 b.TextSize=13
 b.AutoButtonColor=false
 b.Parent=keyPanel
 Instance.new("UICorner",b).CornerRadius=UDim.new(0,9)
 local st=Instance.new("UIStroke",b)
 st.Color=Color3.fromRGB(255,255,255)
 st.Thickness=1
 st.Transparency=0.8
 return b,st
end

local btnVerify,stVerify=mkBtn("Verificar",20,196,Color3.fromRGB(78,160,98))
local btnCopy,stCopy=mkBtn("Copiar Key",228,212,Color3.fromRGB(88,88,98))

local function setStatus(msg,color)
 kStatus.Text=msg
 kStatus.TextColor3=color or Color3.fromRGB(255,110,110)
end

local function styleBtn(b,st,hover)
 b.MouseEnter:Connect(function()
  TS:Create(b,TweenInfo.new(0.12),{BackgroundColor3=hover}):Play()
  TS:Create(st,TweenInfo.new(0.12),{Transparency=0.45}):Play()
 end)
 b.MouseLeave:Connect(function()
  local base=b:GetAttribute("base") or Color3.fromRGB(88,88,98)
  TS:Create(b,TweenInfo.new(0.12),{BackgroundColor3=base}):Play()
  TS:Create(st,TweenInfo.new(0.12),{Transparency=0.8}):Play()
 end)
 b:SetAttribute("base",b.BackgroundColor3)
end

styleBtn(btnVerify,stVerify,Color3.fromRGB(98,190,118))
styleBtn(btnCopy,stCopy,Color3.fromRGB(106,106,116))

local opening=false

local function closeKeyAndOpen()
 if opening then return end
 opening=true
 TS:Create(keyShadow,TweenInfo.new(0.3),{BackgroundTransparency=1}):Play()
 TS:Create(keyPanel,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.In),{
  Size=UDim2.new(0,320,0,180),
  Position=UDim2.new(0.5,-160,0.5,-90),
  BackgroundTransparency=1,
 }):Play()
 TS:Create(keyBG,TweenInfo.new(0.3),{BackgroundTransparency=1}):Play()
 task.wait(0.36)
 pcall(function() keyGui:Destroy() end)
 keyGui=nil
 if SpecTurneMain then
  pcall(SpecTurneMain)
 end
end

local function tryVerify()
 local key=kInput.Text
 if not key or key=="" then
  setStatus("Digite uma key antes de verificar.",Color3.fromRGB(255,110,110))
  return
 end
 setStatus("Verificando...",Color3.fromRGB(180,200,255))
 task.spawn(function()
  local ok=validateKey(key)
  if ok then
   setStatus("Key válida! Carregando painel...",Color3.fromRGB(120,240,140))
   saveKey(key)
   task.wait(0.5)
   closeKeyAndOpen()
  else
   setStatus("Key inválida ou expirada.",Color3.fromRGB(255,110,110))
  end
 end)
end

btnVerify.MouseButton1Click:Connect(tryVerify)
kInput.FocusLost:Connect(function(enter)
 if enter then tryVerify() end
end)

btnCopy.MouseButton1Click:Connect(function()
 local key=kInput.Text
 if not key or key=="" then
  setStatus("Nada pra copiar.",Color3.fromRGB(255,200,120))
  return
 end
 local ok=pcall(function()
  if setclipboard then setclipboard(key) end
 end)
 if ok then
  setStatus("Key copiada para a área de transferência.",Color3.fromRGB(120,240,140))
 else
  setStatus("Seu executor não suporta copiar.",Color3.fromRGB(255,200,120))
 end
end)

task.spawn(function()
 local saved=loadKey()
 if saved and saved~="" then
  kInput.Text=saved
  setStatus("Key salva encontrada, verificando...",Color3.fromRGB(180,200,255))
  task.wait(0.3)
  local ok=validateKey(saved)
  if ok then
   setStatus("Key válida! Carregando painel...",Color3.fromRGB(120,240,140))
   task.wait(0.5)
   closeKeyAndOpen()
  else
   setStatus("Key salva inválida. Digite novamente.",Color3.fromRGB(255,110,110))
  end
 end
end)

keyPanel.Size=UDim2.new(0,420,0,240)
keyPanel.Position=UDim2.new(0.5,-210,0.5,-120)
keyPanel.BackgroundTransparency=1
keyShadow.BackgroundTransparency=1
task.delay(0.05,function()
 TS:Create(keyShadow,TweenInfo.new(0.4),{BackgroundTransparency=0.65}):Play()
 TS:Create(keyPanel,TweenInfo.new(0.5,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
  Size=UDim2.new(0,460,0,264),
  Position=UDim2.new(0.5,-230,0.5,-132),
  BackgroundTransparency=0,
 }):Play()
end)

-- ===================== MAIN =====================
function SpecTurneMain()
 local RS=game:GetService("ReplicatedStorage")
 local Lighting=game:GetService("Lighting")
 local RunService=game:GetService("RunService")

 local S={
  AutoBuy=false, Freeze=false, Noclip=false, ESP=false,
  Fly=false, FlySpeed=60,
  AutoBuyAFK=false, AFKRadius=2500,
  AutoPullByName=false,
  AutoRefresh=true,
  Interval=0.15, BuyCooldown=0.3, BuyRange=20,
  FollowStep=0.05, FollowBuyDist=16, FollowBuyEvery=0.22,
  FollowH=3, FollowMax=90, RefreshEvery=2.0,
  StopRadius=14,
  MetaRadius=14,
 }

 local RARITIES={
  {name="Incomum",  color=Color3.fromRGB(95,230,115),  on=true, keys={"incomum","uncommon"}},
  {name="Raro",     color=Color3.fromRGB(70,160,255),  on=true, keys={"raro","rare"}},
  {name="Épico",    color=Color3.fromRGB(180,90,255),  on=true, keys={"épico","epico","epic"}},
  {name="Lendário", color=Color3.fromRGB(255,190,50),  on=true, keys={"lendário","lendario","legendary","lend"}},
  {name="Mítico",   color=Color3.fromRGB(255,65,65),   on=true, keys={"mítico","mitico","mythic"}},
  {name="Secreto",  color=Color3.fromRGB(230,230,240), on=true, keys={"secreto","secret"}},
  {name="Estelar",  color=Color3.fromRGB(255,105,210), on=true, keys={"estelar","stellar"}},
  {name="Comum",    color=Color3.fromRGB(175,175,185), on=true, keys={"comum","common"}},
 }

 local pullNames={}
 local lastUse={}
 local followE=nil
 local freezeCF=nil
 local curTab="Main"
 local alive=true
 local followBaseRot=nil
 local followPrevAutoRotate=nil
 local baseMarkers={}
 local lastMarkerScan=0
 local fpsValue=60
 local fpsFrames=0
 local fpsTimer=os.clock()

 local flyBV=nil
 local flyBF=nil
 local flyHud=nil
 local flyUpHeld=false
 local flyDownHeld=false

 local old=PG:FindFirstChild("SpecTurne")
 if old then pcall(function() old:Destroy() end) end
 local oldHud=PG:FindFirstChild("SpecTurneFlyHud")
 if oldHud then pcall(function() oldHud:Destroy() end) end
 local oldBlur=Lighting:FindFirstChild("SpecTurneBlur")
 if oldBlur then pcall(function() oldBlur:Destroy() end) end

 local gui=Instance.new("ScreenGui")
 gui.Name="SpecTurne"
 gui.ResetOnSpawn=false
 gui.IgnoreGuiInset=true
 gui.DisplayOrder=9999
 gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
 gui.Parent=PG

 local blur=Instance.new("BlurEffect")
 blur.Name="SpecTurneBlur"
 blur.Size=0
 blur.Parent=Lighting

 local RAINBOW=ColorSequence.new({
  ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,128)),
  ColorSequenceKeypoint.new(0.25, Color3.fromRGB(168,85,247)),
  ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0,200,255)),
  ColorSequenceKeypoint.new(0.75, Color3.fromRGB(85,255,130)),
  ColorSequenceKeypoint.new(1, Color3.fromRGB(255,60,60)),
 })

 local function tw(obj, info, goal)
  local ti=TweenInfo.new(info.Time or 0.15,info.Easing or Enum.EasingStyle.Quad,info.Direction or Enum.EasingDirection.Out,info.RepeatCount or 0,info.Reverses or false,info.DelayTime or 0)
  local t=TS:Create(obj,ti,goal)
  t:Play()
  return t
 end

 local function setBlur(on, duration)
  tw(blur,{Time=duration or 0.35},{Size=on and 12 or 0})
 end

 local shadow2=Instance.new("Frame")
 shadow2.Size=UDim2.new(0,678,0,478)
 shadow2.Position=UDim2.new(.5,-339,.5,-229)
 shadow2.BackgroundColor3=Color3.fromRGB(0,0,0)
 shadow2.BackgroundTransparency=0.86
 shadow2.BorderSizePixel=0
 shadow2.Parent=gui
 Instance.new("UICorner",shadow2).CornerRadius=UDim.new(0,20)

 local shadow=Instance.new("Frame")
 shadow.Size=UDim2.new(0,662,0,462)
 shadow.Position=UDim2.new(.5,-331,.5,-223)
 shadow.BackgroundColor3=Color3.fromRGB(0,0,0)
 shadow.BackgroundTransparency=0.68
 shadow.BorderSizePixel=0
 shadow.Parent=gui
 Instance.new("UICorner",shadow).CornerRadius=UDim.new(0,15)

 local root=Instance.new("Frame")
 root.Size=UDim2.new(0,650,0,450)
 root.Position=UDim2.new(.5,-325,.5,-225)
 root.BackgroundColor3=Color3.fromRGB(50,50,57)
 root.BorderSizePixel=0
 root.Active=true
 root.ClipsDescendants=true
 root.Parent=gui
 Instance.new("UICorner",root).CornerRadius=UDim.new(0,12)

 local bgGrad=Instance.new("UIGradient",root)
 bgGrad.Color=ColorSequence.new({
  ColorSequenceKeypoint.new(0, Color3.fromRGB(78,78,88)),
  ColorSequenceKeypoint.new(0.45, Color3.fromRGB(54,54,61)),
  ColorSequenceKeypoint.new(1, Color3.fromRGB(36,36,42)),
 })
 bgGrad.Rotation=105

 local gridLineLayer=Instance.new("Frame")
 gridLineLayer.Size=UDim2.new(1,0,1,0)
 gridLineLayer.BackgroundTransparency=1
 gridLineLayer.ClipsDescendants=true
 gridLineLayer.Parent=root
 for i=1,26 do
  local v=Instance.new("Frame")
  v.Size=UDim2.new(0,1,1,0)
  v.Position=UDim2.new(0,i*26,0,0)
  v.BackgroundColor3=Color3.fromRGB(255,255,255)
  v.BackgroundTransparency=0.97
  v.BorderSizePixel=0
  v.Parent=gridLineLayer
 end
 for i=1,18 do
  local h=Instance.new("Frame")
  h.Size=UDim2.new(1,0,0,1)
  h.Position=UDim2.new(0,0,0,i*26)
  h.BackgroundColor3=Color3.fromRGB(255,255,255)
  h.BackgroundTransparency=0.97
  h.BorderSizePixel=0
  h.Parent=gridLineLayer
 end

 local sheen=Instance.new("Frame")
 sheen.Size=UDim2.new(1.4,0,1.4,0)
 sheen.Position=UDim2.new(-0.2,0,-0.4,0)
 sheen.BackgroundColor3=Color3.fromRGB(255,255,255)
 sheen.BackgroundTransparency=0.93
 sheen.BorderSizePixel=0
 sheen.Rotation=-18
 sheen.Parent=root

 local light=Instance.new("ImageLabel")
 light.Size=UDim2.new(0,360,0,360)
 light.BackgroundTransparency=1
 light.Image="rbxasset://textures/ui/Glow.png"
 light.ImageColor3=Color3.fromRGB(190,170,255)
 light.ImageTransparency=0.9
 light.AnchorPoint=Vector2.new(0.5,0.5)
 light.Position=UDim2.new(0.5,0,0.5,0)
 light.Parent=root

 local rootStroke=Instance.new("UIStroke",root)
 rootStroke.Color=Color3.fromRGB(255,255,255)
 rootStroke.Thickness=1.8
 rootStroke.Transparency=0.1
 local rootGrad=Instance.new("UIGradient",rootStroke)
 rootGrad.Color=RAINBOW
 rootGrad.Rotation=0

 task.spawn(function()
  while alive do
   task.wait(0.05)
   if rootGrad then rootGrad.Rotation=(rootGrad.Rotation+4)%360 end
  end
 end)

 local hi=Instance.new("Frame")
 hi.Size=UDim2.new(1,-28,0,1)
 hi.Position=UDim2.new(0,14,0,1)
 hi.BackgroundColor3=Color3.fromRGB(255,255,255)
 hi.BackgroundTransparency=0.72
 hi.BorderSizePixel=0
 hi.Parent=root

 local avWrap=Instance.new("Frame")
 avWrap.Size=UDim2.new(0,42,0,42)
 avWrap.Position=UDim2.new(0,18,0,10)
 avWrap.BackgroundColor3=Color3.fromRGB(28,28,34)
 avWrap.BorderSizePixel=0
 avWrap.Parent=root
 Instance.new("UICorner",avWrap).CornerRadius=UDim.new(0,21)

 local avStroke=Instance.new("UIStroke",avWrap)
 avStroke.Color=Color3.fromRGB(255,255,255)
 avStroke.Thickness=2
 local avGrad=Instance.new("UIGradient",avStroke)
 avGrad.Color=RAINBOW
 avGrad.Rotation=0

 task.spawn(function()
  while alive do
   task.wait(0.04)
   if avGrad then avGrad.Rotation=(avGrad.Rotation-5)%360 end
  end
 end)

 local avatar=Instance.new("ImageLabel")
 avatar.Size=UDim2.new(1,-8,1,-8)
 avatar.Position=UDim2.new(0,4,0,4)
 avatar.BackgroundTransparency=1
 avatar.BorderSizePixel=0
 avatar.Parent=avWrap
 Instance.new("UICorner",avatar).CornerRadius=UDim.new(0,21)

 task.spawn(function()
  local ok,content=pcall(function() return P:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100) end)
  if ok and content then avatar.Image=content end
 end)

 local T=Instance.new("TextLabel")
 T.Size=UDim2.new(0,240,0,38)
 T.Position=UDim2.new(0,72,0,8)
 T.BackgroundTransparency=1
 T.Text="SpecTurne"
 T.TextColor3=Color3.fromRGB(255,255,255)
 T.TextXAlignment=Enum.TextXAlignment.Left
 T.Font=Enum.Font.GothamBlack
 T.TextSize=21
 T.Parent=root
 local TGrad=Instance.new("UIGradient",T)
 TGrad.Color=RAINBOW

 local sub=Instance.new("TextLabel")
 sub.Size=UDim2.new(0,240,0,14)
 sub.Position=UDim2.new(0,72,0,34)
 sub.BackgroundTransparency=1
 sub.Text="SUPREME EDITION  •  v8"
 sub.TextColor3=Color3.fromRGB(170,170,182)
 sub.TextXAlignment=Enum.TextXAlignment.Left
 sub.Font=Enum.Font.GothamMedium
 sub.TextSize=10
 sub.Parent=root

 local CL=Instance.new("TextButton")
 CL.Size=UDim2.new(0,32,0,32)
 CL.Position=UDim2.new(1,-48,0,15)
 CL.BackgroundColor3=Color3.fromRGB(64,64,72)
 CL.BorderSizePixel=0
 CL.Text="x"
 CL.TextColor3=Color3.fromRGB(220,220,225)
 CL.Font=Enum.Font.GothamBold
 CL.TextSize=15
 CL.AutoButtonColor=false
 CL.Parent=root
 Instance.new("UICorner",CL).CornerRadius=UDim.new(0,8)
 local clStroke=Instance.new("UIStroke",CL)
 clStroke.Color=Color3.fromRGB(255,255,255)
 clStroke.Thickness=1
 clStroke.Transparency=0.72

 local function makeRipple(parent)
  parent.ClipsDescendants=true
  parent.MouseButton1Down:Connect(function()
   local p=UIS:GetMouseLocation()
   local abs=parent.AbsolutePosition
   local sz=parent.AbsoluteSize
   local rx=math.clamp(p.X-abs.X,0,sz.X)
   local ry=math.clamp(p.Y-abs.Y,0,sz.Y)
   local r=Instance.new("Frame")
   r.AnchorPoint=Vector2.new(0.5,0.5)
   r.Position=UDim2.new(0,rx,0,ry)
   r.Size=UDim2.new(0,0,0,0)
   r.BackgroundColor3=Color3.fromRGB(255,255,255)
   r.BackgroundTransparency=0.75
   r.BorderSizePixel=0
   r.ZIndex=parent.ZIndex+1
   r.Parent=parent
   Instance.new("UICorner",r).CornerRadius=UDim.new(1,0)
   local goal=math.max(sz.X,sz.Y)*1.4
   local t1=TS:Create(r,TweenInfo.new(0.42,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.new(0,goal,0,goal),BackgroundTransparency=1})
   t1:Play()
   t1.Completed:Connect(function() r:Destroy() end)
  end)
 end

 CL.MouseEnter:Connect(function()
  tw(CL,{Time=0.14},{BackgroundColor3=Color3.fromRGB(190,62,74
