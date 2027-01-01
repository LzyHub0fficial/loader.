-- Lzy hub Blox Fruits
-- Script utama Arcylic dijalankan apa adanya, lalu ditambah perbaikan Auto Beli Buah.
local okMain, errMain = pcall(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./93c5c5e51358255d8d7f4b347c6b1dd36e955f14/games/blox-fruits.lua"))()
end)
if not okMain then warn("[Lzy] Script utama gagal: " .. tostring(errMain)) end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer
local AutoBuy = false
local AutoStore = true
local Status = "Auto Beli Buah: OFF"

local function CommF()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    return remotes and remotes:FindFirstChild("CommF_")
end
local function Money()
    local data = LocalPlayer:FindFirstChild("Data")
    local beli = data and data:FindFirstChild("Beli")
    return beli and beli.Value or 0
end
local function StoreFruits()
    if not AutoStore then return end
    local remote = CommF()
    if not remote then return end
    local containers = {LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack")}
    for _, container in ipairs(containers) do
        if container then
            for _, tool in ipairs(container:GetChildren()) do
                if tool:IsA("Tool") and tool:FindFirstChild("Fruit") then
                    local name = tool:GetAttribute("OriginalName") or tool.Name
                    pcall(function() remote:InvokeServer("StoreFruit", name, tool) end)
                end
            end
        end
    end
end
local function BuyRandomFruit()
    local remote = CommF()
    if not remote then Status = "Remote CommF_ tidak ketemu" return end
    if Money() < 250000 then
        Status = "Beli kurang: " .. tostring(Money()) .. " (butuh 250.000)"
        return
    end
    Status = "Beli buah random..."
    local ok, result = pcall(function()
        return remote:InvokeServer("Cousin", "Buy")
    end)
    if ok then
        Status = "Hasil beli: " .. tostring(result)
        task.wait(1)
        StoreFruits()
    else
        Status = "Gagal beli: " .. tostring(result)
    end
end

task.spawn(function()
    while true do
        task.wait(5)
        if AutoBuy then
            BuyRandomFruit()
            -- Cooldown gacha buah memang lama; cek lagi berkala tanpa spam remote.
            task.wait(55)
        end
    end
end)

local parent = LocalPlayer:WaitForChild("PlayerGui")
local old = parent:FindFirstChild("LzyAutoBuyFruit")
if old then old:Destroy() end
local Gui = Instance.new("ScreenGui")
Gui.Name = "LzyAutoBuyFruit"
Gui.ResetOnSpawn = false
Gui.Parent = parent

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 260, 0, 132)
Frame.Position = UDim2.new(0, 16, 0, 180)
Frame.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Parent = Gui
local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 10) corner.Parent = Frame
local stroke = Instance.new("UIStroke") stroke.Color = Color3.fromRGB(45,45,55) stroke.Parent = Frame

local function label(text, y, size, bold, color)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Size = UDim2.new(1, -20, 0, 24)
    l.Position = UDim2.new(0, 10, 0, y)
    l.Text = text
    l.TextSize = size or 13
    l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    l.TextColor3 = color or Color3.fromRGB(235,235,240)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextWrapped = true
    l.Parent = Frame
    return l
end
label("Lzy hub — Auto Beli Buah", 8, 15, true)
local StatusLabel = label(Status, 86, 11, false, Color3.fromRGB(170,255,190))
StatusLabel.Size = UDim2.new(1, -20, 0, 38)

local function button(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -20, 0, 34)
    b.Position = UDim2.new(0, 10, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(22,22,28)
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Parent = Frame
    local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 8) c.Parent = b
    b.MouseButton1Click:Connect(callback)
    return b
end
local ToggleBtn
ToggleBtn = button("Auto Beli Buah: OFF", 38, function()
    AutoBuy = not AutoBuy
    ToggleBtn.Text = "Auto Beli Buah: " .. (AutoBuy and "ON" or "OFF")
    Status = AutoBuy and "Auto Beli Buah: ON" or "Auto Beli Buah: OFF"
    if AutoBuy then task.spawn(BuyRandomFruit) end
end)
task.spawn(function()
    while Gui.Parent do
        StatusLabel.Text = Status
        task.wait(0.5)
    end
end)
