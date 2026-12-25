-- Phantom Hub 3.5 | [VOLTAR!] Laboratório de Brainrot | Luau (mobile)
-- Auto Buy Perto: compra só dentro do MaxActivationDistance do prompt, SEM teleporte.
-- Auto Buy Brainrots: teleporta (toggle separado).
-- Seguir: acompanha o pet até a base e compra.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local State = {
    AutoRebirth = false,
    AutoBuyBrainrots = false,
    AutoBuyNear = true,
    AutoCollectMoney = false,
    PlayerESP = false,
    LowMode = false,
    InstantCollect = false,
    AutoFarm = false,
    CollectBoxes = false,
    FreezePos = false,
    Noclip = false,
    BuyAllRequest = false,
    BuyTeleport = true,
    AutoBuyAfterTP = true,
    AutoRefreshList = true,
    RefreshInterval = 2.0,
    Interval = 0.6,
    PromptCooldown = 6,
    BuyCooldown = 10,
    BuyGlobalDelay = 1.4,
    MaxBuysPerTarget = 1,
    NearRadius = 12,
    NearCooldown = 2,
    TpScanRadius = 2500,
    FollowStepTime = 0.05,
    FollowBuyDist = 16,
    FollowBuyEvery = 0.22,
    FollowHeight = 3,
    FollowMaxTime = 90,
}
_G.PHANTOM = _G.PHANTOM or {}
_G.PHANTOM.Overrides = _G.PHANTOM.Overrides or { Rebirth = nil, Buy = nil, Collect = nil, Money = nil, Farm = nil }

local GUI_NAME = "PhantomHub35"
local lastUse = {}
local useCount = {}
local lastBuyAt = 0
local followEntry = nil
local currentTab = "Main"

-- ===================== UI =====================
local old = PlayerGui:FindFirstChild(GUI_NAME)
if old then pcall(function() old:Destroy() end) end

local gui = Instance.new("ScreenGui")
gui.Name = GUI_NAME
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 9999
gui.Enabled = true
gui.Parent = PlayerGui

local root = Instance.new("Frame")
root.Size = UDim2.new(0, 460, 0, 340)
root.Position = UDim2.new(0.5, -230, 0.5, -170)
root.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
root.BorderSizePixel = 0
root.Active = true
root.Parent = gui
Instance.new("UICorner", root).CornerRadius = UDim.new(0, 10)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, -20, 0, 36)
header.Position = UDim2.new(0, 10, 0, 8)
header.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
header.BorderSizePixel = 0
header.Parent = root
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 8)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Phantom Hub 3.5"
title.TextColor3 = Color3.fromRGB(240, 240, 240)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 26, 0, 26)
close.Position = UDim2.new(1, -32, 0.5, -13)
close.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
close.Text = "X"
close.TextColor3 = Color3.fromRGB(240, 240, 240)
close.Font = Enum.Font.GothamBold
close.TextSize = 13
close.Parent = header
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)

local reopen = Instance.new("TextButton")
reopen.Size = UDim2.new(0, 46, 0, 46)
reopen.Position = UDim2.new(0, 12, 0, 120)
reopen.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
reopen.Text = "PH"
reopen.TextColor3 = Color3.fromRGB(240, 240, 240)
reopen.Font = Enum.Font.GothamBold
reopen.TextSize = 15
reopen.Visible = false
reopen.Parent = gui
Instance.new("UICorner", reopen).CornerRadius = UDim.new(0, 23)
close.MouseButton1Click:Connect(function() root.Visible = false; reopen.Visible = true end)
reopen.MouseButton1Click:Connect(function() root.Visible = true; reopen.Visible = false end)

