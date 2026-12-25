-- TRL TEAM script™ Hub v4.0 — Single window + Embedded games + Drawn icons
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local BASE_URL = "https://raw.githubusercontent.com/Taimdev9/TRL-TEAM-script/main/"

local RED = Color3.fromRGB(255, 20, 60)
local RED_GLOW = Color3.fromRGB(255, 80, 120)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local TOP = Color3.fromRGB(18, 18, 22)
local WHITE = Color3.fromRGB(255, 255, 255)
local DIM = Color3.fromRGB(180, 180, 190)

local games = {
    { name = "Piano", desc = "Auto-play songs", icon = "piano", file = "games/piano.lua" },
    { name = "Obby Helper", desc = "Speed · Fly · Noclip", icon = "obby", file = "games/obby.lua" },
    { name = "Tycoon Farm", desc = "Auto-collect cash", icon = "tycoon", file = "games/tycoon.lua" },
    { name = "Universal", desc = "ESP · Speed · Jump", icon = "universal", file = "games/universal.lua" },
    { name = "Auto Clicker", desc = "Auto clicks", icon = "autoclicker", file = "games/autoclicker.lua" },
    { name = "HUD Tools", desc = "FPS · Ping · Players", icon = "hud", file = "games/hud.lua" },
}

for _, n in ipairs({"TRLHub", "TRLHubLoading"}) do
    local old = playerGui:FindFirstChild(n)
    if old then old:Destroy() end
end

