-- Obby Helper — Red/Black/White
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local WHITE = Color3.fromRGB(255, 255, 255)

if playerGui:FindFirstChild("TRLObby") then playerGui.TRLObby:Destroy() end

local state = { speedIdx = 1, jumpIdx = 1, infJump = false, noclip = false, fly = false,
    flyBV = nil, flyConn = nil, noclipConn = nil, savedPos = nil }
local speedLevels = {16, 32, 64, 100, 150, 200}
local jumpLevels  = {50, 100, 150, 200, 300}

local function getHum() return player.Character and player.Character:FindFirstChildOfClass("Humanoid") end
local function applySpeed() local h = getHum(); if h then h.WalkSpeed = speedLevels[state.speedIdx] end end
local function applyJump() local h = getHum(); if h then h.UseJumpPower = true; h.JumpPower = jumpLevels[state.jumpIdx] end end

UIS.JumpRequest:Connect(function()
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

local gui = Instance.new("ScreenGui")
gui.Name = "TRLObby"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 999999; gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 340); frame.Position = UDim2.new(0.5, -110, 0.5, -170)
frame.BackgroundColor3 = BG; frame.BorderSizePixel = 0; frame.Active = true; frame.Draggable = true; frame.Parent = gui
local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0, 14); corner.Parent = frame
local stroke = Instance.new("UIStroke"); stroke.Color = RED; stroke.Thickness = 1.5; stroke.Transparency = 0.2; stroke.Parent = frame
local glow = Instance.new("UIStroke"); glow.Color = Color3.fromRGB(255, 80, 120); glow.Thickness = 5; glow.Transparency = 0.85; glow.Parent = frame

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 36); header.BackgroundColor3 = CARD; header.BorderSizePixel = 0; header.Parent = frame
local hc = Instance.new("UICorner"); hc.CornerRadius = UDim.new(0, 14); hc.Parent = header
local hcover = Instance.new("Frame"); hcover.Size = UDim2.new(1, 0, 0, 12); hcover.Position = UDim2.new(0, 0, 1, -12); hcover.BackgroundColor3 = CARD; hcover.BorderSizePixel = 0; hcover.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -46, 1, 0); title.Position = UDim2.new(0, 12, 0, 0); title.BackgroundTransparency = 1
title.Text = "🏃 Obby Helper"; title.TextColor3 = WHITE; title.Font = Enum.Font.GothamBold; title.TextSize = 13; title.TextXAlignment = Enum.TextXAlignment.Left; title.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24); closeBtn.Position = UDim2.new(1, -30, 0.5, -12)
closeBtn.BackgroundColor3 = RED; closeBtn.Text = "×"; closeBtn.TextColor3 = WHITE; closeBtn.Font = Enum.Font.GothamBold; closeBtn.TextSize = 14; closeBtn.Active = true; closeBtn.BorderSizePixel = 0; closeBtn.Parent = header
local cbc = Instance.new("UICorner"); cbc.CornerRadius = UDim.new(0, 6); cbc.Parent = closeBtn
closeBtn.Activated:Connect(function() stopFly(); stopNoclip(); gui:Destroy() end)

local function makeBtn(i, text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 34); b.Position = UDim2.new(0, 8, 0, 44 + (i-1)*38)
    b.BackgroundColor3 = CARD; b.Text = text; b.TextColor3 = WHITE; b.Font = Enum.Font.GothamBold; b.TextSize = 13; b.Active = true; b.BorderSizePixel = 0; b.Parent = frame
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 8); c.Parent = b
    local s = Instance.new("UIStroke"); s.Color = RED; s.Thickness = 1; s.Transparency = 0.5; s.Parent = b
    return b
end

local speedBtn = makeBtn(1, "⚡ Speed: 16")
speedBtn.Activated:Connect(function()
    state.speedIdx = state.speedIdx % #speedLevels + 1
    speedBtn.Text = "⚡ Speed: " .. speedLevels[state.speedIdx]; applySpeed()
end)

local jumpBtn = makeBtn(2, "🦘 Jump: 50")
jumpBtn.Activated:Connect(function()
    state.jumpIdx = state.jumpIdx % #jumpLevels + 1
    jumpBtn.Text = "🦘 Jump: " .. jumpLevels[state.jumpIdx]; applyJump()
end)

local infBtn = makeBtn(3, "♾️ InfJump: OFF")
infBtn.Activated:Connect(function()
    state.infJump = not state.infJump
    infBtn.Text = "♾️ InfJump: " .. (state.infJump and "ON" or "OFF")
    infBtn.BackgroundColor3 = state.infJump and RED or CARD
end)

local noclipBtn = makeBtn(4, "👻 Noclip: OFF")
noclipBtn.Activated:Connect(function()
    state.noclip = not state.noclip
    noclipBtn.Text = "👻 Noclip: " .. (state.noclip and "ON" or "OFF")
    noclipBtn.BackgroundColor3 = state.noclip and RED or CARD
    if state.noclip then startNoclip() else stopNoclip() end
end)

local flyBtn = makeBtn(5, "🕊️ Fly: OFF")
flyBtn.Activated:Connect(function()
    state.fly = not state.fly
    flyBtn.Text = "🕊️ Fly: " .. (state.fly and "ON" or "OFF")
    flyBtn.BackgroundColor3 = state.fly and RED or CARD
    if state.fly then startFly() else stopFly() end
end)

local saveBtn = makeBtn(6, "💾 Save Pos")
saveBtn.Activated:Connect(function()
    local c = player.Character; local hrp = c and c:FindFirstChild("HumanoidRootPart"); if not hrp then return end
    state.savedPos = hrp.CFrame; saveBtn.Text = "💾 Saved ✓"
    task.delay(1, function() saveBtn.Text = "💾 Save Pos" end)
end)

local tpBtn = makeBtn(7, "📍 Teleport")
tpBtn.Activated:Connect(function()
    if not state.savedPos then return end
    local c = player.Character; local hrp = c and c:FindFirstChild("HumanoidRootPart"); if not hrp then return end
    hrp.CFrame = state.savedPos; tpBtn.Text = "📍 Done ✓"
    task.delay(1, function() tpBtn.Text = "📍 Teleport" end)
end)

player.CharacterAdded:Connect(function()
    task.wait(0.5)
    if state.speedIdx > 1 then applySpeed() end
    if state.jumpIdx > 1 then applyJump() end
    if state.fly then stopFly(); state.fly = false; flyBtn.Text = "🕊️ Fly: OFF"; flyBtn.BackgroundColor3 = CARD end
end)

print("🏃 Obby Helper loaded")