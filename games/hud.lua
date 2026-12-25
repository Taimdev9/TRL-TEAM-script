-- HUD Tools — TRL Hub v4.0 embedded
local RunService = game:GetService("RunService")

local hub = _G.TRLHub
if not hub or not hub.content then
    warn("[TRL Hub] HUD requires TRL Hub v4.0"); return
end

local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local WHITE = Color3.fromRGB(255, 255, 255)
local DIM = Color3.fromRGB(180, 180, 190)

local frame = Instance.new("Frame")
frame.Size = UDim2.new(1, 0, 1, 0)
frame.BackgroundColor3 = BG
frame.BorderSizePixel = 0
frame.Parent = hub.content

local function makeCard(pos, title)
    local c = Instance.new("Frame")
    c.Size = UDim2.new(0.33, -6, 0, 130)
    c.Position = pos
    c.BackgroundColor3 = CARD
    c.BorderSizePixel = 0
    c.Parent = frame
    local cr = Instance.new("UICorner"); cr.CornerRadius = UDim.new(0, 12); cr.Parent = c
    local st = Instance.new("UIStroke"); st.Color = RED; st.Thickness = 1.5; st.Transparency = 0.4; st.Parent = c

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -8, 0, 18)
    lbl.Position = UDim2.new(0, 4, 0, 8)
    lbl.BackgroundTransparency = 1
    lbl.Text = title
    lbl.TextColor3 = DIM
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Center
    lbl.Parent = c

    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(1, -8, 0, 80)
    val.Position = UDim2.new(0, 4, 0, 30)
    val.BackgroundTransparency = 1
    val.Text = "--"
    val.TextColor3 = WHITE
    val.Font = Enum.Font.GothamBold
    val.TextSize = 44
    val.TextXAlignment = Enum.TextXAlignment.Center
    val.Parent = c

    return val
end

local fpsVal = makeCard(UDim2.new(0, 4, 0, 30), "FPS")
local pingVal = makeCard(UDim2.new(0.33, 2, 0, 30), "PING")
local playersVal = makeCard(UDim2.new(0.66, 0, 0, 30), "PLAYERS")

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -8, 0, 18)
info.Position = UDim2.new(0, 4, 0, 172)
info.BackgroundTransparency = 1
info.Text = "Live server stats"
info.TextColor3 = DIM
info.Font = Enum.Font.Gotham
info.TextSize = 10
info.TextAlignment = Enum.TextAlignment.Center
info.Parent = frame

local frameCount = 0
local lastTime = tick()
local lastStats = 0

local conn = RunService.RenderStepped:Connect(function()
    if not frame.Parent then return end
    frameCount = frameCount + 1
    local now = tick()
    if now - lastTime >= 1 then
        local fps = math.floor(frameCount / (now - lastTime))
        frameCount = 0
        lastTime = now
        fpsVal.Text = tostring(fps)

        if now - lastStats >= 1 then
            lastStats = now
            local ok, ping = pcall(function()
                return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            pingVal.Text = ok and (tostring(ping) .. "ms") or "--"
            playersVal.Text = tostring(#game:GetService("Players"):GetPlayers())
        end
    end
end)

hub.cleanups[#hub.cleanups + 1] = function()
    if conn then conn:Disconnect() end
end

print("HUD Tools loaded")