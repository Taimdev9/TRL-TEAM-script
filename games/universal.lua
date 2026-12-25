-- Universal — TRL Hub v4.0 embedded
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local hub = _G.TRLHub
if not hub or not hub.content then
    warn("[TRL Hub] Universal requires TRL Hub v4.0"); return
end

local player = Players.LocalPlayer
local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local WHITE = Color3.fromRGB(255, 255, 255)
local DIM = Color3.fromRGB(180, 180, 190)

local state = { infJump = false, antiAfk = false, esp = false, fly = false,
    flyBV = nil, flyConn = nil, espHighlights = {}, antiAfkConn = nil,
    speedIdx = 1, jumpIdx = 1 }

local speeds = {16, 32, 64, 100, 150, 200}
local jumps = {50, 100, 150, 200, 300}

local function getHum() return player.Character and player.Character:FindFirstChildOfClass("Humanoid") end

local jumpConn = UIS.JumpRequest:Connect(function()
    if state.infJump then local h = getHum(); if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end
end)

local function startAntiAfk()
    if state.antiAfkConn then return end
    state.antiAfkConn = player.Idled:Connect(function()
        local vu = game:GetService("VirtualUser"); vu:CaptureController(); vu:ClickButton2(Vector2.new())
    end)
end
local function stopAntiAfk() if state.antiAfkConn then state.antiAfkConn:Disconnect(); state.antiAfkConn = nil end end

local function clearEsp()
    for _, hl in pairs(state.espHighlights) do if hl then hl:Destroy() end end
    state.espHighlights = {}
end

local function applyEsp()
    clearEsp(); if not state.esp then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local hl = Instance.new("Highlight")
            hl.FillColor = RED; hl.OutlineColor = WHITE
            hl.FillTransparency = 0.6; hl.OutlineTransparency = 0
            hl.Adornee = p.Character; hl.Parent = p.Character
            state.espHighlights[p] = hl
        end
    end
end

local addedConn = Players.PlayerAdded:Connect(function() task.wait(1); if state.esp then applyEsp() end end)
local removeConn = Players.PlayerRemoving:Connect(function(p)
    if state.espHighlights[p] then state.espHighlights[p]:Destroy(); state.espHighlights[p] = nil end
end)

local function startFly()
    local c = player.Character; local hrp = c and c:FindFirstChild("HumanoidRootPart"); if not hrp then return end
    local bv = Instance.new("BodyVelocity"); bv.MaxForce = Vector3.new(1e6, 1e6, 1e6); bv.Velocity = Vector3.new(0, 0, 0); bv.Parent = hrp
    state.flyBV = bv
    if state.flyConn then state.flyConn:Disconnect() end
    state.flyConn = RunService.Heartbeat:Connect(function()
        if not state.fly then return end
        local cam = workspace.CurrentCamera; local dir = Vector3.new(0, 0, 0)
        if UIS:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0, 1, 0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0, 1, 0) end
        state.flyBV.Velocity = (dir.Magnitude > 0) and (dir.Unit * 60) or Vector3.new(0, 0, 0)
    end)
end
local function stopFly()
    state.fly = false
    if state.flyBV then state.flyBV:Destroy(); state.flyBV = nil end
    if state.flyConn then state.flyConn:Disconnect(); state.flyConn = nil end
end

local frame = Instance.new("Frame")
frame.Size = UDim2.new(1, 0, 1, 0)
frame.BackgroundColor3 = BG
frame.BorderSizePixel = 0
frame.Parent = hub.content

local container = Instance.new("Frame")
container.Size = UDim2.new(1, -8, 0, 96)
container.Position = UDim2.new(0, 4, 0, 6)
container.BackgroundTransparency = 1
container.Parent = frame

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.new(0.25, -5, 0, 44)
grid.CellPadding = UDim2.new(0, 6, 0, 6)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.Parent = container

local function mkBtn(i, txt)
    local b = Instance.new("TextButton")
    b.LayoutOrder = i
    b.BackgroundColor3 = CARD
    b.Text = txt
    b.TextColor3 = WHITE
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Active = true
    b.BorderSizePixel = 0
    b.Parent = container
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 8); c.Parent = b
    local s = Instance.new("UIStroke"); s.Color = RED; s.Thickness = 1.2; s.Transparency = 0.4; s.Parent = b
    return b
end

local speedBtn = mkBtn(1, "Speed: 16")
speedBtn.Activated:Connect(function()
    state.speedIdx = state.speedIdx % #speeds + 1
    local h = getHum(); if h then h.WalkSpeed = speeds[state.speedIdx] end
    speedBtn.Text = "Speed: " .. speeds[state.speedIdx]
end)

local jumpBtn = mkBtn(2, "Jump: 50")
jumpBtn.Activated:Connect(function()
    state.jumpIdx = state.jumpIdx % #jumps + 1
    local h = getHum(); if h then h.UseJumpPower = true; h.JumpPower = jumps[state.jumpIdx] end
    jumpBtn.Text = "Jump: " .. jumps[state.jumpIdx]
end)

local infBtn = mkBtn(3, "InfJump: OFF")
infBtn.Activated:Connect(function()
    state.infJump = not state.infJump
    infBtn.Text = "InfJump: " .. (state.infJump and "ON" or "OFF")
    infBtn.BackgroundColor3 = state.infJump and RED or CARD
end)

local flyBtn = mkBtn(4, "Fly: OFF")
flyBtn.Activated:Connect(function()
    state.fly = not state.fly
    flyBtn.Text = "Fly: " .. (state.fly and "ON" or "OFF")
    flyBtn.BackgroundColor3 = state.fly and RED or CARD
    if state.fly then startFly() else stopFly() end
end)

local espBtn = mkBtn(5, "ESP: OFF")
espBtn.Activated:Connect(function()
    state.esp = not state.esp
    espBtn.Text = "ESP: " .. (state.esp and "ON" or "OFF")
    espBtn.BackgroundColor3 = state.esp and RED or CARD
    applyEsp()
end)

local afkBtn = mkBtn(6, "Anti-AFK: OFF")
afkBtn.Activated:Connect(function()
    state.antiAfk = not state.antiAfk
    afkBtn.Text = "Anti-AFK: " .. (state.antiAfk and "ON" or "OFF")
    afkBtn.BackgroundColor3 = state.antiAfk and RED or CARD
    if state.antiAfk then startAntiAfk() else stopAntiAfk() end
end)

local tpBtn = mkBtn(7, "TP to Nearest")
tpBtn.Activated:Connect(function()
    local nearest, nearestDist = nil, math.huge
    local myChar = player.Character; if not myChar then return end
    local myHrp = myChar:FindFirstChild("HumanoidRootPart"); if not myHrp then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local d = (hrp.Position - myHrp.Position).Magnitude
                if d < nearestDist then nearestDist = d; nearest = hrp end
            end
        end
    end
    if nearest then myHrp.CFrame = nearest.CFrame * CFrame.new(0, 0, 3) end
end)

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -8, 0, 18)
info.Position = UDim2.new(0, 4, 0, 108)
info.BackgroundTransparency = 1
info.Text = "Works on most games · Use alt account"
info.TextColor3 = DIM
info.Font = Enum.Font.Gotham
info.TextSize = 10
info.TextAlignment = Enum.TextAlignment.Center
info.Parent = frame

hub.cleanups[#hub.cleanups + 1] = function()
    stopFly(); stopAntiAfk(); clearEsp()
    if jumpConn then jumpConn:Disconnect() end
    if addedConn then addedConn:Disconnect() end
    if removeConn then removeConn:Disconnect() end
end

print("Universal loaded")