local tabColumn = Instance.new("Frame")
tabColumn.Size = UDim2.new(0, 112, 0, 280)
tabColumn.Position = UDim2.new(0, 12, 0, 50)
tabColumn.BackgroundTransparency = 1
tabColumn.Parent = root
local tcl = Instance.new("UIListLayout", tabColumn)
tcl.Padding = UDim.new(0, 6)
tcl.SortOrder = Enum.SortOrder.LayoutOrder

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -148, 0, 280)
content.Position = UDim2.new(0, 134, 0, 50)
content.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
content.BorderSizePixel = 0
content.Parent = root
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 8)

local pages = {}
local function makePage(name)
    local f = Instance.new("ScrollingFrame")
    f.Name = name
    f.Size = UDim2.new(1, -12, 1, -12)
    f.Position = UDim2.new(0, 6, 0, 6)
    f.BackgroundTransparency = 1
    f.BorderSizePixel = 0
    f.ScrollBarThickness = 3
    f.CanvasSize = UDim2.new(0, 0, 0, 0)
    f.AutomaticCanvasSize = Enum.AutomaticSize.Y
    f.Visible = false
    f.Parent = content
    local l = Instance.new("UIListLayout", f)
    l.Padding = UDim.new(0, 6)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    pages[name] = f
    return f
end

local function makeTab(name)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 40)
    b.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    b.Text = name
    b.TextColor3 = Color3.fromRGB(240, 240, 240)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Parent = tabColumn
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(function()
        currentTab = name
        for k, v in pairs(pages) do v.Visible = (k == name) end
        for _, c in ipairs(tabColumn:GetChildren()) do
            if c:IsA("TextButton") then
                c.BackgroundColor3 = (c == b) and Color3.fromRGB(85, 85, 85) or Color3.fromRGB(60, 60, 60)
            end
        end
    end)
    return b
end

local function makeToggle(page, label, key)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -6, 0, 44)
    row.BackgroundColor3 = Color3.fromRGB(66, 66, 66)
    row.BorderSizePixel = 0
    row.Parent = page
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -70, 1, 0)
    lbl.Position = UDim2.new(0, 14, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = Color3.fromRGB(235, 235, 235)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.Parent = row
    local sw = Instance.new("TextButton")
    sw.Size = UDim2.new(0, 50, 0, 26)
    sw.Position = UDim2.new(1, -62, 0.5, -13)
    sw.BackgroundColor3 = Color3.fromRGB(85, 85, 85)
    sw.Text = ""
    sw.AutoButtonColor = false
    sw.Parent = row
    Instance.new("UICorner", sw).CornerRadius = UDim.new(0, 13)
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 20, 0, 20)
    knob.Position = UDim2.new(0, 3, 0.5, -10)
    knob.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
    knob.Parent = sw
    Instance.new("UICorner", knob).CornerRadius = UDim.new(0, 10)
    local function refresh()
        if State[key] then
            sw.BackgroundColor3 = Color3.fromRGB(95, 180, 115)
            knob.Position = UDim2.new(1, -23, 0.5, -10)
        else
            sw.BackgroundColor3 = Color3.fromRGB(85, 85, 85)
            knob.Position = UDim2.new(0, 3, 0.5, -10)
        end
    end
    sw.MouseButton1Click:Connect(function() State[key] = not State[key]; refresh() end)
    refresh()
end

local function makeButton(page, label, cb)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -6, 0, 40)
    b.BackgroundColor3 = Color3.fromRGB(66, 66, 66)
    b.Text = label
    b.TextColor3 = Color3.fromRGB(235, 235, 235)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Parent = page
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(cb)
end

local pMain = makePage("Main")
local pBuy = makePage("Buy ALL")
local pTp = makePage("Teleporte")
local pVis = makePage("Visual")
local pFarm = makePage("Farm")
local pCredits = makePage("Credits")

makeToggle(pMain, "Auto Rebirth", "AutoRebirth")
makeToggle(pMain, "Comprar ao ficar perto (SEM TP)", "AutoBuyNear")
makeToggle(pMain, "Auto Buy Brainrots (COM TP)", "AutoBuyBrainrots")
makeToggle(pMain, "Auto Collect Money", "AutoCollectMoney")
makeToggle(pMain, "Instant Collect Brainrots", "InstantCollect")

