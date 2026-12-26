local statusBar=Instance.new("Frame")
statusBar.Size=U(1,-28,0,22)
statusBar.Position=U(0,14,1,-30)
statusBar.BackgroundColor3=C(36,36,42)
statusBar.BorderSizePixel=0
statusBar.Parent=root
Instance.new("UICorner",statusBar).CornerRadius=UDim.new(0,6)

local dot=Instance.new("Frame")
dot.Size=U(0,8,0,8)
dot.Position=U(0,8,.5,-4)
dot.BackgroundColor3=C(95,230,115)
dot.BorderSizePixel=0
dot.Parent=statusBar
Instance.new("UICorner",dot).CornerRadius=UDim.new(0,4)

local statLabel=Instance.new("TextLabel")
statLabel.Size=U(1,-60,1,0)
statLabel.Position=U(0,22,0,0)
statLabel.BackgroundTransparency=1
statLabel.Text="online"
statLabel.TextColor3=C(180,190,200)
statLabel.TextXAlignment=Enum.TextXAlignment.Left
statLabel.Font=Enum.Font.GothamMedium
statLabel.TextSize=10
statLabel.Parent=statusBar

local fpsLabel=Instance.new("TextLabel")
fpsLabel.Size=U(0,80,1,0)
fpsLabel.Position=U(1,-86,0,0)
fpsLabel.BackgroundTransparency=1
fpsLabel.Text="60 FPS"
fpsLabel.TextColor3=C(180,190,200)
fpsLabel.TextXAlignment=Enum.TextXAlignment.Right
fpsLabel.Font=Enum.Font.GothamMedium
fpsLabel.TextSize=10
fpsLabel.Parent=statusBar

task.spawn(function()
 while alive do
  local dt=os.clock()-fpsTimer
  fpsTimer=os.clock()
  fpsFrames=fpsFrames+1
  if dt>=0.5 then
   fpsValue=math.floor(fpsFrames/dt)
   fpsFrames=0
   if fpsLabel then fpsLabel.Text=fpsValue.." FPS" end
  end
  R.RenderStepped:Wait()
 end
end)

local function animateOpen()
 setBlur(true,0.45)
 root.Size=U(0,540,0,370)
 root.Position=U(.5,-270,.5,-185)
 root.BackgroundTransparency=0.35
 shadow.BackgroundTransparency=1
 shadow2.BackgroundTransparency=1
 shadow.Visible=true
 shadow2.Visible=true
 root.Visible=true
 tw(root,{Time=0.5,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.Out},{
  Size=U(0,650,0,450),Position=U(.5,-325,.5,-225),BackgroundTransparency=0
 })
 tw(shadow,{Time=0.55,DelayTime=0.08},{BackgroundTransparency=0.68})
 tw(shadow2,{Time=0.6,DelayTime=0.14},{BackgroundTransparency=0.86})
 avWrap.Size=U(0,0,0,0)
 CL.Size=U(0,0,0,0)
 T.TextTransparency=1
 sub.TextTransparency=1
 RB.Size=U(0,0,0,2)
 RB.Position=U(0.5,0,0,60)
 tw(avWrap,{Time=0.4,DelayTime=0.15,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.Out},{Size=U(0,42,0,42)})
 tw(CL,{Time=0.4,DelayTime=0.2,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.Out},{Size=U(0,32,0,32)})
 tw(T,{Time=0.3,DelayTime=0.15},{TextTransparency=0})
 tw(sub,{Time=0.3,DelayTime=0.22},{TextTransparency=0})
 tw(RB,{Time=0.45,DelayTime=0.18,Easing=Enum.EasingStyle.Quart,Direction=Enum.EasingDirection.Out},{
  Size=U(1,-28,0,2),Position=U(0,14,0,60)
 })
 tabs.Position=U(0,-18,0,70)
 cont.Position=U(0,142,0,70)
 tw(tabs,{Time=0.38,DelayTime=0.2,Easing=Enum.EasingStyle.Quart,Direction=Enum.EasingDirection.Out},{Position=U(0,18,0,70)})
 tw(cont,{Time=0.38,DelayTime=0.24,Easing=Enum.EasingStyle.Quart,Direction=Enum.EasingDirection.Out},{Position=U(0,162,0,70)})
end

local function animateClose()
 setBlur(false,0.35)
 tw(shadow,{Time=0.28},{BackgroundTransparency=1})
 tw(shadow2,{Time=0.32},{BackgroundTransparency=1})
 tw(root,{Time=0.3,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.In},{
  Size=U(0,540,0,370),Position=U(.5,-270,.5,-185),BackgroundTransparency=0.35
 })
 task.delay(0.32,function()
  if root then root.Visible=false end
  if shadow then shadow.Visible=false end
  if shadow2 then shadow2.Visible=false end
  if RE then RE.Visible=true end
 end)