-- ===== Drawn vector icons =====
local function makeIcon(kind, size)
    size = size or 40
    local box = Instance.new("Frame")
    box.Size = UDim2.new(0, size, 0, size)
    box.BackgroundTransparency = 1

    if kind == "piano" then
        local kw = size / 6
        for i = 0, 5 do
            local k = Instance.new("Frame")
            k.Size = UDim2.new(0, kw - 1, 0, size * 0.8)
            k.Position = UDim2.new(0, i * kw, 0, size * 0.1)
            k.BackgroundColor3 = WHITE
            k.BorderSizePixel = 0
            k.Parent = box
        end
        for _, p in ipairs({1, 2, 4, 5}) do
            local k = Instance.new("Frame")
            k.Size = UDim2.new(0, kw * 0.65, 0, size * 0.5)
            k.Position = UDim2.new(0, p * kw - kw * 0.325, 0, size * 0.1)
            k.BackgroundColor3 = RED
            k.BorderSizePixel = 0
            k.ZIndex = 2
            k.Parent = box
        end
    elseif kind == "obby" then
        for i = 1, 3 do
            local w = size * (0.28 + i * 0.18)
            local h = size * 0.14
            local s = Instance.new("Frame")
            s.Size = UDim2.new(0, w, 0, h)
            s.Position = UDim2.new(0, size * 0.5 - w / 2 + (i - 2) * size * 0.1, 0, size - i * h * 1.25 - size * 0.08)
            s.BackgroundColor3 = RED
            s.BorderSizePixel = 0
            s.Parent = box
        end
    elseif kind == "tycoon" then
        local c = Instance.new("Frame")
        c.Size = UDim2.new(0, size * 0.85, 0, size * 0.85)
        c.Position = UDim2.new(0.5, -size * 0.425, 0.5, -size * 0.425)
        c.BackgroundColor3 = RED
        c.BorderSizePixel = 0
        c.Parent = box
        local c1 = Instance.new("UICorner"); c1.CornerRadius = UDim.new(1, 0); c1.Parent = c
        local inner = Instance.new("Frame")
        inner.Size = UDim2.new(0, size * 0.6, 0, size * 0.6)
        inner.Position = UDim2.new(0.5, -size * 0.3, 0.5, -size * 0.3)
        inner.BackgroundColor3 = BG
        inner.BorderSizePixel = 0
        inner.Parent = c
        local ic = Instance.new("UICorner"); ic.CornerRadius = UDim.new(1, 0); ic.Parent = inner
        local mid = Instance.new("Frame")
        mid.Size = UDim2.new(0, size * 0.28, 0, size * 0.28)
        mid.Position = UDim2.new(0.5, -size * 0.14, 0.5, -size * 0.14)
        mid.BackgroundColor3 = RED
        mid.BorderSizePixel = 0
        mid.Parent = c
        local mc = Instance.new("UICorner"); mc.CornerRadius = UDim.new(1, 0); mc.Parent = mid
    elseif kind == "universal" then
        local b1 = Instance.new("Frame")
        b1.Size = UDim2.new(0, size * 0.22, 0, size * 0.55)
        b1.Position = UDim2.new(0.5, -size * 0.2, size * 0.1, 0)
        b1.Rotation = 30
        b1.BackgroundColor3 = RED
        b1.BorderSizePixel = 0
        b1.Parent = box
        local b2 = Instance.new("Frame")
        b2.Size = UDim2.new(0, size * 0.22, 0, size * 0.55)
        b2.Position = UDim2.new(0.5, -size * 0.02, size * 0.35, 0)
        b2.Rotation = -30
        b2.BackgroundColor3 = RED
        b2.BorderSizePixel = 0
        b2.Parent = box
    elseif kind == "autoclicker" then
        local c = Instance.new("Frame")
        c.Size = UDim2.new(0, size * 0.6, 0, size * 0.6)
        c.Position = UDim2.new(0.5, -size * 0.3, 0.5, -size * 0.3)
        c.BackgroundColor3 = RED
        c.BorderSizePixel = 0
        c.Parent = box
        local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(1, 0); cc.Parent = c
        local h = Instance.new("Frame")
        h.Size = UDim2.new(0, size * 0.9, 0, 3)
        h.Position = UDim2.new(0.5, -size * 0.45, 0.5, -1.5)
        h.BackgroundColor3 = WHITE
        h.BorderSizePixel = 0
        h.ZIndex = 2
        h.Parent = box
        local v = Instance.new("Frame")
        v.Size = UDim2.new(0, 3, 0, size * 0.9)
        v.Position = UDim2.new(0.5, -1.5, 0.5, -size * 0.45)
        v.BackgroundColor3 = WHITE
        v.BorderSizePixel = 0
        v.ZIndex = 2
        v.Parent = box
    elseif kind == "hud" then
        local heights = {0.72, 0.48, 0.28}
        for i, h in ipairs(heights) do
            local bar = Instance.new("Frame")
            bar.Size = UDim2.new(0, size * h, 0, size * 0.15)
            bar.Position = UDim2.new(0, size * 0.14, 0, size * 0.14 + (i - 1) * size * 0.24)
            bar.BackgroundColor3 = RED
            bar.BorderSizePixel = 0
            bar.Parent = box
        end
    end
    return box
end

-- ===== Loading screen =====
local lGui = Instance.new("ScreenGui")
lGui.Name = "TRLHubLoading"
lGui.ResetOnSpawn = false
lGui.IgnoreGuiInset = true
lGui.DisplayOrder = 9999999
lGui.Parent = playerGui

local lBg = Instance.new("Frame")
lBg.Size = UDim2.new(1, 0, 1, 0)
lBg.BackgroundColor3 = BG
lBg.BorderSizePixel = 0
lBg.Parent = lGui

local spinner = Instance.new("Frame")
spinner.Size = UDim2.new(0, 80, 0, 80)
spinner.Position = UDim2.new(0.5, -40, 0.42, -40)
spinner.BackgroundColor3 = WHITE
spinner.BorderSizePixel = 0
spinner.Parent = lBg
local sc1 = Instance.new("UICorner"); sc1.CornerRadius = UDim.new(1, 0); sc1.Parent = spinner

local spGrad = Instance.new("UIGradient")
spGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, RED_GLOW), ColorSequenceKeypoint.new(1, RED_GLOW) })
spGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(0.75, 0.4), NumberSequenceKeypoint.new(1, 1),
})
spGrad.Parent = spinner