local buyStatus = Instance.new("TextLabel")
buyStatus.Size = UDim2.new(1, -12, 0, 60)
buyStatus.BackgroundTransparency = 1
buyStatus.Text = "Perto = compra só dentro do alcance do prompt, sem teleportar."
buyStatus.TextColor3 = Color3.fromRGB(190, 210, 190)
buyStatus.TextWrapped = true
buyStatus.Font = Enum.Font.Gotham
buyStatus.TextSize = 11
buyStatus.Parent = pBuy
makeToggle(pBuy, "Teleportar no Auto Buy Brainrots", "BuyTeleport")
makeButton(pBuy, "Buy ALL Brainrots (1x)", function()
    State.BuyAllRequest = true
    buyStatus.Text = "comprando..."
end)

local tpStatus = Instance.new("TextLabel")
tpStatus.Size = UDim2.new(1, -12, 0, 36)
tpStatus.BackgroundTransparency = 1
tpStatus.Text = "Atualizando sozinho..."
tpStatus.TextColor3 = Color3.fromRGB(190, 210, 190)
tpStatus.TextWrapped = true
tpStatus.Font = Enum.Font.Gotham
tpStatus.TextSize = 11
tpStatus.Parent = pTp

local tpList = Instance.new("Frame")
tpList.Size = UDim2.new(1, -12, 0, 10)
tpList.BackgroundTransparency = 1
tpList.Parent = pTp
local tpListLayout = Instance.new("UIListLayout", tpList)
tpListLayout.Padding = UDim.new(0, 4)
tpListLayout.SortOrder = Enum.SortOrder.LayoutOrder
tpList.AutomaticSize = Enum.AutomaticSize.Y

makeToggle(pVis, "Player ESP (Red Aura)", "PlayerESP")
makeToggle(pVis, "Low Mode (render baixo)", "LowMode")
makeToggle(pVis, "Freeze Position", "FreezePos")
makeToggle(pVis, "Noclip (atravessa tudo)", "Noclip")

makeToggle(pFarm, "Auto Farm", "AutoFarm")
makeToggle(pFarm, "Collect Boxes (presentes)", "CollectBoxes")
makeButton(pFarm, "Dump remotas no console", function()
    print("== Phantom Dump ==")
    for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
        if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
            print(d.ClassName, d:GetFullName())
        end
    end
end)

local credits = Instance.new("TextLabel")
credits.Size = UDim2.new(1, -12, 0, 100)
credits.BackgroundTransparency = 1
credits.Text = "Phantom Hub 3.5\n\nPerto: compra sem teleportar (alcance do prompt)\nSeguir: acompanha o pet até a base e compra"
credits.TextColor3 = Color3.fromRGB(215, 215, 225)
credits.TextWrapped = true
credits.Font = Enum.Font.Gotham
credits.TextSize = 12
credits.Parent = pCredits

makeTab("Main"); makeTab("Buy ALL"); makeTab("Teleporte"); makeTab("Visual"); makeTab("Farm"); makeTab("Credits")
pages["Main"].Visible = true
for _, c in ipairs(tabColumn:GetChildren()) do
    if c:IsA("TextButton") and c.Text == "Main" then c.BackgroundColor3 = Color3.fromRGB(85, 85, 85) end
end

