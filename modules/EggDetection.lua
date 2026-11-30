local EggDetection = {}

function EggDetection.IsEggReady(npc, config)
    if not config.EggReadyLookVector then
        return false, "Set EggReadyLookVector in config.lua before enabling detection."
    end

    local root = npc and (npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart)
    if not root then
        return false, "NPC root part not found."
    end

    local target = config.EggReadyLookVector.Unit
    local facing = root.CFrame.LookVector.Unit
    local dot = facing:Dot(target)

    return dot >= (config.FacingDotThreshold or 0.92)
end

return EggDetection
