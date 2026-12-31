--[[
	Lzy Hub — Loader
	Original loader UI: key gate, home menu, game list, current-game
	detection, Auto Execute (24 hours), Settings, What's New, toasts,
	draggable window, automatic scaling, RightShift toggle.

	Keys (local check only — anyone reading this file can see them):
	  Lzy-1945  = Lifetime
	  TEST123   = 10 Hour (Get Key)
	For a real paid product, verify keys through your own server/API.
]]

-- ============================== CONFIG ==============================

local Config = {
	LoaderName = "Lzy Hub",
	Subtitle = "Free Script Loader",
	ToggleKey = Enum.KeyCode.RightShift,
	Accent = Color3.fromRGB(124, 92, 255),
	LoaderUrl = "https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua",
	-- Discord get-key link. Leave empty until your own get-key place is ready,
	-- then paste your invite here, e.g. "https://discord.gg/yourinvite".
	DiscordLink = "",
	ShowWhatsNew = true,
	WhatsNew = {
		"Complete loader: key gate, home menu, and game list.",
		"Auto Execute for 24 hours with queue on teleport.",
		"Current-game detection, Settings, and tier badge.",
	},
	Games = {
		{
			Name = "Chop Tree and Grow an Egg",
			Description = "Lzy Hub original: Auto Chop, Collect Fruit/Eggs, ESP.",
			Badge = "FREE",
			Initial = "CT",
			Urls = {
				"https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/games/chop-tree.lua",
			},
		},
		{
			Name = "Lzy Hub Script",
			Description = "From your Lzu-hub repo. May ask for its own key.",
			Badge = "PREMIUM",
			Initial = "LZ",
			Urls = {
				"https://raw.githubusercontent.com/muhawalrajab-glitch/Lzu-hub/main/lzyhub.txt",
				"https://cdn.jsdelivr.net/gh/muhawalrajab-glitch/Lzu-hub@main/lzyhub.txt",
				"https://raw.githack.com/muhawalrajab-glitch/Lzu-hub/main/lzyhub.txt",
			},
		},
	},
}

local LIFETIME_KEY = "Lzy-1945"
local TIMED_KEY = "TEST123"
local TIMED_KEY_SECONDS = 10 * 60 * 60
local KEY_FILE = "lzyhub_key.txt"
local AUTOEXEC_FILE = "lzyhub_autoexec.json"
local AUTOEXEC_SECONDS = 24 * 60 * 60

-- ============================== SERVICES ==============================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")

if not game:IsLoaded() then
	game.Loaded:Wait()
end
local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	task.wait(0.1)
	LocalPlayer = Players.LocalPlayer
end

local Theme = {
	Background = Color3.fromRGB(16, 16, 20),
	Panel = Color3.fromRGB(24, 24, 30),
	Card = Color3.fromRGB(32, 32, 40),
	CardHover = Color3.fromRGB(42, 42, 52),
	Border = Color3.fromRGB(52, 52, 64),
	Text = Color3.fromRGB(242, 242, 247),
	Muted = Color3.fromRGB(158, 158, 172),
	Accent = Config.Accent,
	Success = Color3.fromRGB(80, 220, 140),
	Error = Color3.fromRGB(255, 107, 107),
	Gold = Color3.fromRGB(255, 196, 64),
}

local state = {
	tier = "Free",
	unlocked = false,
	busy = false,
	uiScaleFactor = 1,
	autoGame = nil,
}

-- ============================== FILE HELPERS ==============================

local function hasFileApi()
	return typeof(readfile) == "function" and typeof(writefile) == "function"
end

local function readSavedKey()
	if not hasFileApi() then
		return nil, nil
	end
	if typeof(isfile) == "function" then
		local ok, exists = pcall(isfile, KEY_FILE)
		if not ok or not exists then
			return nil, nil
		end
	end
	local ok, content = pcall(readfile, KEY_FILE)
	if not ok or type(content) ~= "string" then
		return nil, nil
	end
	local key, stamp = string.match(content, "^%s*([^|%s]+)|?(%d*)")
	return key, tonumber(stamp)
end

