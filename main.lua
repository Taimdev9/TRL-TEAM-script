-- TRL TEAM script™ — Auto Piano v2.0
-- https://github.com/YOUR_USERNAME/TRL-Team-AutoPiano

local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

-- ... (حط باقي السكربت هنا كما هو)