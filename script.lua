-- ============================================================
-- CAMERA AIM MENU - SINGLE SCRIPT
-- Highlight: neon blue/red, drag, minimize, settings, lock-on
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Cleanup
for _, g in ipairs(PlayerGui:GetChildren()) do
    if g.Name == "CameraAimGui" then g:Destroy() end
end

-- ============================================================
-- THEME
-- ============================================================
local THEME = {
    bg        = Color3.fromRGB(13, 14, 20),
    panel     = Color3.fromRGB(22, 24, 34),
    card      = Color3.fromRGB(30, 32, 46),
    border    = Color3.fromRGB(55, 60, 85),
    text      = Color3.fromRGB(238, 240, 252),
    textDim   = Color3.fromRGB(130, 135, 160),
    blue      = Color3.fromRGB(0, 200, 255),
    red       = Color3.fromRGB(255, 55, 100),
}
local FONT = { bold = Enum.Font.GothamBold, medium = Enum.Font.GothamMedium, regular = Enum.Font.Gotham }

-- ============================================================
-- SETTINGS
-- ============================================================
local SETTINGS = {
    detectionRange = 150,
    smoothness = 0.25,
    sensitivity = 1.0,
    showAvatar = true,
    showName = true,
    showDistance = true,
}

-- ============================================================
-- CAMERA LOCK MODULE (inline)
-- ============================================================
local Cam = {}
local camState = {
    locked = false, target = nil,
    smoothness = 0.25, sensitivity = 1.0,
    orbitYaw = 0, orbitPitch = 0.25, orbitDist = 14,
    renderConn = nil, lastCameraType = nil,
}

local function getCamera() return workspace.CurrentCamera end

local function isValidTarget(model)
    if not model or not model.Parent then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    return model:FindFirstChild("HumanoidRootPart") ~= nil
end

local function onCamRender(dt)
    if not camState.locked then return end
    if not isValidTarget(camState.target) then Cam.Unlock() return end
    local cam = getCamera() if not cam then return end
    if cam.CameraType ~= Enum.CameraType.Scriptable then cam.CameraType = Enum.CameraType.Scriptable end
    local hrp = camState.target:FindFirstChild("HumanoidRootPart") if not hrp then return end

    local targetPos = hrp.Position + Vector3.new(0, 2, 0)
    local cosP = math.cos(camState.orbitPitch)
    local offset = Vector3.new(
        math.sin(camState.orbitYaw) * cosP * camState.orbitDist,
        math.sin(camState.orbitPitch) * camState.orbitDist,
        math.cos(camState.orbitYaw) * cosP * camState.orbitDist
    )
    local desiredCF = CFrame.lookAt(targetPos + offset, targetPos)
    local alpha = math.clamp(camState.smoothness * camState.sensitivity * dt * 30, 0.02, 1)
    cam.CFrame = cam.CFrame:Lerp(desiredCF, alpha)
end

function Cam.Lock(model)
    if not isValidTarget(model) then return false end
    if camState.locked then Cam.Unlock() end
    local cam = getCamera() if not cam then return false end
    local hrp = model:FindFirstChild("HumanoidRootPart") if not hrp then return false end

    camState.lastCameraType = cam.CameraType
    cam.CameraType = Enum.CameraType.Scriptable

    local diff = cam.CFrame.Position - hrp.Position
    local horiz = math.sqrt(diff.X * diff.X + diff.Z * diff.Z)
    camState.orbitDist = math.clamp(diff.Magnitude, 6, 30)
    camState.orbitYaw = math.atan2(diff.X, diff.Z)
    camState.orbitPitch = math.clamp(math.atan2(diff.Y, math.max(horiz, 0.1)), -0.6, 1.0)

    camState.locked = true
    camState.target = model
    if camState.renderConn then camState.renderConn:Disconnect() end
    camState.renderConn = RunService.RenderStepped:Connect(onCamRender)
    return true
end

