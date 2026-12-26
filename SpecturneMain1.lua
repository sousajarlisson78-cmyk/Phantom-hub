-- SpecturneMain1.lua
local P=game:GetService("Players")
local LP=P.LocalPlayer
local PG=LP:WaitForChild("PlayerGui")
local RS=game:GetService("ReplicatedStorage")
local TS=game:GetService("TweenService")
local UIS=game:GetService("UserInputService")
local Lighting=game:GetService("Lighting")
local RunService=game:GetService("RunService")

local S={AutoBuy=false,Freeze=false,Noclip=false,ESP=false,Fly=false,FlySpeed=60,AutoBuyAFK=false,AFKRadius=2500,AutoPullByName=false,AutoRefresh=true,Interval=0.15,BuyCooldown=0.3,BuyRange=20,FollowStep=0.05,FollowBuyDist=16,FollowBuyEvery=0.22,FollowH=3,FollowMax=90,RefreshEvery=2.0,StopRadius=14,MetaRadius=14}
local RARITIES={
 {name="Incomum",color=Color3.fromRGB(95,230,115),on=true,keys={"incomum","uncommon"}},
 {name="Raro",color=Color3.fromRGB(70,160,255),on=true,keys={"raro","rare"}},
 {name="Épico",color=Color3.fromRGB(180,90,255),on=true,keys={"épico","epico","epic"}},
 {name="Lendário",color=Color3.fromRGB(255,190,50),on=true,keys={"lendário","lendario","legendary","lend"}},
 {name="Mítico",color=Color3.fromRGB(255,65,65),on=true,keys={"mítico","mitico","mythic"}},
 {name="Secreto",color=Color3.fromRGB(230,230,240),on=true,keys={"secreto","secret"}},
 {name="Estelar",color=Color3.fromRGB(255,105,210),on=true,keys={"estelar","stellar"}},
 {name="Comum",color=Color3.fromRGB(175,175,185),on=true,keys={"comum","common"}},
}
local pullNames,lastUse={},{}
local followE=nil freezeCF=nil curTab="Main" alive=true
local followBaseRot,followPrevAutoRotate=nil,nil
local baseMarkers,lastMarkerScan={},0
local fpsValue,fpsFrames,fpsTimer=60,0,os.clock()
local flyBV,flyBF,flyHud,flyUpHeld,flyDownHeld=nil,nil,nil,false,false

for _,n in ipairs({"SpecTurne","SpecTurneFlyHud"}) do local o=PG:FindFirstChild(n) if o then pcall(function() o:Destroy() end) end end
local oB=Lighting:FindFirstChild("SpecTurneBlur") if oB then pcall(function() oB:Destroy() end) end

local gui=Instance.new("ScreenGui") gui.Name="SpecTurne" gui.ResetOnSpawn=false gui.IgnoreGuiInset=true gui.DisplayOrder=9999 gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling gui.Parent=PG
local blur=Instance.new("BlurEffect") blur.Name="SpecTurneBlur" blur.Size=0 blur.Parent=Lighting
local RAINBOW=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,128)),ColorSequenceKeypoint.new(0.25,Color3.fromRGB(168,85,247)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(0,200,255)),ColorSequenceKeypoint.new(0.75,Color3.fromRGB(85,255,130)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,60,60))})
local function tw(obj,i,g) local t=TS:Create(obj,TweenInfo.new(i.Time or 0.15,i.Easing or Enum.EasingStyle.Quad,i.Direction or Enum.EasingDirection.Out,i.RepeatCount or 0,i.Reverses or false,i.DelayTime or 0),g) t:Play() return t end
local function setBlur(on,d) tw(blur,{Time=d or 0.35},{Size=on and 12 or 0}) end

