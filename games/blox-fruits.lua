-- ARC Hub apa adanya + perbaikan Auto Buy Buah Toko (tanpa panel tambahan)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Translate = {
    ["Roket-Roket"]="Rocket-Rocket", ["Putaran-Putaran"]="Spin-Spin", ["Pisau-Pisau"]="Blade-Blade",
    ["Musim Semi-Musim Semi"]="Spring-Spring", ["Bom-Bom"]="Bomb-Bomb", ["Asap-Asap"]="Smoke-Smoke",
    ["Paku-Paku"]="Spike-Spike", ["Api-Api"]="Flame-Flame", ["Es-Es"]="Ice-Ice", ["Pasir-Pasir"]="Sand-Sand",
    ["Gelap-Gelap"]="Dark-Dark", ["Berlian-Berlian"]="Diamond-Diamond", ["Cahaya-Cahaya"]="Light-Light",
    ["Karet-Karet"]="Rubber-Rubber", ["Penghalang-Penghalang"]="Barrier-Barrier", ["Hantu-Hantu"]="Ghost-Ghost",
    ["Magma-Magma"]="Magma-Magma", ["Gempa-Gempa"]="Quake-Quake", ["Buddha-Buddha"]="Buddha-Buddha",
    ["Cinta-Cinta"]="Love-Love", ["Laba-laba-Laba-laba"]="Spider-Spider", ["Suara-Suara"]="Sound-Sound",
    ["Phoenix-Phoenix"]="Phoenix-Phoenix", ["Portal-Portal"]="Portal-Portal", ["Petir-Petir"]="Rumble-Rumble",
    ["Rasa Sakit-Rasa Sakit"]="Pain-Pain", ["Penciptaan-Penciptaan"]="Creation-Creation",
    ["Badai Salju-Badai Salju"]="Blizzard-Blizzard", ["Gravitasi-Gravitasi"]="Gravity-Gravity",
    ["Mammoth-Mammoth"]="Mammoth-Mammoth", ["T-Rex-T-Rex"]="T-Rex-T-Rex", ["Mimpi-Mimpi"]="Dough-Dough",
    ["Bayangan-Bayangan"]="Shadow-Shadow", ["Racun-Racun"]="Venom-Venom", ["Kontrol-Kontrol"]="Control-Control",
    ["Gas-Gas"]="Gas-Gas", ["Semangat-Semangat"]="Spirit-Spirit", ["Macan-Macan"]="Tiger-Tiger",
    ["Yeti-Yeti"]="Yeti-Yeti", ["Kitsune-Kitsune"]="Kitsune-Kitsune", ["Naga-Naga"]="Dragon-Dragon",
}
local function findLabel(text)
    local roots = {}
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if pg then table.insert(roots, pg) end
    for _, root in ipairs(roots) do
        for _, obj in ipairs(root:GetDescendants()) do
            if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and obj.Text == text then
                return obj
            end
        end
    end
end
local function selectedFruit()
    local label = findLabel("Pilih Buah Toko")
    if not label or not label.Parent then return nil end
    for _, obj in ipairs(label.Parent:GetDescendants()) do
        if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and obj ~= label and obj.Text ~= "" and obj.Text ~= "⌄" then
            return Translate[obj.Text] or obj.Text
        end
    end
end
local function toggleOn()
    local label = findLabel("Auto Buy Buah Toko")
    if not label or not label.Parent then return false end
    -- Toggle ON: knob/frame berwarna hijau atau knob di sisi kanan.
    for _, obj in ipairs(label.Parent:GetDescendants()) do
        if obj:IsA("Frame") or obj:IsA("TextButton") or obj:IsA("ImageLabel") then
            local c = obj.BackgroundColor3
            if c.G > 0.55 and c.G > c.R + 0.15 and c.G > c.B + 0.15 then return true end
        end
    end
    return false
end
task.spawn(function()
    local lastBuy = 0
    while true do
        task.wait(3)
        local ok, on = pcall(toggleOn)
        if ok and on and os.clock() - lastBuy >= 10 then
            local fruit = selectedFruit()
            local remotes = ReplicatedStorage:FindFirstChild("Remotes")
            local remote = remotes and remotes:FindFirstChild("CommF_")
            if fruit and remote then
                lastBuy = os.clock()
                pcall(function() remote:InvokeServer("BuyFruit", fruit) end)
            end
        end
    end
end)

-- Rename ARC Hub -> Lzy hub + Discord Lou
task.spawn(function()
    local discord = "https://discord.gg/s8Vf4Zj78"
    while true do
        task.wait(1)
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if pg then
            for _, obj in ipairs(pg:GetDescendants()) do
                if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                    local t = obj.Text
                    if t and t ~= "" then
                        local nt = t:gsub("ARC Hub", "Lzy hub"):gsub("ARC HUB", "Lzy hub"):gsub("Arcylic", "Lzy hub"):gsub("arcylic", "Lzy hub")
                        nt = nt:gsub("https://discord%.gg/[%w%-_]+", discord):gsub("discord%.gg/[%w%-_]+", "discord.gg/s8Vf4Zj78")
                        if nt ~= t then obj.Text = nt end
                    end
                end
            end
        end
    end
end)

loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./7cb5e39a03809063d1c140989bad62ced93eb5f8/games/blox-fruits.lua"))()