function Cam.Unlock()
    if not camState.locked then return end
    camState.locked = false
    camState.target = nil
    if camState.renderConn then camState.renderConn:Disconnect() camState.renderConn = nil end
    local cam = getCamera()
    if cam and camState.lastCameraType then
        cam.CameraType = camState.lastCameraType
        camState.lastCameraType = nil
    end
end

function Cam.IsLocked() return camState.locked end
function Cam.GetTarget() return camState.target end
function Cam.SetSmoothness(v) camState.smoothness = math.clamp(v, 0.02, 1) end
function Cam.SetSensitivity(v) camState.sensitivity = math.clamp(v, 0.1, 5) end

-- Orbit input (PC: chuột phải; mobile: chạm ngoài UI)
UserInputService.InputChanged:Connect(function(input, gp)
    if not camState.locked then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            local s = camState.sensitivity * 0.008
            camState.orbitYaw -= input.Delta.X * s
            camState.orbitPitch = math.clamp(camState.orbitPitch - input.Delta.Y * s * 0.5, -0.6, 1.2)
        end
    elseif input.UserInputType == Enum.UserInputType.Touch and not gp then
        local s = camState.sensitivity * 0.008
        camState.orbitYaw -= input.Delta.X * s
        camState.orbitPitch = math.clamp(camState.orbitPitch - input.Delta.Y * s * 0.5, -0.6, 1.2)
    end
end)

local function hookLocalChar(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if not hum then return end
    hum.Died:Connect(function() if camState.locked then Cam.Unlock() end end)
end
task.spawn(function()
    if LocalPlayer.Character then hookLocalChar(LocalPlayer.Character) end
    LocalPlayer.CharacterAdded:Connect(hookLocalChar)
end)

-- ============================================================
-- UI HELPERS
-- ============================================================
local function new(c, p, par)
    local i = Instance.new(c)
    for k, v in pairs(p) do i[k] = v end
    if par then i.Parent = par end
    return i
end
local function corner(i, r) return new("UICorner", {CornerRadius = UDim.new(0, r)}, i) end
local function outline(i, col, th, tr) return new("UIStroke", {Color = col, Thickness = th or 1, Transparency = tr or 0}, i) end
local function pressFX(btn)
    local sc = new("UIScale", {Scale = 1}, btn)
    btn.MouseButton1Down:Connect(function() TweenService:Create(sc, TweenInfo.new(0.08), {Scale = 0.92}):Play() end)
    btn.MouseButton1Up:Connect(function() TweenService:Create(sc, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play() end)
end

-- ============================================================
-- GUI ROOT
-- ============================================================
local GUI = new("ScreenGui", {
    Name = "CameraAimGui", ResetOnSpawn = false, DisplayOrder = 100,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true,
}, PlayerGui)

local root = new("Frame", {
    Size = UDim2.new(0, 340, 0, 520),
    Position = UDim2.new(0.5, -170, 0.5, -260),
    BackgroundColor3 = THEME.bg, BorderSizePixel = 0,
    ClipsDescendants = true, ZIndex = 10,
}, GUI)
corner(root, 14) outline(root, THEME.blue, 1.5)

local EXPANDED = UDim2.new(0, 340, 0, 520)
local COLLAPSED = UDim2.new(0, 340, 0, 44)
local minimized = false

-- HEADER
local header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = THEME.panel,
    BorderSizePixel = 0, Active = true, ZIndex = 11,
}, root)
new("Frame", {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = THEME.blue, BorderSizePixel = 0, ZIndex = 12}, header)

new("TextLabel", {
    Size = UDim2.new(1, -110, 0, 20), Position = UDim2.new(0, 14, 0, 4),
    BackgroundTransparency = 1, Text = "CAMERA AIM", TextColor3 = THEME.blue,
    TextSize = 14, Font = FONT.bold, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 13,
}, header)
new("TextLabel", {
    Size = UDim2.new(1, -110, 0, 12), Position = UDim2.new(0, 14, 0, 24),
    BackgroundTransparency = 1, Text = "Lock-on Camera System", TextColor3 = THEME.textDim,
    TextSize = 10, Font = FONT.regular, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 13,
}, header)

