 local function setFlyHud(vis)
  if vis then
   if not flyHud then
    flyHud=Instance.new("Frame")
    flyHud.Name="SpecTurneFlyHud"
    flyHud.Size=U(0,70,0,152)
    flyHud.Position=U(1,-88,.5,-76)
    flyHud.BackgroundTransparency=1
    flyHud.Parent=gui

    local up=Instance.new("TextButton")
    up.Size=U(1,0,0,70)
    up.BackgroundColor3=C(52,52,58)
    up.BorderSizePixel=0
    up.Text="▲"
    up.TextColor3=C(240,240,240)
    up.Font=Enum.Font.GothamBold
    up.TextSize=24
    up.AutoButtonColor=false
    up.Parent=flyHud
    Instance.new("UICorner",up).CornerRadius=UDim.new(0,14)
    makeRipple(up)

    local down=Instance.new("TextButton")
    down.Size=U(1,0,0,70)
    down.Position=U(0,0,0,82)
    down.BackgroundColor3=C(52,52,58)
    down.BorderSizePixel=0
    down.Text="▼"
    down.TextColor3=C(240,240,240)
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
   if flyHud then
    pcall(function() flyHud:Destroy() end)
    flyHud=nil
   end
   flyUpHeld=false
   flyDownHeld=false
  end
 end

 local function clearFlyBodies()
  if flyBV then
   pcall(function() flyBV:Destroy() end)
   flyBV=nil
  end
  if flyBF then
   pcall(function() flyBF:Destroy() end)
   flyBF=nil
  end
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

 R.Heartbeat:Connect(function()
  if not alive then return end
  if S.Fly then
   setFlyHud(true)
   if followE then stopF() end
   local hrp=HRP()
   local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
   if hrp and hum then
    ensureFlyBodies(hrp)
    pcall(function()
     flyBF.Force=Vector3.new(0,hrp.AssemblyMass*workspace.Gravity,0)
    end)
    local md=hum.MoveDirection
    local h=Vector3.new(md.X,0,md.Z)
    if h.Magnitude>0 then h=h.Unit end
    local up=0
    if UIS:IsKeyDown(Enum.KeyCode.Space) or flyUpHeld or hum.Jump then
     up=up+1
    end
    if UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.RightShift) or flyDownHeld then
     up=up-1
    end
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
      st1.Text=string.format("AFK comprou: %s%s",e.name,e.rarity and (" ["..e.rarity.name.."]") or "")
     end
    end
   end
   if fired==0 then
    st1.Text="AFK: aguardando raridades marcadas (sem teleporte)"
   end
  end
 end)

 spawnLoop(function()
  task.wait(0.25)
  if S.AutoPullByName and #pullNames>0 then
   local list=scan()
   local fired=0
   for _,e in ipairs(list) do
    if matchesWhitelist(e.name) then
     local now=os.clock()
     local last=lastUse[e.prompt] or 0
     if (now-last)>=S.BuyCooldown then
      lastUse[e.prompt]=now
      tPrm(e.prompt)
      fired=fired+1
      st1.Text="whitelist comprou: "..e.name.." (sem teleporte)"
     end
    end
   end
   if fired==0 then
    st1.Text="whitelist: aguardando nomes ("..#pullNames..")"
   end
  end
 end)

 spawnLoop(function()
  task.wait(S.RefreshEvery)
  if S.AutoRefresh and listF.Parent and listF.Parent.Visible then
   refresh()
  end
 end)

 spawnLoop(function()
  task.wait(S.Interval)
  if S.AutoBuy then
   local hrp=HRP()
   if hrp then
    local list=scan()
    local fired=0
    for _,e in ipairs(list) do
     if isRarityEnabled(e.rarity) then
      local maxD=e.prompt.MaxActivationDistance or 10
      local lim=math.min(maxD,S.BuyRange)
      if e.dist<=lim then
       local now=os.clock()
       local last=lastUse[e.prompt] or 0
       if (now-last)>=S.BuyCooldown then
        lastUse[e.prompt]=now
        tPrm(e.prompt)
        fired=fired+1
        st1.Text=string.format("comprou: %s (%.0fm) [%d]",e.name,e.dist,fired)
       end
      end
     end
    end
   end
  end
 end)

 spawnLoop(function()
  task.wait(0.15)
  if S.Freeze and not S.Fly then
   local hrp=HRP()
   if hrp then
    if not freezeCF then freezeCF=hrp.CFrame end
    if (hrp.Position-freezeCF.Position).Magnitude>0.3 then
     pcall(function() hrp.CFrame=freezeCF end)
    end
   end
  else
   freezeCF=nil
  end
 end)

 spawnLoop(function()
  task.wait(0.2)
  if S.Noclip then
   local c=LP.Character
   if c then
    for _,d in ipairs(c:GetDescendants()) do
     if d:IsA("BasePart") then
      pcall(function() d.CanCollide=false end)
     end
    end
   end
  end
 end)

 spawnLoop(function()
  task.wait(0.7)
  if S.ESP then
   for _,plr in ipairs(P:GetPlayers()) do
    if plr~=LP and plr.Character and not plr.Character:FindFirstChild("PHESP") then
     local hl=Instance.new("Highlight")
     hl.Name="PHESP"
     hl.Adornee=plr.Character
     hl.FillColor=C(255,40,40)
     hl.OutlineColor=C(255,255,0)
     hl.FillTransparency=0.5
     hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
     hl.Parent=plr.Character
    end
   end
  else
   for _,plr in ipairs(P:GetPlayers()) do
    if plr.Character then
     local h=plr.Character:FindFirstChild("PHESP")
     if h then h:Destroy() end
    end
   end
  end
 end)

 _G.SPECTURNE_UNLOAD=function()
  alive=false
  stopF()
  clearFlyBodies()
  setFlyHud(false)
  pcall(function() blur:Destroy() end)
  pcall(function() gui:Destroy() end)
  print("[SpecTurne] unloaded")
 end

 print("[SpecTurne] carregado")
end

SpecTurneMain()
