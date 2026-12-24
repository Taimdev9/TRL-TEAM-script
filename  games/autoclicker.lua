-- Auto Clicker — Red/Black/White
local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local WHITE = Color3.fromRGB(255, 255, 255)

if playerGui:FindFirstChild("TRLClicker") then playerGui.TRLClicker:Destroy() end

local state = { clicking = false, delay = 0.1 }

local function startClicking()
    state.clicking = true
    task.spawn(function()
        while state.clicking do
            local vm = game:GetService("VirtualInputManager")
            vm:SendMouseButtonEvent(0, 0, 0, true, game, 1)
            task.wait(0.02)
            vm:SendMouseButtonEvent(0, 0, 0, false, game, 1)
            task.wait(math.max(0.02, state.delay - 0.02))
        end
    end)
end

local gui = Instance.new("ScreenGui")
gui.Name = "TRLClicker"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 999999; gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 160); frame.Position = UDim2.new(0.5, -110, 0.5, -80)
frame.BackgroundColor3 = BG; frame.BorderSizePixel = 0; frame.Active = true; frame.Draggable = true; frame.Parent = gui
local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0, 14); corner.Parent = frame
local stroke = Instance.new("UIStroke"); stroke.Color = RED; stroke.Thickness = 1.5; stroke.Transparency = 0.2; stroke.Parent = frame
local glow = Instance.new("UIStroke"); glow.Color = Color3.fromRGB(255, 80, 120); glow.Thickness = 5; glow.Transparency = 0.85; glow.Parent = frame

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 32); header.BackgroundColor3 = CARD; header.BorderSizePixel = 0; header.Parent = frame
local hc = Instance.new("UICorner"); hc.CornerRadius = UDim.new(0, 14); hc.Parent = header
local hcover = Instance.new("Frame"); hcover.Size = UDim2.new(1, 0, 0, 12); hcover.Position = UDim2.new(0, 0, 1, -12); hcover.BackgroundColor3 = CARD; hcover.BorderSizePixel = 0; hcover.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 1, 0); title.Position = UDim2.new(0, 10, 0, 0); title.BackgroundTransparency = 1
title.Text = "🖱️ Auto Clicker"; title.TextColor3 = WHITE; title.Font = Enum.Font.GothamBold; title.TextSize = 12; title.TextXAlignment = Enum.TextXAlignment.Left; title.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22); closeBtn.Position = UDim2.new(1, -28, 0.5, -11)
closeBtn.BackgroundColor3 = RED; closeBtn.Text = "×"; closeBtn.TextColor3 = WHITE; closeBtn.Font = Enum.Font.GothamBold; closeBtn.TextSize = 13; closeBtn.Active = true; closeBtn.BorderSizePixel = 0; closeBtn.Parent = header
local cbc = Instance.new("UICorner"); cbc.CornerRadius = UDim.new(0, 5); cbc.Parent = closeBtn
closeBtn.Activated:Connect(function() state.clicking = false; gui:Destroy() end)

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(1, -20, 0, 50); toggleBtn.Position = UDim2.new(0, 10, 0, 44)
toggleBtn.BackgroundColor3 = CARD; toggleBtn.Text = "▶ Start"; toggleBtn.TextColor3 = WHITE
toggleBtn.Font = Enum.Font.GothamBold; toggleBtn.TextSize = 16; toggleBtn.Active = true; toggleBtn.BorderSizePixel = 0; toggleBtn.Parent = frame
local tc = Instance.new("UICorner"); tc.CornerRadius = UDim.new(0, 8); tc.Parent = toggleBtn
local ts = Instance.new("UIStroke"); ts.Color = RED; ts.Thickness = 1.5; ts.Transparency = 0.3; ts.Parent = toggleBtn

toggleBtn.Activated:Connect(function()
    state.clicking = not state.clicking
    toggleBtn.Text = state.clicking and "■ Stop" or "▶ Start"
    toggleBtn.BackgroundColor3 = state.clicking and RED or CARD
    if state.clicking then startClicking() end
end)

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, -20, 0, 20); speedLabel.Position = UDim2.new(0, 10, 0, 102)
speedLabel.BackgroundTransparency = 1; speedLabel.Text = "Delay: 0.10s"; speedLabel.TextColor3 = WHITE
speedLabel.Font = Enum.Font.Gotham; speedLabel.TextSize = 11; speedLabel.Parent = frame

local slowBtn = Instance.new("TextButton")
slowBtn.Size = UDim2.new(0.48, -5, 0, 30); slowBtn.Position = UDim2.new(0, 10, 0, 124)
slowBtn.BackgroundColor3 = CARD; slowBtn.Text = "− Slower"; slowBtn.TextColor3 = WHITE
slowBtn.Font = Enum.Font.GothamBold; slowBtn.TextSize = 11; slowBtn.Active = true; slowBtn.BorderSizePixel = 0; slowBtn.Parent = frame
local sc = Instance.new("UICorner"); sc.CornerRadius = UDim.new(0, 6); sc.Parent = slowBtn

local fastBtn = Instance.new("TextButton")
fastBtn.Size = UDim2.new(0.48, -5, 0, 30); fastBtn.Position = UDim2.new(0.52, 0, 0, 124)
fastBtn.BackgroundColor3 = CARD; fastBtn.Text = "+ Faster"; fastBtn.TextColor3 = WHITE
fastBtn.Font = Enum.Font.GothamBold; fastBtn.TextSize = 11; fastBtn.Active = true; fastBtn.BorderSizePixel = 0; fastBtn.Parent = frame
local fc = Instance.new("UICorner"); fc.CornerRadius = UDim.new(0, 6); fc.Parent = fastBtn

slowBtn.Activated:Connect(function()
    state.delay = math.min(state.delay + 0.05, 2)
    speedLabel.Text = string.format("Delay: %.2fs", state.delay)
end)
fastBtn.Activated:Connect(function()
    state.delay = math.max(state.delay - 0.05, 0.02)
    speedLabel.Text = string.format("Delay: %.2fs", state.delay)
end)

print("🖱️ Auto Clicker loaded")