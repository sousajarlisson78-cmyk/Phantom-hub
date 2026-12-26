if _G.SPECTURNE_UNLOAD then pcall(_G.SPECTURNE_UNLOAD) _G.SPECTURNE_UNLOAD=nil end

local function SpecTurneMain()
 local P=game:GetService("Players")
 local RS=game:GetService("ReplicatedStorage")
 local TS=game:GetService("TweenService")
 local L=game:GetService("Lighting")
 local UIS=game:GetService("UserInputService")
 local R=game:GetService("RunService")
 local LP=P.LocalPlayer
 local PG=LP:WaitForChild("PlayerGui")
 local C=Color3.fromRGB
 local U=UDim2.new

 local S={AutoBuy=false,AutoBuyAFK=false,AutoPullByName=false,Freeze=false,Noclip=false,ESP=false,Fly=false,FlySpeed=60,AutoRefresh=true,Interval=0.15,BuyCooldown=0.3,BuyRange=20,FollowStep=0.05,FollowBuyDist=16,FollowBuyEvery=0.22,FollowH=3,FollowMax=90,RefreshEvery=2.0,StopRadius=14,MetaRadius=14,AFKRadius=2500}

 local RAR={
  {n="Incomum",c=C(95,230,115),on=true,k={"incomum","uncommon"}},
  {n="Raro",c=C(70,160,255),on=true,k={"raro","rare"}},
  {n="Épico",c=C(180,90,255),on=true,k={"épico","epico","epic"}},
  {n="Lendário",c=C(255,190,50),on=true,k={"lendário","lendario","legendary","lend"}},
  {n="Mítico",c=C(255,65,65),on=true,k={"mítico","mitico","mythic"}},
  {n="Secreto",c=C(230,230,240),on=true,k={"secreto","secret"}},
  {n="Estelar",c=C(255,105,210),on=true,k={"estelar","stellar"}},
  {n="Comum",c=C(175,175,185),on=true,k={"comum","common"}}
 }

 local WL={}
 local lastUse={}
 local followE=nil
 local freezeCF=nil
 local curTab="Main"
 local alive=true
 local followRot=nil
 local followAutoRot=nil
 local marks={}
 local markScan=0
 local fpsVal=60
 local fpsCnt=0
 local fpsT=os.clock()
 local flyBV=nil
 local flyBF=nil
 local flyHud=nil
 local flyUp=false
 local flyDn=false

 for _,n in ipairs({"SpecTurne","SpecTurneFlyHud"}) do
  local o=PG:FindFirstChild(n)
  if o then pcall(function() o:Destroy() end) end
 end
 local ob=L:FindFirstChild("SpecTurneBlur")
 if ob then pcall(function() ob:Destroy() end) end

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
 blur.Parent=L

 local RB=ColorSequence.new({
  ColorSequenceKeypoint.new(0,C(255,0,128)),
  ColorSequenceKeypoint.new(.25,C(168,85,247)),
  ColorSequenceKeypoint.new(.5,C(0,200,255)),
  ColorSequenceKeypoint.new(.75,C(85,255,130)),
  ColorSequenceKeypoint.new(1,C(255,60,60))
 })

 local function tw(o,t,g)
  local x=TS:Create(o,TweenInfo.new(t.Time or .15,t.Easing or Enum.EasingStyle.Quad,t.Direction or Enum.EasingDirection.Out,t.Delay or 0),g)
  x:Play()
  return x
 end

 local sh2=Instance.new("Frame")
 sh2.Size=U(0,678,0,478)
 sh2.Position=U(.5,-339,.5,-229)
 sh2.BackgroundColor3=C(0,0,0)
 sh2.BackgroundTransparency=.86
 sh2.BorderSizePixel=0
 sh2.Parent=gui
 Instance.new("UICorner",sh2).CornerRadius=UDim.new(0,20)

 local sh=Instance.new("Frame")
 sh.Size=U(0,662,0,462)
 sh.Position=U(.5,-331,.5,-223)
 sh.BackgroundColor3=C(0,0,0)
 sh.BackgroundTransparency=.68
 sh.BorderSizePixel=0
 sh.Parent=gui
 Instance.new("UICorner",sh).CornerRadius=UDim.new(0,15)

 local root=Instance.new("Frame")
 root.Size=U(0,650,0,450)
 root.Position=U(.5,-325,.5,-225)
 root.BackgroundColor3=C(50,50,57)
 root.BorderSizePixel=0
 root.Active=true
 root.ClipsDescendants=true
 root.Parent=gui
 Instance.new("UICorner",root).CornerRadius=UDim.new(0,12)

 local bgG=Instance.new("UIGradient",root)
 bgG.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,C(78,78,88)),ColorSequenceKeypoint.new(.45,C(54,54,61)),ColorSequenceKeypoint.new(1,C(36,36,42))})
 bgG.Rotation=105

 local grid=Instance.new("Frame")
 grid.Size=U(1,0,1,0)
 grid.BackgroundTransparency=1
 grid.ClipsDescendants=true
 grid.Parent=root
 for i=1,26 do
  local v=Instance.new("Frame")
  v.Size=U(0,1,1,0)
  v.Position=U(0,i*26,0,0)
  v.BackgroundColor3=C(255,255,255)
  v.BackgroundTransparency=.97
  v.BorderSizePixel=0
  v.Parent=grid
 end
 for i=1,18 do
  local h=Instance.new("Frame")
  h.Size=U(1,0,0,1)
  h.Position=U(0,0,0,i*26)
  h.BackgroundColor3=C(255,255,255)
  h.BackgroundTransparency=.97
  h.BorderSizePixel=0
  h.Parent=grid
 end

 local sheen=Instance.new("Frame")
 sheen.Size=U(1.4,0,1.4,0)
 sheen.Position=U(-.2,0,-.4,0)
 sheen.BackgroundColor3=C(255,255,255)
 sheen.BackgroundTransparency=.93
 sheen.BorderSizePixel=0
 sheen.Rotation=-18
 sheen.Parent=root

 local glow=Instance.new("ImageLabel")
 glow.Size=U(0,360,0,360)
 glow.BackgroundTransparency=1
 glow.Image="rbxasset://textures/ui/Glow.png"
 glow.ImageColor3=C(190,170,255)
 glow.ImageTransparency=.9
 glow.AnchorPoint=Vector2.new(.5,.5)
 glow.Position=U(.5,0,.5,0)
 glow.Parent=root

 local rs=Instance.new("UIStroke",root)
 rs.Color=C(255,255,255)
 rs.Thickness=1.8
 rs.Transparency=.1
 local rsG=Instance.new("UIGradient",rs)
 rsG.Color=RB
 task.spawn(function() while alive do task.wait(.05) rsG.Rotation=(rsG.Rotation+4)%360 end end)

 local avW=Instance.new("Frame")
 avW.Size=U(0,42,0,42)
 avW.Position=U(0,18,0,10)
 avW.BackgroundColor3=C(28,28,34)
 avW.BorderSizePixel=0
 avW.Parent=root
 Instance.new("UICorner",avW).CornerRadius=UDim.new(0,21)
 local avS=Instance.new("UIStroke",avW)
 avS.Color=C(255,255,255)
 avS.Thickness=2
 local avG=Instance.new("UIGradient",avS)
 avG.Color=RB
 task.spawn(function() while alive do task.wait(.04) avG.Rotation=(avG.Rotation-5)%360 end end)
 local av=Instance.new("ImageLabel")
 av.Size=U(1,-8,1,-8)
 av.Position=U(0,4,0,4)
 av.BackgroundTransparency=1
 av.Parent=avW
 Instance.new("UICorner",av).CornerRadius=UDim.new(0,21)
 task.spawn(function()
  local ok,c=pcall(function() return P:GetUserThumbnailAsync(LP.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
  if ok and c then av.Image=c end
 end)

 local T=Instance.new("TextLabel")
 T.Size=U(0,240,0,38)
 T.Position=U(0,72,0,8)
 T.BackgroundTransparency=1
 T.Text="SpecTurne"
 T.TextColor3=C(255,255,255)
 T.Font=Enum.Font.GothamBlack
 T.TextSize=21
 T.TextXAlignment=Enum.TextXAlignment.Left
 T.Parent=root
 local TG=Instance.new("UIGradient",T)
 TG.Color=RB

 local sub=Instance.new("TextLabel")
 sub.Size=U(0,240,0,14)
 sub.Position=U(0,72,0,34)
 sub.BackgroundTransparency=1
 sub.Text="SUPREME EDITION  •  v8"
 sub.TextColor3=C(170,170,182)
 sub.Font=Enum.Font.GothamMedium
 sub.TextSize=10
 sub.TextXAlignment=Enum.TextXAlignment.Left
 sub.Parent=root

 local CL=Instance.new("TextButton")
 CL.Size=U(0,32,0,32)
 CL.Position=U(1,-48,0,15)
 CL.BackgroundColor3=C(64,64,72)
 CL.Text="x"
 CL.TextColor3=C(220,220,225)
 CL.Font=Enum.Font.GothamBold
 CL.TextSize=15
 CL.AutoButtonColor=false
 CL.Parent=root
 Instance.new("UICorner",CL).CornerRadius=UDim.new(0,8)
 local clS=Instance.new("UIStroke",CL)
 clS.Color=C(255,255,255)
 clS.Thickness=1
 clS.Transparency=.72

 local function ripple(p)
  p.ClipsDescendants=true
  p.MouseButton1Down:Connect(function()
   local m=UIS:GetMouseLocation()
   local a=p.AbsolutePosition
   local s=p.AbsoluteSize
   local r=Instance.new("Frame")
   r.AnchorPoint=Vector2.new(.5,.5)
   r.Position=U(0,math.clamp(m.X-a.X,0,s.X),0,math.clamp(m.Y-a.Y,0,s.Y))
   r.Size=U(0,0,0,0)
   r.BackgroundColor3=C(255,255,255)
   r.BackgroundTransparency=.75
   r.BorderSizePixel=0
   r.Parent=p
   Instance.new("UICorner",r).CornerRadius=UDim.new(1,0)
   local g=math.max(s.X,s.Y)*1.4
   local t=TS:Create(r,TweenInfo.new(.42),{Size=U(0,g,0,g),BackgroundTransparency=1})
   t:Play()
   t.Completed:Connect(function() r:Destroy() end)
  end)
 end

 CL.MouseEnter:Connect(function() tw(CL,.14,{BackgroundColor3=C(190,62,74)}) tw(clS,.14,{Transparency=.3}) end)
 CL.MouseLeave:Connect(function() tw(CL,.14,{BackgroundColor3=C(64,64,72)}) tw(clS,.14,{Transparency=.72}) end)
 ripple(CL)

 local line=Instance.new("Frame")
 line.Size=U(1,-28,0,2)
 line.Position=U(0,14,0,60)
 line.BackgroundColor3=C(255,255,255)
 line.BorderSizePixel=0
 line.Parent=root
 local lineG=Instance.new("UIGradient",line)
 lineG.Color=RB
 task.spawn(function() while alive do task.wait(.05) lineG.Rotation=(lineG.Rotation+6)%360 end end)

 local RE=Instance.new("TextButton")
 RE.Size=U(0,50,0,50)
 RE.Position=U(0,14,0,140)
 RE.BackgroundColor3=C(52,52,58)
 RE.Text="S"
 RE.TextColor3=C(240,240,240)
 RE.Font=Enum.Font.GothamBlack
 RE.TextSize=19
 RE.Visible=false
 RE.Parent=gui
 Instance.new("UICorner",RE).CornerRadius=UDim.new(0,25)
 local rES=Instance.new("UIStroke",RE)
 rES.Color=C(255,255,255)
 rES.Thickness=2
 local rEG=Instance.new("UIGradient",rES)
 rEG.Color=RB
 task.spawn(function() while alive do task.wait(.05) rEG.Rotation=(rEG.Rotation+7)%360 end end)

 local tabs=Instance.new("Frame")
 tabs.Size=U(0,132,0,350)
 tabs.Position=U(0,18,0,70)
 tabs.BackgroundTransparency=1
 tabs.Parent=root
 local tl=Instance.new("UIListLayout",tabs)
 tl.Padding=UDim.new(0,10)

 local cont=Instance.new("Frame")
 cont.Size=U(1,-170,1,-98)
 cont.Position=U(0,162,0,70)
 cont.BackgroundTransparency=1
 cont.Parent=root

 local pages={}
 local tabBtns={}
 local inds={}

 local function btnStyle(b)
  Instance.new("UICorner",b).CornerRadius=UDim.new(0,9)
  local st=Instance.new("UIStroke",b)
  st.Color=C(255,255,255)
  st.Thickness=1
  st.Transparency=.82
  local g=Instance.new("UIGradient",b)
  g.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,C(100,100,110)),ColorSequenceKeypoint.new(1,C(78,78,86))})
  g.Rotation=90
  return st,g
 end

 local function mPage(n)
  local f=Instance.new("ScrollingFrame")
  f.Name=n
  f.Size=U(1,0,1,0)
  f.BackgroundTransparency=1
  f.BorderSizePixel=0
  f.ScrollBarThickness=4
  f.ScrollBarImageColor3=C(255,255,255)
  f.CanvasSize=U(0,0)
  f.AutomaticCanvasSize=Enum.AutomaticSize.Y
  f.Visible=false
  f.Parent=cont
  local sg=Instance.new("UIGradient",f)
  sg.Color=RB
  local l=Instance.new("UIListLayout",f)
  l.Padding=UDim.new(0,10)
  pages[n]=f
  return f
 end

 local function mTab(n)
  local b=Instance.new("TextButton")
  b.Size=U(1,-6,0,46)
  b.Position=U(0,6,0,0)
  b.BackgroundColor3=C(80,80,88)
  b.Text=n
  b.TextColor3=C(230,230,235)
  b.Font=Enum.Font.GothamBold
  b.TextSize=15
  b.AutoButtonColor=false
  b.Parent=tabs
  btnStyle(b)
  tabBtns[#tabBtns+1]=b
  ripple(b)
  local ind=Instance.new("Frame")
  ind.Size=U(0,3,0,0)
  ind.Position=U(0,0,.5,0)
  ind.AnchorPoint=Vector2.new(0,.5)
  ind.BackgroundColor3=C(255,255,255)
  ind.BorderSizePixel=0
  ind.Parent=b
  Instance.new("UICorner",ind).CornerRadius=UDim.new(0,2)
  local ig=Instance.new("UIGradient",ind)
  ig.Color=RB
  ig.Rotation=90
  inds[#inds+1]=ind
  b.MouseEnter:Connect(function() if curTab~=n then tw(b,.14,{BackgroundColor3=C(96,96,104)}) end end)
  b.MouseLeave:Connect(function() if curTab~=n then tw(b,.14,{BackgroundColor3=C(80,80,88)}) end end)
  b.MouseButton1Click:Connect(function()
   curTab=n
   for k,v in pairs(pages) do v.Visible=(k==n) end
   for i,c in ipairs(tabBtns) do
    local act=(c==b)
    tw(c,.16,{BackgroundColor3=act and C(110,110,120) or C(80,80,88)})
    tw(inds[i],.2,{Size=U(0,3,0,act and 28 or 0)})
   end
  end)
  return b
 end

 local function mTog(p,lb,k)
  local r=Instance.new("Frame")
  r.Size=U(1,0,0,48)
  r.BackgroundColor3=C(80,80,88)
  r.Parent=p
  local st=btnStyle(r)
  local l=Instance.new("TextLabel")
  l.Size=U(1,-72,1,0)
  l.Position=U(0,16,0,0)
  l.BackgroundTransparency=1
  l.Text=lb
  l.TextColor3=C(232,232,236)
  l.Font=Enum.Font.GothamMedium
  l.TextSize=14
  l.TextXAlignment=Enum.TextXAlignment.Left
  l.Parent=r
  local sw=Instance.new("TextButton")
  sw.Size=U(0,50,0,22)
  sw.Position=U(1,-64,.5,-11)
  sw.BackgroundColor3=C(48,48,54)
  sw.Text=""
  sw.AutoButtonColor=false
  sw.Parent=r
  Instance.new("UICorner",sw).CornerRadius=UDim.new(0,11)
  local sg=Instance.new("UIGradient",sw)
  sg.Color=RB
  sg.Enabled=false
  local kn=Instance.new("Frame")
  kn.Size=U(0,18,0,18)
  kn.Position=U(0,2,.5,-9)
  kn.BackgroundColor3=C(245,245,248)
  kn.Parent=sw
  Instance.new("UICorner",kn).CornerRadius=UDim.new(0,9)
  local function rf(anim)
   local t=anim and .18 or 0
   if S[k] then
    tw(sw,t,{BackgroundColor3=C(255,255,255)})
    sg.Enabled=true
    tw(kn,t,{Position=U(1,-20,.5,-9)})
   else
    sg.Enabled=false
    tw(sw,t,{BackgroundColor3=C(48,48,54)})
    tw(kn,t,{Position=U(0,2,.5,-9)})
   end
  end
  sw.MouseButton1Click:Connect(function() S[k]=not S[k] rf(true) end)
  rf(false)
  r.MouseEnter:Connect(function() tw(r,.14,{BackgroundColor3=C(90,90,98)}) tw(st,.14,{Transparency=.55}) end)
  r.MouseLeave:Connect(function() tw(r,.14,{BackgroundColor3=C(80,80,88)}) tw(st,.14,{Transparency=.82}) end)
 end

 local function mAct(p,txt,cb,danger)
  local b=Instance.new("TextButton")
  b.Size=U(1,0,0,42)
  b.Text=txt
  b.TextColor3=C(240,240,245)
  b.Font=Enum.Font.GothamBold
  b.TextSize=14
  b.AutoButtonColor=false
  b.Parent=p
  local base=danger and C(120,60,68) or C(94,94,102)
  local hv=danger and C(152,72,84) or C(114,114,124)
  b.BackgroundColor3=base
  local st,g=btnStyle(b)
  if danger then g.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,C(142,68,78)),ColorSequenceKeypoint.new(1,C(102,48,56))}) end
  ripple(b)
  b.MouseEnter:Connect(function() tw(b,.14,{BackgroundColor3=hv}) tw(st,.14,{Transparency=.4}) end)
  b.MouseLeave:Connect(function() tw(b,.14,{BackgroundColor3=base}) tw(st,.14,{Transparency=.82}) end)
  b.MouseButton1Click:Connect(cb)
  return b
 end

 local pM=mPage("Main")
 mTog(pM,"Auto Buy (rápido, só perto)","AutoBuy")
 mTog(pM,"Auto Buy AFK (raridades, sem teleporte)","AutoBuyAFK")
 mTog(pM,"Puxar por Nome (whitelist, sem teleporte)","AutoPullByName")
 mTog(pM,"Freeze Position","Freeze")
 mTog(pM,"Noclip","Noclip")
 mTog(pM,"Player ESP (atrás da parede)","ESP")
 mTog(pM,"Fly","Fly")

 local wlT=Instance.new("TextLabel")
 wlT.Size=U(1,0,0,22)
 wlT.BackgroundTransparency=1
 wlT.Text="Whitelist de Nomes (comprar à distância)"
 wlT.TextColor3=C(230,230,235)
 wlT.Font=Enum.Font.GothamBold
 wlT.TextSize=13
 wlT.TextXAlignment=Enum.TextXAlignment.Left
 wlT.Parent=pM

 local wlB=Instance.new("Frame")
 wlB.Size=U(1,0,0,36)
 wlB.BackgroundColor3=C(68,68,76)
 wlB.Parent=pM
 Instance.new("UICorner",wlB).CornerRadius=UDim.new(0,9)

 local wlI=Instance.new("TextBox")
 wlI.Size=U(1,-86,1,-8)
 wlI.Position=U(0,8,0,4)
 wlI.BackgroundTransparency=1
 wlI.PlaceholderText="Digite o nome do brainrot..."
 wlI.Text=""
 wlI.TextColor3=C(240,240,245)
 wlI.Font=Enum.Font.Gotham
 wlI.TextSize=13
 wlI.TextXAlignment=Enum.TextXAlignment.Left
 wlI.Parent=wlB

 local wlA=Instance.new("TextButton")
 wlA.Size=U(0,70,1,-8)
 wlA.Position=U(1,-76,0,4)
 wlA.BackgroundColor3=C(95,180,115)
 wlA.Text="Adicionar"
 wlA.TextColor3=C(255,255,255)
 wlA.Font=Enum.Font.GothamBold
 wlA.TextSize=12
 wlA.AutoButtonColor=false
 wlA.Parent=wlB
 Instance.new("UICorner",wlA).CornerRadius=UDim.new(0,6)
 ripple(wlA)

 local wlL=Instance.new("Frame")
 wlL.Size=U(1,0,0,10)
 wlL.BackgroundColor3=C(68,68,76)
 wlL.Parent=pM
 Instance.new("UICorner",wlL).CornerRadius=UDim.new(0,9)
 local wlP=Instance.new("UIPadding",wlL)
 wlP.PaddingLeft=UDim.new(0,8)
 wlP.PaddingRight=UDim.new(0,8)
 wlP.PaddingTop=UDim.new(0,6)
 wlP.PaddingBottom=UDim.new(0,6)
 local wlLL=Instance.new("UIListLayout",wlL)
 wlLL.Padding=UDim.new(0,4)
 wlL.AutomaticSize=Enum.AutomaticSize.Y

 local wlE=Instance.new("TextLabel")
 wlE.Size=U(1,0,0,24)
 wlE.BackgroundTransparency=1
 wlE.Text="Nenhum nome adicionado ainda"
 wlE.TextColor3=C(150,150,160)
 wlE.Font=Enum.Font.Gotham
 wlE.TextSize=12
 wlE.TextXAlignment=Enum.TextXAlignment.Left
 wlE.Parent=wlL

 local function rWL()
  for _,c in ipairs(wlL:GetChildren()) do
   if (c:IsA("Frame") or c:IsA("TextLabel")) and c~=wlE then c:Destroy() end
  end
  if #WL==0 then wlE.Visible=true wlE.Parent=wlL return end
  wlE.Visible=false
  for i,nm in ipairs(WL) do
   local row=Instance.new("Frame")
   row.Size=U(1,0,0,26)
   row.BackgroundTransparency=1
   row.Parent=wlL
   local lb=Instance.new("TextLabel")
   lb.Size=U(1,-30,1,0)
   lb.BackgroundTransparency=1
   lb.Text=nm
   lb.TextColor3=C(235,235,240)
   lb.Font=Enum.Font.Gotham
   lb.TextSize=12
   lb.TextXAlignment=Enum.TextXAlignment.Left
   lb.Parent=row
   local rm=Instance.new("TextButton")
   rm.Size=U(0,24,0,22)
   rm.Position=U(1,-24,.5,-11)
   rm.BackgroundColor3=C(120,60,68)
   rm.Text="x"
   rm.TextColor3=C(255,255,255)
   rm.Font=Enum.Font.GothamBold
   rm.TextSize=12
   rm.Parent=row
   Instance.new("UICorner",rm).CornerRadius=UDim.new(0,5)
   rm.MouseButton1Click:Connect(function() table.remove(WL,i) rWL() end)
  end
 end

 local function addWL()
  local nm=string.gsub(string.gsub(wlI.Text,"^%s+",""),"%s+$","")
  if nm=="" then return end
  for _,v in ipairs(WL) do if string.lower(v)==string.lower(nm) then return end end
  WL[#WL+1]=nm
  wlI.Text=""
  rWL()
 end
 wlA.MouseButton1Click:Connect(addWL)
 wlI.FocusLost:Connect(function(e) if e then addWL() end end)

 local rT=Instance.new("TextLabel")
 rT.Size=U(1,0,0,22)
 rT.BackgroundTransparency=1
 rT.Text="Tabela de Raridades (Auto AFK)"
 rT.TextColor3=C(230,230,235)
 rT.Font=Enum.Font.GothamBold
 rT.TextSize=13
 rT.TextXAlignment=Enum.TextXAlignment.Left
 rT.Parent=pM

 local rG=Instance.new("Frame")
 rG.Size=U(1,0,0,116)
 rG.BackgroundColor3=C(68,68,76)
 rG.Parent=pM
 Instance.new("UICorner",rG).CornerRadius=UDim.new(0,9)
 local rGL=Instance.new("UIGridLayout",rG)
 rGL.CellSize=U(.46,0,0,24)
 rGL.CellPadding=U(.02,0,0,6)

 for _,r in ipairs(RAR) do
  local b=Instance.new("TextButton")
  b.Size=U(.46,0,0,24)
  b.Text=r.n
  b.Font=Enum.Font.GothamBold
  b.TextSize=11
  b.AutoButtonColor=false
  b.Parent=rG
  Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
  local function pt()
   if r.on then b.BackgroundColor3=r.c b.TextColor3=C(20,20,24)
   else b.BackgroundColor3=C(50,50,56) b.TextColor3=C(140,140,150) end
  end
  b.MouseButton1Click:Connect(function() r.on=not r.on pt() end)
  pt()
 end

 local st1=Instance.new("TextLabel")
 st1.Size=U(1,0,0,40)
 st1.BackgroundTransparency=1
 st1.Text="Auto Buy rápido: só perto do prompt."
 st1.TextColor3=C(175,195,175)
 st1.TextWrapped=true
 st1.Font=Enum.Font.Gotham
 st1.TextSize=12
 st1.Parent=pM

 local pS=mPage("Seguir")
 local stopBtn=mAct(pS,"Parar de seguir",function() end,true)
 local st2=Instance.new("TextLabel")
 st2.Size=U(1,0,0,32)
 st2.BackgroundTransparency=1
 st2.Text="Atualizando sozinho..."
 st2.TextColor3=C(175,195,175)
 st2.TextWrapped=true
 st2.Font=Enum.Font.Gotham
 st2.TextSize=12
 st2.Parent=pS
 local listF=Instance.new("Frame")
 listF.Size=U(1,0,0,10)
 listF.BackgroundTransparency=1
 listF.Parent=pS
 local listL=Instance.new("UIListLayout",listF)
 listL.Padding=UDim.new(0,8)
 listF.AutomaticSize=Enum.AutomaticSize.Y
 local refB=mAct(pS,"Atualizar lista",function() end,false)
 mTog(pS,"Atualizar lista sozinho","AutoRefresh")

 mTab("Main")
 mTab("Seguir")
 pages["Main"].Visible=true
 inds[1].Size=U(0,3,0,28)

 local sBar=Instance.new("Frame")
 sBar.Size=U(1,-28,0,22)
 sBar.Position=U(0,14,1,-30)
 sBar.BackgroundColor3=C(36,36,42)
 sBar.Parent=root
 Instance.new("UICorner",sBar).CornerRadius=UDim.new(0,6)

 local dot=Instance.new("Frame")
 dot.Size=U(0,8,0,8)
 dot.Position=U(0,8,.5,-4)
 dot.BackgroundColor3=C(95,230,115)
 dot.Parent=sBar
 Instance.new("UICorner",dot).CornerRadius=UDim.new(0,4)

 local sL=Instance.new("TextLabel")
 sL.Size=U(1,-60,1,0)
 sL.Position=U(0,22,0,0)
 sL.BackgroundTransparency=1
 sL.Text="online"
 sL.TextColor3=C(180,190,200)
 sL.Font=Enum.Font.GothamMedium
 sL.TextSize=10
 sL.TextXAlignment=Enum.TextXAlignment.Left
 sL.Parent=sBar

 local fL=Instance.new("TextLabel")
 fL.Size=U(0,80,1,0)
 fL.Position=U(1,-86,0,0)
 fL.BackgroundTransparency=1
 fL.Text="60 FPS"
 fL.TextColor3=C(180,190,200)
 fL.Font=Enum.Font.GothamMedium
 fL.TextSize=10
 fL.TextXAlignment=Enum.TextXAlignment.Right
 fL.Parent=sBar

 task.spawn(function()
  while alive do
   local dt=os.clock()-fpsT
   fpsT=os.clock()
   fpsCnt=fpsCnt+1
   if dt>=.5 then
    fpsVal=math.floor(fpsCnt/dt)
    fpsCnt=0
    if fL then fL.Text=fpsVal.." FPS" end
   
