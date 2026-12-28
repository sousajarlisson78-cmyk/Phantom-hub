-- SpecTurne — Key UI (valida localmente, sem arquivo/HTTP) + Loadstring Build
-- Uso: loadstring(game:HttpGet("SUA_URL_AQUI"))()

local CONFIG = {
  KEY_LIST_URL = nil,
}

if _G.SPECTURNE_UNLOAD then
  pcall(_G.SPECTURNE_UNLOAD)
  _G.SPECTURNE_UNLOAD = nil
end

-- ===================== VALIDAÇÃO LOCAL (sem arquivo, sem HTTP) =====================
local LOCAL_KEYS = { "00SCOP11", "SPEC-TURNE-2025", "VIP-SPECTURNE" }

local function validateKey(key)
  if not key or key == "" then return false end
  local trimmed = string.gsub(key, "^%s+", "")
  trimmed = string.gsub(trimmed, "%s+$", "")
  if trimmed == "" then return false end

  for _, k in ipairs(LOCAL_KEYS) do
    if string.upper(k) == string.upper(trimmed) then return true end
  end
  return false
end

-- ===================== KEY UI =====================
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local P = game:GetService("Players")
local LP = P.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")

local oldKeyUI = PG:FindFirstChild("SpecTurneKey")
if oldKeyUI then pcall(function() oldKeyUI:Destroy() end) end

local keyGui = Instance.new("ScreenGui")
keyGui.Name = "SpecTurneKey"
keyGui.ResetOnSpawn = false
keyGui.IgnoreGuiInset = true
keyGui.DisplayOrder = 9998
keyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
keyGui.Parent = PG

local keyBG = Instance.new("Frame")
keyBG.Size = UDim2.new(1, 0, 1, 0)
keyBG.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
keyBG.BackgroundTransparency = 0.35
keyBG.BorderSizePixel = 0
keyBG.Parent = keyGui

local keyShadow = Instance.new("Frame")
keyShadow.Size = UDim2.new(0, 478, 0, 282)
keyShadow.Position = UDim2.new(0.5, -239, 0.5, -141)
keyShadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
keyShadow.BackgroundTransparency = 0.65
keyShadow.BorderSizePixel = 0
keyShadow.Parent = keyGui
Instance.new("UICorner", keyShadow).CornerRadius = UDim.new(0, 16)

local keyPanel = Instance.new("Frame")
keyPanel.Size = UDim2.new(0, 460, 0, 264)
keyPanel.Position = UDim2.new(0.5, -230, 0.5, -132)
keyPanel.BackgroundColor3 = Color3.fromRGB(46, 46, 54)
keyPanel.BorderSizePixel = 0
keyPanel.ClipsDescendants = true
keyPanel.Parent = keyGui
Instance.new("UICorner", keyPanel).CornerRadius = UDim.new(0, 14)

local kGrad = Instance.new("UIGradient", keyPanel)
kGrad.Color = ColorSequence.new({
  ColorSequenceKeypoint.new(0, Color3.fromRGB(72, 72, 84)),
  ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 34, 42)),
})
kGrad.Rotation = 105

local kStroke = Instance.new("UIStroke", keyPanel)
kStroke.Color = Color3.fromRGB(255, 255, 255)
kStroke.Thickness = 1.8
kStroke.Transparency = 0.15
local kStrokeGrad = Instance.new("UIGradient", kStroke)
kStrokeGrad.Color = ColorSequence.new({
  ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 128)),
  ColorSequenceKeypoint.new(0.25, Color3.fromRGB(168, 85, 247)),
  ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 200, 255)),
  ColorSequenceKeypoint.new(0.75, Color3.fromRGB(85, 255, 130)),
  ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 60, 60)),
})
kStrokeGrad.Rotation = 0

task.spawn(function()
  while keyGui and keyGui.Parent do
    task.wait(0.05)
    if kStrokeGrad then kStrokeGrad.Rotation = (kStrokeGrad.Rotation + 4) % 360 end
  end
end)

local kTitle = Instance.new("TextLabel")
kTitle.Size = UDim2.new(1, -40, 0, 44)
kTitle.Position = UDim2.new(0, 20, 0, 10)
kTitle.BackgroundTransparency = 1
kTitle.Text = "SpecTurne  •  Key System"
kTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
kTitle.TextXAlignment = Enum.TextXAlignment.Left
kTitle.Font = Enum.Font.GothamBlack
kTitle.TextSize = 22
kTitle.Parent = keyPanel
local kTitleGrad = Instance.new("UIGradient", kTitle)
kTitleGrad.Color = kStrokeGrad.Color

local kSub = Instance.new("TextLabel")
kSub.Size = UDim2.new(1, -40, 0, 18)
kSub.Position = UDim2.new(0, 20, 0, 52)
kSub.BackgroundTransparency = 1
kSub.Text = "insira sua key para continuar"
kSub.TextColor3 = Color3.fromRGB(170, 170, 182)
kSub.TextXAlignment = Enum.TextXAlignment.Left
kSub.Font = Enum.Font.GothamMedium
kSub.TextSize = 11
kSub.Parent = keyPanel

local kLine = Instance.new("Frame")
kLine.Size = UDim2.new(1, -40, 0, 2)
kLine.Position = UDim2.new(0, 20, 0, 76)
kLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
kLine.BorderSizePixel = 0
kLine.Parent = keyPanel
local kLineGrad = Instance.new("UIGradient", kLine)
kLineGrad.Color = kStrokeGrad.Color

local kBox = Instance.new("Frame")
kBox.Size = UDim2.new(1, -40, 0, 42)
kBox.Position = UDim2.new(0, 20, 0, 96)
kBox.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
kBox.BorderSizePixel = 0
kBox.Parent = keyPanel
Instance.new("UICorner", kBox).CornerRadius = UDim.new(0, 9)
local kBoxStroke = Instance.new("UIStroke", kBox)
kBoxStroke.Color = Color3.fromRGB(255, 255, 255)
kBoxStroke.Thickness = 1
kBoxStroke.Transparency = 0.82

local kInput = Instance.new("TextBox")
kInput.Size = UDim2.new(1, -20, 1, 0)
kInput.Position = UDim2.new(0, 14, 0, 0)
kInput.BackgroundTransparency = 1
kInput.PlaceholderText = "Digite sua key aqui..."
kInput.PlaceholderColor3 = Color3.fromRGB(120, 120, 132)
kInput.Text = ""
kInput.TextColor3 = Color3.fromRGB(245, 245, 250)
kInput.Font = Enum.Font.GothamMedium
kInput.TextSize = 14
kInput.TextXAlignment = Enum.TextXAlignment.Left
kInput.ClearTextOnFocus = false
kInput.Parent = kBox

local kStatus = Instance.new("TextLabel")
kStatus.Size = UDim2.new(1, -40, 0, 20)
kStatus.Position = UDim2.new(0, 20, 0, 144)
kStatus.BackgroundTransparency = 1
kStatus.Text = ""
kStatus.TextColor3 = Color3.fromRGB(255, 110, 110)
kStatus.TextXAlignment = Enum.TextXAlignment.Left
kStatus.Font = Enum.Font.GothamMedium
kStatus.TextSize = 11
kStatus.Parent = keyPanel

local function mkBtn(txt, x, w, bg)
  local b = Instance.new("TextButton")
  b.Size = UDim2.new(0, w, 0, 40)
  b.Position = UDim2.new(0, x, 0, 176)
  b.BackgroundColor3 = bg or Color3.fromRGB(88, 88, 98)
  b.BorderSizePixel = 0
  b.Text = txt
  b.TextColor3 = Color3.fromRGB(245, 245, 250)
  b.Font = Enum.Font.GothamBold
  b.TextSize = 13
  b.AutoButtonColor = false
  b.Active = true
  b.Parent = keyPanel
  Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)
  local st = Instance.new("UIStroke", b)
  st.Color = Color3.fromRGB(255, 255, 255)
  st.Thickness = 1
  st.Transparency = 0.8
  return b, st
end

local btnVerify, stVerify = mkBtn("Verificar", 20, 196, Color3.fromRGB(78, 160, 98))
local btnCopy, stCopy = mkBtn("Copiar Key", 228, 212, Color3.fromRGB(88, 88, 98))

local function setStatus(msg, color)
  kStatus.Text = msg
  kStatus.TextColor3 = color or Color3.fromRGB(255, 110, 110)
end

local function styleBtn(b, st, hover)
  b.MouseEnter:Connect(function()
    TS:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = hover}):Play()
    TS:Create(st, TweenInfo.new(0.12), {Transparency = 0.45}):Play()
  end)
  b.MouseLeave:Connect(function()
    local base = b:GetAttribute("base") or Color3.fromRGB(88, 88, 98)
    TS:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = base}):Play()
    TS:Create(st, TweenInfo.new(0.12), {Transparency = 0.8}):Play()
  end)
  b:SetAttribute("base", b.BackgroundColor3)
end

styleBtn(btnVerify, stVerify, Color3.fromRGB(98, 190, 118))
styleBtn(btnCopy, stCopy, Color3.fromRGB(106, 106, 116))

local opening = false