end

local function hidePanel() animateClose() end
local function showPanel() RE.Visible=false animateOpen() end
CL.MouseButton1Click:Connect(hidePanel)
RE.MouseButton1Click:Connect(showPanel)

UIS.InputChanged:Connect(function(input)
 if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then
  local rel=Vector2.new(
   (input.Position.X-root.AbsolutePosition.X)/math.max(root.AbsoluteSize.X,1),
   (input.Position.Y-root.AbsolutePosition.Y)/math.max(root.AbsoluteSize.Y,1)
  )
  if rel.X>=-0.2 and rel.X<=1.2 and rel.Y>=-0.2 and rel.Y<=1.2 then
   tw(light,{Time=0.18},{Position=U(rel.X,0,rel.Y,0)})
  end
 end
end)

animateOpen()

local function cList()
 for _,c in ipairs(listF:GetChildren()) do
  if c:IsA("Frame") then c:Destroy() end
 end
end

local function HRP()
 local c=LP.Character
 return c and c:FindFirstChild("HumanoidRootPart")
end

local function pPos(p)
 local o=p.Parent
 if o and o:IsA("Attachment") then return o.WorldPosition end
 local cur=o
 local lm=nil
 while cur and cur~=workspace do
  if cur:IsA("BasePart") then return cur.Position end
  if cur:IsA("Model") then lm=cur end
  cur=cur.Parent
 end
 if lm then
  local ok,cf=pcall(function() return lm:GetPivot() end)
  if ok and cf then return cf.Position end
 end
 return nil
end

local function mPos(m)
 if not m or not m.Parent then return nil end
 if m:IsA("BasePart") then return m.Position end
 local ok,cf=pcall(function() return m:GetPivot() end)
 if ok and cf then return cf.Position end
 local pt=m:FindFirstChildWhichIsA("BasePart",true)
 return pt and pt.Position or nil
end

local function rMod(p)
 local cur=p.Parent
 local cand=nil
 while cur and cur~=workspace do
  if cur:IsA("Model") then
   cand=cur
   local par=cur.Parent
   if par==workspace or (par and par:IsA("Folder")) then return cur end
  end
  cur=cur.Parent
 end
 return cand
end

local function tPrm(p)
 if not p or not p.Parent then return false end
 if fireproximityprompt then
  local ok=pcall(function() fireproximityprompt(p) end)
  if ok then return true end
 end
 return pcall(function()
  p:InputHoldBegin()
  task.wait(.04)
  p:InputHoldEnd()
 end)
end

local function isBuy(p)
 local a=string.lower(p.ActionText or "")
 local o=string.lower(p.ObjectText or "")
 if a:find("comprar",1,true) or a:find("buy",1,true) then return true end
 if o:find("comprar",1,true) or o:find("buy",1,true) then return true end
 if a:find("%$") then return true end
 return false
end

local function isExactCollectWord(tx)
 tx=string.lower(tx or "")
 if tx:find("coletar",1,true) or tx:find("collect",1,true) then return true end
 if tx:find("entregar",1,true) or tx:find("deliver",1,true) then return true end
 if tx:find("área de meta",1,true) or tx:find("area de meta",1,true) then return true end
 if tx:find("área de coleta",1,true) or tx:find("area de coleta",1,true) then return true end
 return false
end

local function isCollect(p)
 if isExactCollectWord(p.ActionText) or isExactCollectWord(p.ObjectText) then return true end
 local par=p.Parent
 if par then
  for _,d in ipairs(par:GetDescendants()) do
   if d:IsA("TextLabel") and isExactCollectWord(d.Text) then return true end
  end
 end
 return false
end

