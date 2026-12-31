# Lzy Hub

Complete original loader UI: key gate, home menu, game list with search,
current-game detection, Auto Execute (24 hours), Settings, What's New,
toast notifications, draggable window, and automatic scaling.

Scripts included:

- **Chop Tree and Grow an Egg** — original Lzy Hub script in `games/chop-tree.lua`
  (sidebar UI, Auto Chop, Auto Collect Fruit/Eggs, ESP, WalkSpeed/JumpPower,
  Anti-AFK, FPS Boost).
- **Lzy Hub Script** — loaded from the owner's `muhawalrajab-glitch/Lzu-hub`
  repository (`lzyhub.txt`); it may ask for its own key.

Keys: `Lzy-1945` (Lifetime) and `TEST123` (10 Hour, via Get Key).
These are local checks only; use a server/API for a real paid product.

The **Get Key via Discord** button is a placeholder: `DiscordLink` in the
CONFIG section of `main.lua` is intentionally empty until the owner's own
Discord get-key place is ready. Paste the invite link there to enable it.

## How to run

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua"))()
```

Toggle the loader with RightShift. The Chop Tree UI toggles with RightControl.
