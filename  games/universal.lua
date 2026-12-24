-- Universal Player Enhancer — Red/Black/White
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local WHITE = Color3.fromRGB(255, 255, 255)

if playerGui:FindFirstChild("TRLUniversal") then playerGui.TRLUniversal:Destroy() end

local state = { infJump = false, antiAfk = false, esp = false, fly = false,
    flyBV = nil, flyConn = nil, espHighlights = {}, antiAfkConn = nil }

local function getHum() return player.Character and player.Character:FindFirstChildOfClass("Humanoid") end

UIS.JumpRequest:Connect(function()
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

Players.PlayerAdded:Connect(function() task.wait(1); if state.esp then applyEsp() end end)
Players.PlayerRemoving:Connect(function(p)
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

local gui = Instance.new("ScreenGui")
gui.Name = "TRLUniversal"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 999999; gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 230, 0, 340); frame.Position = UDim2.new(0.5, -115, 0.5, -170)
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
title.Text = "⚡ Universal"; title.TextColor3 = WHITE; title.Font = Enum.Font.GothamBold; title.TextSize = 13; title.TextXAlignment = Enum.TextXAlignment.Left; title.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24); closeBtn.Position = UDim2.new(1, -30, 0.5, -12)
closeBtn.BackgroundColor3 = RED; closeBtn.Text = "×"; closeBtn.TextColor3 = WHITE; closeBtn.Font = Enum.Font.GothamBold; closeBtn.TextSize = 14; closeBtn.Active = true; closeBtn.BorderSizePixel = 0; closeBtn.Parent = header
local cbc = Instance.new("UICorner"); cbc.CornerRadius = UDim.new(0, 6); cbc.Parent = closeBtn
closeBtn.Activated:Connect(function() stopFly(); stopAntiAfk(); clearEsp(); gui:Destroy() end)

local function makeBtn(i, text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 34); b.Position = UDim2.new(0, 8, 0, 44 + (i-1)*38)
    b.BackgroundColor3 = CARD; b.Text = text; b.TextColor3 = WHITE; b.Font = Enum.Font.GothamBold; b.TextSize = 13; b.Active = true; b.BorderSizePixel = 0; b.Parent = frame
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 8); c.Parent = b
    local s = Instance.new("UIStroke"); s.Color = RED; s.Thickness = 1; s.Transparency = 0.5; s.Parent = b
    return b
end

local speedBtn = makeBtn(1, "⚡ Speed: 16")
local speeds = {16, 32, 64, 100, 150, 200}; local sIdx = 1
speedBtn.Activated:Connect(function()
    sIdx = sIdx % #speeds + 1; local h = getHum()
    if h then h.WalkSpeed = speeds[sIdx] end
    speedBtn.Text = "⚡ Speed: " .. speeds[sIdx]
end)

local jumpBtn = makeBtn(2, "🦘 Jump: 50")
local jumps = {50, 100, 150, 200, 300}; local jIdx = 1
jumpBtn.Activated:Connect(function()
    jIdx = jIdx % #jumps + 1; local h = getHum()
    if h then h.UseJumpPower = true; h.JumpPower = jumps[jIdx] end
    jumpBtn.Text = "🦘 Jump: " .. jumps[jIdx]
end)

local infBtn = makeBtn(3, "♾️ InfJump: OFF")
infBtn.Activated:Connect(function()
    state.infJump = not state.infJump
    infBtn.Text = "♾️ InfJump: " .. (state.infJump and "ON" or "OFF")
    infBtn.BackgroundColor3 = state.infJump and RED or CARD
end)

local flyBtn = makeBtn(4, "🕊️ Fly: OFF")
flyBtn.Activated:Connect(function()
    state.fly = not state.fly
    flyBtn.Text = "🕊️ Fly: " .. (state.fly and "ON" or "OFF")
    flyBtn.BackgroundColor3 = state.fly and RED or CARD
    if state.fly then startFly() else stopFly() end
end)

local espBtn = makeBtn(5, "👁️ ESP: OFF")
espBtn.Activated:Connect(function()
    state.esp = not state.esp
    espBtn.Text = "👁️ ESP: " .. (state.esp and "ON" or "OFF")
    espBtn.BackgroundColor3 = state.esp and RED or CARD
    applyEsp()
end)

local afkBtn = makeBtn(6, "💤 Anti-AFK: OFF")
afkBtn.Activated:Connect(function()
    state.antiAfk = not state.antiAfk
    afkBtn.Text = "💤 Anti-AFK: " .. (state.antiAfk and "ON" or "OFF")
    afkBtn.BackgroundColor3 = state.antiAfk and RED or CARD
    if state.antiAfk then startAntiAfk() else stopAntiAfk() end
end)

local tpBtn = makeBtn(7, "🎯 TP to Nearest")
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

print("⚡ Universal loaded")