if _G.SPECTURNE_UNLOAD then
 pcall(_G.SPECTURNE_UNLOAD)
 _G.SPECTURNE_UNLOAD=nil
end
local function SpecTurneMain()
local P=game:GetService("Players")
local LP=P.LocalPlayer
local PG=LP:WaitForChild("PlayerGui")
local RS=game:GetService("ReplicatedStorage")
local TS=game:GetService("TweenService")
local L=game:GetService("Lighting")
local UIS=game:GetService("UserInputService")
local R=game:GetService("RunService")
local C=Color3.fromRGB
local U=UDim2.new
local S={AutoBuy=false,AutoBuyAFK=false,AutoPullByName=false,Freeze=false,Noclip=false,ESP=false,Fly=false,AutoRefresh=true}
local RAR={
{"Incomum",C(95,230,115),true,"incomum|uncommon"},
{"Raro",C(70,160,255),true,"raro|rare"},
{"Épico",C(180,90,255),true,"épico|epico|epic"},
{"Lendário",C(255,190,50),true,"lendário|lendario|legendary|lend"},
{"Mítico",C(255,65,65),true,"mítico|mitico|mythic"},
{"Secreto",C(230,230,240),true,"secreto|secret"},
{"Estelar",C(255,105,210),true,"estelar|stellar"},
{"Comum",C(175,175,185),true,"comum|common"}
}
local WL={}
local lastUse={}
local followE=nil
local followRot=nil
local freezeCF=nil
local alive=true
local baseMark={}
local lastMark=0
local flyV=nil
local flyF=nil
local flyHud=nil
local flyUp=false
local flyDown=false
for _,n in ipairs({"SpecTurne","SpecTurneFlyHud"}) do
 local o=PG:FindFirstChild(n)
 if o then o:Destroy() end
end
local gui=Instance.new("ScreenGui")
gui.Name="SpecTurne"
gui.ResetOnSpawn=false
gui.IgnoreGuiInset=true
gui.DisplayOrder=9999
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Parent=PG
local blur=Instance.new("BlurEffect")
blur.Size=10
blur.Parent=L
local root=Instance.new("Frame")
root.Size=U(0,650,0,450)
root.Position=U(.5,-325,.5,-225)
root.BackgroundColor3=C(45,45,52)
root.BorderSizePixel=0
root.ClipsDescendants=true
root.Parent=gui
Instance.new("UICorner",root).CornerRadius=UDim.new(0,12)
local T=Instance.new("TextLabel")
T.Size=U(0,300,0,32)
T.Position=U(0,16,0,10)
T.BackgroundTransparency=1
T.Text="SpecTurne"
T.TextColor3=C(255,255,255)
T.Font=Enum.Font.GothamBlack
T.TextSize=22
T.TextXAlignment=Enum.TextXAlignment.Left
T.Parent=root
local CL=Instance.new("TextButton")
CL.Size=U(0,30,0,30)
CL.Position=U(1,-44,0,14)
CL.BackgroundColor3=C(70,70,80)
CL.Text="x"
CL.TextColor3=C(255,255,255)
CL.Font=Enum.Font.GothamBold
CL.AutoButtonColor=false
CL.Parent=root
CL.MouseButton1Click:Connect(function()
 alive=false
 pcall(function() gui:Destroy() end)
 pcall(function() blur:Destroy() end)
end)
local tabs=Instance.new("Frame")
tabs.Size=U(0,110,0,360)
tabs.Position=U(0,16,0,60)
tabs.BackgroundTransparency=1
tabs.Parent=root
local tl=Instance.new("UIListLayout")
tl.Padding=UDim.new(0,8)
tl.Parent=tabs
local cont=Instance.new("Frame")
cont.Size=U(1,-146,1,-76)
cont.Position=U(0,134,0,60)
cont.BackgroundTransparency=1
cont.Parent=root
local pages={}
local tbs={}
local function page(n)
 local f=Instance.new("ScrollingFrame")
 f.Size=U(1,0,1,0)
 f.BackgroundTransparency=1
 f.BorderSizePixel=0
 f.ScrollBarThickness=3
 f.CanvasSize=U(0,0)
 f.AutomaticCanvasSize=Enum.AutomaticSize.Y
 f.Visible=false
 f.Parent=cont
 local l=Instance.new("UIListLayout")
 l.Padding=UDim.new(0,8)
 l.Parent=f
 pages[n]=f
 return f
