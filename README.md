# BronzeForever-AutoEgg

A configurable **starter project** for a natural-movement Day Care egg-collection helper for Pokémon Brick Bronze: Bronze Forever.

> **Status: unverified starter/template, not a guaranteed working exploit script.**
>
> The screenshots and recording establish the visible workflow, but do not expose the game's internal NPC instance path, exact egg-ready facing vector, dialogue GUI hierarchy, or the executor APIs available in your Arceus X build. Those values must be calibrated before automation can work reliably.

## Intended workflow

1. Ride a small, normal hoverboard loop near Lagoona Day Care.
2. Check the Day Care Man's facing direction for the egg-ready orientation.
3. Stop near the NPC and click/interact with him.
4. Advance the dialogue and choose **Yes**.
5. Let the game's T3 Auto Egg-to-PC behavior store the egg.
6. Restore Hover movement mode if the interaction dismounts the character.
7. Resume the loop.

No noclip, teleporting, flying, or speed manipulation is included.

## Files

- `main.lua` — entry point and basic start/stop GUI.
- `config.lua` — calibration settings.
- `modules/Movement.lua` — normal Humanoid movement loop.
- `modules/EggDetection.lua` — configurable facing-direction check.
- `modules/NPCInteraction.lua` — executor-specific interaction adapter.
- `modules/Hoverboard.lua` — movement-mode recovery adapter.
- `docs/setup.md` — calibration instructions.

## Important

The game-specific adapters deliberately fail closed until configured. Do not paste random executor functions from untrusted scripts. Different Arceus X versions expose different APIs, and game UI internals can change.