local function tierForKey(key, stamp)
	if key == LIFETIME_KEY then
		return "Lifetime"
	end
	if key == TIMED_KEY and stamp and os.time() - stamp < TIMED_KEY_SECONDS then
		return "10 Hour"
	end
	return nil
end

local function saveKey(key)
	if hasFileApi() then
		pcall(writefile, KEY_FILE, key .. "|" .. tostring(os.time()))
	end
end

local function clearSavedKey()
	if typeof(delfile) == "function" then
		pcall(delfile, KEY_FILE)
	end
end

local function loaderSnippet()
	return 'loadstring(game:HttpGet("' .. Config.LoaderUrl .. '"))()'
end

local function readAutoExecute()
	if not hasFileApi() then
		return nil
	end
	local ok, content = pcall(readfile, AUTOEXEC_FILE)
	if not ok or type(content) ~= "string" or content == "" then
		return nil
	end
	local okJson, data = pcall(function()
		return HttpService:JSONDecode(content)
	end)
	if not okJson or type(data) ~= "table" or not data.gameName or not data.expiresAt then
		return nil
	end
	if os.time() >= data.expiresAt then
		if typeof(delfile) == "function" then
			pcall(delfile, AUTOEXEC_FILE)
		end
		return nil
	end
	return data
end

local function setAutoExecute(gameName)
	if not gameName then
		state.autoGame = nil
		if typeof(delfile) == "function" then
			pcall(delfile, AUTOEXEC_FILE)
			pcall(delfile, "autoexec/lzyhub_loader.lua")
			pcall(delfile, "autoexecute/lzyhub_loader.lua")
		end
		return true
	end
	if not hasFileApi() then
		return false
	end
	local data = {
		gameName = gameName,
		enabledAt = os.time(),
		expiresAt = os.time() + AUTOEXEC_SECONDS,
		durationHours = 24,
	}
	local ok = pcall(writefile, AUTOEXEC_FILE, HttpService:JSONEncode(data))
	pcall(writefile, "autoexec/lzyhub_loader.lua", loaderSnippet())
	pcall(writefile, "autoexecute/lzyhub_loader.lua", loaderSnippet())
	local queue = queue_on_teleport or queueonteleport
		or (syn and syn.queue_on_teleport)
		or (fluxus and fluxus.queue_on_teleport)
	if typeof(queue) == "function" then
		pcall(queue, loaderSnippet())
	end
	if ok then
		state.autoGame = gameName
	end
	return ok
end

-- ============================== GUI HELPERS ==============================

local function getGuiParent()
	if typeof(gethui) == "function" then
		local ok, result = pcall(gethui)
		if ok and result then
			return result
		end
	end
	local ok, coreGui = pcall(function()
		return game:GetService("CoreGui")
	end)
	if ok and coreGui then
		return coreGui
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local function create(className, properties, parent)
	local instance = Instance.new(className)
	for property, value in pairs(properties or {}) do
		instance[property] = value
	end
	if parent then
		instance.Parent = parent
	end
	return instance
end

local function corner(parent, radius)
	return create("UICorner", { CornerRadius = UDim.new(0, radius or 8) }, parent)
end

local function stroke(parent, color, transparency)
	return create("UIStroke", {
		Color = color or Theme.Border,
		Thickness = 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, parent)
end

local function label(parent, text, size, position, textSize, bold, color, align)
	return create("TextLabel", {
		Size = size,
		Position = position,
		BackgroundTransparency = 1,
		Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
		Text = text,
		TextColor3 = color or Theme.Text,
		TextSize = textSize or 13,
		TextWrapped = true,
		TextXAlignment = align or Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
	}, parent)
end

local function button(parent, text, size, position, bg, textSize)
	local btn = create("TextButton", {
		Size = size,
		Position = position,
		BackgroundColor3 = bg or Theme.Card,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = Theme.Text,
		TextSize = textSize or 13,
	}, parent)
	corner(btn, 10)
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {
			BackgroundColor3 = bg == Theme.Accent and Color3.fromRGB(140, 108, 255) or Theme.CardHover,
		}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {
			BackgroundColor3 = bg or Theme.Card,
		}):Play()
	end)
	return btn
