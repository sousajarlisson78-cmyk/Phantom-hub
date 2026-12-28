-- SpecTurne — Key System + Panel (completo, compacto)
if _G.SPECTURNE_UNLOAD then pcall(_G.SPECTURNE_UNLOAD) _G.SPECTURNE_UNLOAD=nil end
local TS=game:GetService("TweenService")
local UIS=game:GetService("UserInputService")
local P=game:GetService("Players")
local LP=P.LocalPlayer
local PG=LP:WaitForChild("PlayerGui")
local L=game:GetService("Lighting")
local RB=ColorSequence.new({
 ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,128)),
 ColorSequenceKeypoint.new(0.25,Color3.fromRGB(168,85,247)),
 ColorSequenceKeypoint.new(0.5,Color3.fromRGB(0,200,255)),
 ColorSequenceKeypoint.new(0.75,Color3.fromRGB(85,255,130)),
 ColorSequenceKeypoint.new(1,Color3.fromRGB(255,60,60)),
})
local LOCAL_KEYS={"00SCOP11","SPEC-TURNE-2025","VIP-SPECTURNE"}
local function validKey(k)
 if not k or k=="" then return false end
 local t=string.gsub(string.gsub(k,"^%s+",""),"%s+$","")
 for _,v in ipairs(LOCAL_KEYS) do if string.upper(v)==string.upper(t) then return true end end
 return false
end
local function saveKey(k) pcall(function() if writefile then writefile("specturne_key.txt",k) end end) _G.SPECTURNE_KEY=k end
local function loadKey()
 local ok,r=pcall(function() if readfile and isfile and isfile("specturne_key.txt") then return readfile("specturne_key.txt") end end)
 if ok and r then return r end return _G.SPECTURNE_KEY
end
local function ripple(p)
 p.ClipsDescendants=true
 p.MouseButton1Down:Connect(function()
  local m=UIS:GetMouseLocation() local a=p.AbsolutePosition local s=p.AbsoluteSize
  local r=Instance.new("Frame") r.AnchorPoint=Vector2.new(.5,.5)
  r.Position=UDim2.new(0,math.clamp(m.X-a.X,0,s.X),0,math.clamp(m.Y-a.Y,0,s.Y))
  r.Size=UDim2.new(0,0,0,0) r.BackgroundColor3=Color3.new(1,1,1) r.BackgroundTransparency=.75
  r.BorderSizePixel=0 r.ZIndex=p.ZIndex+1 r.Parent=p
  Instance.new("UICorner",r).CornerRadius=UDim.new(1,0)
  local g=math.max(s.X,s.Y)*1.4
  local t=TS:Create(r,TweenInfo.new(.42,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.new(0,g,0,g),BackgroundTransparency=1})
  t:Play() t.Completed:Connect(function() r:Destroy() end)
 end)
end