local shadow2=Instance.new("Frame") shadow2.Size=UDim2.new(0,678,0,478) shadow2.Position=UDim2.new(.5,-339,.5,-229) shadow2.BackgroundColor3=Color3.fromRGB(0,0,0) shadow2.BackgroundTransparency=0.86 shadow2.BorderSizePixel=0 shadow2.Parent=gui Instance.new("UICorner",shadow2).CornerRadius=UDim.new(0,20)
local shadow=Instance.new("Frame") shadow.Size=UDim2.new(0,662,0,462) shadow.Position=UDim2.new(.5,-331,.5,-223) shadow.BackgroundColor3=Color3.fromRGB(0,0,0) shadow.BackgroundTransparency=0.68 shadow.BorderSizePixel=0 shadow.Parent=gui Instance.new("UICorner",shadow).CornerRadius=UDim.new(0,15)

local root=Instance.new("Frame") root.Size=UDim2.new(0,650,0,450) root.Position=UDim2.new(.5,-325,.5,-225) root.BackgroundColor3=Color3.fromRGB(50,50,57) root.BorderSizePixel=0 root.Active=true root.ClipsDescendants=true root.Parent=gui Instance.new("UICorner",root).CornerRadius=UDim.new(0,12)
local bgGrad=Instance.new("UIGradient",root) bgGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(78,78,88)),ColorSequenceKeypoint.new(0.45,Color3.fromRGB(54,54,61)),ColorSequenceKeypoint.new(1,Color3.fromRGB(36,36,42))}) bgGrad.Rotation=105

local gridLineLayer=Instance.new("Frame") gridLineLayer.Size=UDim2.new(1,0,1,0) gridLineLayer.BackgroundTransparency=1 gridLineLayer.ClipsDescendants=true gridLineLayer.Parent=root
for i=1,26 do local v=Instance.new("Frame") v.Size=UDim2.new(0,1,1,0) v.Position=UDim2.new(0,i*26,0,0) v.BackgroundColor3=Color3.fromRGB(255,255,255) v.BackgroundTransparency=0.97 v.BorderSizePixel=0 v.Parent=gridLineLayer end
for i=1,18 do local h=Instance.new("Frame") h.Size=UDim2.new(1,0,0,1) h.Position=UDim2.new(0,0,0,i*26) h.BackgroundColor3=Color3.fromRGB(255,255,255) h.BackgroundTransparency=0.97 h.BorderSizePixel=0 h.Parent=gridLineLayer end

local sheen=Instance.new("Frame") sheen.Size=UDim2.new(1.4,0,1.4,0) sheen.Position=UDim2.new(-0.2,0,-0.4,0) sheen.BackgroundColor3=Color3.fromRGB(255,255,255) sheen.BackgroundTransparency=0.93 sheen.BorderSizePixel=0 sheen.Rotation=-18 sheen.Parent=root
local light=Instance.new("ImageLabel") light.Size=UDim2.new(0,360,0,360) light.BackgroundTransparency=1 light.Image="rbxasset://textures/ui/Glow.png" light.ImageColor3=Color3.fromRGB(190,170,255) light.ImageTransparency=0.9 light.AnchorPoint=Vector2.new(0.5,0.5) light.Position=UDim2.new(0.5,0,0.5,0) light.Parent=root
local rootStroke=Instance.new("UIStroke",root) rootStroke.Color=Color3.fromRGB(255,255,255) rootStroke.Thickness=1.8 rootStroke.Transparency=0.1 local rootGrad=Instance.new("UIGradient",rootStroke) rootGrad.Color=RAINBOW rootGrad.Rotation=0
task.spawn(function() while alive do task.wait(0.05) if rootGrad then rootGrad.Rotation=(rootGrad.Rotation+4)%360 end end end)
local hi=Instance.new("Frame") hi.Size=UDim2.new(1,-28,0,1) hi.Position=UDim2.new(0,14,0,1) hi.BackgroundColor3=Color3.fromRGB(255,255,255) hi.BackgroundTransparency=0.72 hi.BorderSizePixel=0 hi.Parent=root