end

-- ============================== GUI ROOT ==============================

local guiParent = getGuiParent()
for _, parent in ipairs({ guiParent, LocalPlayer:FindFirstChildOfClass("PlayerGui") }) do
	if parent then
		for _, old in ipairs(parent:GetChildren()) do
			if old.Name == "LzyHubLoader" or old.Name == "LzyHubKey" or old.Name == "LoaderUI" then
				pcall(function()
					old:Destroy()
				end)
			end
		end
	end
end

local screenGui = create("ScreenGui", {
	Name = "LzyHubLoader",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 1000,
}, guiParent)

local WINDOW_W, WINDOW_H = 460, 560
local window = create("Frame", {
	Name = "Window",
	Active = true,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(WINDOW_W, WINDOW_H),
	BackgroundColor3 = Theme.Background,
	BorderSizePixel = 0,
	ClipsDescendants = true,
}, screenGui)
corner(window, 14)
stroke(window)

local uiScale = create("UIScale", { Parent = window })
local function fitScale()
	local camera = workspace.CurrentCamera
	local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
	local scale = math.min((viewport.X - 16) / WINDOW_W, (viewport.Y - 16) / WINDOW_H)
	if UserInputService.TouchEnabled then
		scale = scale * 0.92
	end
	uiScale.Scale = math.clamp(scale, 0.34, 1) * state.uiScaleFactor
end
fitScale()
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	fitScale()
	local camera = workspace.CurrentCamera
	if camera then
		camera:GetPropertyChangedSignal("ViewportSize"):Connect(fitScale)
	end
end)
if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitScale)
end

-- Toasts
local toastHolder = create("Frame", {
	Name = "Toasts",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -14, 1, -14),
	Size = UDim2.new(0, 290, 0, 0),
	AutomaticSize = Enum.AutomaticSize.Y,
	BackgroundTransparency = 1,
}, screenGui)
create("UIListLayout", {
	Parent = toastHolder,
	Padding = UDim.new(0, 8),
	VerticalAlignment = Enum.VerticalAlignment.Bottom,
	HorizontalAlignment = Enum.HorizontalAlignment.Right,
	SortOrder = Enum.SortOrder.LayoutOrder,
})
local toastCount = 0
local function toast(title, message, isError)
	toastCount = toastCount + 1
	local frame = create("Frame", {
		LayoutOrder = toastCount,
		Size = UDim2.new(1, 0, 0, 56),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
	}, toastHolder)
	corner(frame, 10)
	stroke(frame, isError and Theme.Error or Theme.Accent, 0.25)
	label(frame, title, UDim2.new(1, -24, 0, 18), UDim2.new(0, 12, 0, 7), 13, true)
	label(frame, message, UDim2.new(1, -24, 0, 24), UDim2.new(0, 12, 0, 26), 12, false, Theme.Muted)
	task.delay(4, function()
		if frame.Parent then
			frame:Destroy()
		end
	end)
end

-- Top bar
local topBar = create("Frame", {
	Name = "TopBar",
	Active = true,
	Size = UDim2.new(1, 0, 0, 62),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
}, window)
corner(topBar, 14)
create("Frame", {
	Size = UDim2.new(1, 0, 0, 14),
	Position = UDim2.new(0, 0, 1, -14),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
}, topBar)