function SpecTurneMain()
 local S={AutoBuy=false,ESP=false,Fly=false,Noclip=false,Freeze=false,AutoBuyAFK=false,FlySpeed=60}
 for _,n in ipairs({"SpecTurne","SpecTurneFlyHud"}) do local o=PG:FindFirstChild(n) if o then pcall(function() o:Destroy() end) end end
 local ob=L:FindFirstChild("SpecTurneBlur") if ob then pcall(function() ob:Destroy() end) end

 local gui=Instance.new("ScreenGui")
 gui.Name="SpecTurne" gui.ResetOnSpawn=false gui.IgnoreGuiInset=true gui.DisplayOrder=9999
 gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling gui.Parent=PG
 local blur=Instance.new("BlurEffect") blur.Name="SpecTurneBlur" blur.Size=0 blur.Parent=L

 local sh2=Instance.new("Frame") sh2.Size=UDim2.new(0,678,0,478) sh2.Position=UDim2.new(.5,-339,.5,-229)
 sh2.BackgroundColor3=Color3.new(0,0,0) sh2.BackgroundTransparency=.86 sh2.BorderSizePixel=0 sh2.Parent=gui
 Instance.new("UICorner",sh2).CornerRadius=UDim.new(0,20)

 local sh=Instance.new("Frame") sh.Size=UDim2.new(0,662,0,462) sh.Position=UDim2.new(.5,-331,.5,-223)
 sh.BackgroundColor3=Color3.new(0,0,0) sh.BackgroundTransparency=.68 sh.BorderSizePixel=0 sh.Parent=gui
 Instance.new("UICorner",sh).CornerRadius=UDim.new(0,15)

 local root=Instance.new("Frame") root.Size=UDim2.new(0,650,0,450) root.Position=UDim2.new(.5,-325,.5,-225)
 root.BackgroundColor3=Color3.fromRGB(50,50,57) root.BorderSizePixel=0 root.Active=true root.ClipsDescendants=true root.Parent=gui
 Instance.new("UICorner",root).CornerRadius=UDim.new(0,12)

 local bg=Instance.new("UIGradient",root)
 bg.Color=ColorSequence.new({
  ColorSequenceKeypoint.new(0,Color3.fromRGB(78,78,88)),
  ColorSequenceKeypoint.new(.45,Color3.fromRGB(54,54,61)),
  ColorSequenceKeypoint.new(1,Color3.fromRGB(36,36,42)),
 })
 bg.Rotation=105

 local grid=Instance.new("Frame") grid.Size=UDim2.new(1,0,1,0) grid.BackgroundTransparency=1 grid.ClipsDescendants=true grid.Parent=root
 for i=1,26 do
  local v=Instance.new("Frame") v.Size=UDim2.new(0,1,1,0) v.Position=UDim2.new(0,i*26,0,0)
  v.BackgroundColor3=Color3.new(1,1,1) v.BackgroundTransparency=.97 v.BorderSizePixel=0 v.Parent=grid
 end
 for i=1,18 do
  local h=Instance.new("Frame") h.Size=UDim2.new(1,0,0,1) h.Position=UDim2.new(0,0,0,i*26)
  h.BackgroundColor3=Color3.new(1,1,1) h.BackgroundTransparency=.97 h.BorderSizePixel=0 h.Parent=grid
 end

 local sheen=Instance.new("Frame") sheen.Size=UDim2.new(1.4,0,1.4,0) sheen.Position=UDim2.new(-.2,0,-.4,0)
 sheen.BackgroundColor3=Color3.new(1,1,1) sheen.BackgroundTransparency=.93 sheen.BorderSizePixel=0 sheen.Rotation=-18 sheen.Parent=root

 local glow=Instance.new("ImageLabel") glow.Size=UDim2.new(0,360,0,360) glow.BackgroundTransparency=1
 glow.Image="rbxasset://textures/ui/Glow.png" glow.ImageColor3=Color3.fromRGB(190,170,255)
 glow.ImageTransparency=.9 glow.AnchorPoint=Vector2.new(.5,.5) glow.Position=UDim2.new(.5,0,.5,0) glow.Parent=root

 local rst=Instance.new("UIStroke",root) rst.Color=Color3.new(1,1,1) rst.Thickness=1.8 rst.Transparency=.1
 local rg=Instance.new("UIGradient",rst) rg.Color=RB

 task.spawn(function() while root.Parent do task.wait(.05) rg.Rotation=(rg.Rotation+4)%360 end end)

 local hi=Instance.new("Frame") hi.Size=UDim2.new(1,-28,0,1) hi.Position=UDim2.new(0,14,0,1)
 hi.BackgroundColor3=Color3.new(1,1,1) hi.BackgroundTransparency=.72 hi.BorderSizePixel=0 hi.Parent=root

 local av=Instance.new("Frame") av.Size=UDim2.new(0,42,0,42) av.Position=UDim2.new(0,18,0,10)
 av.BackgroundColor3=Color3.fromRGB(28,28,34) av.BorderSizePixel=0 av.Parent=root
 Instance.new("UICorner",av).CornerRadius=UDim.new(0,21)
 local avs=Instance.new("UIStroke",av) avs.Color=Color3.new(1,1,1) avs.Thickness=2
 local avg=Instance.new("UIGradient",avs) avg.Color=RB

 task.spawn(function() while root.Parent do task.wait(.04) avg.Rotation=(avg.Rotation-5)%360 end end)

 local img=Instance.new("ImageLabel") img.Size=UDim2.new(1,-8,1,-8) img.Position=UDim2.new(0,4,0,4)
 img.BackgroundTransparency=1 img.BorderSizePixel=0 img.Parent=av
 Instance.new("UICorner",img).CornerRadius=UDim.new(0,21)
 task.spawn(function()
  local ok,c=pcall(function() return P:GetUserThumbnailAsync(LP.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
  if ok and c then img.Image=c end
 end)

 local T=Instance.new("TextLabel") T.Size=UDim2.new(0,240,0,38) T.Position=UDim2.new(0,72,0,8)
 T.BackgroundTransparency=1 T.Text="SpecTurne" T.TextColor3=Color3.new(1,1,1)
 T.TextXAlignment=Enum.TextXAlignment.Left T.Font=Enum.Font.GothamBlack T.TextSize=21 T.Parent=root
 local tg=Instance.new("UIGradient",T) tg.Color=RB

 local sub=Instance.new("TextLabel") sub.Size=UDim2.new(0,240,0,14) sub.Position=UDim2.new(0,72,0,34)
 sub.BackgroundTransparency=1 sub.Text="SUPREME EDITION  •  v8" sub.TextColor3=Color3.fromRGB(170,170,182)
 sub.TextXAlignment=Enum.TextXAlignment.Left sub.Font=Enum.Font.GothamMedium sub.TextSize=10 sub.Parent=root

 local cl=Instance.new("TextButton") cl.Size=UDim2.new(0,32,0,32) cl.Position=UDim2.new(1,-48,0,15)
 cl.BackgroundColor3=Color3.fromRGB(64,64,72) cl.BorderSizePixel=0 cl.Text="x"
 cl.TextColor3=Color3.fromRGB(220,220,225) cl.Font=Enum.Font.GothamBold cl.TextSize=15 cl.AutoButtonColor=false cl.Parent=root
 Instance.new("UICorner",cl).CornerRadius=UDim.new(0,8)
 local cls=Instance.new("UIStroke",cl) cls.Color=Color3.new(1,1,1) cls.Thickness=1 cls.Transparency=.72
 ripple(cl)

 local content=Instance.new("Frame") content.Size=UDim2.new(1,-40,1,-90) content.Position=UDim2.new(0,20,0,70)
 content.BackgroundTransparency=1 content.Parent=root

 local function toggle(name,pos,get,set)
  local row=Instance.new("Frame") row.Size=UDim2.new(1,0,0,36) row.Position=UDim2.new(0,0,0,pos)
  row.BackgroundColor3=Color3.fromRGB(40,40,47) row.BackgroundTransparency=.45 row.BorderSizePixel=0 row.Parent=content
  Instance.new("UICorner",row).CornerRadius=UDim.new(0,8)
  local l=Instance.new("TextLabel") l.Size=UDim2.new(1,-80,1,0) l.Position=UDim2.new(0,12,0,0)
  l.BackgroundTransparency=1 l.Text=name l.TextColor3=Color3.fromRGB(228,228,238)
  l.TextXAlignment=Enum.TextXAlignment.Left l.Font=Enum.Font.GothamMedium l.TextSize=13 l.Parent=row
  local b=Instance.new("TextButton") b.Size=UDim2.new(0,54,0,26) b.Position=UDim2.new(1,-62,.5,-13)
  b.BorderSizePixel=0 b.Text=get() and "ON" or "OFF" b.TextColor3=Color3.fromRGB(245,245,250)
  b.Font=Enum.Font.GothamBold b.TextSize=11 b.AutoButtonColor=false b.Parent=row
  b.BackgroundColor3=get() and Color3.fromRGB(70,180,100) or Color3.fromRGB(70,70,80)
  Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
  local st=Instance.new("UIStroke",b) st.Color=Color3.new(1,1,1) st.Thickness=1 st.Transparency=.75
  ripple(b)
  local function rf() local on=get() b.Text=on and "ON" or "OFF"
   b.BackgroundColor3=on and Color3.fromRGB(70,180,100) or Color3.fromRGB(70,70,80) end
  b.MouseButton1Click:Connect(function() set(not get()) rf() end)
  b.Activated:Connect(function() set(not get()) rf() end)
 end

 toggle("AutoBuy",0,function() return S.AutoBuy end,function(v) S.AutoBuy=v end)
 toggle("ESP",40,function() return S.ESP end,function(v) S.ESP=v end)
 toggle("Fly",80,function() return S.Fly end,function(v) S.Fly=v end)
 toggle("Noclip",120,function() return S.Noclip end,function(v) S.Noclip=v end)
 toggle("Freeze",160,function() return S.Freeze end,function(v) S.Freeze=v end)
 toggle("AutoBuyAFK",200,function() return S.AutoBuyAFK end,function(v) S.AutoBuyAFK=v end)

 cl.MouseButton1Click:Connect(function() gui:Destroy() blur:Destroy() end)

 local flyBV=nil
 local flyHud=nil
 local flyUp,flyDown=false,false

 local function ensureHud()
  if flyHud and flyHud.Parent then return end
  flyHud=Instance.new("ScreenGui") flyHud.Name="SpecTurneFlyHud" flyHud.ResetOnSpawn=false
  flyHud.IgnoreGuiInset=true flyHud.DisplayOrder=10000 flyHud.Parent=PG
  local function mk(txt,x,set)
   local b=Instance.new("TextButton") b.Size=UDim2.new(0,54,0,54) b.Position=UDim2.new(1,x,1,-140)
   b.BackgroundColor3=Color3.fromRGB(50,50,58) b.BackgroundTransparency=.2 b.BorderSizePixel=0
   b.Text=txt b.TextColor3=Color3.fromRGB(245,245,250) b.Font=Enum.Font.GothamBlack b.TextSize=20
   b.AutoButtonColor=false b.Parent=flyHud
   Instance.new("UICorner",b).CornerRadius=UDim.new(0,14)
   local st=Instance.new("UIStroke",b) st.Color=Color3.new(1,1,1) st.Thickness=1 st.Transparency=.6
   b.MouseButton1Down:Connect(function() set(true) end)
   b.MouseButton1Up:Connect(function() set(false) end)
   b.MouseLeave:Connect(function() set(false) end)
  end
  mk("▲",-150,function(v) flyUp=v end)
  mk("▼",-76,function(v) flyDown=v end)
 end

 local function destroyHud()
  if flyHud then pcall(function() flyHud:Destroy() end) flyHud=nil end
  flyUp=false flyDown=false
 end

 task.spawn(function()
  while root.Parent do
   task.wait(.05)
   local char=LP.Character
   local hrp=char and char:FindFirstChild("HumanoidRootPart")
   local hum=char and char:FindFirstChildOfClass("Humanoid")
   if hrp then
    if S.Noclip then for _,v in ipairs(char:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide=false end end end
    hrp.Anchored=S.Freeze
    if S.Fly then
     ensureHud()
     if not flyBV then flyBV=Instance.new("BodyVelocity") flyBV.MaxForce=Vector3.new(1e5,1e5,1e5) flyBV.Velocity=Vector3.zero flyBV.Parent=hrp end
     local cam=workspace.CurrentCamera local d=Vector3.zero
     if hum and hum.MoveDirection.Magnitude>0.05 then d=d+hum.MoveDirection
     else
      if UIS:IsKeyDown(Enum.KeyCode.W) then d=d+cam.CFrame.LookVector end
      if UIS:IsKeyDown(Enum.KeyCode.S) then d=d-cam.CFrame.LookVector end
      if UIS:IsKeyDown(Enum.KeyCode.A) then d=d-cam.CFrame.RightVector*-1 end
      if UIS:IsKeyDown(Enum.KeyCode.D) then d=d+cam.CFrame.RightVector end
     end
     local up=0
     if UIS:IsKeyDown(Enum.KeyCode.Space) or flyUp then up=up+1 end
     if UIS:IsKeyDown(Enum.KeyCode.LeftControl) or flyDown then up=up-1 end
     flyBV.Velocity=d*S.FlySpeed+Vector3.new(0,up*S.FlySpeed,0)
    else
     if flyBV then flyBV:Destroy() flyBV=nil end
     destroyHud()
    end
   end
   for _,pl in ipairs(P:GetPlayers()) do
    if pl~=LP and pl.Character then
     local h=pl.Character:FindFirstChild("HumanoidRootPart")
     if h then
      local ex=h:FindFirstChild("SpecTurneESP")
      if S.ESP and not ex then
       local bb=Instance.new("BillboardGui") bb.Name="SpecTurneESP" bb.Adornee=h bb.Size=UDim2.new(0,90,0,26) bb.AlwaysOnTop=true bb.Parent=h
       local tl=Instance.new("TextLabel") tl.Size=UDim2.new(1,0,1,0) tl.BackgroundTransparency=1 tl.Text=pl.Name tl.TextColor3=Color3.fromRGB(255,80,80) tl.Font=Enum.Font.GothamBold tl.TextSize=12 tl.Parent=bb
      elseif not S.ESP and ex then ex:Destroy() end
     end
    end
   end
  end
 end)
end

-- ===================== KEY UI =====================
local okK=PG:FindFirstChild("SpecTurneKey") if okK then pcall(function() okK:Destroy() end) end
local kg=Instance.new("ScreenGui") kg.Name="SpecTurneKey" kg.ResetOnSpawn=false kg.IgnoreGuiInset=true kg.DisplayOrder=9998
kg.ZIndexBehavior=Enum.ZIndexBehavior.Sibling kg.Parent=PG
local kbg=Instance.new("Frame") kbg.Size=UDim2.new(1,0,1,0) kbg.BackgroundColor3=Color3.new(0,0,0) kbg.BackgroundTransparency=.35 kbg.BorderSizePixel=0 kbg.Parent=kg
local ksh=Instance.new("Frame") ksh.Size=UDim2.new(0,478,0,282) ksh.Position=UDim2.new(.5,-239,.5,-141)
ksh.BackgroundColor3=Color3.new(0,0,0) ksh.BackgroundTransparency=.65 ksh.BorderSizePixel=0 ksh.Parent=kg
Instance.new("UICorner",ksh).CornerRadius=UDim.new(0,16)
local kp=Instance.new("Frame") kp.Size=UDim2.new(0,460,0,264) kp.Position=UDim2.new(.5,-230,.5,-132)
kp.BackgroundColor3=Color3.fromRGB(46,46,54) kp.BorderSizePixel=0 kp.ClipsDescendants=true kp.Parent=kg
Instance.new("UICorner",kp).CornerRadius=UDim.new(0,14)
local kst=Instance.new("UIStroke",kp) kst.Color=Color3.new(1,1,1) kst.Thickness=1.8 kst.Transparency=.15
local ksg=Instance.new("UIGradient",kst) ksg.Color=RB
task.spawn(function() while kg and kg.Parent do task.wait(.05) ksg.Rotation=(ksg.Rotation+4)%360 end end)

local kt=Instance.new("TextLabel") kt.Size=UDim2.new(1,-40,0,44) kt.Position=UDim2.new(0,20,0,10)
kt.BackgroundTransparency=1 kt.Text="SpecTurne  •  Key System" kt.TextColor3=Color3.new(1,1,1)
kt.TextXAlignment=Enum.TextXAlignment.Left kt.Font=Enum.Font.GothamBlack kt.TextSize=22 kt.Parent=kp
local ktg=Instance.new("UIGradient",kt) ktg.Color=RB

local ksub=Instance.new("TextLabel") ksub.Size=UDim2.new(1,-40,0,18) ksub.Position=UDim2.new(0,20,0,52)
ksub.BackgroundTransparency=1 ksub.Text="insira sua key para continuar" ksub.TextColor3=Color3.fromRGB(170,170,182)
ksub.TextXAlignment=Enum.TextXAlignment.Left ksub.Font=Enum.Font.GothamMedium ksub.TextSize=11 ksub.Parent=kp

local kline=Instance.new("Frame") kline.Size=UDim2.new(1,-40,0,2) kline.Position=UDim2.new(0,20,0,76)
kline.BackgroundColor3=Color3.new(1,1,1) kline.BorderSizePixel=0 kline.Parent=kp
local klg=Instance.new("UIGradient",kline) klg.Color=RB

local kbx=Instance.new("Frame") kbx.Size=UDim2.new(1,-40,0,42) kbx.Position=UDim2.new(0,20,0,96)
kbx.BackgroundColor3=Color3.fromRGB(26,26,32) kbx.BorderSizePixel=0 kbx.Parent=kp
Instance.new("UICorner",kbx).CornerRadius=UDim.new(0,9)
local kbs=Instance.new("UIStroke",kbx) kbs.Color=Color3.new(1,1,1) kbs.Thickness=1 kbs.Transparency=.82

local kin=Instance.new("TextBox") kin.Size=UDim2.new(1,-20,1,0) kin.Position=UDim2.new(0,14,0,0)
kin.BackgroundTransparency=1 kin.PlaceholderText="Digite sua key aqui..." kin.PlaceholderColor3=Color3.fromRGB(120,120,132)
kin.Text="" kin.TextColor3=Color3.fromRGB(245,245,250) kin.Font=Enum.Font.GothamMedium
kin.TextSize=14 kin.TextXAlignment=Enum.TextXAlignment.Left kin.ClearTextOnFocus=false kin.Parent=kbx

local kstat=Instance.new("TextLabel") kstat.Size=UDim2.new(1,-40,0,20) kstat.Position=UDim2.new(0,20,0,144)
kstat.BackgroundTransparency=1 kstat.Text="" kstat.TextColor3=Color3.fromRGB(255,110,110)
kstat.TextXAlignment=Enum.TextXAlignment.Left kstat.Font=Enum.Font.GothamMedium kstat.TextSize=11 kstat.Parent=kp

local bv=Instance.new("TextButton") bv.Size=UDim2.new(0,196,0,40) bv.Position=UDim2.new(0,20,0,176)
bv.BackgroundColor3=Color3.fromRGB(78,160,98) bv.BorderSizePixel=0 bv.Text="Verificar"
bv.TextColor3=Color3.fromRGB(245,245,250) bv.Font=Enum.Font.GothamBold bv.TextSize=13 bv.AutoButtonColor=false bv.Parent=kp
Instance.new("UICorner",bv).CornerRadius=UDim.new(0,9)
ripple(bv)

local opening=false
local function openMain()
 if opening then return end opening=true
 TS:Create(ksh,TweenInfo.new(.3),{BackgroundTransparency=1}):Play()
 TS:Create(kp,TweenInfo.new(.35,Enum.EasingStyle.Back,Enum.EasingDirection.In),{
  Size=UDim2.new(0,320,0,180), Position=UDim2.new(.5,-160,.5,-90), BackgroundTransparency=1,
 }):Play()
 TS:Create(kbg,TweenInfo.new(.3),{BackgroundTransparency=1}):Play()
 task.wait(.36)
 pcall(function() kg:Destroy() end)
 kg=nil
 SpecTurneMain()
end

local function tryVerify()
 local k=kin.Text
 if not k or k=="" then kstat.Text="Digite uma key antes de verificar." return end
 if validKey(k) then
  kstat.Text="Key válida! Carregando painel..."
  kstat.TextColor3=Color3.fromRGB(120,240,140)
  saveKey(k)
  task.wait(.4)
  openMain()
 else
  kstat.Text="Key inválida ou expirada."
  kstat.TextColor3=Color3.fromRGB(255,110,110)
 end
end

bv.MouseButton1Click:Connect(tryVerify)
bv.Activated:Connect(tryVerify)
kin.FocusLost:Connect(function(enter) if enter then tryVerify() end end)

task.spawn(function()
 local saved=loadKey()
 if saved and validKey(saved) then kin.Text=saved openMain() end
end)

kp.Size=UDim2.new(0,420,0,240) kp.Position=UDim2.new(.5,-210,.5,-120)
kp.BackgroundTransparency=1 ksh.BackgroundTransparency=1
task.delay(.05,function()
 TS:Create(ksh,TweenInfo.new(.4),{BackgroundTransparency=.65}):Play()
 TS:Create(kp,TweenInfo.new(.5,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
  Size=UDim2.new(0,460,0,264), Position=UDim2.new(.5,-230,.5,-132), BackgroundTransparency=0,
 }):Play()
end)
