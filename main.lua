-- ============================================
--  TRL TEAM script™ — Hub v3.0
--  Rectangular · Neon Red / Black / White
-- ============================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local BASE_URL = "https://raw.githubusercontent.com/Taimdev9/TRL-TEAM-script/main/"

-- ===== THEME =====
local RED        = Color3.fromRGB(255, 20, 60)
local RED_GLOW   = Color3.fromRGB(255, 80, 120)
local BG_BLACK   = Color3.fromRGB(8, 8, 10)
local CARD_BLACK = Color3.fromRGB(15, 15, 18)
local TOPBAR     = Color3.fromRGB(18, 18, 22)
local WHITE      = Color3.fromRGB(255, 255, 255)
local DIM_WHITE  = Color3.fromRGB(180, 180, 190)

-- ===== GAMES =====
local games = {
    { id = "piano",       name = "Piano",       desc = "Auto-play songs",     icon = "🎹", file = "games/piano.lua" },
    { id = "obby",        name = "Obby Helper", desc = "Speed · Fly · Noclip", icon = "🏃", file = "games/obby.lua" },
    { id = "tycoon",      name = "Tycoon Farm", desc = "Auto-collect cash",   icon = "💰", file = "games/tycoon.lua" },
    { id = "universal",   name = "Universal",   desc = "ESP · Speed · Jump",  icon = "⚡", file = "games/universal.lua" },
    { id = "autoclicker", name = "Auto Clicker", desc = "Auto clicks",        icon = "🖱️", file = "games/autoclicker.lua" },
    { id = "hud",         name = "HUD Tools",   desc = "FPS · Ping · Players", icon = "📊", file = "games/hud.lua" },
}

for _, n in ipairs({"TRLHub", "TRLHubLoading"}) do
    local old = playerGui:FindFirstChild(n)
    if old then old:Destroy() end
end

-- ===== LOADING =====
local loadingGui = Instance.new("ScreenGui")
loadingGui.Name = "TRLHubLoading"
loadingGui.ResetOnSpawn = false
loadingGui.IgnoreGuiInset = true
loadingGui.DisplayOrder = 9999999
loadingGui.Parent = playerGui

local loadingBg = Instance.new("Frame")
loadingBg.Size = UDim2.new(1, 0, 1, 0)
loadingBg.BackgroundColor3 = BG_BLACK
loadingBg.BorderSizePixel = 0
loadingBg.Parent = loadingGui

local spinner = Instance.new("Frame")
spinner.Size = UDim2.new(0, 80, 0, 80)
spinner.Position = UDim2.new(0.5, -40, 0.42, -40)
spinner.BackgroundColor3 = WHITE
spinner.BorderSizePixel = 0
spinner.Parent = loadingBg
local sc1 = Instance.new("UICorner"); sc1.CornerRadius = UDim.new(1, 0); sc1.Parent = spinner

local spinnerGrad = Instance.new("UIGradient")
spinnerGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, RED_GLOW),
    ColorSequenceKeypoint.new(1, RED_GLOW),
})
spinnerGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(0.75, 0.4),
    NumberSequenceKeypoint.new(1, 1),
})
spinnerGrad.Parent = spinner

local spinnerInner = Instance.new("Frame")
spinnerInner.Size = UDim2.new(1, -16, 1, -16)
spinnerInner.Position = UDim2.new(0, 8, 0, 8)
spinnerInner.BackgroundColor3 = BG_BLACK
spinnerInner.BorderSizePixel = 0
spinnerInner.Parent = spinner
local sc2 = Instance.new("UICorner"); sc2.CornerRadius = UDim.new(1, 0); sc2.Parent = spinnerInner

local spinConn = RunService.RenderStepped:Connect(function(dt)
    spinnerGrad.Rotation = (spinnerGrad.Rotation + 320 * dt) % 360
end)

local loadingTitle = Instance.new("TextLabel")
loadingTitle.Size = UDim2.new(1, 0, 0, 50)
loadingTitle.Position = UDim2.new(0, 0, 0.42, 60)
loadingTitle.BackgroundTransparency = 1
loadingTitle.Text = "TRL TEAM script™"
loadingTitle.TextColor3 = WHITE
loadingTitle.Font = Enum.Font.GothamBold
loadingTitle.TextSize = 32
loadingTitle.Parent = loadingBg