local spInner = Instance.new("Frame")
spInner.Size = UDim2.new(1, -16, 1, -16)
spInner.Position = UDim2.new(0, 8, 0, 8)
spInner.BackgroundColor3 = BG
spInner.BorderSizePixel = 0
spInner.Parent = spinner
local sc2 = Instance.new("UICorner"); sc2.CornerRadius = UDim.new(1, 0); sc2.Parent = spInner

local spinConn = RunService.RenderStepped:Connect(function(dt)
    spGrad.Rotation = (spGrad.Rotation + 320 * dt) % 360
end)

local lTitle = Instance.new("TextLabel")
lTitle.Size = UDim2.new(1, 0, 0, 50)
lTitle.Position = UDim2.new(0, 0, 0.42, 60)
lTitle.BackgroundTransparency = 1
lTitle.Text = "TRL TEAM script™"
lTitle.TextColor3 = WHITE
lTitle.Font = Enum.Font.GothamBold
lTitle.TextSize = 32
lTitle.Parent = lBg

local lStroke = Instance.new("UIStroke")
lStroke.Color = RED; lStroke.Thickness = 2; lStroke.Transparency = 0.2; lStroke.Parent = lTitle

local lSub = Instance.new("TextLabel")
lSub.Size = UDim2.new(1, 0, 0, 24)
lSub.Position = UDim2.new(0, 0, 0.42, 115)
lSub.BackgroundTransparency = 1
lSub.Text = "Loading..."
lSub.TextColor3 = DIM
lSub.Font = Enum.Font.Gotham
lSub.TextSize = 14
lSub.Parent = lBg

task.spawn(function()
    local d = {"", ".", "..", "..."}
    local i = 1
    while lSub.Parent do
        task.wait(0.35); i = i % #d + 1; lSub.Text = "Loading" .. d[i]
    end
end)

task.delay(2, function()
    if spinConn then spinConn:Disconnect() end
    local ti = TweenInfo.new(0.4)
    for _, o in ipairs({lBg, lTitle, lSub, spinner, spInner}) do
        if o:IsA("Frame") then TweenService:Create(o, ti, {BackgroundTransparency = 1}):Play()
        else TweenService:Create(o, ti, {TextTransparency = 1}):Play() end
    end
    TweenService:Create(lStroke, ti, {Transparency = 1}):Play()
    task.wait(0.5)
    lGui:Destroy()
end)

-- ===== Hub window =====
local hubGui = Instance.new("ScreenGui")
hubGui.Name = "TRLHub"
hubGui.ResetOnSpawn = false
hubGui.IgnoreGuiInset = true
hubGui.DisplayOrder = 999999
hubGui.Parent = playerGui

local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
local W = math.min(640, vp.X * 0.9)
local H = math.min(360, vp.Y * 0.9)
local TOP_H = 44

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, W, 0, H)
frame.Position = UDim2.new(0.5, -W/2, 0.5, -H/2)
frame.BackgroundColor3 = BG
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = hubGui
local fc = Instance.new("UICorner"); fc.CornerRadius = UDim.new(0, 14); fc.Parent = frame
local fStroke = Instance.new("UIStroke"); fStroke.Color = RED; fStroke.Thickness = 2; fStroke.Transparency = 0.1; fStroke.Parent = frame
local fGlow = Instance.new("UIStroke"); fGlow.Color = RED_GLOW; fGlow.Thickness = 6; fGlow.Transparency = 0.85; fGlow.Parent = frame

