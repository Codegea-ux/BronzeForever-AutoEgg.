return {
    -- Set this to the exact NPC Model path after inspecting the live game.
    -- Example format only: {"Workspace", "NPCs", "DayCareMan"}
    NpcPath = {"Workspace", "REPLACE_WITH_NPC_FOLDER", "REPLACE_WITH_NPC_MODEL"},

    -- Set this to the NPC's egg-ready LookVector after measuring it in-game.
    -- Example format: Vector3.new(0, 0, -1)
    EggReadyLookVector = nil,
    FacingDotThreshold = 0.92,

    -- Natural walking loop waypoints, relative to the player's current position.
    -- Replace these with safe positions around the Day Care path.
    LoopOffsets = {
        Vector3.new(12, 0, 0),
        Vector3.new(12, 0, 12),
        Vector3.new(0, 0, 12),
        Vector3.new(0, 0, 0),
    },

    WaypointTimeout = 8,
    CheckInterval = 3,
    NpcApproachDistance = 7,

    -- GUI labels / dialogue detection still need calibration.
    DialogueNextText = {"Next", "Continue", "▶", ">"},
    DialogueAcceptText = {"Yes", "Take"},
}