local minBtn = new("TextButton", {
    Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -70, 0.5, -14),
    BackgroundColor3 = THEME.card, Text = "−", TextColor3 = THEME.text,
    TextSize = 16, Font = FONT.bold, AutoButtonColor = false, ZIndex = 14,
}, header)
corner(minBtn, 6) outline(minBtn, THEME.border, 1) pressFX(minBtn)

local closeBtn = new("TextButton", {
    Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -36, 0.5, -14),
    BackgroundColor3 = THEME.card, Text = "X", TextColor3 = THEME.red,
    TextSize = 13, Font = FONT.bold, AutoButtonColor = false, ZIndex = 14,
}, header)
corner(closeBtn, 6) outline(closeBtn, THEME.red, 1, 0.7) pressFX(closeBtn)

-- CONTENT
local content = new("ScrollingFrame", {
    Size = UDim2.new(1, 0, 1, -84), Position = UDim2.new(0, 0, 0, 44),
    BackgroundTransparency = 1, BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0), ScrollBarThickness = 3,
    ScrollBarImageColor3 = THEME.blue, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 11,
}, root)
local contentLayout = new("UIListLayout", {
    SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8),
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
}, content)
contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    content.CanvasSize = UDim2.new(0, 0, 0, contentLayout.AbsoluteContentSize.Y + 8)
end)

-- FOOTER
local footer = new("Frame", {
    Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 1, -40),
    BackgroundColor3 = THEME.panel, BorderSizePixel = 0, ZIndex = 11,
}, root)
new("Frame", {Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = THEME.border, BorderSizePixel = 0, ZIndex = 12}, footer)

local statusLabel = new("TextLabel", {
    Size = UDim2.new(1, -100, 1, 0), Position = UDim2.new(0, 12, 0, 0),
    BackgroundTransparency = 1, Text = "Not locked", TextColor3 = THEME.textDim,
    TextSize = 11, Font = FONT.medium, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 13,
}, footer)

local unlockBtn = new("TextButton", {
    Size = UDim2.new(0, 80, 0, 28), Position = UDim2.new(1, -88, 0.5, -14),
    BackgroundColor3 = THEME.red, Text = "UNLOCK", TextColor3 = THEME.text,
    TextSize = 11, Font = FONT.bold, AutoButtonColor = false, Visible = false, ZIndex = 13,
}, footer)
corner(unlockBtn, 6) pressFX(unlockBtn)
unlockBtn.MouseButton1Click:Connect(function() Cam.Unlock() end)

-- MINIMIZE / CLOSE
minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        content.Visible = false footer.Visible = false minBtn.Text = "+"
        TweenService:Create(root, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {Size = COLLAPSED}):Play()
    else
        content.Visible = true footer.Visible = true minBtn.Text = "−"
        TweenService:Create(root, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {Size = EXPANDED}):Play()
    end
end)

-- DRAG (chỉ kéo bằng header, bỏ qua nút)
local dragging, dragMoved = false, false
local dragStart, frameStart = Vector2.new(), UDim2.new()
local DRAG_THRESH = 4
local function overBtn(pos, btn)
    local ap, as = btn.AbsolutePosition, btn.AbsoluteSize
    return pos.X >= ap.X and pos.X <= ap.X + as.X and pos.Y >= ap.Y and pos.Y <= ap.Y + as.Y