local function clearTPList()
    for _, c in ipairs(tpList:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
end

local function getHRP()
    local c = LocalPlayer.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function promptPos(p)
    local obj = p.Parent
    if obj and obj:IsA("Attachment") then return obj.WorldPosition end
    local cur = obj
    local lastModel = nil
    while cur and cur ~= workspace do
        if cur:IsA("BasePart") then return cur.Position end
        if cur:IsA("Model") then lastModel = cur end
        cur = cur.Parent
    end
    if lastModel then
        local ok, cf = pcall(function() return lastModel:GetPivot() end)
        if ok and cf then return cf.Position end
    end
    return nil
end

local function modelPos(m)
    if not m or not m.Parent then return nil end
    if m:IsA("BasePart") then return m.Position end
    local ok, cf = pcall(function() return m:GetPivot() end)
    if ok and cf then return cf.Position end
    local part = m:FindFirstChildWhichIsA("BasePart", true)
    if part then return part.Position end
    return nil
end

local function rootModelOf(p)
    local cur = p.Parent
    local candidate = nil
    while cur and cur ~= workspace do
        if cur:IsA("Model") then
            candidate = cur
            local par = cur.Parent
            if par == workspace or (par and par:IsA("Folder")) then return cur end
        end
        cur = cur.Parent
    end
    return candidate
end

local function triggerPrompt(p)
    if not p or not p.Parent then return false end
    if fireproximityprompt then
        local ok = pcall(function() fireproximityprompt(p) end)
        if ok then return true end
    end
    return pcall(function()
        p:InputHoldBegin()
        task.wait(0.06)
        p:InputHoldEnd()
    end)
end

local function isBuyPrompt(p)
    local a = string.lower(p.ActionText or "")
    local o = string.lower(p.ObjectText or "")
    if string.find(a, "comprar", 1, true) or string.find(a, "buy", 1, true) then return true end
    if string.find(o, "comprar", 1, true) or string.find(o, "buy", 1, true) then return true end
    if string.find(a, "%$") then return true end
    return false
end

local function allPrompts()
    local out, seen = {}, {}
    local function add(rootObj)
        if not rootObj then return end
        for _, d in ipairs(rootObj:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Enabled and not seen[d] then
                seen[d] = true
                out[#out + 1] = d
            end
        end
    end
    add(workspace)
    add(ReplicatedStorage)
    if LocalPlayer.Character then add(LocalPlayer.Character) end
    return out
end

local function scanBrainrotPrompts()
    local out = {}
    local hrp = getHRP()
    local ref = hrp and hrp.Position or Vector3.zero
    for _, d in ipairs(allPrompts()) do
        if isBuyPrompt(d) then
            local pos = promptPos(d)
            if pos then
                local dist = (pos - ref).Magnitude
                if dist <= State.TpScanRadius then
                    local name = d.ObjectText
                    if not name or name == "" then name = d.Parent and d.Parent.Name or "Brainrot" end
                    out[#out + 1] = { prompt = d, name = name, pos = pos, dist = dist, model = rootModelOf(d) }
                end
            end
        end
    end
    table.sort(out, function(a, b) return a.dist < b.dist end)
    return out
end

local function promptRange(p)
    local d = p.MaxActivationDistance
    if type(d) ~= "number" or d <= 0 then d = 10 end
    return d
end

local function canTriggerNear(p)
    local hrp = getHRP()
    if not hrp then return false end
    local pos = promptPos(p)
    if not pos then return false end
    local dist = (hrp.Position - pos).Magnitude
    return dist <= math.min(promptRange(p), State.NearRadius)
end

local function findPromptByName(name)
    local wanted = string.lower(name or "")
    if wanted == "" then return nil end
    for _, d in ipairs(allPrompts()) do
        if isBuyPrompt(d) then
            local n1 = string.lower(d.ObjectText or "")
            local n2 = string.lower((d.Parent and d.Parent.Name) or "")
            if (n1 ~= "" and string.find(n1, wanted, 1, true)) or (n2 ~= "" and string.find(n2, wanted, 1, true)) then
                return d
            end
        end
    end
    return nil
end

local function findPromptInModel(model)
    if not model or not model.Parent then return nil end
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled and isBuyPrompt(d) then return d end
    end
    return nil
end

local function stopFollow()
    followEntry = nil
end

local function startFollow(entry)
    stopFollow()
    followEntry = entry
    entry.model = entry.model or rootModelOf(entry.prompt)
    print("[Phantom] Seguir:", entry.name, "model:", entry.model and entry.model:GetFullName() or "nil")
    task.spawn(function()
        local t0 = os.clock()
        local nextBuy = 0
        while followEntry == entry do
            task.wait(State.FollowStepTime)
            local model = entry.model
            if not model or not model.Parent then
                local p = findPromptByName(entry.name)
                if p then
                    entry.prompt = p
                    entry.model = rootModelOf(p)
                    model = entry.model
                end
            end
            local pos = nil
            if model and model.Parent then pos = modelPos(model)
            elseif entry.prompt and entry.prompt.Parent then pos = promptPos(entry.prompt) end
            if not pos then
                tpStatus.Text = "pet sumiu — finalizando"
                break
            end
            local hrp = getHRP()
            if not hrp then break end
            pcall(function() hrp.CFrame = CFrame.new(pos + Vector3.new(0, State.FollowHeight, 0)) end)
            local dist = (hrp.Position - pos).Magnitude
            if dist <= State.FollowBuyDist and os.clock() >= nextBuy then
                nextBuy = os.clock() + State.FollowBuyEvery
                local pr = entry.prompt
                if not pr or not pr.Parent then pr = findPromptInModel(model) end
                if not pr then pr = findPromptByName(entry.name) end
                entry.prompt = pr
                if pr then triggerPrompt(pr) end
                tpStatus.Text = string.format("seguindo %s (%.0fm) — comprando", entry.name, dist)
            else
                tpStatus.Text = string.format("seguindo %s (%.0fm)", entry.name, dist)
            end
            if os.clock() - t0 > State.FollowMaxTime then
                tpStatus.Text = "tempo esgotado — parou"
                break
            end
        end
        if followEntry == entry then followEntry = nil end
        print("[Phantom] Seguir finalizado:", entry.name)
    end)
end

local function tryBuyOnce(entry)
    local p = entry.prompt
    if not p or not p.Parent then p = findPromptInModel(entry.model) or findPromptByName(entry.name); entry.prompt = p end
    if p and p.Parent then triggerPrompt(p); return true end
    for _, d in ipairs(PlayerGui:GetDescendants()) do
        if (d:IsA("TextButton") or d:IsA("ImageButton")) and d.Visible then
            local t = string.lower(d.Text or d.Name or "")
            if string.find(t, "comprar", 1, true) or string.find(t, "buy", 1, true) then
                pcall(function() if firesignal then firesignal(d.MouseButton1Click) else d:Activate() end end)
                return true
            end
        end
    end
    return false
end

local function addRow(entry)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 48)
    row.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    row.BorderSizePixel = 0
    row.Parent = tpList
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -140, 1, 0)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = entry.name .. " • " .. string.format("%.0fm", entry.dist)
    lbl.TextColor3 = Color3.fromRGB(230, 230, 235)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.Parent = row

    local tpBtn = Instance.new("TextButton")
    tpBtn.Size = UDim2.new(0, 40, 0, 28)
    tpBtn.Position = UDim2.new(1, -140, 0.5, -14)
    tpBtn.BackgroundColor3 = Color3.fromRGB(70, 110, 170)
    tpBtn.Text = "TP"
    tpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    tpBtn.Font = Enum.Font.GothamBold
    tpBtn.TextSize = 10
    tpBtn.Parent = row
    Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 6)
    tpBtn.MouseButton1Click:Connect(function()
        local hrp = getHRP()
        if hrp then
            pcall(function() hrp.CFrame = CFrame.new(entry.pos + Vector3.new(0, 3, 0)) end)
            task.wait(0.2)
            if State.AutoBuyAfterTP then triggerPrompt(entry.prompt) end
            tpStatus.Text = "TP + comprar: " .. entry.name
        end
    end)

    local followBtn = Instance.new("TextButton")
    
