local NPCInteraction = {}

function NPCInteraction.CollectEgg(npc, config)
    -- Deliberately not guessing fireclickdetector / VirtualInputManager /
    -- touchscreen APIs. Configure this adapter for your executor and the
    -- game's actual NPC interaction component and dialogue hierarchy.
    return false, "NPC click + dialogue adapter is not configured. See docs/setup.md."
end

return NPCInteraction