local titleStroke = Instance.new("UIStroke")
titleStroke.Color = RED
titleStroke.Thickness = 2
titleStroke.Transparency = 0.2
titleStroke.Parent = loadingTitle

local loadingSub = Instance.new("TextLabel")
loadingSub.Size = UDim2.new(1, 0, 0, 24)
loadingSub.Position = UDim2.new(0, 0, 0.42, 115)
loadingSub.BackgroundTransparency = 1
loadingSub.Text = "Loading hub..."
loadingSub.TextColor3 = DIM_WHITE
loadingSub.Font = Enum.Font.Gotham
loadingSub.TextSize = 14
loadingSub.Parent = loadingBg

task.spawn(function()
    local dots = {"", ".", "..", "..."}
    local i = 1
    while loadingSub.Parent do
        task.wait(0.35)
        i = i % #dots + 1
        loadingSub.Text = "Loading hub" .. dots[i]
    end
end)

task.delay(2, function()
    if spinConn then spinConn:Disconnect() end
    local ti = TweenInfo.new(0.4)
    for _, obj in ipairs({loadingBg, loadingTitle, loadingSub, spinner, spinnerInner}) do
        if obj:IsA("Frame") then
            TweenService:Create(obj, ti, {BackgroundTransparency = 1}):Play()
        else
            TweenService:Create(obj, ti, {TextTransparency = 1}):Play()
        end
    end
    TweenService:Create(titleStroke, ti, {Transparency = 1}):Play()
    task.wait(0.5)
    loadingGui:Destroy()
end)

-- ===== HUB WINDOW =====
local hubGui = Instance.new("ScreenGui")
hubGui.Name = "TRLHub"
hubGui.ResetOnSpawn = false
hubGui.IgnoreGuiInset = true
hubGui.DisplayOrder = 999999
hubGui.Parent = playerGui

local W = isMobile and 340 or 380
local H = isMobile and 520 or 560

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, W, 0, H)
frame.Position = UDim2.new(0.5, -W/2, 0.5, -H/2)
frame.BackgroundColor3 = BG_BLACK
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = hubGui
local frameCorner = Instance.new("UICorner"); frameCorner.CornerRadius = UDim.new(0, 14); frameCorner.Parent = frame

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = RED; frameStroke.Thickness = 2; frameStroke.Transparency = 0.1; frameStroke.Parent = frame

local frameGlow = Instance.new("UIStroke")
frameGlow.Color = RED_GLOW; frameGlow.Thickness = 6; frameGlow.Transparency = 0.85; frameGlow.Parent = frame

-- Top bar
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 46)
topBar.BackgroundColor3 = TOPBAR
topBar.BorderSizePixel = 0
topBar.Parent = frame
local tbC = Instance.new("UICorner"); tbC.CornerRadius = UDim.new(0, 14); tbC.Parent = topBar

local topCover = Instance.new("Frame")
topCover.Size = UDim2.new(1, 0, 0, 14)
topCover.Position = UDim2.new(0, 0, 1, -14)
topCover.BackgroundColor3 = TOPBAR
topCover.BorderSizePixel = 0
topCover.Parent = topBar

local redLine = Instance.new("Frame")
redLine.Size = UDim2.new(1, -24, 0, 2)
redLine.Position = UDim2.new(0, 12, 1, -2)
redLine.BackgroundColor3 = RED
redLine.BorderSizePixel = 0
redLine.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -110, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "TRL TEAM script™"
titleLabel.TextColor3 = WHITE
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 14
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local function makeWinBtn(offset, text, bgColor)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 26, 0, 26)
    b.Position = UDim2.new(1, offset, 0.5, -13)
    b.BackgroundColor3 = bgColor
    b.Text = text
    b.TextColor3 = WHITE
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.Active = true
    b.BorderSizePixel = 0
    b.Parent = topBar
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 6); c.Parent = b
    return b
end

local minBtn = makeWinBtn(-92, "−", CARD_BLACK)
local closeBtn = makeWinBtn(-28, "×", RED)

-- Subtitle
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -24, 0, 18)
subtitle.Position = UDim2.new(0, 12, 0, 52)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Select a game:"
subtitle.TextColor3 = DIM_WHITE
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 11
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = frame