local function closeKeyAndOpen()
  if opening then return end
  opening = true
  TS:Create(keyShadow, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
  TS:Create(keyPanel, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
    Size = UDim2.new(0, 320, 0, 180),
    Position = UDim2.new(0.5, -160, 0.5, -90),
    BackgroundTransparency = 1,
  }):Play()
  TS:Create(keyBG, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
  task.wait(0.36)
  pcall(function() keyGui:Destroy() end)
  keyGui = nil
  if SpecTurneMain then
    pcall(SpecTurneMain)
  end
end

local function tryVerify()
  local key = kInput.Text
  if not key or key == "" then
    setStatus("Digite uma key antes de verificar.", Color3.fromRGB(255, 110, 110))
    return
  end
  setStatus("Verificando...", Color3.fromRGB(180, 200, 255))
  task.spawn(function()
    local ok = validateKey(key)
    if ok then
      setStatus("Key válida! Carregando painel...", Color3.fromRGB(120, 240, 140))
      task.wait(0.5)
      closeKeyAndOpen()
    else
      setStatus("Key inválida ou expirada.", Color3.fromRGB(255, 110, 110))
    end
  end)
end

btnVerify.MouseButton1Click:Connect(tryVerify)
btnVerify.Activated:Connect(tryVerify)
kInput.FocusLost:Connect(function(enter)
  if enter then tryVerify() end
end)

btnCopy.MouseButton1Click:Connect(function()
  local key = kInput.Text
  if not key or key == "" then
    setStatus("Nada pra copiar.", Color3.fromRGB(255, 200, 120))
    return
  end
  local ok = pcall(function()
    if setclipboard then setclipboard(key) end
  end)
  if ok then
    setStatus("Key copiada para a área de transferência.", Color3.fromRGB(120, 240, 140))
  else
    setStatus("Seu executor não suporta copiar.", Color3.fromRGB(255, 200, 120))
  end
end)

keyPanel.Size = UDim2.new(0, 420, 0, 240)
keyPanel.Position = UDim2.new(0.5, -210, 0.5, -120)
keyPanel.BackgroundTransparency = 1
keyShadow.BackgroundTransparency = 1
task.delay(0.05, function()
  TS:Create(keyShadow, TweenInfo.new(0.4), {BackgroundTransparency = 0.65}):Play()
  TS:Create(keyPanel, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 460, 0, 264),
    Position = UDim2.new(0.5, -230, 0.5, -132),
    BackgroundTransparency = 0,
  }):Play()
end)