-- Header
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, TOP_H)
top.BackgroundColor3 = TOP
top.BorderSizePixel = 0
top.Parent = frame
local tc = Instance.new("UICorner"); tc.CornerRadius = UDim.new(0, 14); tc.Parent = top
local tCover = Instance.new("Frame")
tCover.Size = UDim2.new(1, 0, 0, 14)
tCover.Position = UDim2.new(0, 0, 1, -14)
tCover.BackgroundColor3 = TOP
tCover.BorderSizePixel = 0
tCover.Parent = top
local redLine = Instance.new("Frame")
redLine.Size = UDim2.new(1, -24, 0, 2)
redLine.Position = UDim2.new(0, 12, 1, -2)
redLine.BackgroundColor3 = RED
redLine.BorderSizePixel = 0
redLine.Parent = top

local backBtn = Instance.new("TextButton")
backBtn.Size = UDim2.new(0, 56, 0, 28)
backBtn.Position = UDim2.new(0, 10, 0.5, -14)
backBtn.BackgroundColor3 = CARD
backBtn.Text = "← Back"
backBtn.TextColor3 = WHITE
backBtn.Font = Enum.Font.GothamBold
backBtn.TextSize = 11
backBtn.Active = true
backBtn.BorderSizePixel = 0
backBtn.Visible = false
backBtn.Parent = top
local bbc = Instance.new("UICorner"); bbc.CornerRadius = UDim.new(0, 6); bbc.Parent = backBtn
local bbs = Instance.new("UIStroke"); bbs.Color = RED; bbs.Thickness = 1; bbs.Transparency = 0.4; bbs.Parent = backBtn

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -120, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "TRL TEAM script™"
title.TextColor3 = WHITE
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local function makeWinBtn(off, txt, col)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 26, 0, 26)
    b.Position = UDim2.new(1, off, 0.5, -13)
    b.BackgroundColor3 = col
    b.Text = txt
    b.TextColor3 = WHITE
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.Active = true
    b.BorderSizePixel = 0
    b.Parent = top
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 6); c.Parent = b
    return b
end

local closeBtn = makeWinBtn(-28, "×", RED)

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -24, 0, 16)
subtitle.Position = UDim2.new(0, 12, 0, TOP_H + 2)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Select a script:"
subtitle.TextColor3 = DIM
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = frame

-- Content area
local contentArea = Instance.new("Frame")
contentArea.Size = UDim2.new(1, -16, 1, -TOP_H - 30)
contentArea.Position = UDim2.new(0, 8, 0, TOP_H + 16)
contentArea.BackgroundTransparency = 1
contentArea.Parent = frame

-- Home container (cards)
local homeContainer = Instance.new("Frame")
homeContainer.Size = UDim2.new(1, 0, 1, 0)
homeContainer.BackgroundTransparency = 1
homeContainer.Parent = contentArea

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.new(1/3, -8, 0, 122)
grid.CellPadding = UDim2.new(0, 10, 0, 10)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
grid.Parent = homeContainer

-- Game container (games render here)
local gameContainer = Instance.new("Frame")
gameContainer.Size = UDim2.new(1, 0, 1, 0)
gameContainer.BackgroundColor3 = BG
gameContainer.BorderSizePixel = 0
gameContainer.Visible = false
gameContainer.Parent = contentArea
local gcc = Instance.new("UICorner"); gcc.CornerRadius = UDim.new(0, 10); gcc.Parent = gameContainer

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -24, 0, 14)
footer.Position = UDim2.new(0, 12, 1, -16)
footer.BackgroundTransparency = 1
footer.Text = "v4.0 · Taimdev9 · TRL TEAM"
footer.TextColor3 = DIM
footer.Font = Enum.Font.Gotham
footer.TextSize = 9
footer.TextXAlignment = Enum.TextXAlignment.Right
footer.Parent = frame

-- Shared hub state for games
_G.TRLHub = {
    content = gameContainer,
    cleanups = {},
    kill = false,
    active = false,
}

