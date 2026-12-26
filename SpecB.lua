 local statusBar=Instance.new("Frame")
 statusBar.Size=UDim2.new(1,-28,0,22)
 statusBar.Position=UDim2.new(0,14,1,-30)
 statusBar.BackgroundColor3=Color3.fromRGB(36,36,42)
 statusBar.BorderSizePixel=0
 statusBar.Parent=root
 Instance.new("UICorner",statusBar).CornerRadius=UDim.new(0,6)

 local dot=Instance.new("Frame")
 dot.Size=UDim2.new(0,8,0,8)
 dot.Position=UDim2.new(0,8,.5,-4)
 dot.BackgroundColor3=Color3.fromRGB(95,230,115)
 dot.BorderSizePixel=0
 dot.Parent=statusBar
 Instance.new("UICorner",dot).CornerRadius=UDim.new(0,4)

 local statLabel=Instance.new("TextLabel")
 statLabel.Size=UDim2.new(1,-60,1,0)
 statLabel.Position=UDim2.new(0,22,0,0)
 statLabel.BackgroundTransparency=1
 statLabel.Text="online"
 statLabel.TextColor3=Color3.fromRGB(180,190,200)
 statLabel.TextXAlignment=Enum.TextXAlignment.Left
 statLabel.Font=Enum.Font.GothamMedium
 statLabel.TextSize=10
 statLabel.Parent=statusBar

 local fpsLabel=Instance.new("TextLabel")
 fpsLabel.Size=UDim2.new(0,80,1,0)
 fpsLabel.Position=UDim2.new(1,-86,0,0)
 fpsLabel.BackgroundTransparency=1
 fpsLabel.Text="60 FPS"
 fpsLabel.TextColor3=Color3.fromRGB(180,190,200)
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
   RunService.RenderStepped:Wait()
  end
 end)

 local function animateOpen()
  setBlur(true, 0.45)
  root.Size=UDim2.new(0,540,0,370)
  root.Position=UDim2.new(.5,-270,.5,-185)
  root.BackgroundTransparency=0.35
  shadow.BackgroundTransparency=1
  shadow2.BackgroundTransparency=1
  shadow.Visible=true
  shadow2.Visible=true
  root.Visible=true

  tw(root,{Time=0.5,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.Out},
   {Size=UDim2.new(0,650,0,450),Position=UDim2.new(.5,-325,.5,-225),BackgroundTransparency=0})
  tw(shadow,{Time=0.55,DelayTime=0.08},{BackgroundTransparency=0.68})
  tw(shadow2,{Time=0.6,DelayTime=0.14},{BackgroundTransparency=0.86})

  avWrap.Size=UDim2.new(0,0,0,0)
  CL.Size=UDim2.new(0,0,0,0)
  T.TextTransparency=1
  sub.TextTransparency=1
  RB.Size=UDim2.new(0,0,0,2)
  RB.Position=UDim2.new(0.5,0,0,60)

  tw(avWrap,{Time=0.4,DelayTime=0.15,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.Out},{Size=UDim2.new(0,42,0,42)})
  tw(CL,{Time=0.4,DelayTime=0.2,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.Out},{Size=UDim2.new(0,32,0,32)})
  tw(T,{Time=0.3,DelayTime=0.15},{TextTransparency=0})
  tw(sub,{Time=0.3,DelayTime=0.22},{TextTransparency=0})
  tw(RB,{Time=0.45,DelayTime=0.18,Easing=Enum.EasingStyle.Quart,Direction=Enum.EasingDirection.Out},
   {Size=UDim2.new(1,-28,0,2),Position=UDim2.new(0,14,0,60)})

  tabs.Position=UDim2.new(0,-18,0,70)
  cont.Position=UDim2.new(0,142,0,70)
  tw(tabs,{Time=0.38,DelayTime=0.2,Easing=Enum.EasingStyle.Quart,Direction=Enum.EasingDirection.Out},{Position=UDim2.new(0,18,0,70)})
  tw(cont,{Time=0.38,DelayTime=0.24,Easing=Enum.EasingStyle.Quart,Direction=Enum.EasingDirection.Out},{Position=UDim2.new(0,162,0,70)})
 end

 local function animateClose()
  setBlur(false, 0.35)
  tw(shadow,{Time=0.28},{BackgroundTransparency=1})
  tw(shadow2,{Time=0.32},{BackgroundTransparency=1})
  tw(root,{Time=0.3,Easing=Enum.EasingStyle.Back,Direction=Enum.EasingDirection.In},
   {Size=UDim2.new(0,540,0,370),Position=UDim2.new(.5,-270,.5,-185),BackgroundTransparency=0.35})
  task.delay(0.32,function()
   if root then root.Visible=false end
   if shadow then shadow.Visible=false end
   if shadow2 then shadow2.Visible=false end
   if RE then RE.Visible=true end
  end)
 end

 local function hidePanel()
  animateClose()
 end

 local function showPanel()
  RE.Visible=false
  animateOpen()
 end

 CL.MouseButton1Click:Connect(hidePanel)
 RE.MouseButton1Click:Connect(showPanel)

 UIS.InputChanged:Connect(function(input)
  if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then
   local rel=Vector2.new(
    (input.Position.X-root.AbsolutePosition.X)/math.max(root.AbsoluteSize.X,1),
    (input.Position.Y-root.AbsolutePosition.Y)/math.max(root.AbsoluteSize.Y,1)
   )
   if rel.X>=-0.2 and rel.X<=1.2 and rel.Y>=-0.2 and rel.Y<=1.2 then
    tw(light,{Time=0.18},{Position=UDim2.new(rel.X,0,rel.Y,0)})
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

 local function getRarity(prompt, model)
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
   if dist<bestD then bestD=dist; best=m end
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
      if isBuy(d) and d.ObjectText==e.name then p=d; break end
     end
     if p then e.prompt=p; e.model=rMod(p); m=e.model end
    end
    local pos=nil
    if m and m.Parent then pos=mPos(m)
    elseif e.prompt and e.prompt.Parent then pos=pPos(e.prompt) end
    if not pos then st2.Text="pet sumiu"; break end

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
        if dd<nearestPrD and dd<=18 then nearestPrD=dd; nearestPr=d end
       end
      end
     end
     if nearestPr then task.wait(0.05); tPrm(nearestPr) end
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
       if dd<colD and dd<=S.StopRadius then colD=dd; col=d end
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
       if isBuy(d) and d.ObjectText==e.name then pr=d; break end
      end
      e.prompt=pr
     end
     if pr then tPrm(pr) end
     st2.Text=string.format("seguindo %s (%.0fm)",e.name,dist)
    else
     st2.Text=string.format("seguindo %s (%.0fm)",e.name,dist)
    end
    if os.clock()-t0>S.FollowMax then st2.Text="tempo esgotado"; break end
   end
   if followE==e then followE=nil end
   restoreRotate()
   print("[SpecTurne] fim:",e.name)
  end)
 end

 btnStop.MouseButton1Click:Connect(function()
  if followE then st2.Text="parou de seguir"; stopF() end
 end)

 local function refresh()
  cList()
  local list=scan()
  if #list==0 then st2.Text="nenhum prompt Comprar"; return end
  for _,e in ipairs(list) do
   local r=Instance.new("Frame")
   r.Size=UDim2.new(1,0,0,56)
   r.BackgroundColor3=Color3.fromRGB(80,80,88)
   r.Parent=listF
   local rSt,rG=makeButtonStyle(r)
   local l=Instance.new("TextLabel")
   l.Size=UDim2.new(1,-142,1,0)
   l.Position=UDim2.new(0,18,0,0)
   l.BackgroundTransparency=1
   local rarTxt=e.rarity and (" ["..e.rarity.name.."]") or ""
   local wlTxt=matchesWhitelist(e.name) and " ★" or ""
   l.Text=e.name..wlTxt..rarTxt.."  "..string.format("%.0fm",e.dist)
   l.TextColor3=e.rarity and e.rarity.color or Color3.fromRGB(245,245,248)
   l.TextXAlignment=Enum.TextXAlignment.Left
   l.Font=Enum.Font.GothamBold
   l.TextSize=18
   l.Parent=r

   local fb=Instance.new("TextButton")
   fb.Size=UDim2.new(0,112,0,36)
   fb.Position=UDim2.new(1,-124,.5,-18)
   fb.BackgroundColor3=Color3.fromRGB(94,94,102)
   fb.BorderSizePixel=0
   fb.Text="Seguir"
   fb.TextColor3=Color3.fromRGB(255,255,255)
   fb.Font=Enum.Font.GothamBold
   fb.TextSize=15
   fb.AutoButtonColor=false
   fb.Parent=r
   makeButtonStyle(fb)
   makeRipple(fb)

   fb.MouseEnter:Connect(function() tw(fb,{Time=0.1},{BackgroundColor3=Color3.fromRGB(120,120,130)}) end)
   fb.MouseLeave:Connect(function() tw(fb,{Time=0.1},{BackgroundColor3=Color3.fromRGB(94,94,102)}) end)
   r.MouseEnter:Connect(function()
    tw(r,{Time=0.14},{BackgroundColor3=Color3.fromRGB(92,92,100)})
    tw(rSt,{Time=0.14},{Transparency=0.55})
   end)
   r.MouseLeave:Connect(function()
    tw(r,{Time=0.14},{BackgroundColor3=Color3.fromRGB(80,80,88)})
    tw(rSt,{Time=0.14},{Transparency=0.82})
   end)
   fb.MouseButton1Click:Connect(function() st2.Text="seguindo: "..e.name; startF(e) end)
  end
  st2.Text=#list.." brainrots"
 end

 btnRefresh.MouseButton1Click:Connect(refresh)

 local function setFlyHud(vis)
  if vis then
   if not flyHud then
    flyHud=Instance.new("Frame")
    flyHud.Name="SpecTurneFlyHud"
    flyHud.Size=UDim2.new(0,70,0,152)
    flyHud.Position=UDim2.new(1,-88,0.5,-76)
    flyHud.BackgroundTransparency=1
    flyHud.Parent=gui
    local up=Instance.new("TextButton")
    up.Size=UDim2.new(1,0,0,70)
    up.BackgroundColor3=Color3.fromRGB(52,52,58)
    up.BorderSizePixel=0
    up.Text="▲"
    up.TextColor3=Color3.fromRGB(240,240,240)
    up.Font=Enum.Font.GothamBold
    up.TextSize=24
    up.AutoButtonColor=false
    up.Parent=flyHud
    Instance.new("UICorner",up).CornerRadius=UDim.new(0,14)
    makeRipple(up)
    local down=Instance.new("TextButton")
    down.Size=UDim2.new(1,0,0,70)
    down.Position=UDim2.new(0,0,0,82)
    down.BackgroundColor3=Color3.fromRGB(52,52,58)
    down.BorderSizePixel=0
    down.Text="▼"
    down.TextColor3=Color3.fromRGB(240,240,240)
    down.Font=Enum.Font.GothamBold
    down.TextSize=24
    down.AutoButtonColor=false
    down.Parent=flyHud
    Instance.new("UICorner",down).CornerRadius=UDim.new(0,14)
    makeRipple(down)
    up.MouseButton1Down:Connect(function() flyUpHeld=true end)
    up.MouseButton1Up:Connect(function() flyUpHeld=false end)
    up.MouseLeave:Connect(function() flyUpHeld=false end)
    down.MouseButton1Down:Connect(function() flyDownHeld=true end)
    down.MouseButton1Up:Connect(function() flyDownHeld=false end)
    down.MouseLeave:Connect(function() flyDownHeld=false end)
   end
  else
   if flyHud then pcall(function() flyHud:Destroy() end) flyHud=nil end
   flyUpHeld=false
   flyDownHeld=false
  end
 end

 local function clearFlyBodies()
  if flyBV then pcall(function() flyBV:Destroy() end) flyBV=nil end
  if flyBF then pcall(function() flyBF:Destroy() end) flyBF=nil end
 end

 local function ensureFlyBodies(hrp)
  if not hrp then return end
  if not flyBV or flyBV.Parent~=hrp then
   if flyBV then pcall(function() flyBV:Destroy() end) end
   flyBV=Instance.new("BodyVelocity")
   flyBV.Name="SpecTurneFlyBV"
   flyBV.MaxForce=Vector3.new(1e9,1e9,1e9)
   flyBV.P=12500
   flyBV.Velocity=Vector3.zero
   flyBV.Parent=hrp
  end
  if not flyBF or flyBF.Parent~=hrp then
   if flyBF then pcall(function() flyBF:Destroy() end) end
   flyBF=Instance.new("BodyForce")
   flyBF.Name="SpecTurneFlyBF"
   flyBF.Force=Vector3.new(0,hrp.AssemblyMass*workspace.Gravity,0)
   flyBF.Parent=hrp
  end
 end

 RunService.Heartbeat:Connect(function()
  if not alive then return end
  if S.Fly then
   setFlyHud(true)
   if followE then stopF() end
   local hrp=HRP()
   local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
   if hrp and hum then
    ensureFlyBodies(hrp)
    pcall(function() flyBF.Force=Vector3.new(0,hrp.AssemblyMass*workspace.Gravity,0) end)
    local md=hum.MoveDirection
    local h=Vector3.new(md.X,0,md.Z)
    if h.Magnitude>0 then h=h.Unit end
    local up=0
    if UIS:IsKeyDown(Enum.KeyCode.Space) or flyUpHeld or hum.Jump then up=up+1 end
    if UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.RightShift) or flyDownHeld then up=up-1 end
    if hum.Jump then pcall(function() hum.Jump=false end) end
    local vel=h*S.FlySpeed+Vector3.new(0,up*S.FlySpeed,0)
    pcall(function() flyBV.Velocity=vel end)
   end
  else
   setFlyHud(false)
   clearFlyBodies()
  end
 end)

 local thr={}
 local function spawnLoop(fn)
  local t=task.spawn(function()
   while alive do
    local ok,err=pcall(fn)
    if not ok then warn("[SpecTurne] erro loop:",err) end
   end
  end)
  thr[#thr+1]=t
 end

 spawnLoop(function()
  task.wait(0.2)
  if S.AutoBuyAFK then
   local list=scan()
   local fired=0
   for _,e in ipairs(list) do
    if e.dist<=S.AFKRadius and isRarityEnabled(e.rarity) then
     local now=os.clock()
     local last=lastUse[e.prompt] or 0
     if (now-last)>=S.BuyCooldown then
      lastUse[e.prompt]=now
      tPrm(e.prompt)
      fired=fired+1
      st1.Te