-- ===================== MAIN SCRIPT (SpecTurne) =====================
function SpecTurneMain()
  local RS = game:GetService("ReplicatedStorage")
  local Lighting = game:GetService("Lighting")
  local RunService = game:GetService("RunService")

  local S = {
    AutoBuy = false, Freeze = false, Noclip = false, ESP = false,
    Fly = false, FlySpeed = 60,
    AutoBuyAFK = false, AFKRadius = 2500,
    AutoPullByName = false,
    AutoRefresh = true,
    Interval = 0.15, BuyCooldown = 0.3, BuyRange = 20,
    FollowStep = 0.05, FollowBuyDist = 16, FollowBuyEvery = 0.22,
    FollowH = 3, FollowMax = 90, RefreshEvery = 2.0,
    StopRadius = 14,
    MetaRadius = 14,
  }

  local RARITIES = {
    {name = "Incomum",  color = Color3.fromRGB(95, 230, 115),  on = true, keys = {"incomum", "uncommon"}},
    {name = "Raro",     color = Color3.fromRGB(70, 160, 255),  on = true, keys = {"raro", "rare"}},
    {name = "Épico",    color = Color3.fromRGB(180, 90, 255),  on = true, keys = {"épico", "epico", "epic"}},
    {name = "Lendário", color = Color3.fromRGB(255, 190, 50),  on = true, keys = {"lendário", "lendario", "legendary", "lend"}},
    {name = "Mítico",   color = Color3.fromRGB(255, 65, 65),   on = true, keys = {"mítico", "mitico", "mythic"}},
    {name = "Secreto",  color = Color3.fromRGB(230, 230, 240), on = true, keys = {"secreto", "secret"}},
    {name = "Estelar",  color = Color3.fromRGB(255, 105, 210), on = true, keys = {"estelar", "stellar"}},
    {name = "Comum",    color = Color3.fromRGB(175, 175, 185), on = true, keys = {"comum", "common"}},
  }

  local pullNames = {}
  local lastUse = {}
  local followE = nil
  local freezeCF = nil
  local curTab = "Main"
  local alive = true
  local followBaseRot = nil
  local followPrevAutoRotate = nil
  local baseMarkers = {}
  local lastMarkerScan = 0
  local fpsValue = 60
  local fpsFrames = 0
  local fpsTimer = os.clock()

  local flyBV, flyBF, flyHud
  local flyUpHeld, flyDownHeld = false, false

  local old = PG:FindFirstChild("SpecTurne")
  if old then pcall(function() old:Destroy() end) end
  local oldHud = PG:FindFirstChild("SpecTurneFlyHud")
  if oldHud then pcall(function() oldHud:Destroy() end) end
  local oldBlur = Lighting:FindFirstChild("SpecTurneBlur")
  if oldBlur then pcall(function() oldBlur:Destroy() end) end

  local gui = Instance.new("ScreenGui")
  gui.Name = "SpecTurne"
  gui.ResetOnSpawn = false
  gui.IgnoreGuiInset = true
  gui.DisplayOrder = 9999
  gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
  gui.Parent = PG

  local blur = Instance.new("BlurEffect")
  blur.Name = "SpecTurneBlur"
  blur.Size = 0
  blur.Parent = Lighting

  local RAINBOW = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 128)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(168, 85, 247)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 200, 255)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(85, 255, 130)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 60, 60)),
  })

  local function tw(obj, info, goal)
    local ti = TweenInfo.new(
      info.Time or 0.15,
      info.Easing or Enum.EasingStyle.Quad,
      info.Direction or Enum.EasingDirection.Out,
      info.RepeatCount or 0,
      info.Reverses or false,
      info.DelayTime or 0
    )
    local t = TS:Create(obj, ti, goal)
    t:Play()
    return t
  end

  local function setBlur(on, duration)
    tw(blur, {Time = duration or 0.35}, {Size = on and 12 or 0})
  end

  local shadow2 = Instance.new("Frame")
  shadow2.Size = UDim2.new(0, 678, 0, 478)
  shadow2.Position = UDim2.new(.5, -339, .5, -229)
  shadow2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  shadow2.BackgroundTransparency = 0.86
  shadow2.BorderSizePixel = 0
  shadow2.Parent = gui
  Instance.new("UICorner", shadow2).CornerRadius = UDim.new(0, 20)

  local shadow = Instance.new("Frame")
  shadow.Size = UDim2.new(0, 662, 0, 462)
  shadow.Position = UDim2.new(.5, -331, .5, -223)
  shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  shadow.BackgroundTransparency = 0.68
  shadow.BorderSizePixel = 0
  shadow.Parent = gui
  Instance.new("UICorner", shadow).CornerRadius = UDim.new(0, 15)

  local root = Instance.new("Frame")
  root.Size = UDim2.new(0, 650, 0, 450)
  root.Position = UDim2.new(.5, -325, .5, -225)
  root.BackgroundColor3 = Color3.fromRGB(50, 50, 57)
  root.BorderSizePixel = 0
  root.Active = true
  root.ClipsDescendants = true
  root.Parent = gui
  Instance.new("UICorner", root).CornerRadius = UDim.new(0, 12)

  local bgGrad = Instance.new("UIGradient", root)
  bgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(78, 78, 88)),
    ColorSequenceKeypoint.new(0.45, Color3.fromRGB(54, 54, 61)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 36, 42)),
  })
  bgGrad.Rotation = 105

  local gridLineLayer = Instance.new("Frame")
  gridLineLayer.Size = UDim2.new(1, 0, 1, 0)
  gridLineLayer.BackgroundTransparency = 1
  gridLineLayer.ClipsDescendants = true
  gridLineLayer.Parent = root
  for i = 1, 26 do
    local v = Instance.new("Frame")
    v.Size = UDim2.new(0, 1, 1, 0)
    v.Position = UDim2.new(0, i * 26, 0, 0)
    v.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    v.BackgroundTransparency = 0.97
    v.BorderSizePixel = 0
    v.Parent = gridLineLayer
  end
  for i = 1, 18 do
    local h = Instance.new("Frame")
    h.Size = UDim2.new(1, 0, 0, 1)
    h.Position = UDim2.new(0, 0, 0, i * 26)
    h.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    h.BackgroundTransparency = 0.97
    h.BorderSizePixel = 0
    h.Parent = gridLineLayer
  end

  local sheen = Instance.new("Frame")
  sheen.Size = UDim2.new(1.4, 0, 1.4, 0)
  sheen.Position = UDim2.new(-0.2, 0, -0.4, 0)
  sheen.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
  sheen.BackgroundTransparency = 0.93
  sheen.BorderSizePixel = 0
  sheen.Rotation = -18
  sheen.Parent = root

  local light = Instance.new("ImageLabel")
  light.Size = UDim2.new(0, 360, 0, 360)
  light.BackgroundTransparency = 1
  light.Image = "rbxasset://textures/ui/Glow.png"
  light.ImageColor3 = Color3.fromRGB(190, 170, 255)
  light.ImageTransparency = 0.9
  light.AnchorPoint = Vector2.new(0.5, 0.5)
  light.Position = UDim2.new(0.5, 0, 0.5, 0)
  light.Parent = root

  local rootStroke = Instance.new("UIStroke", root)
  rootStroke.Color = Color3.fromRGB(255, 255, 255)
  rootStroke.Thickness = 1.8
  rootStroke.Transparency = 0.1
  local rootGrad = Instance.new("UIGradient", rootStroke)
  rootGrad.Color = RAINBOW
  rootGrad.Rotation = 0

  task.spawn(function()
    while alive do
      task.wait(0.05)
      if rootGrad then rootGrad.Rotation = (rootGrad.Rotation + 4) % 360 end
    end
  end)

  local hi = Instance.new("Frame")
  hi.Size = UDim2.new(1, -28, 0, 1)
  hi.Position = UDim2.new(0, 14, 0, 1)
  hi.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
  hi.BackgroundTransparency = 0.72
  hi.BorderSizePixel = 0
  hi.Parent = root

  local avWrap = Instance.new("Frame")
  avWrap.Size = UDim2.new(0, 42, 0, 42)
  avWrap.Position = UDim2.new(0, 18, 0, 10)
  avWrap.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
  avWrap.BorderSizePixel = 0
  avWrap.Parent = root
  Instance.new("UICorner", avWrap).CornerRadius = UDim.new(0, 21)

  local avStroke = Instance.new("UIStroke", avWrap)
  avStroke.Color = Color3.fromRGB(255, 255, 255)
  avStroke.Thickness = 2
  local avGrad = Instance.new("UIGradient", avStroke)
  avGrad.Color = RAINBOW
  avGrad.Rotation = 0

  task.spawn(function()
    while alive do
      task.wait(0.04)
      if avGrad then avGrad.Rotation = (avGrad.Rotation - 5) % 360 end
    end
  end)

  local avatar = Instance.new("ImageLabel")
  avatar.Size = UDim2.new(1, -8, 1, -8)
  avatar.Position = UDim2.new(0, 4, 0, 4)
  avatar.BackgroundTransparency = 1
  avatar.BorderSizePixel = 0
  avatar.Parent = avWrap
  Instance.new("UICorner", avatar).CornerRadius = UDim.new(0, 21)

  task.spawn(function()
    local ok, content = pcall(function()
      return P:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
    end)
    if ok and content then avatar.Image = content end
  end)

  local T = Instance.new("TextLabel")
  T.Size = UDim2.new(0, 240, 0, 38)
  T.Position = UDim2.new(0, 72, 0, 8)
  T.BackgroundTransparency = 1
  T.Text = "SpecTurne"
  T.TextColor3 = Color3.fromRGB(255, 255, 255)
  T.TextXAlignment = Enum.TextXAlignment.Left
  T.Font = Enum.Font.GothamBlack
  T.TextSize = 21
  T.Parent = root
  local TGrad = Instance.new("UIGradient", T)
  TGrad.Color = RAINBOW

  local sub = Instance.new("TextLabel")
  sub.Size = UDim2.new(0, 240, 0, 14)
  sub.Position = UDim2.new(0, 72, 0, 34)
  sub.BackgroundTransparency = 1
  sub.Text = "SUPREME EDITION  •  v8"
  sub.TextColor3 = Color3.fromRGB(170, 170, 182)
  sub.TextXAlignment = Enum.TextXAlignment.Left
  sub.Font = Enum.Font.GothamMedium
  sub.TextSize = 10
  sub.Parent = root

  local CL = Instance.new("TextButton")
  CL.Size = UDim2.new(0, 32, 0, 32)
  CL.Position = UDim2.new(1, -48, 0, 15)
  CL.BackgroundColor3 = Color3.fromRGB(64, 64, 72)
  CL.BorderSizePixel = 0
  CL.Text = "x"
  CL.TextColor3 = Color3.fromRGB(220, 220, 225)
  CL.Font = Enum.Font.GothamBold
  CL.TextSize = 15
  CL.AutoButtonColor = false
  CL.Parent = root
  Instance.new("UICorner", CL).CornerRadius = UDim.new(0, 8)
  local clStroke = Instance.new("UIStroke", CL)
  clStroke.Color = Color3.fromRGB(255, 255, 255)
  clStroke.Thickness = 1
  clStroke.Transparency = 0.72

  local function makeRipple(parent)
    parent.ClipsDescendants = true
    parent.MouseButton1Down:Connect(function()
      local p = UIS:GetMouseLocation()
      local abs = parent.AbsolutePosition
      local sz = parent.AbsoluteSize
      local rx = math.clamp(p.X - abs.X, 0, sz.X)
      local ry = math.clamp(p.Y - abs.Y, 0, sz.Y)
      local r = Instance.new("Frame")
      r.AnchorPoint = Vector2.new(0.5, 0.5)
      r.Position = UDim2.new(0, rx, 0, ry)
      r.Size = UDim2.new(0, 0, 0, 0)
      r.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
      r.BackgroundTransparency = 0.75
      r.BorderSizePixel = 0
      r.ZIndex = parent.ZIndex + 1
      r.Parent = parent
      Instance.new("UICorner", r).CornerRadius = UDim.new(1, 0)
      local goal = math.max(sz.X, sz.Y) * 1.4
      local t1 = TS:Create(r, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Size = UDim2.new(0, goal, 0, goal), BackgroundTransparency = 1})
      t1:Play()
      t1.Completed:Connect(function() r:Destroy() end)
    end)
  end

  CL.MouseEnter:Connect(function()
    tw(CL, {Time = 0.14}, {BackgroundColor3 = Color3.fromRGB(190, 62, 74)})
    tw(clStroke, {Time = 0.14}, {Transparency = 0.3})
  end)
  CL.MouseLeave:Connect(function()
    tw(CL, {Time = 0.14}, {BackgroundColor3 = Color3.fromRGB(64, 64, 72)})
    tw(clStroke, {Time = 0.14}, {Transparency = 0.72})
  end)
  makeRipple(CL)

  local RB = Instance.new("Frame")
  RB.Size = UDim2.new(1, -28, 0, 2)
  RB.Position = UDim2.new(0, 14, 0, 60)
  RB.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
  RB.BorderSizePixel = 0
  RB.Parent = root
  local RBGrad = Instance.new("UIGradient", RB)
  RBGrad.Color = RAINBOW
  RBGrad.Rotation = 0

  task.spawn(function()
    while alive do
      task.wait(0.05)
      if RBGrad then RBGrad.Rotation = (RBGrad.Rotation + 6) % 360 end
    end
  end)

  local RE = Instance.new("TextButton")
  RE.Size = UDim2.new(0, 50, 0, 50)
  RE.Position = UDim2.new(0, 14, 0, 140)
  RE.BackgroundColor3 = Color3.fromRGB(52, 52, 58)
  RE.BorderSizePixel = 0
  RE.Text = "S"
  RE.TextColor3 = Color3.fromRGB(240, 240, 240)
  RE.Font = Enum.Font.GothamBlack
  RE.TextSize = 19
  RE.Visible = false
  RE.Parent = gui
  Instance.new("UICorner", RE).CornerRadius = UDim.new(0, 25)
  local REStroke = Instance.new("UIStroke", RE)
  REStroke.Color = Color3.fromRGB(255, 255, 255)
  REStroke.Thickness = 2
  local REGrad = Instance.new("UIGradient", REStroke)
  REGrad.Color = RAINBOW
  REGrad.Rotation = 0

  task.spawn(function()
    while alive do
      task.wait(0.05)
      if REGrad then REGrad.Rotation = (REGrad.Rotation + 7) % 360 end
    end
  end)

  local tabs = Instance.new("Frame")
  tabs.Size = UDim2.new(0, 132, 0, 350)
  tabs.Position = UDim2.new(0, 18, 0, 70)
  tabs.BackgroundTransparency = 1
  tabs.Parent = root
  local tl = Instance.new("UIListLayout", tabs)
  tl.Padding = UDim.new(0, 10)
  tl.SortOrder = Enum.SortOrder.LayoutOrder

  local cont = Instance.new("Frame")
  cont.Size = UDim2.new(1, -170, 1, -98)
  cont.Position = UDim2.new(0, 162, 0, 70)
  cont.BackgroundTransparency = 1
  cont.Parent = root

  local pages = {}
  local tabBtns = {}
  local tabIndicators = {}

  local function makeButtonStyle(btn)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)
    local st = Instance.new("UIStroke", btn)
    st.Color = Color3.fromRGB(255, 255, 255)
    st.Thickness = 1
    st.Transparency = 0.82
    local g = Instance.new("UIGradient", btn)
    g.Color = ColorSequence.new({
      ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 100, 110)),
      ColorSequenceKeypoint.new(1, Color3.fromRGB(78, 78, 86)),
    })
    g.Rotation = 90
    return st, g
  end

  local function mPage(n)
    local f = Instance.new("ScrollingFrame")
    f.Name = n
    f.Size = UDim2.new(1, 0, 1, 0)
    f.BackgroundTransparency = 1
    f.BorderSizePixel = 0
    f.ScrollBarThickness = 4
    f.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
    f.CanvasSize = UDim2.new()
    f.AutomaticCanvasSize = Enum.AutomaticSize.Y
    f.Visible = false
    f.Parent = cont
    local l = Instance.new("UIListLayout", f)
    l.Padding = UDim.new(0, 10)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    pages[n] = f
    return f
  end

  local tabIndex = 0
  local function mTab(n)
    tabIndex = tabIndex + 1
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -6, 0, 46)
    b.Position = UDim2.new(0, 6, 0, 0)
    b.BackgroundColor3 = Color3.fromRGB(80, 80, 88)
    b.BorderSizePixel = 0
    b.Text = n
    b.TextColor3 = Color3.fromRGB(230, 230, 235)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 15
    b.AutoButtonColor = false
    b.LayoutOrder = tabIndex
    b.Parent = tabs
    makeButtonStyle(b)
    tabBtns[#tabBtns + 1] = b
    makeRipple(b)

    local ind = Instance.new("Frame")
    ind.Size = UDim2.new(0, 3, 0, 0)
    ind.Position = UDim2.new(0, 0, .5, 0)
    ind.AnchorPoint = Vector2.new(0, 0.5)
    ind.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    ind.BorderSizePixel = 0
    ind.Parent = b
    Instance.new("UICorner", ind).CornerRadius = UDim.new(0, 2)
    local ig = Instance.new("UIGradient", ind)
    ig.Color = RAINBOW
    ig.Rotation = 90
    tabIndicators[#tabIndicators + 1] = ind

    b.MouseEnter:Connect(function()
      if curTab ~= n then
        tw(b, {Time = 0.14}, {BackgroundColor3 = Color3.fromRGB(96, 96, 104)})
      end
    end)
    b.MouseLeave:Connect(function()
      if curTab ~= n then
        tw(b, {Time = 0.14}, {BackgroundColor3 = Color3.fromRGB(80, 80, 88)})
      end
    end)

    b.MouseButton1Click:Connect(function()
      curTab = n
      for k, v in pairs(pages) do v.Visible = (k == n) end
      for i, c in ipairs(tabBtns) do
        local active = (c == b)
        tw(c, {Time = 0.16}, {BackgroundColor3 = active and Color3.fromRGB(110, 110, 120) or Color3.fromRGB(80, 80, 88)})
        local ind2 = tabIndicators[i]
        tw(ind2, {Time = 0.2}, {Size = UDim2.new(0, 3, 0, active and 28 or 0)})
      end
    end)
    return b
  end

  local function mTog(p, lb, k)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 48)
    r.BackgroundColor3 = Color3.fromRGB(80, 80, 88)
    r.Parent = p
    local st, g = makeButtonStyle(r)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -72, 1, 0)
    l.Position = UDim2.new(0, 16, 0, 0)
    l.BackgroundTransparency = 1
    l.Text = lb
    l.TextColor3 = Color3.fromRGB(232, 232, 236)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 14
    l.Parent = r

    local sw = Instance.new("TextButton")
    sw.Size = UDim2.new(0, 50, 0, 22)
    sw.Position = UDim2.new(1, -64, .5, -11)
    sw.BackgroundColor3 = Color3.fromRGB(48, 48, 54)
    sw.Text = ""
    sw.AutoButtonColor = false
    sw.BorderSizePixel = 0
    sw.Parent = r
    Instance.new("UICorner", sw).CornerRadius = UDim.new(0, 11)
    local swStroke = Instance.new("UIStroke", sw)
    swStroke.Color = Color3.fromRGB(0, 0, 0)
    swStroke.Thickness = 1
    swStroke.Transparency = 0.55
    local swGrad = Instance.new("UIGradient", sw)
    swGrad.Color = RAINBOW
    swGrad.Enabled = false

    local kn = Instance.new("Frame")
    kn.Size = UDim2.new(0, 18, 0, 18)
    kn.Position = UDim2.new(0, 2, .5, -9)
    kn.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
    kn.Parent = sw
    Instance.new("UICorner", kn).CornerRadius = UDim.new(0, 9)
    local knStroke = Instance.new("UIStroke", kn)
    knStroke.Color = Color3.fromRGB(0, 0, 0)
    knStroke.Thickness = 1
    knStroke.Transparency = 0.78

    local function rf(anim)
      local t = anim and 0.18 or 0
      if S[k] then
        tw(sw, {Time = t}, {BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
        swGrad.Enabled = true
        tw(kn, {Time = t, Easing = Enum.EasingStyle.Back, Direction = Enum.EasingDirection.Out},
          {Position = UDim2.new(1, -20, .5, -9)})
      else
        swGrad.Enabled = false
        tw(sw, {Time = t}, {BackgroundColor3 = Color3.fromRGB(48, 48, 54)})
        tw(kn, {Time = t, Easing = Enum.EasingStyle.Back, Direction = Enum.EasingDirection.Out},
          {Position = UDim2.new(0, 2, .5, -9)})
      end
    end
    sw.MouseButton1Click:Connect(function() S[k] = not S[k]; rf(true) end)
    rf(false)

    r.MouseEnter:Connect(function()
      tw(r, {Time = 0.14}, {BackgroundColor3 = Color3.fromRGB(90, 90, 98)})
      tw(st, {Time = 0.14}, {Transparency = 0.55})
    end)
    r.MouseLeave:Connect(function()
      tw(r, {Time = 0.14}, {BackgroundColor3 = Color3.fromRGB(80, 80, 88)})
      tw(st, {Time = 0.14}, {Transparency = 0.82})
    end)
  end

  local function mAction(p, txt, cb, isDanger)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 42)
    b.BorderSizePixel = 0
    b.Text = txt
    b.TextColor3 = Color3.fromRGB(240, 240, 245)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.AutoButtonColor = false
    b.Parent = p
    local base = isDanger and Color3.fromRGB(120, 60, 68) or Color3.fromRGB(94, 94, 102)
    local hover = isDanger and Color3.fromRGB(152, 72, 84) or Color3.fromRGB(114, 114, 124)
    b.BackgroundColor3 = base
    local st, g = makeButtonStyle(b)
    if isDanger then
      g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(142, 68, 78)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(102, 48, 56)),
      })
    end
    makeRipple(b)
    b.MouseEnter:Connect(function()
      tw(b, {Time = 0.14}, {BackgroundColor3 = hover})
      tw(st, {Time = 0.14}, {Transparency = 0.4})
    end)
    b.MouseLeave:Connect(function()
      tw(b, {Time = 0.14}, {BackgroundColor3 = base})
      tw(st, {Time = 0.14}, {Transparency = 0.82})
    end)
    b.MouseButton1Down:Connect(function()
      tw(b, {Time = 0.06}, {Size = UDim2.new(0.97, 0, 0.94, 0)})
    end)
    b.MouseButton1Up:Connect(function()
      tw(b, {Time = 0.09, Easing = Enum.EasingStyle.Back, Direction = Enum.EasingDirection.Out},
        {Size = UDim2.new(1, 0, 0, 42)})
    end)
    b.MouseButton1Click:Connect(cb)
    return b
  end

  local pM = mPage("Main")
  mTog(pM, "Auto Buy (rápido, só perto)", "AutoBuy")
  mTog(pM, "Auto Buy AFK (raridades, sem teleporte)", "AutoBuyAFK")
  mTog(pM, "Puxar por Nome (whitelist, sem teleporte)", "AutoPullByName")
  mTog(pM, "Freeze Position", "Freeze")
  mTog(pM, "Noclip", "Noclip")
  mTog(pM, "Player ESP (atrás da parede)", "ESP")
  mTog(pM, "Fly", "Fly")

  local wlTitle = Instance.new("TextLabel")
  wlTitle.Size = UDim2.new(1, 0, 0, 22)
  wlTitle.BackgroundTransparency = 1
  wlTitle.Text = "Whitelist de Nomes (comprar à distância)"
  wlTitle.TextColor3 = Color3.fromRGB(230, 230, 235)
  wlTitle.TextXAlignment = Enum.TextXAlignment.Left
  wlTitle.Font = Enum.Font.GothamBold
  wlTitle.TextSize = 13
  wlTitle.Parent = pM

  local wlBox = Instance.new("Frame")
  wlBox.Size = UDim2.new(1, 0, 0, 36)
  wlBox.BackgroundColor3 = Color3.fromRGB(68, 68, 76)
  wlBox.Parent = pM
  Instance.new("UICorner", wlBox).CornerRadius = UDim.new(0, 9)

  local wlInput = Instance.new("TextBox")
  wlInput.Size = UDim2.new(1, -86, 1, -8)
  wlInput.Position = UDim2.new(0, 8, 0, 4)
  wlInput.BackgroundTransparency = 1
  wlInput.PlaceholderText = "Digite o nome do brainrot..."
  wlInput.PlaceholderColor3 = Color3.fromRGB(140, 140, 150)
  wlInput.Text = ""
  wlInput.TextColor3 = Color3.fromRGB(240, 240, 245)
  wlInput.Font = Enum.Font.Gotham
  wlInput.TextSize = 13
  wlInput.TextXAlignment = Enum.TextXAlignment.Left
  wlInput.ClearTextOnFocus = false
  wlInput.Parent = wlBox

  local wlAdd = Instance.new("TextButton")
  wlAdd.Size = UDim2.new(0, 70, 1, -8)
  wlAdd.Position = UDim2.new(1, -76, 0, 4)
  wlAdd.BackgroundColor3 = Color3.fromRGB(95, 180, 115)
  wlAdd.BorderSizePixel = 0
  wlAdd.Text = "Adicionar"
  wlAdd.TextColor3 = Color3.fromRGB(255, 255, 255)
  wlAdd.Font = Enum.Font.GothamBold
  wlAdd.TextSize = 12
  wlAdd.AutoButtonColor = false
  wlAdd.Parent = wlBox
  Instance.new("UICorner", wlAdd).CornerRadius = UDim.new(0, 6)
  makeRipple(wlAdd)

  local wlList = Instance.new("Frame")
  wlList.Size = UDim2.new(1, 0, 0, 10)
  wlList.BackgroundColor3 = Color3.fromRGB(68, 68, 76)
  wlList.Parent = pM
  Instance.new("UICorner", wlList).CornerRadius = UDim.new(0, 9)
  local wlPad = Instance.new("UIPadding", wlList)
  wlPad.PaddingLeft = UDim.new(0, 8)
  wlPad.PaddingRight = UDim.new(0, 8)
  wlPad.PaddingTop = UDim.new(0, 6)
  wlPad.PaddingBottom = UDim.new(0, 6)
  local wlLayout = Instance.new("UIListLayout", wlList)
  wlLayout.Padding = UDim.new(0, 4)
  wlLayout.SortOrder = Enum.SortOrder.LayoutOrder
  wlList.AutomaticSize = Enum.AutomaticSize.Y

  local wlEmpty = Instance.new("TextLabel")
  wlEmpty.Size = UDim2.new(1, 0, 0, 24)
  wlEmpty.BackgroundTransparency = 1
  wlEmpty.Text = "Nenhum nome adicionado ainda"
  wlEmpty.TextColor3 = Color3.fromRGB(150, 150, 160)
  wlEmpty.Font = Enum.Font.Gotham
  wlEmpty.TextSize = 12
  wlEmpty.TextXAlignment = Enum.TextXAlignment.Left
  wlEmpty.Parent = wlList

  local function renderWhitelist()
    for _, c in ipairs(wlList:GetChildren()) do
      if (c:IsA("Frame") or c:IsA("TextLabel")) and c ~= wlEmpty then
        c:Destroy()
      end
    end
    if #pullNames == 0 then
      wlEmpty.Visible = true
      wlEmpty.Parent = wlList
      return
    end
    wlEmpty.Visible = false
    for i, nm in ipairs(pullNames) do
      local row = Instance.new("Frame")
      row.Size = UDim2.new(1, 0, 0, 26)
      row.BackgroundTransparency = 1
      row.LayoutOrder = i
      row.Parent = wlList
      local lbl = Instance.new("TextLabel")
      lbl.Size = UDim2.new(1, -30, 1, 0)
      lbl.BackgroundTransparency = 1
      lbl.Text = nm
      lbl.TextColor3 = Color3.fromRGB(235, 235, 240)
      lbl.TextXAlignment = Enum.TextXAlignment.Left
      lbl.Font = Enum.Font.Gotham
      lbl.TextSize = 12
      lbl.Parent = row
      local rm = Instance.new("TextButton")
      rm.Size = UDim2.new(0, 24, 0, 22)
      rm.Position = UDim2.new(1, -24, .5, -11)
      rm.BackgroundColor3 = Color3.fromRGB(120, 60, 68)
      rm.BorderSizePixel = 0
      rm.Text = "x"
      rm.TextColor3 = Color3.fromRGB(255, 255, 255)
      rm.Font = Enum.Font.GothamBold
      rm.TextSize = 12
      rm.AutoButtonColor = false
      rm.Parent = row
      Instance.new("UICorner", rm).CornerRadius = UDim.new(0, 5)
      makeRipple(rm)
      rm.MouseButton1Click:Connect(function()
        table.remove(pullNames, i)
        renderWhitelist()
      end)
    end
  end

  local function addPullName()
    local nm = wlInput.Text
    if not nm or nm == "" then return end
    nm = string.gsub(nm, "^%s+", "")
    nm = string.gsub(nm, "%s+$", "")
    if nm == "" then return end
    for _, existing in ipairs(pullNames) do
      if string.lower(existing) == string.lower(nm) then return end
    end
    pullNames[#pullNames + 1] = nm
    wlInput.Text = ""
    renderWhitelist()
  end
  wlAdd.MouseButton1Click:Connect(addPullName)
  wlInput.FocusLost:Connect(function(enterPressed)
    if enterPressed then addPullName() end
  end)

  local rarTitle = Instance.new("TextLabel")
  rarTitle.Size = UDim2.new(1, 0, 0, 22)
  rarTitle.BackgroundTransparency = 1
  rarTitle.Text = "Tabela de Raridades (Auto AFK)"
  rarTitle.TextColor3 = Color3.fromRGB(230, 230, 235)
  rarTitle.TextXAlignment = Enum.TextXAlignment.Left
  rarTitle.Font = Enum.Font.GothamBold
  rarTitle.TextSize = 13
  rarTitle.Parent = pM

  local rarGrid = Instance.new("Frame")
  rarGrid.Size = UDim2.new(1, 0, 0, 116)
  rarGrid.BackgroundColor3 = Color3.fromRGB(68, 68, 76)
  rarGrid.Parent = pM
  Instance.new("UICorner", rarGrid).CornerRadius = UDim.new(0, 9)
  local rarLayout = Instance.new("UIGridLayout", rarGrid)
  rarLayout.CellSize = UDim2.new(0.46, 0, 0, 24)
  rarLayout.CellPadding = UDim2.new(0.02, 0, 0, 6)
  rarLayout.SortOrder = Enum.SortOrder.LayoutOrder
  for idx, rar in ipairs(RARITIES) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.46, 0, 0, 24)
    b.BorderSizePixel = 0
    b.Text = rar.name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.AutoButtonColor = false
    b.LayoutOrder = idx
    b.Parent = rarGrid
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    makeRipple(b)
    local function paint()
      if rar.on then
        b.BackgroundColor3 = rar.color
        b.TextColor3 = Color3.fromRGB(20, 20, 24)
      else
        b.BackgroundColor3 = Color3.fromRGB(50, 50, 56)
        b.TextColor3 = Color3.fromRGB(140, 140, 150)
      end
    end
    b.MouseButton1Click:Connect(function() rar.on = not rar.on; paint() end)
    paint()
  end

  local st1 = Instance.new("TextLabel")
  st1.Size = UDim2.new(1, 0, 0, 40)
  st1.BackgroundTransparency = 1
  st1.Text = "Auto Buy rápido: só perto do prompt."
  st1.TextColor3 = Color3.fromRGB(175, 195, 175)
  st1.TextWrapped = true
  st1.Font = Enum.Font.Gotham
  st1.TextSize = 12
  st1.Parent = pM

  local pS = mPage("Seguir")
  local btnStop = mAction(pS, "Parar de seguir", function() end, true)
  local st2 = Instance.new("TextLabel")
  st2.Size = UDim2.new(1, 0, 0, 32)
  st2.BackgroundTransparency = 1
  st2.Text = "Atualizando sozinho..."
  st2.TextColor3 = Color3.fromRGB(175, 195, 175)
  st2.TextWrapped = true
  st2.Font = Enum.Font.Gotham
  st2.TextSize = 12
  st2.Parent = pS
  local listF = Instance.new("Frame")
  listF.Size = UDim2.new(1, 0, 0, 10)
  listF.BackgroundTransparency = 1
  listF.Parent = pS
  local ll = Instance.new("UIListLayout", listF)
  ll.Padding = UDim.new(0, 8)
  ll.SortOrder = Enum.SortOrder.LayoutOrder
  listF.AutomaticSize = Enum.AutomaticSize.Y
  local btnRefresh = mAction(pS, "Atualizar lista", function() end, false)
  mTog(pS, "Atualizar lista sozinho", "AutoRefresh")

  mTab("Main")
  mTab("Seguir")
  pages["Main"].Visible = true
  tabBtns[1].BackgroundColor3 = Color3.fromRGB(110, 110, 120)
  tabIndicators[1].Size = UDim2.new(0, 3, 0, 28)

  local statusBar = Instance.new("Frame")
  statusBar.Size = UDim2.new(1, -28, 0, 22)
  statusBar.Position = UDim2.new(0, 14, 1, -30)
  statusBar.BackgroundColor3 = Color3.fromRGB(36, 36, 42)
  statusBar.BorderSizePixel = 0
  statusBar.Parent = root
  Instance.new("UICorner", statusBar).CornerRadius = UDim.new(0, 6)

  local dot = Instance.new("Frame")
  dot.Size = UDim2.new(0, 8, 0, 8)
  dot.Position = UDim2.new(0, 8, .5, -4)
  dot.BackgroundColor3 = Color3.fromRGB(95, 230, 115)
  dot.BorderSizePixel = 0
  dot.Parent = statusBar
  Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 4)

  local statLabel = Instance.new("TextLabel")
  statLabel.Size = UDim2.new(1, -60, 1, 0)
  statLabel.Position = UDim2.new(0, 22, 0, 0)
  statLabel.BackgroundTransparency = 1
  statLabel.Text = "online"
  statLabel.TextColor3 = Color3.fromRGB(180, 190, 200)
  statLabel.TextXAlignment = Enum.TextXAlignment.Left
  statLabel.Font = Enum.Font.GothamMedium
  statLabel.TextSize = 10
  statLabel.Parent = statusBar

  local fpsLabel = Instance.new("TextLabel")
  fpsLabel.Size = UDim2.new(0, 80, 1, 0)
  fpsLabel.Position = UDim2.new(1, -86, 0, 0)
  fpsLabel.BackgroundTransparency = 1
  fpsLabel.Text = "60 FPS"
  fpsLabel.TextColor3 = Color3.fromRGB(180, 190, 200)
  fpsLabel.TextXAlignment = Enum.TextXAlignment.Right
  fpsLabel.Font = Enum.Font.GothamMedium
  fpsLabel.TextSize = 10
  fpsLabel.Parent = statusBar

  task.spawn(function()
    while alive do
      local dt = os.clock() - fpsTimer
      fpsTimer = os.clock()
      fpsFrames = fpsFrames + 1
      if dt >= 0.5 then
        fpsValue = math.floor(fpsFrames / dt)
        fpsFrames = 0
        if fpsLabel then fpsLabel.Text = fpsValue .. " FPS" end
      end
      RunService.RenderStepped:Wait()
    end
  end)

  local function animateOpen()
    setBlur(true, 0.45)
    root.Size = UDim2.new(0, 540, 0, 370)
    root.Position = UDim2.new(.5, -270, .5, -185)
    root.BackgroundTransparency = 0.35
    shadow.BackgroundTransparency = 1
    shadow2.BackgroundTransparency = 1
    shadow.Visible = true
    shadow2.Visible = true
    root.Visible = true

    tw(root, {Time = 0.5, Easing = Enum.EasingStyle.Back, Direction = Enum.EasingDirection.Out},
      {Size = UDim2.new(0, 650, 0, 450), Position = UDim2.new(.5, -325, .5, -225), BackgroundTransparency = 0})
    tw(shadow, {Time = 0.55, DelayTime = 0.08}, {BackgroundTransparency = 0.68})
    tw(shadow2, {Time = 0.6, DelayTime = 0.14}, {BackgroundTransparency = 0.86})

    avWrap.Size = UDim2.new(0, 0, 0, 0)
    CL.Size = UDim2.new(0, 0, 0, 0)
    T.TextTransparency = 1
    sub.TextTransparency = 1
    RB.Size = UDim2.new(0, 0, 0, 2)
    RB.Position = UDim2.new(0.5, 0, 0, 60)

    tw(avWrap, {Time = 0.4, DelayTime = 0.15, Easing = Enum.EasingStyle.Back, Direction = Enum.EasingDirection.Out}, {Size = UDim2.new(0, 42, 0, 42)})
    tw(CL, {Time = 0.4, DelayTime = 0.2, Easing = Enum.EasingStyle.Back, Direction = Enum.EasingDirection.Out}, {Size = UDim2.new(0, 32, 0, 32)})
    tw(T, {Time = 0.3, DelayTime = 0.15}, {TextTransparency = 0})
    tw(sub, {Time = 0.3, DelayTime = 0.22}, {TextTransparency = 0})
    tw(RB, {Time = 0.45, DelayTime = 0.18, Easing = Enum.EasingStyle.Quart, Direction = Enum.EasingDirection.Out},
      {Size = UDim2.new(1, -28, 0, 2), Position = UDim2.new(0, 14, 0, 60)})

    tabs.Position = UDim2.new(0, -18, 0, 70)
    cont.Position = UDim2.new(0, 142, 0, 70)
    tw(tabs, {Time = 0.38, DelayTime = 0.2, Easing = Enum.EasingStyle.Quart, Direction = Enum.EasingDirection.Out}, {Position = UDim2.new(0, 18, 0, 70)})
    tw(cont, {Time = 0.38, DelayTime = 0.24, Easing = Enum.EasingStyle.Quart, Direction = Enum.EasingDirection.Out}, {Position = UDim2.new(0, 162, 0, 70)})
  end

  local function animateClose()
    setBlur(false, 0.35)
    tw(shadow, {Time = 0.28}, {BackgroundTransparency = 1})
    tw(shadow2, {Time = 0.32}, {BackgroundTransparency = 1})
    tw(root, {Time = 0.3, Easing = Enum.EasingStyle.Back, Direction = Enum.EasingDirection.In},
      {Size = UDim2.new(0, 540, 0, 370), Position = UDim2.new(.5, -270, .5, -185), BackgroundTransparency = 0.35})
    task.delay(0.32, function()
      if root then root.Visible = false end
      if shadow then shadow.Visible = false end
      if shadow2 then shadow2.Visible = false end
      if RE then RE.Visible = true end
    end)
  end

  local function hidePanel() animateClose() end
  local function showPanel() RE.Visible = false; animateOpen() end

  CL.MouseButton1Click:Connect(hidePanel)
  RE.MouseButton1Click:Connect(showPanel)

  UIS.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
      local rel = Vector2.new(
        (input.Position.X - root.AbsolutePosition.X) / math.max(root.AbsoluteSize.X, 1),
        (input.Position.Y - root.AbsolutePosition.Y) / math.max(root.AbsoluteSize.Y, 1)
      )
      if rel.X >= -0.2 and rel.X <= 1.2 and rel.Y >= -0.2 and rel.Y <= 1.2 then
        tw(light, {Time = 0.18}, {Position = UDim2.new(rel.X, 0, rel.Y, 0)})
      end
    end
  end)

  animateOpen()

  local function cList()
    for _, c in ipairs(listF:GetChildren()) do
      if c:IsA("Frame") then c:Destroy() end
    end
  end

  local function HRP()
    local c = LP.Character
    return c and c:FindFirstChild("HumanoidRootPart")
  end

  local function pPos(p)
    local o = p.Parent
    if o and o:IsA("Attachment") then return o.WorldPosition end
    local cur = o
    local lm = nil
    while cur and cur ~= workspace do
      if cur:IsA("BasePart") then return cur.Position end
      if cur:IsA("Model") then lm = cur end
      cur = cur.Parent
    end
    if lm then
      local ok, cf = pcall(function() return lm:GetPivot() end)
      if ok and cf then return cf.Position end
    end
    return nil
  end

  local function mPos(m)
    if not m or not m.Parent then return nil end
    if m:IsA("BasePart") then return m.Position end
    local ok, cf = pcall(function() return m:GetPivot() end)
    if ok and cf then return cf.Position end
    local pt = m:FindFirstChildWhichIsA("BasePart", true)
    return pt and pt.Position or nil
  end

  local function rMod(p)
    local cur = p.Parent
    local cand = nil
    while cur and cur ~= workspace do
      if cur:IsA("Model") then
        cand = cur
        local par = cur.Parent
        if par == workspace or (par and par:IsA("Folder")) then return cur end
      end
      cur = cur.Parent
    end
    return cand
  end

  local function tPrm(p)
    if not p or not p.Parent then return false end
    if fireproximityprompt then
      local ok = pcall(function() fireproximityprompt(p) end)
      if ok then return true end
    end
    return pcall(function()
      p:InputHoldBegin()
      task.wait(.04)
      p:InputHoldEnd()
    end)
  end

  local function isBuy(p)
    local a = string.lower(p.ActionText or "")
    local o = string.lower(p.ObjectText or "")
    if a:find("comprar", 1, true) or a:find("buy", 1, true) then return true end
    if o:find("comprar", 1, true) or o:find("buy", 1, true) then return true end
    if a:find("%$") then return true end
    return false
  end

  local function isExactCollectWord(tx)
    tx = string.lower(tx or "")
    if tx:find("coletar", 1, true) or tx:find("collect", 1, true) then return true end
    if tx:find("entregar", 1, true) or tx:find("deliver", 1, true) then return true end
    if tx:find("área de meta", 1, true) or tx:find("area de meta", 1, true) then return true end
    if tx:find("área de coleta", 1, true) or tx:find("area de coleta", 1, true) then return true end
    return false
  end

  local function isCollect(p)
    if isExactCollectWord(p.ActionText) or isExactCollectWord(p.ObjectText) then return true end
    local par = p.Parent
    if par then
      for _, d in ipairs(par:GetDescendants()) do
        if d:IsA("TextLabel") and isExactCollectWord(d.Text) then return true end
      end
    end
    return false
  end

  local function aPrm()
    local o = {}
    local s = {}
    local function add(r)
      if not r then return end
      for _, d in ipairs(r:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled and not s[d] then
          s[d] = true
          o[#o + 1] = d
        end
      end
    end
    add(workspace)
    add(RS)
    if LP.Character then add(LP.Character) end
    return o
  end

  local function matchRarityText(tx)
    if not tx or tx == "" then return nil end
    local low = string.lower(tx)
    for _, r in ipairs(RARITIES) do
      for _, k in ipairs(r.keys) do
        if low:find(k, 1, true) then
          if r.name == "Comum" and low:find("incomum", 1, true) then
          else return r end
        end
      end
    end
    return nil
  end

  local function getRarity(prompt, model)
    for _, obj in ipairs({prompt, model}) do
      if obj then
        local ok, attr = pcall(function() return obj:GetAttribute("Rarity") or obj:GetAttribute("rarity") end)
        if ok and attr then
          local r = matchRarityText(tostring(attr))
          if r then return r end
        end
      end
    end
    local function scanObj(rootObj)
      if not rootObj then return nil end
      for _, d in ipairs(rootObj:GetDescendants()) do
        if d:IsA("TextLabel") or d:IsA("TextButton") then
          local r = matchRarityText(d.Text)
          if r then return r end
        elseif d:IsA("StringValue") then
          local r = matchRarityText(d.Value)
          if r then return r end
        elseif d:IsA("Folder") or d:IsA("Model") then
          local r = matchRarityText(d.Name)
          if r then return r end
        end
      end
      return nil
    end
    local r = scanObj(model) or scanObj(prompt)
    if r then return r end
    if prompt and prompt.Parent then
      r = scanObj(prompt.Parent)
      if r then return r end
    end
    return nil
  end

  local function isRarityEnabled(rar)
    if not rar then return true end
    return rar.on
  end

  local function matchesWhitelist(name)
    if not name or #pullNames == 0 then return false end
    local low = string.lower(name)
    for _, wanted in ipairs(pullNames) do
      local w = string.lower(wanted)
      if low == w or low:find(w, 1, true) then return true end
    end
    return false
  end

  local function scan()
    local o = {}
    local hrp = HRP()
    local ref = hrp and hrp.Position or Vector3.zero
    for _, d in ipairs(aPrm()) do
      if isBuy(d) then
        local pos = pPos(d)
        if pos then
          local dist = (pos - ref).Magnitude
          if dist <= 2500 then
            local nm = d.ObjectText
            if not nm or nm == "" then nm = d.Parent and d.Parent.Name or "Brainrot" end
            local md = rMod(d)
            local rar = getRarity(d, md)
            o[#o + 1] = {prompt = d, name = nm, pos = pos, dist = dist, model = md, rarity = rar}
          end
        end
      end
    end
    table.sort(o, function(a, b) return a.dist < b.dist end)
    return o
  end

  local function scanMarkers()
    local now = os.clock()
    if now < lastMarkerScan + 0.5 then return end
    lastMarkerScan = now
    baseMarkers = {}
    for _, d in ipairs(workspace:GetDescendants()) do
      local hit = false
      if d:IsA("TextLabel") or d:IsA("TextButton") then
        hit = isExactCollectWord(d.Text)
      elseif d:IsA("ProximityPrompt") then
        hit = isExactCollectWord((d.ActionText or "") .. " " .. (d.ObjectText or ""))
      elseif d:IsA("StringValue") then
        hit = isExactCollectWord(d.Value)
      end
      if hit then
        local pos = pPos(d)
        if pos then baseMarkers[#baseMarkers + 1] = {obj = d, pos = pos} end
      end
    end
  end

  local function findNearestMarker(refPos, radius)
    scanMarkers()
    local best = nil
    local bestD = radius or S.StopRadius
    for _, m in ipairs(baseMarkers) do
      local dist = (m.pos - refPos).Magnitude
      if dist < bestD then bestD = dist; best = m end
    end
    return best, bestD
  end

  local function restoreRotate()
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum and followPrevAutoRotate ~= nil then
      pcall(function() hum.AutoRotate = followPrevAutoRotate end)
    end
    followPrevAutoRotate = nil
    followBaseRot = nil
  end

  local function stopF()
    if followE then print("[SpecTurne] parou:", followE.name) end
    followE = nil
    restoreRotate()
  end

  local function moveFlat(hrp, targetPos)
    if not hrp or not hrp.Parent then return end
    local rot = followBaseRot or hrp.CFrame.Rotation
    pcall(function() hrp.CFrame = CFrame.new(targetPos) * rot end)
  end

  local function startF(e)
    stopF()
    followE = e
    e.model = e.model or rMod(e.prompt)

    local hrp0 = HRP()
    followBaseRot = hrp0 and hrp0.CFrame.Rotation or CFrame.new()
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then
      followPrevAutoRotate = hum.AutoRotate
      pcall(function() hum.AutoRotate = false end)
    end

    print("[SpecTurne] Seguir:", e.name)
    task.spawn(function()
      local t0 = os.clock()
      local nb = 0
      while followE == e and alive do
        task.wait(S.FollowStep)
        local m = e.model
        if not m or not m.Parent then
          local p = nil
          for _, d in ipairs(aPrm()) do
            if isBuy(d) and d.ObjectText == e.name then p = d; break end
          end
          if p then e.prompt = p; e.model = rMod(p); m = e.model end
        end
        local pos = nil
        if m and m.Parent then pos = mPos(m)
        elseif e.prompt and e.prompt.Parent then pos = pPos(e.prompt) end
        if not pos then st2.Text = "pet sumiu"; break end

        local hrp = HRP()
        if not hrp then break end

        local mark, md = findNearestMarker(pos, S.MetaRadius)
        if mark then
          moveFlat(hrp, pos + Vector3.new(0, S.FollowH, 0))
          local nearestPr = nil
          local nearestPrD = 999
          for _, d in ipairs(aPrm()) do
            if isCollect(d) then
              local pp = pPos(d)
              if pp then
                local dd = (pp - pos).Magnitude
                if dd < nearestPrD and dd <= 18 then nearestPrD = dd; nearestPr = d end
              end
            end
          end
          if nearestPr then task.wait(0.05); tPrm(nearestPr) end
          st2.Text = "parou na base: " .. e.name
          followE = nil
          restoreRotate()
          break
        end

        local col = nil
        local colD = 999
        for _, d in ipairs(aPrm()) do
          if isCollect(d) then
            local pp = pPos(d)
            if pp then
              local dd = (pp - pos).Magnitude
              if dd < colD and dd <= S.StopRadius then colD = dd; col = d end
            end
          end
        end
        if col then
          local cpos = pPos(col)
          if cpos then moveFlat(hrp, cpos + Vector3.new(0, S.FollowH, 0)) end
          task.wait(0.06)
          tPrm(col)
          st2.Text = "coletou e parou: " .. e.name
          followE = nil
          restoreRotate()
          break
        end

        moveFlat(hrp, pos + Vector3.new(0, S.FollowH, 0))
        local dist = (hrp.Position - pos).Magnitude

        if dist <= S.FollowBuyDist and os.clock() >= nb then
          nb = os.clock() + S.FollowBuyEvery
          local pr = e.prompt
          if not pr or not pr.Parent then
            for _, d in ipairs(aPrm()) do
              if isBuy(d) and d.ObjectText == e.name then pr = d; break end
            end
            e.prompt = pr
          end
          if pr then tPrm(pr) end
          st2.Text = string.format("seguindo %s (%.0fm)", e.name, dist)
        else
          st2.Text = string.format("seguindo %s (%.0fm)", e.name, dist)
        end
        if os.clock() - t0 > S.FollowMax then st2.Text = "tempo esgotado"; break end
      end
      if followE == e then followE = nil end
      restoreRotate()
      print("[SpecTurne] fim:", e.name)
    end)
  end

  btnStop.MouseButton1Click:Connect(function()
    if followE then
      st2.Text = "parou de seguir"
      stopF()
    end
  end)

  local function refresh()
    cList()
    local list = scan()
    if #list == 0 then st2.Text = "nenhum prompt Comprar"; return end
    for idx, e in ipairs(list) do
      local r = Instance.new("Frame")
      r.Size = UDim2.new(1, 0, 0, 56)
      r.BackgroundColor3 = Color3.fromRGB(80, 80, 88)
      r.LayoutOrder = idx
      r.Parent = listF
      local rSt, rG = makeButtonStyle(r)
      local l = Instance.new("TextLabel")
      l.Size = UDim2.new(1, -142, 1, 0)
      l.Position = UDim2.new(0, 18, 0, 0)
      l.BackgroundTransparency = 1
      local rarTxt = e.rarity and (" [" .. e.rarity.name .. "]") or ""
      local wlTxt = matchesWhitelist(e.name) and " ★" or ""
      l.Text = e.name .. wlTxt .. rarTxt .. "  " .. string.format("%.0fm", e.dist)
      l.TextColor3 = e.rarity and e.rarity.color or Color3.fromRGB(245, 245, 248)
      l.TextXAlignment = Enum.TextXAlignment.Left
      l.Font = Enum.Font.GothamBold
      l.TextSize = 18
      l.Parent = r

      local fb = Instance.new("TextButton")
      fb.Size = UDim2.new(0, 112, 0, 36)
      fb.Position = UDim2.new(1, -124, .5, -18)
      fb.BackgroundColor3 = Color3.fromRGB(94, 94, 102)
      fb.BorderSizePixel = 0
      fb.Text = "Seguir"
      fb.TextColor3 = Color3.fromRGB(255, 255, 255)
      fb.Font = Enum.Font.GothamBold
      fb.TextSize = 15
      fb.AutoButtonColor = false
      fb.Parent = r
      makeButtonStyle(fb)
      makeRipple(fb)

      fb.MouseEnter:Connect(function() tw(fb, {Time = 0.1}, {BackgroundColor3 = Color3.fromRGB(120, 120, 130)}) end)
      fb.MouseLeave:Connect(function() tw(fb, {Time = 0.1}, {BackgroundColor3 = Color3.fromRGB(94, 94, 102)}) end)
      r.MouseEnter:Connect(function()
        tw(r, {Time = 0.14}, {BackgroundColor3 = Color3.fromRGB(92, 92, 100)})
        tw(rSt, {Time = 0.14}, {Transparency = 0.55})
      end)
      r.MouseLeave:Connect(function()
        tw(r, {Time = 0.14}, {BackgroundColor3 = Color3.fromRGB(80, 80, 88)})
        tw(rSt, {Time = 0.14}, {Transparency = 0.82})
      end)
      fb.MouseButton1Click:Connect(function() st2.Text = "seguindo: " .. e.name; startF(e) end)
    end
    st2.Text = #list .. " brainrots"
  end

  btnRefresh.MouseButton1Click:Connect(refresh)

  local function setFlyHud(vis)
    if vis then
      if not flyHud then
        flyHud = Instance.new("Frame")
        flyHud.Name = "SpecTurneFlyHud"
        flyHud.Size = UDim2.new(0, 70, 0, 152)
        flyHud.Position = UDim2.new(1, -88, 0.5, -76)
        flyHud.BackgroundTransparency = 1
        flyHud.Parent = gui
        local up = Instance.new("TextButton")
        up.Size = UDim2.new(1, 0, 0, 70)
        up.BackgroundColor3 = Color3.fromRGB(52, 52, 58)
        up.BorderSizePixel = 0
        up.Text = "▲"
        up.TextColor3 = Color3.fromRGB(240, 240, 240)
        up.Font = Enum.Font.GothamBold
        up.TextSize = 24
        up.AutoButtonColor = false
        up.Parent = flyHud
        Instance.new("UICorner", up).CornerRadius = UDim.new(0, 14)
        makeRipple(up)
        local down = Instance.new("TextButton")
        down.Size = UDim2.new(1, 0, 0, 70)
        down.Position = UDim2.new(0, 0, 0, 82)
        down.BackgroundColor3 = Color3.fromRGB(52, 52, 58)
        down.BorderSizePixel = 0
        down.Text = "▼"
        down.TextColor3 = Color3.fromRGB(240, 240, 240)
        down.Font = Enum.Font.GothamBold
        down.TextSize = 24
        down.AutoButtonColor = false
        down.Parent = flyHud
        Instance.new("UICorner", down).CornerRadius = UDim.new(0, 14)
        makeRipple(down)
        up.MouseButton1Down:Connect(function() flyUpHeld = true end)
        up.MouseButton1Up:Connect(function() flyUpHeld = false end)
        up.MouseLeave:Connect(function() flyUpHeld = false end)
        down.MouseButton1Down:Connect(function() flyDownHeld = true end)
        down.MouseButton1Up:Connect(function() flyDownHeld = false end)
        down.MouseLeave:Connect(function() flyDownHeld = false end)
      end
    else
      if flyHud then pcall(function() flyHud:Destroy() end) flyHud = nil end
      flyUpHeld = false
      flyDownHeld = false
    end
  end

  local function clearFlyBodies()
    if flyBV then pcall(function() flyBV:Destroy() end) flyBV = nil end
    if flyBF then pcall(function() flyBF:Destroy() end) flyBF = nil end
  end

  local function ensureFlyBodies(hrp)
    if not hrp then return end
    if not flyBV or flyBV.Parent ~= hrp then
      if flyBV then pcall(function() flyBV:Destroy() end) end
      flyBV = Instance.new("BodyVelocity")
      flyBV.Name = "SpecTurneFlyBV"
      flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
      flyBV.P = 12500
      flyBV.Velocity = Vector3.zero
      flyBV.Parent = hrp
    end
    if not flyBF or flyBF.Parent ~= hrp then
      if flyBF then pcall(function() flyBF:Destroy() end) end
      flyBF = Instance.new("BodyForce")
      flyBF.Name = "SpecTurneFlyBF"
      flyBF.Force = Vector3.new(0, hrp.AssemblyMass * workspace.Gravity, 0)
      flyBF.Parent = hrp
    end
  end

  RunService.Heartbeat:Connect(function()
    if not alive then return end
    if S.Fly then
      setFlyHud(true)
      if followE then stopF() end
      local hrp = HRP()
      local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
      if hrp and hum then
        ensureFlyBodies(hrp)
        pcall(function() flyBF.Force = Vector3.new(0, hrp.AssemblyMass * workspace.Gravity, 0) end)
        local md = hum.MoveDirection
        local h = Vector3.new(md.X, 0, md.Z)
        if h.Magnitude > 0 then h = h.Unit end
        local up = 0
        if UIS:IsKeyDown(Enum.KeyCode.Space) or flyUpHeld or hum.Jump then up = up + 1 end
        if UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.RightShift) or flyDownHeld then up = up - 1 end
        if hum.Jump then pcall(function() hum.Jump = false end) end
        local vel = h * S.FlySpeed + Vector3.new(0, up * S.FlySpeed, 0)
        pcall(function() flyBV.Velocity = vel end)
      end
    else
      setFlyHud(false)
      clearFlyBodies()
    end
  end)

  local thr = {}
  local function spawnLoop(fn)
    local t = task.spawn(function()
      while alive do
        local ok, err = pcall(fn)
        if not ok then warn("[SpecTurne] erro loop:", err) end
      end
    end)
    thr[#thr + 1] = t
  end

  spawnLoop(function()
    task.wait(0.2)
    if S.AutoBuyAFK then
      local list = scan()
      local fired = 0
      for _, e in ipairs(list) do
        if e.dist <= S.AFKRadius and isRarityEnabled(e.rarity) then
          local now = os.clock()
          local last = lastUse[e.prompt] or 0
          if (now - last) >= S.BuyCooldown then
            lastUse[e.prompt] = now
            tPrm(e.prompt)
            fired = fired + 1
            st1.Text = string.format("AFK comprou: %s%s", e.name, e.rarity and (" [" .. e.rarity.name .. "]") or "")
          end
        end
      end
      if fired == 0 then st1.Text = "AFK: aguardando raridades marcadas (sem teleporte)" end
    end
  end)

  spawnLoop(function()
    task.wait(0.25)
    if S.AutoPullByName and #pullNames > 0 then
      local list = scan()
      local fired = 0
      for _, e in ipairs(list) do
        if matchesWhitelist(e.name) then
          local now = os.clock()
          local last = lastUse[e.prompt] or 0
          if (now - last) >= S.BuyCooldown then
            lastUse[e.prompt] = now
            tPrm(e.prompt)
            fired = fired + 1
            st1.Text = "whitelist comprou: " .. e.name .. " (sem teleporte)"
          end
        end
      end
      if fired == 0 then st1.Text = "whitelist: aguardando nomes (" .. #pullNames .. ")" end
    end
  end)

  spawnLoop(function()
    task.wait(S.RefreshEvery)
    if S.AutoRefresh and listF.Parent and listF.Parent.Visible then refresh() end
  end)

  spawnLoop(function()
    task.wait(S.Interval)
    if S.AutoBuy then
      local hrp = HRP()
      if hrp then
        local list = scan()
        local fired = 0
        for _, e in ipairs(list) do
          if isRarityEnabled(e.rarity) then
            local maxD = e.prompt.MaxActivationDistance or 10
            local lim = math.min(maxD, S.BuyRange)
            if e.dist <= lim then
              local now = os.clock()
              local last = lastUse[e.prompt] or 0
              if (now - last) >= S.BuyCooldown then
                lastUse[e.prompt] = now
                tPrm(e.prompt)
                fired = fired + 1
                st1.Text = string.format("comprou: %s (%.0fm) [%d]", e.name, e.dist, fired)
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
      local hrp = HRP()
      if hrp then
        if not freezeCF then freezeCF = hrp.CFrame end
        if (hrp.Position - freezeCF.Position).Magnitude > 0.3 then
          pcall(function() hrp.CFrame = freezeCF end)
        end
      end
    else
      freezeCF = nil
    end
  end)

  spawnLoop(function()
    task.wait(0.2)
    if S.Noclip then
      local c = LP.Character
      if c then
        for _, d in ipairs(c:GetDescendants()) do
          if d:IsA("BasePart") then pcall(function() d.CanCollide = false end) end
        end
      end
    end
  end)

  spawnLoop(function()
    task.wait(0.7)
    if S.ESP then
      for _, plr in ipairs(P:GetPlayers()) do
        if plr ~= LP and plr.Character and not plr.Character:FindFirstChild("PHESP") then
          local hl = Instance.new("Highlight")
          hl.Name = "PHESP"
          hl.Adornee = plr.Character
          hl.FillColor = Color3.fromRGB(255, 40, 40)
          hl.OutlineColor = Color3.fromRGB(255, 255, 0)
          hl.FillTransparency = 0.5
          hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
          hl.Parent = plr.Character
        end
      end
    else
      for _, plr in ipairs(P:GetPlayers()) do
        if plr.Character then
          local h = plr.Character:FindFirstChild("PHESP")
          if h then h:Destroy() end
        end
      end
    end
  end)

  _G.SPECTURNE_UNLOAD = function()
    alive = false
    stopF()
    clearFlyBodies()
    setFlyHud(false)
    pcall(function() blur:Destroy() end)
    pcall(function() gui:Destroy() end)
    print("[SpecTurne] unloaded")
  end

  print("[SpecTurne] carregado")
end
end

SpecTurneMain()
