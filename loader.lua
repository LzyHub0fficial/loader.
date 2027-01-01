-- Lzy hub loader: otomatis pilih script sesuai game
-- Discord: https://discord.gg/s8Vf4Zj78
local BloxFruitsPlaces = {
    [2753915549] = true, -- Sea 1
    [4442272183] = true, -- Sea 2
    [7449423635] = true, -- Sea 3
}
if BloxFruitsPlaces[game.PlaceId] then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./75fa33f4d17bb3e50b25ae624befa6a338d55d5e/games/blox-fruits.lua"))()
else
    loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./8cf660730dfc58cb015ee7451b90645799153c8c/main.lua"))()
end