local backButton = button(topBar, "<", UDim2.fromOffset(30, 30), UDim2.new(0, 12, 0.5, -15), Theme.Card, 15)
backButton.Visible = false
local logo = label(topBar, "LZ", UDim2.fromOffset(40, 40), UDim2.new(0, 14, 0.5, -20), 15, true, Theme.Text, Enum.TextXAlignment.Center)
logo.BackgroundTransparency = 0
logo.BackgroundColor3 = Theme.Card
logo.Font = Enum.Font.GothamBlack
corner(logo, 11)
stroke(logo, Theme.Accent)
local titleLabel = label(topBar, Config.LoaderName, UDim2.new(1, -190, 0, 20), UDim2.new(0, 64, 0, 12), 16, true)
local subtitleLabel = label(topBar, Config.Subtitle, UDim2.new(1, -190, 0, 16), UDim2.new(0, 64, 0, 33), 12, false, Theme.Muted)
local tierBadge = label(topBar, "Free", UDim2.fromOffset(74, 24), UDim2.new(1, -150, 0.5, -12), 11, true, Theme.Gold, Enum.TextXAlignment.Center)
tierBadge.BackgroundTransparency = 0
tierBadge.BackgroundColor3 = Theme.Card
corner(tierBadge, 12)
stroke(tierBadge, Theme.Border)
local minimizeButton = button(topBar, "-", UDim2.fromOffset(30, 30), UDim2.new(1, -70, 0.5, -15), Theme.Card, 16)
local closeButton = button(topBar, "x", UDim2.fromOffset(30, 30), UDim2.new(1, -36, 0.5, -15), Theme.Card, 14)
closeButton.TextColor3 = Theme.Error

-- Dragging
do
	local dragging, dragStart, windowStart = false, nil, nil
	topBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			windowStart = window.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			window.Position = UDim2.new(
				windowStart.X.Scale, windowStart.X.Offset + delta.X,
				windowStart.Y.Scale, windowStart.Y.Offset + delta.Y
			)
		end
	end)
end

local content = create("Frame", {
	Name = "Content",
	Position = UDim2.new(0, 0, 0, 62),
	Size = UDim2.new(1, 0, 1, -62),
	BackgroundTransparency = 1,
	ClipsDescendants = true,
}, window)

local pages = {}
local function makePage(name)
	local page = create("Frame", {
		Name = name,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
	}, content)
	pages[name] = page
	return page
end
local keyPage = makePage("Key")
local homePage = makePage("Home")
local gamesPage = makePage("Games")
local settingsPage = makePage("Settings")

local currentPage = "Key"
local subtitles = {
	Key = "Enter your key to continue",
	Home = Config.Subtitle,
	Games = "Choose a game",
	Settings = "Settings",
}
local function showPage(name)
	currentPage = name
	for pageName, page in pairs(pages) do
		page.Visible = pageName == name
	end
	backButton.Visible = name == "Games" or name == "Settings"
	local offsetX = backButton.Visible and 94 or 64
	logo.Position = UDim2.new(0, backButton.Visible and 48 or 14, 0.5, -20)
	titleLabel.Position = UDim2.new(0, offsetX, 0, 12)
	subtitleLabel.Position = UDim2.new(0, offsetX, 0, 33)
	subtitleLabel.Text = subtitles[name] or Config.Subtitle
	tierBadge.Text = state.tier
end
backButton.MouseButton1Click:Connect(function()
	showPage("Home")
end)
minimizeButton.MouseButton1Click:Connect(function()
	window.Visible = false
	toast("Lzy Hub", "Press RightShift to show the loader again.")
end)
closeButton.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)
UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Config.ToggleKey then
		window.Visible = not window.Visible
	end
end)

-- ============================== EXECUTE ==============================

local function findGame(name)
	for _, entry in ipairs(Config.Games) do
		if entry.Name == name then
			return entry
		end
	end
	return nil
end

local function executeGame(entry)
	if state.busy then
		return
	end
	if not state.unlocked then
		showPage("Key")
		toast("Lzy Hub", "Enter your key first.", true)
		return
	end
	state.busy = true
	toast("Lzy Hub", "Loading " .. entry.Name .. "...")
	if typeof(getgenv) == "function" then
		pcall(function()
			getgenv().LZY_KEY_TIER = state.tier
		end)
	end
	local source, lastError = nil, nil
	for _, url in ipairs(entry.Urls) do
		local ok, body = pcall(function()
			return game:HttpGet(url .. "?t=" .. tostring(os.time()), true)
		end)
		if ok and type(body) == "string" and #body > 200 then
			source = body
			break
		end
		lastError = body
	end
	if not source then
		state.busy = false
		warn("[Lzy Hub] Download failed: " .. tostring(lastError))
		toast("Lzy Hub", "Failed to download script. Check your connection.", true)
		return
	end
	local chunk, compileError = loadstring(source, "LzyHub")
	if not chunk then
		state.busy = false
		warn("[Lzy Hub] Compile error: " .. tostring(compileError))
		toast("Lzy Hub", "Script is corrupt. Try running it again.", true)
		return
	end
	local ok, runError = pcall(chunk)
	state.busy = false
	if not ok then
		warn("[Lzy Hub] Runtime error: " .. tostring(runError))
		toast("Lzy Hub", "Script error. Check the console (F9).", true)
		return
	end
	window.Visible = false
	toast("Lzy Hub", entry.Name .. " executed. RightShift shows the loader.")