-- Cards grid
local cardsContainer = Instance.new("Frame")
cardsContainer.Size = UDim2.new(1, -20, 1, -88)
cardsContainer.Position = UDim2.new(0, 10, 0, 76)
cardsContainer.BackgroundTransparency = 1
cardsContainer.Parent = frame

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.new(0.5, -6, 0, 130)
grid.CellPadding = UDim2.new(0, 10, 0, 10)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
grid.Parent = cardsContainer

local function loadGame(game)
    local ok, err = pcall(function()
        local src = game:HttpGet(BASE_URL .. game.file)
        loadstring(src)()
    end)
    if not ok then
        warn("[TRL Hub] Failed: " .. game.name .. " — " .. tostring(err))
    end
end

for i, game in ipairs(games) do
    local card = Instance.new("Frame")
    card.LayoutOrder = i
    card.BackgroundColor3 = CARD_BLACK
    card.BorderSizePixel = 0
    card.Parent = cardsContainer
    local cC = Instance.new("UICorner"); cC.CornerRadius = UDim.new(0, 12); cC.Parent = card

    local cStroke = Instance.new("UIStroke")
    cStroke.Color = RED; cStroke.Thickness = 1.5; cStroke.Transparency = 0.4; cStroke.Parent = card

    local cGlow = Instance.new("UIStroke")
    cGlow.Color = RED_GLOW; cGlow.Thickness = 5; cGlow.Transparency = 0.85; cGlow.Parent = card

    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(1, 0, 0, 50)
    icon.Position = UDim2.new(0, 0, 0, 12)
    icon.BackgroundTransparency = 1
    icon.Text = game.icon
    icon.TextSize = 38
    icon.Parent = card

    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(1, -8, 0, 22)
    name.Position = UDim2.new(0, 4, 0, 66)
    name.BackgroundTransparency = 1
    name.Text = game.name
    name.TextColor3 = WHITE
    name.Font = Enum.Font.GothamBold
    name.TextSize = 13
    name.Parent = card

    local desc = Instance.new("TextLabel")
    desc.Size = UDim2.new(1, -8, 0, 16)
    desc.Position = UDim2.new(0, 4, 0, 88)
    desc.BackgroundTransparency = 1
    desc.Text = game.desc
    desc.TextColor3 = DIM_WHITE
    desc.Font = Enum.Font.Gotham
    desc.TextSize = 9
    desc.Parent = card

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Active = true
    btn.Parent = card

    btn.MouseEnter:Connect(function()
        TweenService:Create(cStroke, TweenInfo.new(0.15), {Transparency = 0}):Play()
        TweenService:Create(cGlow, TweenInfo.new(0.15), {Transparency = 0.6}):Play()
        TweenService:Create(card, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(25, 8, 15)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(cStroke, TweenInfo.new(0.15), {Transparency = 0.4}):Play()
        TweenService:Create(cGlow, TweenInfo.new(0.15), {Transparency = 0.85}):Play()
        TweenService:Create(card, TweenInfo.new(0.15), {BackgroundColor3 = CARD_BLACK}):Play()
    end)

    btn.Activated:Connect(function() loadGame(game) end)
end

-- Footer
local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -24, 0, 16)
footer.Position = UDim2.new(0, 12, 1, -20)
footer.BackgroundTransparency = 1
footer.Text = "v3.0 · Taimdev9 · TRL TEAM"
footer.TextColor3 = DIM_WHITE
footer.Font = Enum.Font.Gotham
footer.TextSize = 9
footer.TextXAlignment = Enum.TextXAlignment.Right
footer.Parent = frame

minBtn.Activated:Connect(function()
    if frame.Size.Y.Offset > 100 then
        frame.Size = UDim2.new(0, W, 0, 46)
        cardsContainer.Visible = false
        subtitle.Visible = false
        footer.Visible = false
    else
        frame.Size = UDim2.new(0, W, 0, H)
        cardsContainer.Visible = true
        subtitle.Visible = true
        footer.Visible = true
    end
end)

closeBtn.Activated:Connect(function() hubGui:Destroy() end)

print("🎮 TRL TEAM script™ Hub v3.0 ready — " .. #games .. " games")