-- Open / Close
local function openGame(gm)
    _G.TRLHub.kill = false
    _G.TRLHub.active = true
    _G.TRLHub.cleanups = {}

    for _, ch in ipairs(gameContainer:GetChildren()) do ch:Destroy() end

    homeContainer.Visible = false
    gameContainer.Visible = true
    subtitle.Visible = false
    backBtn.Visible = true
    title.Position = UDim2.new(0, 74, 0, 0)
    title.Text = "TRL TEAM script™ — " .. gm.name

    local ok, err = pcall(function()
        local src = game:HttpGet(BASE_URL .. gm.file)
        loadstring(src)()
    end)

    if not ok then
        warn("[TRL Hub] " .. gm.name .. " — " .. tostring(err))
        footer.Text = "Failed: " .. gm.name
    end
end

local function goBack()
    _G.TRLHub.kill = true

    for _, fn in ipairs(_G.TRLHub.cleanups) do pcall(fn) end
    _G.TRLHub.cleanups = {}
    _G.TRLHub.active = false

    for _, ch in ipairs(gameContainer:GetChildren()) do ch:Destroy() end

    gameContainer.Visible = false
    homeContainer.Visible = true
    subtitle.Visible = true
    backBtn.Visible = false
    title.Position = UDim2.new(0, 14, 0, 0)
    title.Text = "TRL TEAM script™"
    footer.Text = "v4.0 · Taimdev9 · TRL TEAM"
end

backBtn.Activated:Connect(goBack)

-- Cards
local lastClick = 0
for i, gm in ipairs(games) do
    local card = Instance.new("Frame")
    card.LayoutOrder = i
    card.BackgroundColor3 = CARD
    card.BorderSizePixel = 0
    card.Parent = homeContainer
    local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(0, 12); cc.Parent = card

    local grad = Instance.new("UIGradient")
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 8, 15)),
        ColorSequenceKeypoint.new(1, CARD),
    })
    grad.Rotation = 90
    grad.Parent = card

    local cs = Instance.new("UIStroke"); cs.Color = RED; cs.Thickness = 1.5; cs.Transparency = 0.4; cs.Parent = card
    local cg = Instance.new("UIStroke"); cg.Color = RED_GLOW; cg.Thickness = 5; cg.Transparency = 0.85; cg.Parent = card

    local iconBox = makeIcon(gm.icon, 40)
    iconBox.Position = UDim2.new(0.5, -20, 0, 12)
    iconBox.Parent = card

    local nm = Instance.new("TextLabel")
    nm.Size = UDim2.new(1, -8, 0, 18)
    nm.Position = UDim2.new(0, 4, 0, 58)
    nm.BackgroundTransparency = 1
    nm.Text = gm.name
    nm.TextColor3 = WHITE
    nm.Font = Enum.Font.GothamBold
    nm.TextSize = 13
    nm.Parent = card

    local ds = Instance.new("TextLabel")
    ds.Size = UDim2.new(1, -8, 0, 14)
    ds.Position = UDim2.new(0, 4, 0, 78)
    ds.BackgroundTransparency = 1
    ds.Text = gm.desc
    ds.TextColor3 = DIM
    ds.Font = Enum.Font.Gotham
    ds.TextSize = 9
    ds.Parent = card

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Active = true
    btn.AutoButtonColor = false
    btn.ZIndex = 5
    btn.Parent = card

    btn.MouseEnter:Connect(function()
        TweenService:Create(cs, TweenInfo.new(0.15), {Transparency = 0}):Play()
        TweenService:Create(cg, TweenInfo.new(0.15), {Transparency = 0.6}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(cs, TweenInfo.new(0.15), {Transparency = 0.4}):Play()
        TweenService:Create(cg, TweenInfo.new(0.15), {Transparency = 0.85}):Play()
    end)

    local function onClick()
        if tick() - lastClick < 0.8 then return end
        lastClick = tick()
        openGame(gm)
    end
    btn.Activated:Connect(onClick)
    btn.MouseButton1Click:Connect(onClick)
end

closeBtn.Activated:Connect(function()
    goBack()
    hubGui:Destroy()
end)

print("TRL TEAM script™ Hub v4.0 ready — " .. #games .. " games")