end
header.InputBegan:Connect(function(input)
    if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
    if overBtn(input.Position, minBtn) or overBtn(input.Position, closeBtn) then return end
    dragging = true dragMoved = false
    dragStart = Vector2.new(input.Position.X, input.Position.Y)
    frameStart = root.Position
end)
UserInputService.InputChanged:Connect(function(input)
    if not dragging then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStart
    if delta.Magnitude > DRAG_THRESH then dragMoved = true end
    if dragMoved then
        root.Position = UDim2.new(frameStart.X.Scale, frameStart.X.Offset + delta.X, frameStart.Y.Scale, frameStart.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

-- ============================================================
-- SETTINGS PANEL
-- ============================================================
local settingsPanel = new("Frame", {
    Size = UDim2.new(1, -16, 0, 296), BackgroundColor3 = THEME.panel,
    BorderSizePixel = 0, LayoutOrder = 1, ZIndex = 12,
}, content)
corner(settingsPanel, 10) outline(settingsPanel, THEME.border, 1)

new("TextLabel", {
    Size = UDim2.new(1, -16, 0, 16), Position = UDim2.new(0, 10, 0, 6),
    BackgroundTransparency = 1, Text = "⚙ SETTINGS", TextColor3 = THEME.blue,
    TextSize = 11, Font = FONT.bold, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 13,
}, settingsPanel)

local sliderRefs, toggleRefs = {}, {}

local function createSlider(parent, y, label, min, max, init, cb, isInt)
    local box = new("Frame", {Size = UDim2.new(1, -20, 0, 40), Position = UDim2.new(0, 10, 0, y), BackgroundTransparency = 1, ZIndex = 13}, parent)
    new("TextLabel", {Size = UDim2.new(0.65, 0, 0, 14), BackgroundTransparency = 1, Text = label, TextColor3 = THEME.text, TextSize = 11, Font = FONT.medium, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 14}, box)
    local valLbl = new("TextLabel", {Size = UDim2.new(0.35, 0, 0, 14), Position = UDim2.new(0.65, 0, 0, 0), BackgroundTransparency = 1, Text = isInt and tostring(init) or string.format("%.2f", init), TextColor3 = THEME.blue, TextSize = 11, Font = FONT.bold, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 14}, box)
    local bar = new("Frame", {Size = UDim2.new(1, 0, 0, 5), Position = UDim2.new(0, 0, 0, 24), BackgroundColor3 = THEME.card, BorderSizePixel = 0, ZIndex = 14}, box)
    corner(bar, 3)
    local p0 = (init - min) / (max - min)
    local fill = new("Frame", {Size = UDim2.new(p0, 0, 1, 0), BackgroundColor3 = THEME.blue, BorderSizePixel = 0, ZIndex = 15}, bar) corner(fill, 3)
    local knob = new("Frame", {Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(p0, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = THEME.text, BorderSizePixel = 0, ZIndex = 16}, bar)
    corner(knob, 7) outline(knob, THEME.blue, 2)
    local hit = new("TextButton", {Size = UDim2.new(1, 0, 0, 24), Position = UDim2.new(0, 0, 0, 16), BackgroundTransparency = 1, Text = "", ZIndex = 17}, box)
    local drag = false
    local function setValue(real)
        local a = math.clamp((real - min) / (max - min), 0, 1)
        fill.Size = UDim2.new(a, 0, 1, 0)
        knob.Position = UDim2.new(a, 0, 0.5, 0)
        local out = isInt and math.floor(real + 0.5) or real
        valLbl.Text = isInt and tostring(out) or string.format("%.2f", out)
        cb(out)
    end
    hit.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = true end end)
    UserInputService.InputChanged:Connect(function(i)
        if not drag then return end
        if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
        local ap, as = bar.AbsolutePosition.X, bar.AbsoluteSize.X
        if as < 1 then return end
        setValue(min + (max - min) * math.clamp((i.Position.X - ap) / as, 0, 1))
    end)
    UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end end)
    sliderRefs[label] = setValue
end

local function createToggle(parent, y, label, init, cb)
    local box = new("Frame", {Size = UDim2.new(1, -20, 0, 30), Position = UDim2.new(0, 10, 0, y), BackgroundTransparency = 1, ZIndex = 13}, parent)
    new("TextLabel", {Size = UDim2.new(1, -50, 1, 0), BackgroundTransparency = 1, Text = label, TextColor3 = THEME.text, TextSize = 11, Font = FONT.medium, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 14}, box)
    local bg = new("Frame", {Size = UDim2.new(0, 42, 0, 22), Position = UDim2.new(1, -42, 0.5, -11), BackgroundColor3 = init and THEME.blue or THEME.card, BorderSizePixel = 0, ZIndex = 14}, box) corner(bg, 11)
    local knob = new("Frame", {Size = UDim2.new(0, 16, 0, 16), Position = init and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = THEME.text, BorderSizePixel = 0, ZIndex = 15}, bg) corner(knob, 8)
    local hit = new("TextButton", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", ZIndex = 16}, box)
    local on = init
    local function setOn(v, anim)
        on = v
        local pos = v and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        local col = v and THEME.blue or THEME.card
        if anim then
            TweenService:Create(knob, TweenInfo.new(0.18), {Position = pos}):Play()
            TweenService:Create(bg, TweenInfo.new(0.18), {BackgroundColor3 = col}):Play()
        else
            knob.Position = pos bg.BackgroundColor3 = col
        end
        cb(v)
    end
    hit.MouseButton1Click:Connect(function() setOn(not on, true) end)
    toggleRefs[label] = setOn
end

createSlider(settingsPanel, 28, "Detection Range (m)", 20, 500, SETTINGS.detectionRange, function(v) SETTINGS.detectionRange = v end, true)
createSlider(settingsPanel, 72, "Camera Smoothness", 0.05, 1, SETTINGS.smoothness, function(v) SETTINGS.smoothness = v Cam.SetSmoothness(v) end)
createSlider(settingsPanel, 116, "Camera Sensitivity", 0.2, 3, SETTINGS.sensitivity, function(v) SETTINGS.sensitivity = v Cam.SetSensitivity(v) end)
createToggle(settingsPanel, 162, "Show Avatar", SETTINGS.showAvatar, function(v) SETTINGS.showAvatar = v end)
createToggle(settingsPanel, 194, "Show Name", SETTINGS.showName, function(v) SETTINGS.showName = v end)
createToggle(settingsPanel, 226, "Show Distance", SETTINGS.showDistance, function(v) SETTINGS.showDistance = v end)

local resetBtn = new("TextButton", {Size = UDim2.new(1, -20, 0, 26), Position = UDim2.new(0, 10, 0, 260), BackgroundColor3 = THEME.red, Text = "RESET SETTINGS", TextColor3 = THEME.text, TextSize = 11, Font = FONT.bold, AutoButtonColor = false, ZIndex = 13}, settingsPanel)
corner(resetBtn, 6) pressFX(resetBtn)
resetBtn.MouseButton1Click:Connect(function()
    SETTINGS.detectionRange = 150 SETTINGS.smoothness = 0.25 SETTINGS.sensitivity = 1.0
    SETTINGS.showAvatar = true SETTINGS.showName = true SETTINGS.showDistance = true
    if sliderRefs["Detection Range (m)"] then sliderRefs["Detection Range (m)"](150) end
    if sliderRefs["Camera Smoothness"] then sliderRefs["Camera Smoothness"](0.25) end
    if sliderRefs["Camera Sensitivity"] then sliderRefs["Camera Sensitivity"](1.0) end
    if toggleRefs["Show Avatar"] then toggleRefs["Show Avatar"](true, true) end
    if toggleRefs["Show Name"] then toggleRefs["Show Name"](true, true) end
    if toggleRefs["Show Distance"] then toggleRefs["Show Distance"](true, true) end
end)-- ============================================================
-- AVATAR CACHE
-- ============================================================
local avatarCache = {}
local function fetchAvatar(userId)
    local cached = avatarCache[userId] if cached then return cached end
    local ok, content = pcall(function()
        return Players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
    end)
    local url = (ok and content) and content or string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", userId)
    avatarCache[userId] = url
    return url
end
task.spawn(function()
    fetchAvatar(LocalPlayer.UserId)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then task.spawn(function() fetchAvatar(p.UserId) end) end
    end
end)
Players.PlayerAdded:Connect(function(p)
    if p ~= LocalPlayer then task.spawn(function() fetchAvatar(p.UserId) end) end
end)

-- ============================================================
-- PLAYERS PANEL
-- ============================================================
local playersPanel = new("Frame", {
    Size = UDim2.new(1, -16, 0, 260), BackgroundColor3 = THEME.panel,
    BorderSizePixel = 0, LayoutOrder = 2, ZIndex = 12,
}, content)
corner(playersPanel, 10) outline(playersPanel, THEME.border, 1)

new("TextLabel", {
    Size = UDim2.new(1, -16, 0, 16), Position = UDim2.new(0, 10, 0, 6),
    BackgroundTransparency = 1, Text = "👥 PLAYERS NEARBY", TextColor3 = THEME.red,
    TextSize = 11, Font = FONT.bold, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 13,
}, playersPanel)

local noPlayersLabel = new("TextLabel", {
    Size = UDim2.new(1, -20, 0, 40), Position = UDim2.new(0, 10, 0, 28),
    BackgroundTransparency = 1, Text = "No players nearby", TextColor3 = THEME.textDim,
    TextSize = 11, Font = FONT.regular, TextXAlignment = Enum.TextXAlignment.Center,
    TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 13,
}, playersPanel)

local playerList = new("ScrollingFrame", {
    Size = UDim2.new(1, -16, 0, 200), Position = UDim2.new(0, 8, 0, 26),
    BackgroundTransparency = 1, BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0), ScrollBarThickness = 2,
    ScrollBarImageColor3 = THEME.blue, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 13,
}, playersPanel)
local listLayout = new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6)}, playerList)