end

-- ============================== KEY PAGE ==============================

label(keyPage, "Welcome to Lzy Hub", UDim2.new(1, -48, 0, 30), UDim2.new(0, 24, 0, 36), 20, true, Theme.Text, Enum.TextXAlignment.Center)
label(keyPage, "Enter your key to unlock the loader.", UDim2.new(1, -48, 0, 22), UDim2.new(0, 24, 0, 68), 13, false, Theme.Muted, Enum.TextXAlignment.Center)
local keyInput = create("TextBox", {
	Size = UDim2.new(1, -48, 0, 46),
	Position = UDim2.new(0, 24, 0, 116),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	PlaceholderText = "Enter key here...",
	Text = "",
	TextColor3 = Theme.Text,
	PlaceholderColor3 = Theme.Muted,
	Font = Enum.Font.Gotham,
	TextSize = 14,
	ClearTextOnFocus = false,
}, keyPage)
corner(keyInput, 10)
stroke(keyInput)
local keyStatus = label(keyPage, "", UDim2.new(1, -48, 0, 22), UDim2.new(0, 24, 0, 168), 12, false, Theme.Error, Enum.TextXAlignment.Center)
local checkKeyButton = button(keyPage, "Check Key", UDim2.new(1, -48, 0, 48), UDim2.new(0, 24, 0, 198), Theme.Accent, 15)
local getKeyButton = button(keyPage, "Get Key (10 Hours)", UDim2.new(1, -48, 0, 44), UDim2.new(0, 24, 0, 256), Theme.Card, 14)
local discordButton = button(keyPage, "Get Key via Discord", UDim2.new(1, -48, 0, 44), UDim2.new(0, 24, 0, 308), Theme.Card, 14)
label(keyPage, "Lifetime key unlocks the Lifetime badge.\nGet Key gives a 10 Hour key.", UDim2.new(1, -48, 0, 44), UDim2.new(0, 24, 0, 364), 12, false, Theme.Muted, Enum.TextXAlignment.Center)

local function unlock(tier)
	state.tier = tier
	state.unlocked = true
	tierBadge.Text = tier
	if typeof(getgenv) == "function" then
		pcall(function()
			getgenv().LZY_KEY_TIER = tier
		end)
	end
	showPage("Home")
	toast("Lzy Hub", tier .. " key accepted.")
	local auto = readAutoExecute()
	if auto and findGame(auto.gameName) then
		state.autoGame = auto.gameName
		task.delay(0.6, function()
			executeGame(findGame(auto.gameName))
		end)
	end
end

getKeyButton.MouseButton1Click:Connect(function()
	keyInput.Text = TIMED_KEY
	if typeof(setclipboard) == "function" then
		pcall(setclipboard, TIMED_KEY)
	end
	keyStatus.TextColor3 = Theme.Muted
	keyStatus.Text = "10 Hour key filled in. Press Check Key."
end)
discordButton.MouseButton1Click:Connect(function()
	if Config.DiscordLink == "" then
		keyStatus.TextColor3 = Theme.Muted
		keyStatus.Text = "Discord get key is not set up yet."
		toast("Lzy Hub", "Discord get key is not set up yet.")
		return
	end
	if typeof(setclipboard) == "function" then
		pcall(setclipboard, Config.DiscordLink)
		toast("Lzy Hub", "Discord link copied. Paste it in your browser.")
	else
		keyStatus.TextColor3 = Theme.Muted
		keyStatus.Text = Config.DiscordLink
	end
end)
checkKeyButton.MouseButton1Click:Connect(function()
	local entered = string.gsub(keyInput.Text, "%s+", "")
	if entered == LIFETIME_KEY then
		saveKey(entered)
		unlock("Lifetime")
	elseif entered == TIMED_KEY then
		saveKey(entered)
		unlock("10 Hour")
	else
		keyStatus.TextColor3 = Theme.Error
		keyStatus.Text = "Invalid key. Please try again."
	end
end)

