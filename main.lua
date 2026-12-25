-- ============================================
--  TRL TEAM script™ — Hub v3.1 (Landscape)
--  Big horizontal window · Fixed clicks
-- ============================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local BASE_URL = "https://raw.githubusercontent.com/Taimdev9/TRL-TEAM-script/main/"

local RED = Color3.fromRGB(255, 20, 60)
local RED_GLOW = Color3.fromRGB(255, 80, 120)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local TOP = Color3.fromRGB(18, 18, 22)
local WHITE = Color3.fromRGB(255, 255, 255)
local DIM = Color3.fromRGB(180, 180, 190)

local games = {
    { name = "Piano", desc = "Auto-play songs", icon = "🎹", file = "games/piano.lua" },
    { name = "Obby Helper", desc = "Speed · Fly · Noclip", icon = "🏃", file = "games/obby.lua" },
    { name = "Tycoon Farm", desc = "Auto-collect cash", icon = "💰", file = "games/tycoon.lua" },
    { name = "Universal", desc = "ESP · Speed · Jump", icon = "⚡", file = "games/universal.lua" },
    { name = "Auto Clicker", desc = "Auto clicks", icon = "🖱️", file = "games/autoclicker.lua" },
    { name = "HUD Tools", desc = "FPS · Ping · Players", icon = "📊", file = "games/hud.lua" },
}

for _, n in ipairs({"TRLHub", "TRLHubLoading"}) do
    local old = playerGui:FindFirstChild(n)
    if old then old:Destroy() end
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
spGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, RED_GLOW),
    ColorSequenceKeypoint.new(1, RED_GLOW),
})
spGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(0.75, 0.4),
    NumberSequenceKeypoint.new(1, 1),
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
lStroke.Color = RED
lStroke.Thickness = 2
lStroke.Transparency = 0.2
lStroke.Parent = lTitle

local lSub = Instance.new("TextLabel")
lSub.Size = UDim2.new(1, 0, 0, 24)
lSub.Position = UDim2.new(0, 0, 0.42, 115)
lSub.BackgroundTransparency = 1
lSub.Text = "Loading hub..."
lSub.TextColor3 = DIM
lSub.Font = Enum.Font.Gotham
lSub.TextSize = 14
lSub.Parent = lBg

task.spawn(function()
    local d = {"", ".", "..", "..."}
    local i = 1
    while lSub.Parent do
        task.wait(0.35)
        i = i % #d + 1
        lSub.Text = "Loading hub" .. d[i]
    end
end)

task.delay(2, function()
    if spinConn then spinConn:Disconnect() end
    local ti = TweenInfo.new(0.4)
    for _, o in ipairs({lBg, lTitle, lSub, spinner, spInner}) do
        if o:IsA("Frame") then
            TweenService:Create(o, ti, {BackgroundTransparency = 1}):Play()
        else
            TweenService:Create(o, ti, {TextTransparency = 1}):Play()
        end
    end
    TweenService:Create(lStroke, ti, {Transparency = 1}):Play()
    task.wait(0.5)
    lGui:Destroy()
end)

-- ===== Hub window (LANDSCAPE) =====
local hubGui = Instance.new("ScreenGui")
hubGui.Name = "TRLHub"
hubGui.ResetOnSpawn = false
hubGui.IgnoreGuiInset = true
hubGui.DisplayOrder = 999999
hubGui.Parent = playerGui

local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
local W = math.min(isMobile and 560 or 640, vp.X - 30)
local H = math.min(isMobile and 340 or 360, vp.Y - 60)
local CARD_H = 110

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, W, 0, H)
frame.Position = UDim2.new(0.5, -W/2, 0.5, -H/2)
frame.BackgroundColor3 = BG
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = hubGui
local fc = Instance.new("UICorner"); fc.CornerRadius = UDim.new(0, 14); fc.Parent = frame

local fStroke = Instance.new("UIStroke")
fStroke.Color = RED; fStroke.Thickness = 2; fStroke.Transparency = 0.1; fStroke.Parent = frame

local fGlow = Instance.new("UIStroke")
fGlow.Color = RED_GLOW; fGlow.Thickness = 6; fGlow.Transparency = 0.85; fGlow.Parent = frame

-- Top bar
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 44)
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

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -110, 1, 0)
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

local minBtn = makeWinBtn(-92, "−", CARD)
local closeBtn = makeWinBtn(-28, "×", RED)

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -24, 0, 16)
subtitle.Position = UDim2.new(0, 12, 0, 50)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Select a script:"
subtitle.TextColor3 = DIM
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = frame