local avWrap=Instance.new("Frame") avWrap.Size=UDim2.new(0,42,0,42) avWrap.Position=UDim2.new(0,18,0,10) avWrap.BackgroundColor3=Color3.fromRGB(28,28,34) avWrap.BorderSizePixel=0 avWrap.Parent=root Instance.new("UICorner",avWrap).CornerRadius=UDim.new(0,21)
local avStroke=Instance.new("UIStroke",avWrap) avStroke.Color=Color3.fromRGB(255,255,255) avStroke.Thickness=2 local avGrad=Instance.new("UIGradient",avStroke) avGrad.Color=RAINBOW avGrad.Rotation=0
task.spawn(function() while alive do task.wait(0.04) if avGrad then avGrad.Rotation=(avGrad.Rotation-5)%360 end end end)
local avatar=Instance.new("ImageLabel") avatar.Size=UDim2.new(1,-8,1,-8) avatar.Position=UDim2.new(0,4,0,4) avatar.BackgroundTransparency=1 avatar.BorderSizePixel=0 avatar.Parent=avWrap Instance.new("UICorner",avatar).CornerRadius=UDim.new(0,21)
task.spawn(function() local ok,c=pcall(function() return P:GetUserThumbnailAsync(LP.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end) if ok and c then avatar.Image=c end end)

local T=Instance.new("TextLabel") T.Size=UDim2.new(0,240,0,38) T.Position=UDim2.new(0,72,0,8) T.BackgroundTransparency=1 T.Text="SpecTurne" T.TextColor3=Color3.fromRGB(255,255,255) T.TextXAlignment=Enum.TextXAlignment.Left T.Font=Enum.Font.GothamBlack T.TextSize=21 T.Parent=root local TGrad=Instance.new("UIGradient",T) TGrad.Color=RAINBOW
local sub=Instance.new("TextLabel") sub.Size=UDim2.new(0,240,0,14) sub.Position=UDim2.new(0,72,0,34) sub.BackgroundTransparency=1 sub.Text="SUPREME EDITION  •  v8" sub.TextColor3=Color3.fromRGB(170,170,182) sub.TextXAlignment=Enum.TextXAlignment.Left sub.Font=Enum.Font.GothamMedium sub.TextSize=10 sub.Parent=root

local CL=Instance.new("TextButton") CL.Size=UDim2.new(0,32,0,32) CL.Position=UDim2.new(1,-48,0,15) CL.BackgroundColor3=Color3.fromRGB(64,64,72) CL.BorderSizePixel=0 CL.Text="x" CL.TextColor3=Color3.fromRGB(220,220,225) CL.Font=Enum.Font.GothamBold CL.TextSize=15 CL.AutoButtonColor=false CL.Parent=root Instance.new("UICorner",CL).CornerRadius=UDim.new(0,8)
local clStroke=Instance.new("UIStroke",CL) clStroke.Color=Color3.fromRGB(255,255,255) clStroke.Thickness=1 clStroke.Transparency=0.72

local function makeRipple(parent)
 parent.ClipsDescendants=true
 parent.MouseButton1Down:Connect(function()
  local p=UIS:GetMouseLocation() local abs=parent.AbsolutePosition local sz=parent.AbsoluteSize
  local rx=math.clamp(p.X-abs.X,0,sz.X) local ry=math.clamp(p.Y-abs.Y,0,sz.Y)
  local r=Instance.new("Frame") r.AnchorPoint=Vector2.new(0.5,0.5) r.Position=UDim2.new(0,rx,0,ry) r.Size=UDim2.new(0,0,0,0) r.BackgroundColor3=Color3.fromRGB(255,255,255) r.BackgroundTransparency=0.75 r.BorderSizePixel=0 r.ZIndex=parent.ZIndex+1 r.Parent=parent
  Instance.new("UICorner",r).CornerRadius=UDim.new(1,0)
  local goal=math.max(sz.X,sz.Y)*1.4
  local t1=TS:Create(r,TweenInfo.new(0.42,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.new(0,goal,0,goal),BackgroundTransparency=1})
  t1:Play() t1.Completed:Connect(function() r:Destroy() end)
 end)
end

CL.MouseEnter:Connect(function() tw(CL,{Time=0.14},{BackgroundColor3=Color3.fromRGB(190,62,74)}) tw(clStroke,{Time=0.14},{Transparency=0.3}) end)
CL.MouseLeave:Connect(function() tw(CL,{Time=0.14},{BackgroundColor3=Color3.fromRGB(64,64,72)}) tw(clStroke,{Time=0.14},{Transparency=0.72}) end)
makeRipple(CL)

local RB=Instance.new("Frame") RB.Size=UDim2.new(1,-28,0,2) RB.Position=UDim2.new(0,14,0,60) RB.BackgroundColor3=Color3.fromRGB(255,255,255) RB.BorderSizePixel=0 RB.Parent=root local RBGrad=Instance.new("UIGradient",RB) RBGrad.Color=RAINBOW RBGrad.Rotation=0
task.spawn(function() while alive do task.wait(0.05) if RBGrad then RBGrad.Rotation=(RBGrad.Rotation+6)%360 end end end)

local RE=Instance.new("TextButton") RE.Size=UDim2.new(0,50,0,50) RE.Position=UDim2.new(0,14,0,140) RE.BackgroundColor3=Color3.fromRGB(52,52,58) RE.BorderSizePixel=0 RE.Text="S" RE.TextColor3=Color3.fromRGB(240,240,240) RE.Font=Enum.Font.GothamBlack RE.TextSize=19 RE.Visible=false RE.Parent=gui Instance.new("UICorner",RE).CornerRadius=UDim.new(0,25)
local REStroke=Instance.new("UIStroke",RE) REStroke.Color=Color3.fromRGB(255,255,255) REStroke.Thickness=2 local REGrad=Instance.new("UIGradient",REStroke) REGrad.Color=RAINBOW REGrad.Rotation=0
task.spawn(function() while alive do task.wait(0.05) if REGrad then REGrad.Rotation=(REGrad.Rotation+7)%360 end end end)

local tabs=Instance.new("Frame") tabs.Size=UDim2.new(0,132,0,350) tabs.Position=UDim2.new(0,18,0,70) tabs.BackgroundTransparency=1 tabs.Parent=root local tl=Instance.new("UIListLayout",tabs) tl.Padding=UDim.new(0,10)
local cont=Instance.new("Frame") cont.Size=UDim2.new(1,-170,1,-98) cont.Position=UDim2.new(0,162,0,70) cont.BackgroundTransparency=1 cont.Parent=root
local pages,tabBtns,tabIndicators={},{},{}

local function makeButtonStyle(btn)
 Instance.new("UICorner",btn).CornerRadius=UDim.new(0,9)
 local st=Instance.new("UIStroke",btn) st.Color=Color3.fromRGB(255,255,255) st.Thickness=1 st.Transparency=0.82
 local g=Instance.new("UIGradient",btn) g.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(100,100,110)),ColorSequenceKeypoint.new(1,Color3.fromRGB(78,78,86))}) g.Rotation=90
 return st,g
