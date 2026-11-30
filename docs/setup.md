# Setup and calibration

This project is a starter template. The screenshots/video show the visible
workflow, but do not reveal the game's internal instance names or executor API.

## 1. NPC path

In a live, permitted inspection environment, locate the Day Care Man Model in
Workspace and replace `NpcPath` in `config.lua` with its exact child names.

## 2. Egg-ready direction

Read the NPC root part's `CFrame.LookVector` once when the NPC visibly faces the
egg-ready direction. Put that Vector3 in `EggReadyLookVector`. Repeat for a
non-ready direction to confirm the vectors are distinct. Adjust
`FacingDotThreshold` only after testing.

## 3. Loop route

Replace `LoopOffsets` with 3–5 safe offsets that stay on the public path around
the Day Care. Keep them small. This uses ordinary Humanoid `MoveTo`; it does not
teleport, noclip, or change WalkSpeed.

## 4. NPC and dialogue adapter

Inspect the actual NPC interaction component and dialogue ScreenGui. Implement
`NPCInteraction.CollectEgg` using only functions confirmed to exist in your
specific executor build. It must:
- Click/interact with the NPC.
- Wait for dialogue to appear.
- Advance through dialogue pages.
- Select Yes only when the egg prompt is visibly present.
- Stop safely if the dialogue differs or a timeout occurs.

Do not blindly click fixed screen coordinates; mobile UI scale and orientation
can change them.

## 5. Hoverboard recovery

Inspect the movement-mode button's actual ScreenGui path and implement
`Hoverboard.Restore` to cycle modes until Hover is active. Add a maximum number
of attempts and stop if the state cannot be confirmed.

## 6. Test safely

First test each adapter separately with the character stationary. Then test one
loop lap without collection. Finally test a single egg collection before
leaving the loop running.