-- ============================== HOME PAGE ==============================

local currentGameName = "Unknown game"
pcall(function()
	local info = MarketplaceService:GetProductInfo(game.PlaceId)
	if info and info.Name then
		currentGameName = info.Name
	end
end)

label(homePage, "Current game", UDim2.new(1, -48, 0, 20), UDim2.new(0, 24, 0, 28), 12, true, Theme.Muted)
local currentCard = create("Frame", {
	Size = UDim2.new(1, -48, 0, 64),
	Position = UDim2.new(0, 24, 0, 52),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
}, homePage)
corner(currentCard, 12)
stroke(currentCard)
label(currentCard, currentGameName, UDim2.new(1, -32, 0, 24), UDim2.new(0, 16, 0, 10), 15, true)
label(currentCard, "PlaceId: " .. tostring(game.PlaceId), UDim2.new(1, -32, 0, 18), UDim2.new(0, 16, 0, 36), 12, false, Theme.Muted)

local chooseButton = button(homePage, "CHOOSE GAME", UDim2.new(1, -48, 0, 58), UDim2.new(0, 24, 0, 140), Theme.Accent, 17)
chooseButton.MouseButton1Click:Connect(function()
	showPage("Games")
end)
local settingsButton = button(homePage, "Settings", UDim2.new(0.5, -30, 0, 46), UDim2.new(0, 24, 0, 212), Theme.Card, 14)
settingsButton.MouseButton1Click:Connect(function()
	showPage("Settings")
end)
local logoutButton = button(homePage, "Logout", UDim2.new(0.5, -30, 0, 46), UDim2.new(0.5, 6, 0, 212), Theme.Card, 14)
logoutButton.TextColor3 = Theme.Error
logoutButton.MouseButton1Click:Connect(function()
	clearSavedKey()
	setAutoExecute(nil)
	state.unlocked = false
	state.tier = "Free"
	keyInput.Text = ""
	keyStatus.Text = ""
	showPage("Key")
	toast("Lzy Hub", "Logged out. Saved key removed.")
end)

