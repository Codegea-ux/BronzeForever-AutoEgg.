-- BronzeForever-AutoEgg starter
-- Requires a Roblox Luau executor environment. Game-specific adapters are
-- intentionally not guessed; configure them before enabling collection.

local Players = game:GetService("Players")

local Config = require(script.Parent.config)
local Movement = require(script.Parent.modules.Movement)
local EggDetection = require(script.Parent.modules.EggDetection)
local NPCInteraction = require(script.Parent.modules.NPCInteraction)
local Hoverboard = require(script.Parent.modules.Hoverboard)

local player = Players.LocalPlayer
local running = false

local function getNpc()
    local node = game
    for _, name in ipairs(Config.NpcPath) do
        node = node:FindFirstChild(name)
        if not node then return nil end
    end
    return node
end

local function status(message)
    print("[AutoEgg] " .. message)
end

local function runFarm()
    while running do
        local npc = getNpc()
        if not npc then
            status("NPC path is not configured. Update config.lua.")
            task.wait(3)
            continue
        end

        local ready, reason = EggDetection.IsEggReady(npc, Config)
        if ready then
            status("Egg-ready orientation detected.")
            Movement.Stop()
            local ok, err = NPCInteraction.CollectEgg(npc, Config)
            if not ok then
                status("Collection adapter needs configuration: " .. tostring(err))
            end
            Hoverboard.Restore()
        else
            if reason then status(reason) end
            Movement.RunLoop(Config)
        end

        task.wait(Config.CheckInterval)
    end
    Movement.Stop()
    status("Stopped.")
end

-- Small on-screen control panel.
local gui = Instance.new("ScreenGui")
gui.Name = "BronzeForeverAutoEgg"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(210, 100)
frame.Position = UDim2.new(0, 20, 0.5, -50)
frame.BackgroundColor3 = Color3.fromRGB(28, 31, 38)
frame.BorderSizePixel = 0
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 32)
title.BackgroundTransparency = 1
title.Text = "Bronze Forever Auto Egg"
title.TextColor3 = Color3.new(1, 1, 1)
title.Parent = frame

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(1, -20, 0, 42)
toggle.Position = UDim2.fromOffset(10, 45)
toggle.Text = "START"
toggle.BackgroundColor3 = Color3.fromRGB(45, 145, 85)
toggle.TextColor3 = Color3.new(1, 1, 1)
toggle.Parent = frame

toggle.MouseButton1Click:Connect(function()
    running = not running
    toggle.Text = running and "STOP" or "START"
    toggle.BackgroundColor3 = running and Color3.fromRGB(170, 65, 65) or Color3.fromRGB(45, 145, 85)
    if running then task.spawn(runFarm) else Movement.Stop() end
end)

status("Loaded. Configure NPC path, facing vector, and interaction adapters before use.")