local function aPrm()
 local o={}
 local s={}
 local function add(r)
  if not r then return end
  for _,d in ipairs(r:GetDescendants()) do
   if d:IsA("ProximityPrompt") and d.Enabled and not s[d] then
    s[d]=true
    o[#o+1]=d
   end
  end
 end
 add(workspace)
 add(RS)
 if LP.Character then add(LP.Character) end
 return o
end

local function matchRarityText(tx)
 if not tx or tx=="" then return nil end
 local low=string.lower(tx)
 for _,r in ipairs(RARITIES) do
  for _,k in ipairs(r.keys) do
   if low:find(k,1,true) then
    if r.name=="Comum" and low:find("incomum",1,true) then
    else return r end
   end
  end
 end
 return nil
end

local function getRarity(prompt,model)
 for _,obj in ipairs({prompt,model}) do
  if obj then
   local ok,attr=pcall(function() return obj:GetAttribute("Rarity") or obj:GetAttribute("rarity") end)
   if ok and attr then
    local r=matchRarityText(tostring(attr))
    if r then return r end
   end
  end
 end
 local function scanObj(rootObj)
  if not rootObj then return nil end
  for _,d in ipairs(rootObj:GetDescendants()) do
   if d:IsA("TextLabel") or d:IsA("TextButton") then
    local r=matchRarityText(d.Text)
    if r then return r end
   elseif d:IsA("StringValue") then
    local r=matchRarityText(d.Value)
    if r then return r end
   elseif d:IsA("Folder") or d:IsA("Model") then
    local r=matchRarityText(d.Name)
    if r then return r end
   end
  end
  return nil
 end
 local r=scanObj(model) or scanObj(prompt)
 if r then return r end
 if prompt and prompt.Parent then
  r=scanObj(prompt.Parent)
  if r then return r end
 end
 return nil
end

local function isRarityEnabled(rar)
 if not rar then return true end
 return rar.on
end

local function matchesWhitelist(name)
 if not name or #pullNames==0 then return false end
 local low=string.lower(name)
 for _,wanted in ipairs(pullNames) do
  local w=string.lower(wanted)
  if low==w or low:find(w,1,true) then return true end
 end
 return false
end

local function scan()
 local o={}
 local hrp=HRP()
 local ref=hrp and hrp.Position or Vector3.zero
 for _,d in ipairs(aPrm()) do
  if isBuy(d) then
   local pos=pPos(d)
   if pos then
    local dist=(pos-ref).Magnitude
    if dist<=2500 then
     local nm=d.ObjectText
     if not nm or nm=="" then nm=d.Parent and d.Parent.Name or "Brainrot" end
     local md=rMod(d)
     local rar=getRarity(d,md)
     o[#o+1]={prompt=d,name=nm,pos=pos,dist=dist,model=md,rarity=rar}
    end
   end
  end
 end
 table.sort(o,function(a,b) return a.dist<b.dist end)
 return o
end

local function scanMarkers()
 local now=os.clock()
 if now<lastMarkerScan+0.5 then return end
 lastMarkerScan=now
 baseMarkers={}
 for _,d in ipairs(workspace:GetDescendants()) do
  local hit=false
  if d:IsA("TextLabel") or d:IsA("TextButton") then
   hit=isExactCollectWord(d.Text)
  elseif d:IsA("ProximityPrompt") then
   hit=isExactCollectWord((d.ActionText or "").." "..(d.ObjectText or ""))
  elseif d:IsA("StringValue") then
   hit=isExactCollectWord(d.Value)
  end
  if hit then
   local pos=pPos(d)
   if pos then baseMarkers[#baseMarkers+1]={obj=d,pos=pos} end
  end
 end
end

local function findNearestMarker(refPos,radius)
 scanMarkers()
 local best=nil
 local bestD=radius or S.StopRadius
 for _,m in ipairs(baseMarkers) do
  local dist=(m.pos-refPos).Magnitude
  if dist<bestD then bestD=dist best=m end
 end
 return best,bestD
end

local function restoreRotate()
 local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
 if hum and followPrevAutoRotate~=nil then
  pcall(function() hum.AutoRotate=followPrevAutoRotate end)
 end
 followPrevAutoRotate=nil
 followBaseRot=nil
end

local function stopF()
 if followE then print("[SpecTurne] parou:",followE.name) end
 followE=nil
 restoreRotate()
end

local function moveFlat(hrp,targetPos)
 if not hrp or not hrp.Parent then return end
 local rot=followBaseRot or hrp.CFrame.Rotation
 pcall(function() hrp.CFrame=CFrame.new(targetPos)*rot end)
end

local function startF(e)
 stopF()
 followE=e
 e.model=e.model or rMod(e.prompt)
 local hrp0=HRP()
 followBaseRot=hrp0 and hrp0.CFrame.Rotation or CFrame.new()
 local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
 if hum then
  followPrevAutoRotate=hum.AutoRotate
  pcall(function() hum.AutoRotate=false end)
 end
 print("[SpecTurne] Seguir:",e.name)
 task.spawn(function()
  local t0=os.clock()
  local nb=0
  while followE==e and alive do
   task.wait(S.FollowStep)
   local m=e.model
   if not m or not m.Parent then
    local p=nil
    for _,d in ipairs(aPrm()) do
     if isBuy(d) and d.ObjectText==e.name then p=d break end
    end
    if p then e.prompt=p e.model=rMod(p) m=e.model end
   end
   local pos=nil
   if m and m.Parent then pos=mPos(m)
   elseif e.prompt and e.prompt.Parent then pos=pPos(e.prompt) end
   if not pos then st2.Text="pet sumiu" break end
   local hrp=HRP()
   if not hrp then break end

   local mark,md=findNearestMarker(pos,S.MetaRadius)
   if mark then
    moveFlat(hrp,pos+Vector3.new(0,S.FollowH,0))
    local nearestPr=nil
    local nearestPrD=999
    for _,d in ipairs(aPrm()) do
     if isCollect(d) then
      local pp=pPos(d)
      if pp then
       local dd=(pp-pos).Magnitude
       if dd<nearestPrD and dd<=18 then nearestPrD=dd nearestPr=d end
      end
     end
    end
    if nearestPr then task.wait(0.05) tPrm(nearestPr) end
    st2.Text="parou na base: "..e.name
    followE=nil
    restoreRotate()
    break
   end

   local col=nil
   local colD=999
   for _,d in ipairs(aPrm()) do
    if isCollect(d) then
     local pp=pPos(d)
     if pp then
      local dd=(pp-pos).Magnitude
      if dd<colD and dd<=S.StopRadius then colD=dd col=d end
     end
    end
   end
   if col then
    local cpos=pPos(col)
    if cpos then moveFlat(hrp,cpos+Vector3.new(0,S.FollowH,0)) end
    task.wait(0.06)
    tPrm(col)
    st2.Text="coletou e parou: "..e.name
    followE=nil
    restoreRotate()
    break
   end

   moveFlat(hrp,pos+Vector3.new(0,S.FollowH,0))
   local dist=(hrp.Position-pos).Magnitude
   if dist<=S.FollowBuyDist and os.clock()>=nb then
    nb=os.clock()+S.FollowBuyEvery
    local pr=e.prompt
    if not pr or not pr.Parent then
     for _,d in ipairs(aPrm()) do
      if isBuy(d) and d.ObjectText==e.name then pr=d break end
     end
     e.prompt=pr
    end
    if pr then tPrm(pr) end
    st2.Text=string.format("seguindo %s (%.0fm)",e.name,dist)
   else
    st2.Text=string.format("seguindo %s (%.0fm)",e.name,dist)
   end
   if os.clock()-t0>S.FollowMax then st2.Text="tempo esgotado" break end
  end
  if followE==e then followE=nil end
  restoreRotate()
  print("[SpecTurne] fim:",e.name)
 end)
end

btnStop.MouseButton1Click:Connect(function()
 if followE then st2.Text="parou de seguir" stopF() end
end)

local function refresh()
 cList()
 local list=scan()
 if #list==0 then st2.Text="nenhum prompt Comprar" return end
 for _,e in ipairs(list) do
  local r=Instance.new("Frame")
  r.Size=U(1,0,0,56)
  r.BackgroundColor3=C(80,80,88)
  r.Parent=listF
  local rSt,rG=makeButtonStyle(r)
  local l=Instance.new("TextLabel")
  l.Size=U(1,-142,1,0)
  l.Position=U(0,18,0,0)
  l.BackgroundTransparency=1
  local rarTxt=e.rarity and (" ["..e.rarity.name.."]") or ""
  local wlTxt=matchesWhitelist(e.name) and " ★" or ""
  l.Text=e.name..wlTxt..rarTxt.."  "..string.format("%.0fm",e.dist)
  l.TextColor3=e.rarity and e.rarity.color or C(245,245,248)
  l.TextXAlignment=Enum.TextXAlignment.Left
  l.Font=Enum.Font.GothamBold
  l.TextSize=18
  l.Parent=r
  local fb=Instance.new("TextButton")
  fb.Size=U(0,112,0,36)
  fb.Position=U(1,-124,.5,-18)
  fb.BackgroundColor3=C(94,94,102)
  fb.BorderSizePixel=0
  fb.Text="Seguir"
  fb.TextColor3=C(255,255,255)
  fb.Font=Enum.Font.GothamBold
  fb.TextSize=15
  fb.AutoButtonColor=false
  fb.Parent=r
  makeButtonStyle(fb)
  makeRipple(fb)
  fb.MouseEnter:Connect(function() tw(fb,{Time=0.1},{BackgroundColor3=C(120,120,130)}) end)
  fb.MouseLeave:Connect(function() tw(fb,{Time=0.1},{BackgroundColor3=C(94,94,102)}) end)
  r.MouseEnter:Connect(function()
   tw(r,{Time=0.14},{BackgroundColor3=C(92,92,100)})
   tw(rSt,{Time=0.14},{Transparency=0.55})
  end)
  r.MouseLeave:Connect(function()
   tw(r,{Time=0.14},{BackgroundColor3=C(80,80,88)})
   tw(rSt,{Time=0.14},{Transparency=0.82})
  end)
  fb.MouseButton1Click:Connect(function()
   st2.Text="seguindo: "..e.name
   startF(e)
  end)
 end
 st2.Text=#list.." brainrots"
end

btnRefresh.MouseButton1Click:Connect(refresh)
