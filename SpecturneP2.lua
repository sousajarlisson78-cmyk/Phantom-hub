local function hrp()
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

local function modelOf(p)
 local cur=p.Parent
 local cand=nil
 while cur and cur~=workspace do
  if cur:IsA("Model") then
   cand=cur
   local par=cur.Parent
   if par==workspace or (par and par:IsA("Folder")) then
    return cur
   end
  end
  cur=cur.Parent
 end
 return cand
end

local function usePrm(p)
 if not p or not p.Parent then return end
 if fireproximityprompt then
  pcall(function() fireproximityprompt(p) end)
  return
 end
 pcall(function()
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

local function isColWord(s)
 s=string.lower(s or "")
 if s:find("coletar",1,true) or s:find("collect",1,true) then return true end
 if s:find("entregar",1,true) or s:find("deliver",1,true) then return true end
 if s:find("área de meta",1,true) or s:find("area de meta",1,true) then return true end
 if s:find("área de coleta",1,true) or s:find("area de coleta",1,true) then return true end
 return false
end

local function allPrompts()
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

local function matchRar(tx)
 if not tx or tx=="" then return nil end
 local low=string.lower(tx)
 for _,r in ipairs(RAR) do
  for k in string.gmatch(r[4],"([^|]+)") do
   if low:find(k,1,true) then
    if r[1]=="Comum" and low:find("incomum",1,true) then
    else
     return r
    end
   end
  end
 end
 return nil
end

local function rarityOf(pr,md)
 for _,o in ipairs({pr,md}) do
  if o then
   local ok,a=pcall(function()
    return o:GetAttribute("Rarity") or o:GetAttribute("rarity")
   end)
   if ok and a then
    local r=matchRar(tostring(a))
    if r then return r end
   end
  end
 end
 local function scan(o)
  if not o then return nil end
  for _,d in ipairs(o:GetDescendants()) do
   if d:IsA("TextLabel") or d:IsA("TextButton") then
    local r=matchRar(d.Text)
    if r then return r end
   elseif d:IsA("StringValue") then
    local r=matchRar(d.Value)
    if r then return r end
   elseif d:IsA("Folder") or d:IsA("Model") then
    local r=matchRar(d.Name)
    if r then return r end
   end
  end
  return nil
 end
 local r=scan(md) or scan(pr)
 if r then return r end
 if pr and pr.Parent then return scan(pr.Parent) end
 return nil
end

local function scanList()
 local o={}
 local h=hrp()
 local ref=h and h.Position or Vector3.zero
 for _,d in ipairs(allPrompts()) do
  if isBuy(d) then
   local p=pPos(d)
   if p then
    local dist=(p-ref).Magnitude
    if dist<=2500 then
     local nm=d.ObjectText
     if not nm or nm=="" then
      nm=d.Parent and d.Parent.Name or "Brainrot"
     end
     local md=modelOf(d)
     local rr=rarityOf(d,md)
     o[#o+1]={prompt=d,name=nm,pos=p,dist=dist,model=md,rar=rr}
    end
   end
  end
 end
 table.sort(o,function(a,b) return a.dist<b.dist end)
 return o
end

local function matchWL(nm)
 if not nm or #WL==0 then return false end
 local l=string.lower(nm)
 for _,w in ipairs(WL) do
  w=string.lower(w)
  if l==w or l:find(w,1,true) then return true end
 end
 return false
end

local function scanMarks()
 local now=os.clock()
 if now<lastMark+0.5 then return end
 lastMark=now
 baseMark={}
 for _,d in ipairs(workspace:GetDescendants()) do
  local hit=false
  if d:IsA("TextLabel") or d:IsA("TextButton") then
   hit=isColWord(d.Text)
  elseif d:IsA("ProximityPrompt") then
   hit=isColWord((d.ActionText or "").." "..(d.ObjectText or ""))
  elseif d:IsA("StringValue") then
   hit=isColWord(d.Value)
  end
  if hit then
   local p=pPos(d)
   if p then baseMark[#baseMark+1]={o=d,p=p} end
  end
 end
end

local function stopF()
 followE=nil
 local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
 if hum then pcall(function() hum.AutoRotate=true end) end
end

local function moveFlat(h,target)
 if not h or not h.Parent then return end
 local rot=followRot or h.CFrame.Rotation
 pcall(function()
  h.CFrame=CFrame.new(target)*rot
 end)
end

local function startF(e)
 stopF()
 followE=e
 e.model=e.model or modelOf(e.prompt)
 local h=hrp()
 followRot=h and h.CFrame.Rotation or CFrame.new()
 local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
 if hum then
  pcall(function() hum.AutoRotate=false end)
 end
 task.spawn(function()
  local t0=os.clock()
  local nb=0
  while followE==e and alive do
   task.wait(0.05)
   local m=e.model
   if not m or not m.Parent then
    for _,d in ipairs(allPrompts()) do
     if isBuy(d) and d.ObjectText==e.name then
      e.prompt=d
      e.model=modelOf(d)
      m=e.model
      break
     end
    end
   end
   local p=nil
   if m and m.Parent then
    p=mPos(m)
   elseif e.prompt and e.prompt.Parent then
    p=pPos(e.prompt)
   end
   if not p then st2.Text="pet sumiu" break end
   local hh=hrp()
   if not hh then break end

   scanMarks()
   local marked=nil
   for _,mk in ipairs(baseMark) do
    if (mk.p-p).Magnitude<=14 then
     marked=mk
     break
    end
   end
   if marked then
    moveFlat(hh,p+Vector3.new(0,3,0))
    for _,d in ipairs(allPrompts()) do
     if isColWord(d.ActionText) or isColWord(d.ObjectText) then
      local pp=pPos(d)
      if pp and (pp-p).Magnitude<=18 then
       task.wait(0.05)
       usePrm(d)
       break
      end
     end
    end
    st2.Text="parou na base: "..e.name
    followE=nil
    stopF()
    break
   end

   local col=nil
   for _,d in ipairs(allPrompts()) do
    if isColWord(d.ActionText) or isColWord(d.ObjectText) then
     local pp=pPos(d)
     if pp and (pp-p).Magnitude<=14 then
      col=d
      break
     end
    end
   end
   if col then
    local cp=pPos(col)
    if cp then moveFlat(hh,cp+Vector3.new(0,3,0)) end
    task.wait(0.06)
    usePrm(col)
    st2.Text="coletou: "..e.name
    followE=nil
    stopF()
    break
   end

   moveFlat(hh,p+Vector3.new(0,3,0))
   local dist=(hh.Position-p).Magnitude
   if dist<=16 and os.clock()>=nb then
    nb=os.clock()+0.22
    usePrm(e.prompt)
   end
   st2.Text=string.format("seguindo %s (%.0fm)",e.name,dist)
   if os.clock()-t0>90 then st2.Text="tempo esgotado" break end
  end
 end)
end

local function refreshList()
 for _,c in ipairs(listF:GetChildren()) do
  if c:IsA("Frame") then c:Destroy() end
 end
 local list=scanList()
 if #list==0 then st2.Text="nenhum Comprar" return end
 for _,e in ipairs(list) do
  local r=Instance.new("Frame")
  r.Size=U(1,0,0,40)
  r.BackgroundColor3=C(80,80,88)
  r.Parent=listF
  local l=Instance.new("TextLabel")
  l.Size=U(1,-90,1,0)
  l.Position=U(0,10,0,0)
  l.BackgroundTransparency=1
  local rt=e.rar and (" ["..e.rar[1].."]") or ""
  local wt=matchWL(e.name) and " ★" or ""
  l.Text=e.name..wt..rt.."  "..string.format("%.0fm",e.dist)
  l.TextColor3=e.rar and e.rar[2] or C(255,255,255)
  l.TextXAlignment=Enum.TextXAlignment.Left
  l.Font=Enum.Font.GothamBold
  l.TextSize=15
  l.Parent=r
  local fb=Instance.new("TextButton")
  fb.Size=U(0,78,0,28)
  fb.Position=U(1,-84,.5,-14)
  fb.BackgroundColor3=C(100,100,110)
  fb.Text="Seguir"
  fb.TextColor3=C(255,255,255)
  fb.Font=Enum.Font.GothamBold
  fb.TextSize=13
  fb.AutoButtonColor=false
  fb.Parent=r
  fb.MouseButton1Click:Connect(function()
   st2.Text="seguindo: "..e.name
   startF(e)
  end)
 end
 st2.Text=#list.." brainrots"
end

refB.MouseButton1Click:Connect(refreshList)
stopB.MouseButton1Click:Connect(function()
 st2.Text="parou"
 stopF()
end)

local function setFlyHud(v)
 if v then
  if not flyHud then
   flyHud=Instance.new("Frame")
   flyHud.Size=U(0,62,0,132)
   flyHud.Position=U(1,-74,.5,-66)
   flyHud.BackgroundTransparency=1
   flyHud.Parent=gui
   local u=Instance.new("TextButton")
   u.Size=U(1,0,0,62)
   u.BackgroundColor3=C(52,52,58)
   u.Text="▲"
   u.TextColor3=C(255,255,255)
   u.Font=Enum.Font.GothamBold
   u.TextSize=22
   u.Parent=flyHud
   local d=Instance.new("TextButton")
   d.Size=U(1,0,0,62)
   d.Position=U(0,0,0,70)
   d.BackgroundColor3=C(52,52,58)
   d.Text="▼"
   d.TextColor3=C(255,255,255)
   d.Font=Enum.Font.GothamBold
   d.TextSize=22
   d.Parent=flyHud
   u.MouseButton1Down:Connect(function() flyUp=true end)
   u.MouseButton1Up:Connect(function() flyUp=false end)
   u.MouseLeave:Connect(function() flyUp=false end)
   d.MouseButton1Down:Connect(function() flyDown=true end)
   d.MouseButton1Up:Connect(function() flyDown=false end)
   d.MouseLeave:Connect(function() flyDown=false end)
  end
 else
  if flyHud then flyHud:Destroy() flyHud=nil end
  flyUp=false
  flyDown=false
 end
end

R.Heartbeat:Connect(function()
 if not alive then return end
 if S.Fly then
  setFlyHud(true)
  local h=hrp()
  local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
  if h and hum then
   if not flyV or flyV.Parent~=h then
    if flyV then flyV:Destroy() end
    flyV=Instance.new("BodyVelocity")
    flyV.MaxForce=Vector3.new(1e9,1e9,1e9)
    flyV.P=12500
    flyV.Parent=h
   end
   if not flyF or flyF.Parent~=h then
    if flyF then flyF:Destroy() end
    flyF=Instance.new("BodyForce")
    flyF.Parent=h
   end
   flyF.Force=Vector3.new(0,h.AssemblyMass*workspace.Gravity,0)
   local md=hum.MoveDirection
   local v=Vector3.new(md.X,0,md.Z)
   if v.Magnitude>0 then v=v.Unit end
   local up=0
   if UIS:IsKeyDown(Enum.KeyCode.Space) or flyUp or hum.Jump then up=up+1 end
   if UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.RightShift) or flyDown then up=up-1 end
   if hum.Jump then hum.Jump=false end
   flyV.Velocity=v*60+Vector3.new(0,up*60,0)
  end
 else
  setFlyHud(false)
  if flyV then flyV:Destroy() flyV=nil end
  if flyF then flyF:Destroy() flyF=nil end
 end
end)

task.spawn(function()
 while alive do
  task.wait(0.25)
  if S.AutoBuyAFK then
   for _,e in ipairs(scanList()) do
    if not e.rar or e.rar[3] then
     local now=os.clock()
     if (now-(lastUse[e.prompt] or 0))>=0.3 then
      lastUse[e.prompt]=now
      usePrm(e.prompt)
      st1.Text="AFK: "..e.name
     end
    end
   end
  end
  if S.AutoPullByName and #WL>0 then
   for _,e in ipairs(scanList()) do
    if matchWL(e.name) then
     local now=os.clock()
     if (now-(lastUse[e.prompt] or 0))>=0.3 then
      lastUse[e.prompt]=now
      usePrm(e.prompt)
      st1.Text="WL: "..e.name
     end
    end
   end
  end
 end
end)

task.spawn(function()
 while alive do
  task.wait(0.15)
  if S.AutoBuy then
   local h=hrp()
   if h then
    for _,e in ipairs(scanList()) do
     if e.dist<=20 and (not e.rar or e.rar[3]) then
      local now=os.clock()
      if (now-(lastUse[e.prompt] or 0))>=0.3 then
       lastUse[e.prompt]=now
       usePrm(e.prompt)
       st1.Text="comprou: "..e.name
      end
     end
    end
   end
  end
  if S.Freeze and not S.Fly then
   local h=hrp()
   if h then
    if not freezeCF then freezeCF=h.CFrame end
    if (h.Position-freezeCF.Position).Magnitude>0.3 then
     h.CFrame=freezeCF
    end
   end
  else
   freezeCF=nil
  end
  if S.Noclip then
   local c=LP.Character
   if c then
    for _,d in ipairs(c:GetDescendants()) do
     if d:IsA("BasePart") then d.CanCollide=false end
    end
   end
  end
 end
end)

task.spawn(function()
 while alive do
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
  if S.AutoRefresh and listF.Parent and listF.Parent.Visible then
   refreshList()
  end
 end
end)

_G.SPECTURNE_UNLOAD=function()
 alive=false
 pcall(function() stopF() end)
 pcall(function() gui:Destroy() end)
 pcall(function() blur:Destroy() end)
end

print("[SpecTurne] carregado")
end

SpecTurneMain()
