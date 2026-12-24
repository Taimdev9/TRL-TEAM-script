-- HUD Tools — FPS / Ping / Players
local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local RunService = game:GetService("RunService")

local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local WHITE = Color3.fromRGB(255, 255, 255)

if playerGui:FindFirstChild("TRLHud") then playerGui.TRLHud:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "TRLHud"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 999999; gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 180, 0, 94); frame.Position = UDim2.new(1, -190, 0, 10)
frame.BackgroundColor3 = BG; frame.BorderSizePixel = 0; frame.Active = true; frame.Draggable = true; frame.Parent = gui
local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0, 10); corner.Parent = frame
local stroke = Instance.new("UIStroke"); stroke.Color = RED; stroke.Thickness = 1.5; stroke.Transparency = 0.3; stroke.Parent = frame

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(1, -20, 0, 22); fpsLabel.Position = UDim2.new(0, 10, 0, 8)
fpsLabel.BackgroundTransparency = 1; fpsLabel.Text = "FPS: --"; fpsLabel.TextColor3 = WHITE
fpsLabel.Font = Enum.Font.GothamBold; fpsLabel.TextSize = 13; fpsLabel.TextXAlignment = Enum.TextXAlignment.Left; fpsLabel.Parent = frame

local pingLabel = Instance.new("TextLabel")
pingLabel.Size = UDim2.new(1, -20, 0, 22); pingLabel.Position = UDim2.new(0, 10, 0, 32)
pingLabel.BackgroundTransparency = 1; pingLabel.Text = "Ping: --"; pingLabel.TextColor3 = WHITE
pingLabel.Font = Enum.Font.GothamBold; pingLabel.TextSize = 13; pingLabel.TextXAlignment = Enum.TextXAlignment.Left; pingLabel.Parent = frame

local playersLabel = Instance.new("TextLabel")
playersLabel.Size = UDim2.new(1, -20, 0, 22); playersLabel.Position = UDim2.new(0, 10, 0, 56)
playersLabel.BackgroundTransparency = 1; playersLabel.Text = "Players: --"; playersLabel.TextColor3 = WHITE
playersLabel.Font = Enum.Font.GothamBold; playersLabel.TextSize = 13; playersLabel.TextXAlignment = Enum.TextXAlignment.Left; playersLabel.Parent = frame

local fps = 0
local frameCount = 0
local lastTime = tick()

RunService.RenderStepped:Connect(function()
    frameCount = frameCount + 1
    local now = tick()
    if now - lastTime >= 1 then
        fps = frameCount / (now - lastTime)
        frameCount = 0
        lastTime = now
        fpsLabel.Text = "FPS: " .. math.floor(fps)
        local ok, ping = pcall(function()
            return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
        end)
        pingLabel.Text = "Ping: " .. (ok and ping or "--") .. "ms"
        playersLabel.Text = "Players: " .. #game:GetService("Players"):GetPlayers()
    end
end)

print("📊 HUD Tools loaded")