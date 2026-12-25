-- Tycoon Farm — TRL Hub v4.0 embedded
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local hub = _G.TRLHub
if not hub or not hub.content then
    warn("[TRL Hub] Tycoon requires TRL Hub v4.0"); return
end

local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local WHITE = Color3.fromRGB(255, 255, 255)
local DIM = Color3.fromRGB(180, 180, 190)

local state = { autoCollect = false, delay = 1, collectCount = 0 }

local function tryCollect()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local v20 = remotes and remotes:FindFirstChild("V20")
    if not v20 then return false end
    local ok = pcall(function() v20:InvokeServer("collect") end)
    if ok then state.collectCount = state.collectCount + 1 end
    return ok
end

local frame = Instance.new("Frame")
frame.Size = UDim2.new(1, 0, 1, 0)
frame.BackgroundColor3 = BG
frame.BorderSizePixel = 0
frame.Parent = hub.content

local collectBtn = Instance.new("TextButton")
collectBtn.Size = UDim2.new(0.5, -6, 0, 70)
collectBtn.Position = UDim2.new(0, 4, 0, 20)
collectBtn.BackgroundColor3 = CARD
collectBtn.Text = "Collect Now"
collectBtn.TextColor3 = WHITE
collectBtn.Font = Enum.Font.GothamBold
collectBtn.TextSize = 16
collectBtn.Active = true
collectBtn.BorderSizePixel = 0
collectBtn.Parent = frame
local cc1 = Instance.new("UICorner"); cc1.CornerRadius = UDim.new(0, 10); cc1.Parent = collectBtn
local cs1 = Instance.new("UIStroke"); cs1.Color = RED; cs1.Thickness = 1.5; cs1.Transparency = 0.3; cs1.Parent = collectBtn

local autoBtn = Instance.new("TextButton")
autoBtn.Size = UDim2.new(0.5, -6, 0, 70)
autoBtn.Position = UDim2.new(0.5, 2, 0, 20)
autoBtn.BackgroundColor3 = CARD
autoBtn.Text = "Auto: OFF"
autoBtn.TextColor3 = WHITE
autoBtn.Font = Enum.Font.GothamBold
autoBtn.TextSize = 16
autoBtn.Active = true
autoBtn.BorderSizePixel = 0
autoBtn.Parent = frame
local cc2 = Instance.new("UICorner"); cc2.CornerRadius = UDim.new(0, 10); cc2.Parent = autoBtn
local cs2 = Instance.new("UIStroke"); cs2.Color = RED; cs2.Thickness = 1.5; cs2.Transparency = 0.3; cs2.Parent = autoBtn

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -8, 0, 30)
status.Position = UDim2.new(0, 4, 0, 100)
status.BackgroundTransparency = 1
status.Text = "Collected: 0 · Not running"
status.TextColor3 = DIM
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.TextAlignment = Enum.TextAlignment.Center
status.Parent = frame

local delayLabel = Instance.new("TextLabel")
delayLabel.Size = UDim2.new(1, -8, 0, 18)
delayLabel.Position = UDim2.new(0, 4, 0, 140)
delayLabel.BackgroundTransparency = 1
delayLabel.Text = "Auto delay: 1.0s"
delayLabel.TextColor3 = WHITE
delayLabel.Font = Enum.Font.Gotham
delayLabel.TextSize = 11
delayLabel.TextAlignment = Enum.TextAlignment.Center
delayLabel.Parent = frame

local slowBtn = Instance.new("TextButton")
slowBtn.Size = UDim2.new(0.48, -4, 0, 34)
slowBtn.Position = UDim2.new(0, 4, 0, 164)
slowBtn.BackgroundColor3 = CARD
slowBtn.Text = "- Slower"
slowBtn.TextColor3 = WHITE
slowBtn.Font = Enum.Font.GothamBold
slowBtn.TextSize = 12
slowBtn.Active = true
slowBtn.BorderSizePixel = 0
slowBtn.Parent = frame
local sc1 = Instance.new("UICorner"); sc1.CornerRadius = UDim.new(0, 8); sc1.Parent = slowBtn

local fastBtn = Instance.new("TextButton")
fastBtn.Size = UDim2.new(0.48, -4, 0, 34)
fastBtn.Position = UDim2.new(0.52, 0, 0, 164)
fastBtn.BackgroundColor3 = CARD
fastBtn.Text = "+ Faster"
fastBtn.TextColor3 = WHITE
fastBtn.Font = Enum.Font.GothamBold
fastBtn.TextSize = 12
fastBtn.Active = true
fastBtn.BorderSizePixel = 0
fastBtn.Parent = frame
local sc2 = Instance.new("UICorner"); sc2.CornerRadius = UDim.new(0, 8); sc2.Parent = fastBtn

collectBtn.Activated:Connect(function()
    local ok = tryCollect()
    collectBtn.Text = ok and "Collected" or "Failed"
    status.Text = "Collected: " .. state.collectCount .. " · " .. (state.autoCollect and "Auto ON" or "Not running")
    task.delay(1, function() collectBtn.Text = "Collect Now" end)
end)

autoBtn.Activated:Connect(function()
    state.autoCollect = not state.autoCollect
    autoBtn.Text = "Auto: " .. (state.autoCollect and "ON" or "OFF")
    autoBtn.BackgroundColor3 = state.autoCollect and RED or CARD
    status.Text = "Collected: " .. state.collectCount .. " · " .. (state.autoCollect and "Auto ON" or "Not running")
    if state.autoCollect then
        task.spawn(function()
            while state.autoCollect do
                if hub.kill then break end
                tryCollect()
                status.Text = "Collected: " .. state.collectCount .. " · Auto ON"
                task.wait(state.delay)
            end
            state.autoCollect = false
            if autoBtn.Parent then
                autoBtn.Text = "Auto: OFF"
                autoBtn.BackgroundColor3 = CARD
            end
        end)
    end
end)

slowBtn.Activated:Connect(function()
    state.delay = math.min(state.delay + 0.25, 5)
    delayLabel.Text = string.format("Auto delay: %.2fs", state.delay)
end)
fastBtn.Activated:Connect(function()
    state.delay = math.max(state.delay - 0.25, 0.25)
    delayLabel.Text = string.format("Auto delay: %.2fs", state.delay)
end)

hub.cleanups[#hub.cleanups + 1] = function()
    state.autoCollect = false
end

print("Tycoon Farm loaded")