local Hoverboard = {}

function Hoverboard.Restore()
    -- The screenshots show a movement-mode button, but its live GUI path and
    -- input API are unknown. Configure this adapter after inspecting the UI.
    warn("[AutoEgg] Hoverboard recovery adapter is not configured.")
    return false
end

return Hoverboard
