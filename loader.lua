-- Lzy hub loader: otomatis pilih script sesuai game
-- Discord: https://discord.gg/s8Vf4Zj78
local function isBloxFruits()
    local places = {[2753915549]=true,[4442272183]=true,[7449423635]=true}
    if places[game.PlaceId] then return true end
    local rs = game:GetService("ReplicatedStorage")
    local remotes = rs:FindFirstChild("Remotes")
    if remotes and remotes:FindFirstChild("CommF_") then return true end
    if workspace:FindFirstChild("Enemies") and rs:FindFirstChild("Remotes") then return true end
    local player = game:GetService("Players").LocalPlayer
    local data = player and player:FindFirstChild("Data")
    if data and data:FindFirstChild("Beli") and data:FindFirstChild("Level") then return true end
    return false
end
if isBloxFruits() then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./75fa33f4d17bb3e50b25ae624befa6a338d55d5e/games/blox-fruits.lua"))()
else
    loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./8cf660730dfc58cb015ee7451b90645799153c8c/main.lua"))()
end