end

local function mPage(n)
 local f=Instance.new("ScrollingFrame") f.Name=n f.Size=UDim2.new(1,0,1,0) f.BackgroundTransparency=1 f.BorderSizePixel=0 f.ScrollBarThickness=4 f.ScrollBarImageColor3=Color3.fromRGB(255,255,255) f.CanvasSize=UDim2.new() f.AutomaticCanvasSize=Enum.AutomaticSize.Y f.Visible=false f.Parent=cont
 local sbg=Instance.new("UIGradient",f) sbg.Color=RAINBOW
 local l=Instance.new("UIListLayout",f) l.Padding=UDim.new(0,10)
 pages[n]=f return f
end

local function mTab(n)
 local b=Instance.new("TextButton") b.Size=UDim2.new(1,-6,0,46) b.Position=UDim2.new(0,6,0,0) b.BackgroundColor3=Color3.fromRGB(80,80,88) b.BorderSizePixel=0 b.Text=n b.TextColor3=Color3.fromRGB(230,230,235) b.Font=Enum.Font.GothamBold b.TextSize=15 b.AutoButtonColor=false b.Parent=tabs
 makeButtonStyle(b) tabBtns[#tabBtns+1]=b makeRipple(b)
 local ind=Instance.new("Frame") ind.Size=UDim2.new(0,3,0,0) ind.Position=UDim2.new(0,0,.5,0) ind.AnchorPoint=Vector2.new(0,0.5) ind.BackgroundColor3=Color3.fromRGB(255,255,255) ind.BorderSizePixel=0 ind.Parent=b Instance.new("UICorner",ind).CornerRadius=UDim.new(0,2)
 local ig=Instance.new("UIGradient",ind) ig.Color=RAINBOW ig.Rotation=90 tabIndicators[#tabIndicators+1]=ind
 b.MouseEnter:Connect(function() if curTab~=n then tw(b,{Time=0.14},{BackgroundColor3=Color3.fromRGB(96,96,104)}) end end)
 b.MouseLeave:Connect(function() if curTab~=n then tw(b,{Time=0.14},{BackgroundColor3=Color3.fromRGB(80,80,88)}) end end)
 b.MouseButton1Click:Connect(function()
  curTab=n
  for k,v in pairs(pages) do v.Visible=(k==n) end
  for i,c in ipairs(tabBtns) do
   local act=(c==b)
   tw(c,{Time=0.16},{BackgroundColor3=act and Color3.fromRGB(110,110,120) or Color3.fromRGB(80,80,88)})
   tw(tabIndicators[i],{Time=0.2},{Size=UDim2.new(0,3,0,act and 28 or 0)})
  end
 end)
 return b
end

local function mTog(p,lb,k)
 local r=Instance.new("Frame") r.Size=UDim2.new(1,0,0,48) r.BackgroundColor3=Color3.fromRGB(80,80,88) r.Parent=p
 local st=makeButtonStyle(r)
 local l=Instance.new("TextLabel") l.Size=UDim2.new(1,-72,1,0) l.Position=UDim2.new(0,16,0,0) l.BackgroundTransparency=1 l.Text=lb l.TextColor3=Color3.fromRGB(232,232,236) l.TextXAlignment=Enum.TextXAlignment.Left l.Font=Enum.Font.GothamMedium l.TextSize=14 l.Parent=r
 local sw=Instance.new("TextButton") sw.Size=UDim2.new(0,50,0,22) sw.Position=UDim2.new(1,-64,.5,-11) sw.BackgroundColor3=Color3.fromRGB(48,48,54) sw.Text="" sw.AutoButtonColor=false sw.BorderSizePixel=0 sw.Parent=r Instance.new("UICorner",sw).CornerRadius=UDim.new(0,11)
 local swStroke=Instance.new("UIStroke",sw) swStroke.Color=Color3.fromRGB(0,0,0) swStroke.Thickness=1 swStroke.Transparency=0.55
 local swGrad=Instance.new("UIGradient",sw) swGrad.Color=RAINBOW swGrad.Enabled=false
 local kn=Instance.new("Frame") kn.Size=UDim2.new(0,18,0,18) kn.Position=UDim2.new(0,2,.5,-9) kn.BackgroundColor3=Color3.fromRGB(245,245,248) kn.Parent=sw Instance.new("UICorner",kn).CornerRadius=UDim.new(0,9)
 local knStroke=Instance.new("UIStroke",kn) knStroke.Color=Color3.fromRGB(0,0,0) knStroke.Thickness=1 knStroke.Transparency=0.78
 local function rf(anim)
  local t=anim and 0.18 or 0
  if S[k] then
   tw(sw,{Time=t},{BackgroundColor3=Color3.fromRGB(255,255,255)}) swGrad.Enabled=true
   tw(kn,{Time=t,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.Out},{Position=UDim2.new(1,-20,.5,-9)})
  else
   swGrad.Enabled=false
   tw(sw,{Time=t},{BackgroundColor3=Color3.fromRGB(48,48,54)})
   tw(kn,{Time=t,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.Out},{Position=UDim2.new(0,2,.5,-9)})
  end
 end
 sw.MouseButton1Click:Connect(function() S[k]=not S[k] rf(true) end)
 rf(false)
 r.MouseEnter:Connect(function() tw(r,{Time=0.14},{BackgroundColor3=Color3.fromRGB(90,90,98)}) tw(st,{Time=0.14},{Transparency=0.55}) end)
 r.MouseLeave:Connect(function() tw(r,{Time=0.14},{BackgroundColor3=Color3.fromRGB(80,80,88)}) tw(st,{Time=0.14},{Transparency=0.82}) end)
end

local function mAction(p,txt,cb,isDanger)
 local b=Instance.new("TextButton") b.Size=UDim2.new(1,0,0,42) b.BorderSizePixel=0 b.Text=txt b.TextColor3=Color3.fromRGB(240,240,245) b.Font=Enum.Font.GothamBold b.TextSize=14 b.AutoButtonColor=false b.Parent=p
 local base=isDanger and Color3.fromRGB(120,60,68) or Color3.fromRGB(94,94,102)
 local hover=isDanger and Color3.fromRGB(152,72,84) or Color3.fromRGB(114,114,124)
 b.BackgroundColor3=base
 local st=makeButtonStyle(b)
 makeRipple(b)
 b.MouseEnter:Connect(function() tw(b,{Time=0.14},{BackgroundColor3=hover}) tw(st,{Time=0.14},{Transparency=0.4}) end)
 b.MouseLeave:Connect(function() tw(b,{Time=0.14},{BackgroundColor3=base}) tw(st,{Time=0.14},{Transparency=0.82}) end)
 b.MouseButton1Down:Connect(function() tw(b,{Time=0.06},{Size=UDim2.new(0.97,0,0.94,0)}) end)
 b.MouseButton1Up:Connect(function() tw(b,{Time=0.09,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.Out},{Size=UDim2.new(1,0,0,42)}) end)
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

local wlTitle=Instance.new("TextLabel") wlTitle.Size=UDim2.new(1,0,0,22) wlTitle.BackgroundTransparency=1 wlTitle.Text="Whitelist de Nomes (comprar à distância)" wlTitle.TextColor3=Color3.fromRGB(230,230,235) wlTitle.TextXAlignment=Enum.TextXAlignment.Left wlTitle.Font=Enum.Font.GothamBold wlTitle.TextSize=13 wlTitle.Parent=pM
local wlBox=Instance.new("Frame") wlBox.Size=UDim2.new(1,0,0,36) wlBox.BackgroundColor3=Color3.fromRGB(68,68,76) wlBox.Parent=pM Instance.new("UICorner",wlBox).CornerRadius=UDim.new(0,9)
local wlInput=Instance.new("TextBox") wlInput.Size=UDim2.new(1,-86,1,-8) wlInput.Position=UDim2.new(0,8,0,4) wlInput.BackgroundTransparency=1 wlInput.PlaceholderText="Digite o nome do brainrot..." wlInput.PlaceholderColor3=Color3.fromRGB(140,140,150) wlInput.Text="" wlInput.TextColor3=Color3.fromRGB(240,240,245) wlInput.Font=Enum.Font.Gotham wlInput.TextSize=13 wlInput.TextXAlignment=Enum.TextXAlignment.Left wlInput.ClearTextOnFocus=false wlInput.Parent=wlBox
local wlAdd=Instance.new("TextButton") wlAdd.Size=UDim2.new(0,70,1,-8) wlAdd.Position=UDim2.new(1,-76,0,4) wlAdd.BackgroundColor3=Color3.fromRGB(95,180,115) wlAdd.BorderSizePixel=0 wlAdd.Text="Adicionar" wlAdd.TextColor3=Color3.fromRGB(255,255,255) wlAdd.Font=Enum.Font.GothamBold wlAdd.TextSize=12 wlAdd.AutoButtonColor=false wlAdd.Parent=wlBox Instance.new("UICorner",wlAdd).CornerRadius=UDim.new(0,6) makeRipple(wlAdd)

local wlList=Instance.new("Frame") wlList.Size=UDim2.new(1,0,0,10) wlList.BackgroundColor3=Color3.fromRGB(68,68,76) wlList.Parent=pM Instance.new("UICorner",wlList).CornerRadius=UDim.new(0,9)
local wlPad=Instance.new("UIPadding",wlList) wlPad.PaddingLeft=UDim.new(0,8) wlPad.PaddingRight=UDim.new(0,8) wlPad.PaddingTop=UDim.new(0,6) wlPad.PaddingBottom=UDim.new(0,6)
local wlLayout=Instance.new("UIListLayout",wlList) wlLayout.Padding=UDim.new(0,4) wlLayout.SortOrder=Enum.SortOrder.LayoutOrder
wlList.AutomaticSize=Enum.AutomaticSize.Y
local wlEmpty=Instance.new("TextLabel") wlEmpty.Size=UDim2.new(1,0,0,24) wlEmpty.BackgroundTransparency=1 wlEmpty.Text="Nenhum nome adicionado ainda" wlEmpty.TextColor3=Color3.fromRGB(150,150,160) wlEmpty.Font=Enum.Font.Gotham wlEmpty.TextSize=12 wlEmpty.TextXAlignment=Enum.TextXAlignment.Left wlEmpty.Parent=wlList

local function renderWhitelist()
 for _,c in ipairs(wlList:GetChildren()) do if (c:IsA("Frame") or c:IsA("TextLabel")) and c~=wlEmpty then c:Destroy() end end
 if #pullNames==0 then wlEmpty.Visible=true wlEmpty.Parent=wlList return end
 wlEmpty.Visible=false
 for i,nm in ipairs(pullNames) do
  local row=Instance.new("Frame") row.Size=UDim2.new(1,0,0,26) row.BackgroundTransparency=1 row.LayoutOrder=i row.Parent=wlList
  local lbl=Instance.new("TextLabel") lbl.Size=UDim2.new(1,-30,1,0) lbl.BackgroundTransparency=1 lbl.Text=nm lbl.TextColor3=Color3.fromRGB(235,235,240) lbl.TextXAlignment=Enum.TextXAlignment.Left lbl.Font=Enum.Font.Gotham lbl.TextSize=12 lbl.Parent=row
  local rm=Instance.new("TextButton") rm.Size=UDim2.new(0,24,0,22) rm.Position=UDim2.new(1,-24,.5,-11) rm.BackgroundColor3=Color3.fromRGB(120,60,68) rm.BorderSizePixel=0 rm.Text="x" rm.TextColor3=Color3.fromRGB(255,255,255) rm.Font=Enum.Font.GothamBold rm.TextSize=12 rm.AutoButtonColor=false rm.Parent=row Instance.new("UICorner",rm).CornerRadius=UDim.new(0,5) makeRipple(rm)
  rm.MouseButton1Click:Connect(function() table.remove(pullNames,i) renderWhitelist() end)
 end
end

local function addPullName()
 local nm=wlInput.Text if not nm or nm=="" then return end
 nm=string.gsub(string.gsub(nm,"^%s+",""),"%s+$","")
 if nm=="" then return end
 for _,ex in ipairs(pullNames) do if string.lower(ex)==string.lower(nm) then return end end
 pullNames[#pullNames+1]=nm wlInput.T