-- Cards container (3 columns x 2 rows)
local container = Instance.new("Frame")
container.Size = UDim2.new(1, -16, 1, -96)
container.Position = UDim2.new(0, 8, 0, 70)
container.BackgroundTransparency = 1
container.Parent = frame

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.new(1/3, -8, 0, CARD_H)
grid.CellPadding = UDim2.new(0, 10, 0, 10)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
grid.Parent = container

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -24, 0, 14)
footer.Position = UDim2.new(0, 12, 1, -18)
footer.BackgroundTransparency = 1
footer.Text = "v3.1 · Taimdev9 · TRL TEAM"
footer.TextColor3 = DIM
footer.Font = Enum.Font.Gotham
footer.TextSize = 9
footer.TextXAlignment = Enum.TextXAlignment.Right
footer.Parent = frame

-- ===== Fixed click handling =====
local lastClick = 0

local function loadGame(gm)
    footer.Text = "Launching " .. gm.name .. "..."
    local ok, err = pcall(function()
        local src = game:HttpGet(BASE_URL .. gm.file)
        loadstring(src)()
    end)
    if ok then
        footer.Text = gm.name .. " launched ✓"
    else
        footer.Text = "Failed: " .. gm.name
        warn("[TRL Hub] " .. gm.name .. " — " .. tostring(err))
    end
end

local function onCardClick(gm, card)
    if tick() - lastClick < 0.8 then return end
    lastClick = tick()

    local orig = card.BackgroundColor3
    card.BackgroundColor3 = Color3.fromRGB(60, 10, 25)
    task.delay(0.25, function()
        if card.Parent then card.BackgroundColor3 = orig end
    end)

    loadGame(gm)
end

for i, gm in ipairs(games) do
    local card = Instance.new("Frame")
    card.LayoutOrder = i
    card.BackgroundColor3 = CARD
    card.BorderSizePixel = 0
    card.Parent = container
    local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(0, 12); cc.Parent = card

    local cs = Instance.new("UIStroke")
    cs.Color = RED; cs.Thickness = 1.5; cs.Transparency = 0.4; cs.Parent = card

    local cg = Instance.new("UIStroke")
    cg.Color = RED_GLOW; cg.Thickness = 5; cg.Transparency = 0.85; cg.Parent = card

    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(1, 0, 0, 40)
    icon.Position = UDim2.new(0, 0, 0, 8)
    icon.BackgroundTransparency = 1
    icon.Text = gm.icon
    icon.TextSize = 32
    icon.Parent = card

    local nm = Instance.new("TextLabel")
    nm.Size = UDim2.new(1, -8, 0, 18)
    nm.Position = UDim2.new(0, 4, 0, 48)
    nm.BackgroundTransparency = 1
    nm.Text = gm.name
    nm.TextColor3 = WHITE
    nm.Font = Enum.Font.GothamBold
    nm.TextSize = 13
    nm.Parent = card

    local ds = Instance.new("TextLabel")
    ds.Size = UDim2.new(1, -8, 0, 14)
    ds.Position = UDim2.new(0, 4, 0, 68)
    ds.BackgroundTransparency = 1
    ds.Text = gm.desc
    ds.TextColor3 = DIM
    ds.Font = Enum.Font.Gotham
    ds.TextSize = 9
    ds.Parent = card

    -- Button LAST → فوق كل العناصر، يستقبل الضغط دائماً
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
        TweenService:Create(card, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(25, 8, 15)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(cs, TweenInfo.new(0.15), {Transparency = 0.4}):Play()
        TweenService:Create(cg, TweenInfo.new(0.15), {Transparency = 0.85}):Play()
        TweenService:Create(card, TweenInfo.new(0.15), {BackgroundColor3 = CARD}):Play()
    end)

    btn.Activated:Connect(function() onCardClick(gm, card) end)
    btn.MouseButton1Click:Connect(function() onCardClick(gm, card) end)
end

minBtn.Activated:Connect(function()
    if frame.Size.Y.Offset > 100 then
        frame.Size = UDim2.new(0, W, 0, 44)
        container.Visible = false
        subtitle.Visible = false
        footer.Visible = false
    else
        frame.Size = UDim2.new(0, W, 0, H)
        container.Visible = true
        subtitle.Visible = true
        footer.Visible = true
    end
end)

closeBtn.Activated:Connect(function() hubGui:Destroy() end)

print("🎮 TRL TEAM script™ Hub v3.1 (Landscape) ready — " .. #games .. " games")