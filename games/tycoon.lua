-- Tycoon Auto-Farm — for Become a Billionaire
local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local WHITE = Color3.fromRGB(255, 255, 255)

if playerGui:FindFirstChild("TRLTycoon") then playerGui.TRLTycoon:Destroy() end

local state = { autoCollect = false, delay = 1 }

local function tryCollect()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local v20 = remotes and remotes:FindFirstChild("V20")
    if not v20 then return false end
    local ok = pcall(function() v20:InvokeServer("collect") end)
    return ok
end

local gui = Instance.new("ScreenGui")
gui.Name = "TRLTycoon"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999999
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 160)
frame.Position = UDim2.new(0.5, -110, 0.5, -80)
frame.BackgroundColor3 = BG
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = frame
local stroke = Instance.new("UIStroke")
stroke.Color = RED
stroke.Thickness = 1.5
stroke.Transparency = 0.2
stroke.Parent = frame
local glow = Instance.new("UIStroke")
glow.Color = Color3.fromRGB(255, 80, 120)
glow.Thickness = 5
glow.Transparency = 0.85
glow.Parent = frame

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 32)
header.BackgroundColor3 = CARD
header.BorderSizePixel = 0
header.Parent = frame
local hc = Instance.new("UICorner")
hc.CornerRadius = UDim.new(0, 14)
hc.Parent = header
local hcover = Instance.new("Frame")
hcover.Size = UDim2.new(1, 0, 0, 12)
hcover.Position = UDim2.new(0, 0, 1, -12)
hcover.BackgroundColor3 = CARD
hcover.BorderSizePixel = 0
hcover.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "💰 Tycoon Farm"
title.TextColor3 = WHITE
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -28, 0.5, -11)
closeBtn.BackgroundColor3 = RED
closeBtn.Text = "×"
closeBtn.TextColor3 = WHITE
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
closeBtn.Active = true
closeBtn.BorderSizePixel = 0
closeBtn.Parent = header
local cbc = Instance.new("UICorner")
cbc.CornerRadius = UDim.new(0, 5)
cbc.Parent = closeBtn
closeBtn.Activated:Connect(function()
    state.autoCollect = false
    gui:Destroy()
end)

local collectBtn = Instance.new("TextButton")
collectBtn.Size = UDim2.new(1, -20, 0, 40)
collectBtn.Position = UDim2.new(0, 10, 0, 44)
collectBtn.BackgroundColor3 = CARD
collectBtn.Text = "💰 Collect Now"
collectBtn.TextColor3 = WHITE
collectBtn.Font = Enum.Font.GothamBold
collectBtn.TextSize = 14
collectBtn.Active = true
collectBtn.BorderSizePixel = 0
collectBtn.Parent = frame
local cc1 = Instance.new("UICorner")
cc1.CornerRadius = UDim.new(0, 8)
cc1.Parent = collectBtn
local cs1 = Instance.new("UIStroke")
cs1.Color = RED
cs1.Thickness = 1
cs1.Transparency = 0.3
cs1.Parent = collectBtn

collectBtn.Activated:Connect(function()
    local ok = tryCollect()
    collectBtn.Text = ok and "✓ Collected" or "✗ Failed"
    task.delay(1, function()
        collectBtn.Text = "💰 Collect Now"
    end)
end)

local autoBtn = Instance.new("TextButton")
autoBtn.Size = UDim2.new(1, -20, 0, 40)
autoBtn.Position = UDim2.new(0, 10, 0, 94)
autoBtn.BackgroundColor3 = CARD
autoBtn.Text = "🔄 Auto: OFF"
autoBtn.TextColor3 = WHITE
autoBtn.Font = Enum.Font.GothamBold
autoBtn.TextSize = 14
autoBtn.Active = true
autoBtn.BorderSizePixel = 0
autoBtn.Parent = frame
local cc2 = Instance.new("UICorner")
cc2.CornerRadius = UDim.new(0, 8)
cc2.Parent = autoBtn
local cs2 = Instance.new("UIStroke")
cs2.Color = RED
cs2.Thickness = 1
cs2.Transparency = 0.3
cs2.Parent = autoBtn

autoBtn.Activated:Connect(function()
    state.autoCollect = not state.autoCollect
    autoBtn.Text = "🔄 Auto: " .. (state.autoCollect and "ON" or "OFF")
    autoBtn.BackgroundColor3 = state.autoCollect and RED or CARD
    if state.autoCollect then
        task.spawn(function()
            while state.autoCollect do
                tryCollect()
                task.wait(state.delay)
            end
        end)
    end
end)

print("💰 Tycoon Farm loaded")