local function updatePlayerListLayout()
    local contentH = listLayout.AbsoluteContentSize.Y
    playerList.CanvasSize = UDim2.new(0, 0, 0, contentH)
    if contentH < 20 then
        playerList.Visible = false noPlayersLabel.Visible = true
        playersPanel.Size = UDim2.new(1, -16, 0, 26 + 40 + 8)
    else
        playerList.Visible = true noPlayersLabel.Visible = false
        local visible = math.min(contentH, 200)
        playerList.Size = UDim2.new(1, -16, 0, visible)
        playersPanel.Size = UDim2.new(1, -16, 0, 26 + visible + 8)
    end
end

-- ============================================================
-- PLAYER CARDS
-- ============================================================
local playerCards = {}
local nextOrder = 0

local function createCard(player)
    nextOrder += 1
    local card = new("Frame", {
        Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = THEME.card,
        BorderSizePixel = 0, LayoutOrder = nextOrder, ZIndex = 14,
    }, playerList)
    corner(card, 8)
    local cardStroke = outline(card, THEME.border, 1, 0.5)

    local avatar = new("ImageLabel", {
        Size = UDim2.new(0, 44, 0, 44), Position = UDim2.new(0, 6, 0.5, -22),
        BackgroundColor3 = THEME.panel, BorderSizePixel = 0,
        Image = fetchAvatar(player.UserId), ScaleType = Enum.ScaleType.Crop, ZIndex = 15,
    }, card)
    corner(avatar, 8) outline(avatar, THEME.blue, 1, 0.5)

    local nameLabel = new("TextLabel", {
        Size = UDim2.new(1, -70, 0, 18), Position = UDim2.new(0, 56, 0, 8),
        BackgroundTransparency = 1, Text = player.DisplayName, TextColor3 = THEME.text,
        TextSize = 13, Font = FONT.bold, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 15,
    }, card)

    local distLabel = new("TextLabel", {
        Size = UDim2.new(1, -70, 0, 12), Position = UDim2.new(0, 56, 0, 28),
        BackgroundTransparency = 1, Text = "0m", TextColor3 = THEME.blue,
        TextSize = 10, Font = FONT.medium, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 15,
    }, card)

    local hit = new("TextButton", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", ZIndex = 16}, card)
    hit.MouseButton1Click:Connect(function()
        local char = player.Character
        if not char then return end
        if Cam.IsLocked() and Cam.GetTarget() == char then Cam.Unlock() else Cam.Lock(char) end
    end)

    return {frame = card, stroke = cardStroke, avatar = avatar, nameLabel = nameLabel, distLabel = distLabel}
end

local function updateCard(card, player, distance)
    local isLocked = Cam.IsLocked() and Cam.GetTarget() == player.Character
    if isLocked then
        card.frame.BackgroundColor3 = THEME.red
        card.stroke.Color = THEME.red card.stroke.Transparency = 0
    else
        card.frame.BackgroundColor3 = THEME.card
        card.stroke.Color = THEME.border card.stroke.Transparency = 0.5
    end
    card.avatar.Visible = SETTINGS.showAvatar
    card.nameLabel.Visible = SETTINGS.showName
    card.distLabel.Visible = SETTINGS.showDistance
    card.distLabel.Text = string.format("%dm", math.floor(distance + 0.5))
end

-- ============================================================
-- DETECTION LOOP
-- ============================================================
local detectAccum = 0
local DETECT_INTERVAL = 0.15

local function detectPlayers()
    local localChar = LocalPlayer.Character
    local localHRP = localChar and localChar:FindFirstChild("HumanoidRootPart")
    if not localHRP then return end
    local localPos = localHRP.Position

    local inRange = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local char = player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local dist = (localPos - hrp.Position).Magnitude
                if dist <= SETTINGS.detectionRange then inRange[player] = dist end
            end
        end
    end

    -- Remove out-of-range
    for player, card in pairs(playerCards) do
        if not inRange[player] then
            if Cam.IsLocked() and Cam.GetTarget() == player.Character then Cam.Unlock() end
            card.frame:Destroy()
            playerCards[player] = nil
        end
    end

    -- Add / update
    local changed = false
    for player, dist in pairs(inRange) do
        if not playerCards[player] then
            playerCards[player] = createCard(player)
            changed = true
        end
        updateCard(playerCards[player], player, dist)
    end
    if changed then updatePlayerListLayout() end
end

RunService.Heartbeat:Connect(function(dt)
    detectAccum += dt
    if detectAccum >= DETECT_INTERVAL then
        detectAccum = 0
        pcall(detectPlayers)
    end
end)

-- ============================================================
-- STATUS BAR LOOP
-- ============================================================
task.spawn(function()
    while true do
        task.wait(0.1)
        if Cam.IsLocked() then
            local target = Cam.GetTarget()
            local targetPlayer = target and Players:GetPlayerFromCharacter(target)
            statusLabel.Text = "🔒 Locked: " .. (targetPlayer and targetPlayer.DisplayName or "Target")
            statusLabel.TextColor3 = THEME.red
            unlockBtn.Visible = true
        else
            statusLabel.Text = "Not locked"
            statusLabel.TextColor3 = THEME.textDim
            unlockBtn.Visible = false
        end
    end
end)

-- ============================================================
-- FAB (mở lại khi bấm X)
-- ============================================================
local fab = new("TextButton", {
    Size = UDim2.new(0, 50, 0, 50), Position = UDim2.new(1, -70, 1, -70),
    BackgroundColor3 = THEME.red, Text = "CA", TextColor3 = THEME.text,
    TextSize = 14, Font = FONT.bold, AutoButtonColor = false, Visible = false, ZIndex = 100,
}, GUI)
corner(fab, 12) outline(fab, THEME.blue, 1.5)
pressFX(fab)

closeBtn.MouseButton1Click:Connect(function()
    root.Visible = false
    fab.Visible = true
end)
fab.MouseButton1Click:Connect(function()
    root.Visible = true
    fab.Visible = false
end)

print("[CameraAim] Loaded")