end
local function tab(n)
 local b=Instance.new("TextButton")
 b.Size=U(1,0,0,40)
 b.BackgroundColor3=C(80,80,88)
 b.BorderSizePixel=0
 b.Text=n
 b.TextColor3=C(255,255,255)
 b.Font=Enum.Font.GothamBold
 b.TextSize=14
 b.AutoButtonColor=false
 b.Parent=tabs
 tbs[#tbs+1]=b
 b.MouseButton1Click:Connect(function()
  for k,v in pairs(pages) do v.Visible=(k==n) end
  for _,c in ipairs(tbs) do
   c.BackgroundColor3=(c==b) and C(110,110,120) or C(80,80,88)
  end
 end)
 return b
end
local function tog(p,txt,key)
 local r=Instance.new("Frame")
 r.Size=U(1,0,0,40)
 r.BackgroundColor3=C(80,80,88)
 r.Parent=p
 local l=Instance.new("TextLabel")
 l.Size=U(1,-60,1,0)
 l.Position=U(0,12,0,0)
 l.BackgroundTransparency=1
 l.Text=txt
 l.TextColor3=C(255,255,255)
 l.Font=Enum.Font.Gotham
 l.TextSize=13
 l.TextXAlignment=Enum.TextXAlignment.Left
 l.Parent=r
 local sw=Instance.new("TextButton")
 sw.Size=U(0,42,0,20)
 sw.Position=U(1,-52,.5,-10)
 sw.BackgroundColor3=C(48,48,54)
 sw.Text=""
 sw.AutoButtonColor=false
 sw.Parent=r
 local kn=Instance.new("Frame")
 kn.Size=U(0,16,0,16)
 kn.BackgroundColor3=C(255,255,255)
 kn.Parent=sw
 local function rf()
  if S[key] then
   sw.BackgroundColor3=C(95,180,115)
   kn.Position=U(1,-18,.5,-8)
  else
   sw.BackgroundColor3=C(48,48,54)
   kn.Position=U(0,2,.5,-8)
  end
 end
 sw.MouseButton1Click:Connect(function()
  S[key]=not S[key]
  rf()
 end)
 rf()
end
local pM=page("Main")
local pS=page("Seguir")
tog(pM,"Auto Buy (perto)","AutoBuy")
tog(pM,"Auto Buy AFK (sem teleporte)","AutoBuyAFK")
tog(pM,"Whitelist (sem teleporte)","AutoPullByName")
tog(pM,"Freeze Position","Freeze")
tog(pM,"Noclip","Noclip")
tog(pM,"Player ESP","ESP")
tog(pM,"Fly","Fly")
local wt=Instance.new("TextLabel")
wt.Size=U(1,0,0,20)
wt.BackgroundTransparency=1
wt.Text="Whitelist de Nomes"
wt.TextColor3=C(255,255,255)
wt.TextXAlignment=Enum.TextXAlignment.Left
wt.Font=Enum.Font.GothamBold
wt.TextSize=13
wt.Parent=pM
local wb=Instance.new("Frame")
wb.Size=U(1,0,0,34)
wb.BackgroundColor3=C(68,68,76)
wb.Parent=pM
local wi=Instance.new("TextBox")
wi.Size=U(1,-74,1,-8)
wi.Position=U(0,8,0,4)
wi.BackgroundTransparency=1
wi.PlaceholderText="Nome do brainrot..."
wi.Text=""
wi.TextColor3=C(255,255,255)
wi.Font=Enum.Font.Gotham
wi.TextSize=13
wi.Parent=wb
local wa=Instance.new("TextButton")
wa.Size=U(0,62,1,-8)
wa.Position=U(1,-68,0,4)
wa.BackgroundColor3=C(95,180,115)
wa.Text="Add"
wa.TextColor3=C(255,255,255)
wa.Font=Enum.Font.GothamBold
wa.TextSize=12
wa.AutoButtonColor=false
wa.Parent=wb
local wl=Instance.new("Frame")
wl.Size=U(1,0,0,10)
wl.BackgroundColor3=C(68,68,76)
wl.Parent=pM
local wp=Instance.new("UIPadding")
wp.PaddingLeft=UDim.new(0,8)
wp.PaddingRight=UDim.new(0,8)
wp.PaddingTop=UDim.new(0,4)
wp.PaddingBottom=UDim.new(0,4)
wp.Parent=wl
local wll=Instance.new("UIListLayout")
wll.Padding=UDim.new(0,4)
wll.Parent=wl
wl.AutomaticSize=Enum.AutomaticSize.Y
local function rWL()
 for _,c in ipairs(wl:GetChildren()) do
  if c:IsA("Frame") or c:IsA("TextLabel") then c:Destroy() end
 end
 if #WL==0 then
  local e=Instance.new("TextLabel")
  e.Size=U(1,0,0,20)
  e.BackgroundTransparency=1
  e.Text="vazio"
  e.TextColor3=C(150,150,160)
  e.TextXAlignment=Enum.TextXAlignment.Left
  e.Font=Enum.Font.Gotham
  e.TextSize=11
  e.Parent=wl
  return
 end
 for i,nm in ipairs(WL) do
  local row=Instance.new("Frame")
  row.Size=U(1,0,0,22)
  row.BackgroundTransparency=1
  row.Parent=wl
  local l=Instance.new("TextLabel")
  l.Size=U(1,-26,1,0)
  l.BackgroundTransparency=1
  l.Text=nm
  l.TextColor3=C(255,255,255)
  l.TextXAlignment=Enum.TextXAlignment.Left
  l.Font=Enum.Font.Gotham
  l.TextSize=12
  l.Parent=row
  local rm=Instance.new("TextButton")
  rm.Size=U(0,22,0,20)
  rm.Position=U(1,-22,.5,-10)
  rm.BackgroundColor3=C(120,60,68)
  rm.Text="x"
  rm.TextColor3=C(255,255,255)
  rm.Font=Enum.Font.GothamBold
  rm.TextSize=11
  rm.Parent=row
  rm.MouseButton1Click:Connect(function()
   table.remove(WL,i)
   rWL()
  end)
 end
end
wa.MouseButton1Click:Connect(function()
 local nm=string.gsub(string.gsub(wi.Text,"^%s+",""),"%s+$","")
 if nm=="" then return end
 for _,v in ipairs(WL) do
  if string.lower(v)==string.lower(nm) then return end
 end
 WL[#WL+1]=nm
 wi.Text=""
 rWL()
end)
local rt=Instance.new("TextLabel")
rt.Size=U(1,0,0,20)
rt.BackgroundTransparency=1
rt.Text="Raridades (Auto AFK)"
rt.TextColor3=C(255,255,255)
rt.TextXAlignment=Enum.TextXAlignment.Left
rt.Font=Enum.Font.GothamBold
rt.TextSize=13
rt.Parent=pM
local rg=Instance.new("Frame")
rg.Size=U(1,0,0,108)
rg.BackgroundColor3=C(68,68,76)
rg.Parent=pM
local rl=Instance.new("UIGridLayout")
rl.CellSize=U(.46,0,0,22)
rl.CellPadding=U(.02,0,0,5)
rl.Parent=rg
for _,r in ipairs(RAR) do
 local b=Instance.new("TextButton")
 b.Size=U(.46,0,0,22)
 b.BorderSizePixel=0
 b.Text=r[1]
 b.Font=Enum.Font.GothamBold
 b.TextSize=11
 b.AutoButtonColor=false
 b.Parent=rg
 local function pt()
  if r[3] then
   b.BackgroundColor3=r[2]
   b.TextColor3=C(20,20,24)
  else
   b.BackgroundColor3=C(50,50,56)
   b.TextColor3=C(140,140,150)
  end
 end
 b.MouseButton1Click:Connect(function()
  r[3]=not r[3]
  pt()
 end)
 pt()
end
local st1=Instance.new("TextLabel")
st1.Size=U(1,0,0,26)
st1.BackgroundTransparency=1
st1.Text=""
st1.TextColor3=C(175,200,175)
st1.Font=Enum.Font.Gotham
st1.TextSize=11
st1.TextWrapped=true
st1.Parent=pM
local stopB=Instance.new("TextButton")
stopB.Size=U(1,0,0,36)
stopB.BackgroundColor3=C(120,60,68)
stopB.Text="Parar de seguir"
stopB.TextColor3=C(255,255,255)
stopB.Font=Enum.Font.GothamBold
stopB.TextSize=13
stopB.AutoButtonColor=false
stopB.Parent=pS
local st2=Instance.new("TextLabel")
st2.Size=U(1,0,0,22)
st2.BackgroundTransparency=1
st2.Text=""
st2.TextColor3=C(175,200,175)
st2.Font=Enum.Font.Gotham
st2.TextSize=11
st2.Parent=pS
local listF=Instance.new("Frame")
listF.Size=U(1,0,0,10)
listF.BackgroundTransparency=1
listF.Parent=pS
local listL=Instance.new("UIListLayout")
listL.Padding=UDim.new(0,6)
listL.Parent=listF
listF.AutomaticSize=Enum.AutomaticSize.Y
local refB=Instance.new("TextButton")
refB.Size=U(1,0,0,36)
refB.BackgroundColor3=C(100,100,110)
refB.Text="Atualizar lista"
refB.TextColor3=C(255,255,255)
refB.Font=Enum.Font.GothamBold
refB.TextSize=13
refB.AutoButtonColor=false
refB.Parent=pS
tog(pS,"Atualizar lista sozinho","AutoRefresh")
tab("Main")
tab("Seguir")
pages["Main"].Visible=true
tbs[1].BackgroundColor3=C(110,110,120)
