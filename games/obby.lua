-- Obby Helper — TRL Hub v4.0 embedded
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local hub = _G.TRLHub
if not hub or not hub.content then
    warn("[TRL Hub] Obby requires TRL Hub v4.0"); return
end

local player = Players.LocalPlayer
local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local WHITE = Color3.fromRGB(255, 255, 255)
local DIM = Color3.fromRGB(180, 180, 190)

local state = { speedIdx = 1, jumpIdx = 1, infJump = false, noclip = false, fly = false,
    flyBV = nil, flyConn = nil, noclipConn = nil, savedPos = nil }
local speedLevels = {16, 32, 64, 100, 150, 200}
local jumpLevels = {50, 100, 150, 200, 300}

local function getHum() return player.Character and player.Character:FindFirstChildOfClass("Humanoid") end
local function applySpeed() local h = getHum(); if h then h.WalkSpeed = speedLevels[state.speedIdx] end end
local function applyJump() local h = getHum(); if h then h.UseJumpPower = true; h.JumpPower = jumpLevels[state.jumpIdx] end end

local jumpConn = UIS.JumpRequest:Connect(function()
    if state.infJump then local h = getHum(); if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end
end)

local function startNoclip()
    if state.noclipConn then return end
    state.noclipConn = RunService.Stepped:Connect(function()
        if not state.noclip then return end
        local c = player.Character; if not c then return end
        for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
    end)
end
local function stopNoclip() if state.noclipConn then state.noclipConn:Disconnect(); state.noclipConn = nil end end

local function startFly()
    local c = player.Character
    local hrp = c and c:FindFirstChild("HumanoidRootPart"); if not hrp then return end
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
    state.speedIdx = state.speedIdx % #speedLevels + 1
    speedBtn.Text = "Speed: " .. speedLevels[state.speedIdx]; applySpeed()
end)

local jumpBtn = mkBtn(2, "Jump: 50")
jumpBtn.Activated:Connect(function()
    state.jumpIdx = state.jumpIdx % #jumpLevels + 1
    jumpBtn.Text = "Jump: " .. jumpLevels[state.jumpIdx]; applyJump()
end)

local infBtn = mkBtn(3, "InfJump: OFF")
infBtn.Activated:Connect(function()
    state.infJump = not state.infJump
    infBtn.Text = "InfJump: " .. (state.infJump and "ON" or "OFF")
    infBtn.BackgroundColor3 = state.infJump and RED or CARD
end)

local noclipBtn = mkBtn(4, "Noclip: OFF")
noclipBtn.Activated:Connect(function()
    state.noclip = not state.noclip
    noclipBtn.Text = "Noclip: " .. (state.noclip and "ON" or "OFF")
    noclipBtn.BackgroundColor3 = state.noclip and RED or CARD
    if state.noclip then startNoclip() else stopNoclip() end
end)

local flyBtn = mkBtn(5, "Fly: OFF")
flyBtn.Activated:Connect(function()
    state.fly = not state.fly
    flyBtn.Text = "Fly: " .. (state.fly and "ON" or "OFF")
    flyBtn.BackgroundColor3 = state.fly and RED or CARD
    if state.fly then startFly() else stopFly() end
end)

local saveBtn = mkBtn(6, "Save Pos")
saveBtn.Activated:Connect(function()
    local c = player.Character; local hrp = c and c:FindFirstChild("HumanoidRootPart"); if not hrp then return end
    state.savedPos = hrp.CFrame; saveBtn.Text = "Saved"
    task.delay(1, function() saveBtn.Text = "Save Pos" end)
end)

local tpBtn = mkBtn(7, "Teleport")
tpBtn.Activated:Connect(function()
    if not state.savedPos then return end
    local c = player.Character; local hrp = c and c:FindFirstChild("HumanoidRootPart"); if not hrp then return end
    hrp.CFrame = state.savedPos; tpBtn.Text = "Done"
    task.delay(1, function() tpBtn.Text = "Teleport" end)
end)

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -8, 0, 18)
info.Position = UDim2.new(0, 4, 0, 108)
info.BackgroundTransparency = 1
info.Text = "Fly: W/A/S/D move · Space up · Ctrl down"
info.TextColor3 = DIM
info.Font = Enum.Font.Gotham
info.TextSize = 10
info.TextAlignment = Enum.TextAlignment.Center
info.Parent = frame

player.CharacterAdded:Connect(function()
    task.wait(0.5)
    if state.speedIdx > 1 then applySpeed() end
    if state.jumpIdx > 1 then applyJump() end
    if state.fly then stopFly(); state.fly = false; flyBtn.Text = "Fly: OFF"; flyBtn.BackgroundColor3 = CARD end
end)

hub.cleanups[#hub.cleanups + 1] = function()
    stopFly(); stopNoclip()
    if jumpConn then jumpConn:Disconnect() end
end

print("Obby Helper loaded")