local Players = game:GetService("Players")
local Movement = {}
local active = false

function Movement.Stop()
    active = false
    local character = Players.LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid:Move(Vector3.zero, false) end
end

function Movement.RunLoop(config)
    if active then return end
    active = true

    task.spawn(function()
        local player = Players.LocalPlayer
        local index = 1
        while active do
            local character = player.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not humanoid or not root then
                task.wait(1)
                continue
            end

            local offsets = config.LoopOffsets
            if not offsets or #offsets == 0 then
                warn("[AutoEgg] Configure LoopOffsets.")
                active = false
                break
            end

            local destination = root.Position + offsets[index]
            humanoid:MoveTo(destination)
            local reached = humanoid.MoveToFinished:Wait(config.WaypointTimeout)
            if not active then break end
            index = (index % #offsets) + 1
            if not reached then task.wait(0.5) end
        end
    end)
end

return Movement
