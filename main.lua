-- Lzy hub loader with key system
local KEY = "Lzy-1945"
local KEY_FILE = "lzyhub_key.txt"
local SCRIPT_URL = "https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/games/chop-tree.lua?v=10"

local function runScript()
	local ok, source = pcall(function()
		return game:HttpGet(SCRIPT_URL)
	end)
	if not ok or not source then
		warn("[Lzy hub] Failed to download script.")
		return false
	end
	local chunk, err = loadstring(source)
	if not chunk then
		warn("[Lzy hub] Script error: " .. tostring(err))
		return false
	end
	chunk()
	return true
end

local function savedKey()
	if typeof(readfile) == "function" and typeof(isfile) == "function" then
		local ok, exists = pcall(isfile, KEY_FILE)
		if ok and exists then
			local okRead, content = pcall(readfile, KEY_FILE)
			if okRead and content then
				return string.gsub(content, "%s+", "")
			end
		end
	end
	return nil
end

if savedKey() == KEY then
	runScript()
	return
end

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local parent = nil
pcall(function()
	parent = gethui and gethui() or nil
end)
if not parent then
	parent = player:WaitForChild("PlayerGui")
end
for _, old in ipairs(parent:GetChildren()) do
	if old.Name == "LzyHubKey" then
		old:Destroy()
	end
end

local gui = Instance.new("ScreenGui")
gui.Name = "LzyHubKey"
gui.ResetOnSpawn = false
gui.Parent = parent

local function corner(instance, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = instance
end

local window = Instance.new("Frame")
window.Name = "Window"
window.Size = UDim2.new(0, 380, 0, 300)
window.Position = UDim2.new(0.5, -190, 0.5, -150)
window.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
window.BorderSizePixel = 0
window.Active = true
window.Draggable = true
window.Parent = gui
corner(window, 14)
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(52, 52, 63)
stroke.Parent = window

local logo = Instance.new("TextLabel")
logo.Size = UDim2.new(0, 44, 0, 44)
logo.Position = UDim2.new(0.5, -22, 0, 22)
logo.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
logo.Text = "LZ"
logo.TextColor3 = Color3.fromRGB(255, 255, 255)
logo.Font = Enum.Font.GothamBlack
logo.TextSize = 16
logo.Parent = window
corner(logo, 12)
local logoStroke = Instance.new("UIStroke")
logoStroke.Color = Color3.fromRGB(124, 92, 255)
logoStroke.Parent = logo

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 30)
title.Position = UDim2.new(0, 20, 0, 76)
title.BackgroundTransparency = 1
title.Text = "Lzy hub"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.Parent = window

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -40, 0, 22)
subtitle.Position = UDim2.new(0, 20, 0, 106)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Enter your key to continue"
subtitle.TextColor3 = Color3.fromRGB(158, 158, 172)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 13
subtitle.Parent = window

local input = Instance.new("TextBox")
input.Size = UDim2.new(1, -48, 0, 44)
input.Position = UDim2.new(0, 24, 0, 140)
input.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
input.PlaceholderText = "Enter key here..."
input.Text = ""
input.TextColor3 = Color3.fromRGB(255, 255, 255)
input.PlaceholderColor3 = Color3.fromRGB(120, 120, 135)
input.Font = Enum.Font.Gotham
input.TextSize = 14
input.ClearTextOnFocus = false
input.Parent = window
corner(input, 10)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -48, 0, 20)
status.Position = UDim2.new(0, 24, 0, 188)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = Color3.fromRGB(255, 107, 107)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = window

local check = Instance.new("TextButton")
check.Size = UDim2.new(1, -48, 0, 46)
check.Position = UDim2.new(0, 24, 0, 216)
check.BackgroundColor3 = Color3.fromRGB(124, 92, 255)
check.Text = "Check Key"
check.TextColor3 = Color3.fromRGB(255, 255, 255)
check.Font = Enum.Font.GothamBold
check.TextSize = 15
check.AutoButtonColor = true
check.Parent = window
corner(check, 10)

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 30, 0, 30)
close.Position = UDim2.new(1, -40, 0, 10)
close.BackgroundTransparency = 1
close.Text = "X"
close.TextColor3 = Color3.fromRGB(158, 158, 172)
close.Font = Enum.Font.GothamBold
close.TextSize = 14
close.Parent = window
close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

check.MouseButton1Click:Connect(function()
	local entered = string.gsub(input.Text, "%s+", "")
	if entered == KEY then
		status.TextColor3 = Color3.fromRGB(80, 220, 140)
		status.Text = "Key accepted. Loading..."
		if typeof(writefile) == "function" then
			pcall(writefile, KEY_FILE, KEY)
		end
		task.wait(0.4)
		gui:Destroy()
		runScript()
	else
		status.TextColor3 = Color3.fromRGB(255, 107, 107)
		status.Text = "Invalid key. Please try again."
	end
end)