local userCard = create("Frame", {
	Size = UDim2.new(1, -48, 0, 64),
	Position = UDim2.new(0, 24, 0, 282),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
}, homePage)
corner(userCard, 12)
stroke(userCard)
local avatar = label(userCard, string.sub(LocalPlayer.DisplayName, 1, 1), UDim2.fromOffset(40, 40), UDim2.new(0, 12, 0.5, -20), 16, true, Theme.Text, Enum.TextXAlignment.Center)
avatar.BackgroundTransparency = 0
avatar.BackgroundColor3 = Theme.Accent
corner(avatar, 20)
label(userCard, LocalPlayer.DisplayName, UDim2.new(1, -150, 0, 22), UDim2.new(0, 64, 0, 10), 14, true)
local userTierLabel = label(userCard, "Free", UDim2.new(1, -150, 0, 18), UDim2.new(0, 64, 0, 34), 12, false, Theme.Gold)
label(userCard, tostring(#Config.Games) .. " scripts", UDim2.fromOffset(80, 22), UDim2.new(1, -92, 0.5, -11), 12, false, Theme.Muted, Enum.TextXAlignment.Right)
label(homePage, "Press RightShift to hide / show the loader.", UDim2.new(1, -48, 0, 20), UDim2.new(0, 24, 0, 366), 12, false, Theme.Muted, Enum.TextXAlignment.Center)

-- ============================== GAMES PAGE ==============================

local searchBox = create("TextBox", {
	Size = UDim2.new(1, -48, 0, 42),
	Position = UDim2.new(0, 24, 0, 18),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	PlaceholderText = "Search games...",
	Text = "",
	TextColor3 = Theme.Text,
	PlaceholderColor3 = Theme.Muted,
	Font = Enum.Font.Gotham,
	TextSize = 13,
	ClearTextOnFocus = false,
}, gamesPage)
corner(searchBox, 10)
stroke(searchBox)

local gameList = create("ScrollingFrame", {
	Size = UDim2.new(1, -48, 1, -92),
	Position = UDim2.new(0, 24, 0, 72),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = Theme.Accent,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, gamesPage)
create("UIListLayout", {
	Parent = gameList,
	Padding = UDim.new(0, 10),
	SortOrder = Enum.SortOrder.LayoutOrder,
})

local autoPills = {}
local function refreshAutoPills()
	for name, pill in pairs(autoPills) do
		local on = state.autoGame == name
		pill.Text = on and "Auto Execute: ON" or "Auto Execute: OFF"
		pill.BackgroundColor3 = on and Theme.Accent or Theme.Card
	end
end

local gameRows = {}
for index, entry in ipairs(Config.Games) do
	local row = create("Frame", {
		Name = entry.Name,
		LayoutOrder = index,
		Size = UDim2.new(1, -6, 0, 96),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
	}, gameList)
	corner(row, 12)
	stroke(row)
	local icon = label(row, entry.Initial, UDim2.fromOffset(48, 48), UDim2.new(0, 12, 0, 12), 15, true, Theme.Text, Enum.TextXAlignment.Center)
	icon.BackgroundTransparency = 0
	icon.BackgroundColor3 = Theme.Card
	icon.Font = Enum.Font.GothamBlack
	corner(icon, 12)
	stroke(icon, Theme.Accent, 0.4)
	label(row, entry.Name, UDim2.new(1, -190, 0, 22), UDim2.new(0, 72, 0, 10), 14, true)
	label(row, entry.Description, UDim2.new(1, -190, 0, 34), UDim2.new(0, 72, 0, 32), 12, false, Theme.Muted)
	local badge = label(row, entry.Badge, UDim2.fromOffset(72, 22), UDim2.new(1, -148, 0, 12), 10, true,
		entry.Badge == "PREMIUM" and Theme.Gold or Theme.Success, Enum.TextXAlignment.Center)
	badge.BackgroundTransparency = 0
	badge.BackgroundColor3 = Theme.Card
	corner(badge, 11)
	local executeButton = button(row, ">", UDim2.fromOffset(44, 44), UDim2.new(1, -56, 0, 10), Theme.Accent, 18)
	executeButton.MouseButton1Click:Connect(function()
		executeGame(entry)
	end)
	local autoPill = button(row, "Auto Execute: OFF", UDim2.fromOffset(150, 26), UDim2.new(0, 72, 1, -34), Theme.Card, 11)
	autoPills[entry.Name] = autoPill
	autoPill.MouseButton1Click:Connect(function()
		if state.autoGame == entry.Name then
			setAutoExecute(nil)
			toast("Auto Execute", entry.Name .. " auto execute off.")
		else
			if setAutoExecute(entry.Name) then
				toast("Auto Execute", entry.Name .. " will auto execute for 24 hours.")
			else
				toast("Auto Execute", "This executor does not support writefile.", true)
			end
		end
		refreshAutoPills()
	end)
	gameRows[entry.Name] = row
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
	local query = string.lower(searchBox.Text)
	for name, row in pairs(gameRows) do
		row.Visible = query == "" or string.find(string.lower(name), query, 1, true) ~= nil
	end
end)

-- ============================== SETTINGS PAGE ==============================

label(settingsPage, "Settings", UDim2.new(1, -48, 0, 28), UDim2.new(0, 24, 0, 24), 18, true)
local settingsY = 66
local function settingsButton(text)
	local btn = button(settingsPage, text, UDim2.new(1, -48, 0, 46), UDim2.new(0, 24, 0, settingsY), Theme.Card, 14)
	settingsY = settingsY + 56
	return btn
end

local whatsNewButton = settingsButton("What's New")
local copyLinkButton = settingsButton("Copy Loader Link")
local scaleDownButton = settingsButton("UI Scale: -")
local scaleUpButton = settingsButton("UI Scale: +")
local autoOffButton = settingsButton("Turn Off Auto Execute")
local resetKeyButton = settingsButton("Reset Saved Key")
resetKeyButton.TextColor3 = Theme.Error
label(settingsPage, "Loader: Lzy Hub\nToggle: RightShift", UDim2.new(1, -48, 0, 44), UDim2.new(0, 24, 0, settingsY + 6), 12, false, Theme.Muted)

copyLinkButton.MouseButton1Click:Connect(function()
	if typeof(setclipboard) == "function" then
		pcall(setclipboard, loaderSnippet())
		toast("Lzy Hub", "Loader link copied.")
	else
		toast("Lzy Hub", "Clipboard is not supported here.", true)
	end
end)
scaleDownButton.MouseButton1Click:Connect(function()
	state.uiScaleFactor = math.clamp(state.uiScaleFactor - 0.1, 0.7, 1.3)
	fitScale()
	toast("Settings", "UI scale " .. string.format("%.0f%%", state.uiScaleFactor * 100))
end)
scaleUpButton.MouseButton1Click:Connect(function()
	state.uiScaleFactor = math.clamp(state.uiScaleFactor + 0.1, 0.7, 1.3)
	fitScale()
	toast("Settings", "UI scale " .. string.format("%.0f%%", state.uiScaleFactor * 100))
end)
autoOffButton.MouseButton1Click:Connect(function()
	setAutoExecute(nil)
	refreshAutoPills()
	toast("Auto Execute", "Auto Execute turned off.")
end)
resetKeyButton.MouseButton1Click:Connect(function()
	clearSavedKey()
	toast("Lzy Hub", "Saved key removed. Logout to enter a new key.")
end)

-- ============================== WHAT'S NEW ==============================

local whatsNewOverlay = create("Frame", {
	Name = "WhatsNew",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	BackgroundTransparency = 0.45,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 20,
}, window)
local whatsNewCard = create("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.new(1, -64, 0, 300),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	ZIndex = 21,
}, whatsNewOverlay)
corner(whatsNewCard, 14)
stroke(whatsNewCard, Theme.Accent, 0.3)
local wnTitle = label(whatsNewCard, "What's New", UDim2.new(1, -40, 0, 30), UDim2.new(0, 20, 0, 18), 18, true)
wnTitle.ZIndex = 22
local wnY = 60
for _, line in ipairs(Config.WhatsNew) do
	local item = label(whatsNewCard, "- " .. line, UDim2.new(1, -40, 0, 40), UDim2.new(0, 20, 0, wnY), 13, false, Theme.Muted)
	item.ZIndex = 22
	wnY = wnY + 44
end
local wnClose = button(whatsNewCard, "Got it", UDim2.new(1, -40, 0, 44), UDim2.new(0, 20, 1, -62), Theme.Accent, 14)
wnClose.ZIndex = 22
wnClose.MouseButton1Click:Connect(function()
	whatsNewOverlay.Visible = false
end)
whatsNewButton.MouseButton1Click:Connect(function()
	whatsNewOverlay.Visible = true
end)

-- ============================== START ==============================

local savedAuto = readAutoExecute()
if savedAuto then
	state.autoGame = savedAuto.gameName
end
refreshAutoPills()

local savedKey, savedStamp = readSavedKey()
local savedTier = tierForKey(savedKey, savedStamp)
if savedTier and savedAuto and findGame(savedAuto.gameName) then
	-- Auto Execute: valid saved key + active auto game runs directly.
	state.tier = savedTier
	state.unlocked = true
	userTierLabel.Text = savedTier
	showPage("Home")
	task.delay(0.5, function()
		executeGame(findGame(savedAuto.gameName))
	end)
else
	showPage("Key")
end

-- Keep the home tier label in sync when unlocking.
local originalUnlock = unlock
unlock = function(tier)
	userTierLabel.Text = tier
	originalUnlock(tier)
	if Config.ShowWhatsNew then
		task.delay(0.5, function()
			if currentPage == "Home" then
				whatsNewOverlay.Visible = true
			end
		end)
	end
end
