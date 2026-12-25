-- Auto Clicker — TRL Hub v4.0 embedded
local hub = _G.TRLHub
if not hub or not hub.content then
    warn("[TRL Hub] Auto Clicker requires TRL Hub v4.0"); return
end

local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local WHITE = Color3.fromRGB(255, 255, 255)
local DIM = Color3.fromRGB(180, 180, 190)

local state = { clicking = false, delay = 0.1, clicks = 0 }

local function startClicking()
    state.clicking = true
    task.spawn(function()
        while state.clicking do
            if hub.kill then state.clicking = false; break end
            local vm = game:GetService("VirtualInputManager")
            vm:SendMouseButtonEvent(0, 0, 0, true, game, 1)
            task.wait(0.02)
            vm:SendMouseButtonEvent(0, 0, 0, false, game, 1)
            state.clicks = state.clicks + 1
            task.wait(math.max(0.02, state.delay - 0.02))
        end
        state.clicking = false
    end)
end

local frame = Instance.new("Frame")
frame.Size = UDim2.new(1, 0, 1, 0)
frame.BackgroundColor3 = BG
frame.BorderSizePixel = 0
frame.Parent = hub.content

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(1, -8, 0, 80)
toggleBtn.Position = UDim2.new(0, 4, 0, 30)
toggleBtn.BackgroundColor3 = CARD
toggleBtn.Text = "Start"
toggleBtn.TextColor3 = WHITE
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 22
toggleBtn.Active = true
toggleBtn.BorderSizePixel = 0
toggleBtn.Parent = frame
local tc = Instance.new("UICorner"); tc.CornerRadius = UDim.new(0, 12); tc.Parent = toggleBtn
local ts = Instance.new("UIStroke"); ts.Color = RED; ts.Thickness = 2; ts.Transparency = 0.3; ts.Parent = toggleBtn

local delayLabel = Instance.new("TextLabel")
delayLabel.Size = UDim2.new(1, -8, 0, 24)
delayLabel.Position = UDim2.new(0, 4, 0, 124)
delayLabel.BackgroundTransparency = 1
delayLabel.Text = "Delay: 0.10s · Clicks: 0"
delayLabel.TextColor3 = WHITE
delayLabel.Font = Enum.Font.Gotham
delayLabel.TextSize = 13
delayLabel.TextAlignment = Enum.TextAlignment.Center
delayLabel.Parent = frame

local slowBtn = Instance.new("TextButton")
slowBtn.Size = UDim2.new(0.48, -4, 0, 44)
slowBtn.Position = UDim2.new(0, 4, 0, 158)
slowBtn.BackgroundColor3 = CARD
slowBtn.Text = "- Slower"
slowBtn.TextColor3 = WHITE
slowBtn.Font = Enum.Font.GothamBold
slowBtn.TextSize = 13
slowBtn.Active = true
slowBtn.BorderSizePixel = 0
slowBtn.Parent = frame
local sc = Instance.new("UICorner"); sc.CornerRadius = UDim.new(0, 8); sc.Parent = slowBtn
local ss = Instance.new("UIStroke"); ss.Color = RED; ss.Thickness = 1; ss.Transparency = 0.4; ss.Parent = slowBtn

local fastBtn = Instance.new("TextButton")
fastBtn.Size = UDim2.new(0.48, -4, 0, 44)
fastBtn.Position = UDim2.new(0.52, 0, 0, 158)
fastBtn.BackgroundColor3 = CARD
fastBtn.Text = "+ Faster"
fastBtn.TextColor3 = WHITE
fastBtn.Font = Enum.Font.GothamBold
fastBtn.TextSize = 13
fastBtn.Active = true
fastBtn.BorderSizePixel = 0
fastBtn.Parent = frame
local fc = Instance.new("UICorner"); fc.CornerRadius = UDim.new(0, 8); fc.Parent = fastBtn
local fs = Instance.new("UIStroke"); fs.Color = RED; fs.Thickness = 1; fs.Transparency = 0.4; fs.Parent = fastBtn

toggleBtn.Activated:Connect(function()
    state.clicking = not state.clicking
    toggleBtn.Text = state.clicking and "Stop" or "Start"
    toggleBtn.BackgroundColor3 = state.clicking and RED or CARD
    if state.clicking then startClicking() end
end)

slowBtn.Activated:Connect(function()
    state.delay = math.min(state.delay + 0.05, 2)
    delayLabel.Text = string.format("Delay: %.2fs · Clicks: %d", state.delay, state.clicks)
end)
fastBtn.Activated:Connect(function()
    state.delay = math.max(state.delay - 0.05, 0.02)
    delayLabel.Text = string.format("Delay: %.2fs · Clicks: %d", state.delay, state.clicks)
end)

task.spawn(function()
    while frame.Parent do
        task.wait(0.3)
        if frame.Parent then
            delayLabel.Text = string.format("Delay: %.2fs · Clicks: %d", state.delay, state.clicks)
        end
    end
end)

hub.cleanups[#hub.cleanups + 1] = function()
    state.clicking = false
end

print("Auto Clicker loaded")