# Lzy Hub

Compact loader rebuilt from scratch: Home -> Choose Game with slide
transition, current-game detection (matching rows first, marked
CURRENT GAME), Auto Execute for 24 hours with a cancel banner and
remaining-time pill, execute status on each game row, toasts,
draggable window, automatic scaling, RightShift toggle.

No key system for now and no Discord get-key link. A key system can
be added later in front of the Home page.

Scripts included:

- **Chop Tree and Grow an Egg** — original Lzy Hub script in
  `games/chop-tree.lua`.
- **Lzy Hub Script** — loaded from the owner's
  `muhawalrajab-glitch/Lzu-hub` repository (`lzyhub.txt`); it may ask
  for its own key.

## How to run

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua"))()
```
