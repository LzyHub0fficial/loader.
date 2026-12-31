--[[
    Loader UI (template)
    A starting point for a game-catalog loader: draggable window, search,
    game cards, Execute buttons, toast notifications, RightShift toggle,
    What's New popup, Settings page, and an optional key gate.

    How to use:
    1. Edit the CONFIG section below (loader name, color, game list + script URLs).
    2. Run this file from your executor / wherever you normally run scripts.
    3. Press RightShift to hide / show the UI.

    Key note: the ValidKeys below are only a local example and are NOT safe for
    a paid product, because anyone can read them. For real keys, verify
    through your own server/API.
]]

-- ============================== CONFIG ==============================

local Config = {
	LoaderName = "Lzu-hub",
	Subtitle = "Free Script Loader",
	DiscordLink = "https://discord.gg/example",
	ToggleKey = Enum.KeyCode.RightShift,
	AccentColor = Color3.fromRGB(124, 92, 255),
	-- Raw URL of this loader itself, used by the Auto Execute setting.
	LoaderUrl = "https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua",

	-- "What's New" popup shown when the loader opens.
	ShowWhatsNew = true,
	WhatsNew = {
		"Chop Tree script redesigned: sidebar tabs and Auto Collect Fruit.",
		"Current-game detection, matching cards are highlighted.",
		"Auto Execute toggle to reload the loader on teleport.",
	},

	-- Key gate (optional)
	KeySystemEnabled = false,
	ValidKeys = {
		"EXAMPLE-KEY-1234",
	},
	-- If true, Premium games can run without a key.
	PremiumUnlocked = false,

	-- Game list. Set ScriptUrl to the raw URL of your own script (.lua).
	-- PlaceIds (optional): this game's PlaceIds, for current-game detection.
	-- Icon (optional): rbxassetid://... image shown on the game row.
	Games = {
		{
			Name = "Chop Tree and Grow an Egg",
			Description = "Auto Chop, Auto Collect Fruit and Eggs, ESP, speed controls.",
			ScriptUrl = "https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/games/chop-tree.lua?v=4",
			Premium = false,
			PlaceIds = {},
			Icon = "",
		},
		{
			Name = "Example Game 2",
			Description = "Replace the name, description, and URL.",
			ScriptUrl = "",
			Premium = false,
		},
		{
			Name = "Example Premium Game",
			Description = "This game is marked Premium.",
			ScriptUrl = "",
			Premium = true,
		},
		{
			Name = "Example Game 4",
			Description = "Add / remove entries in this Games table.",
			ScriptUrl = "",
			Premium = false,
		},
	},
}

-- ============================== SERVICES ==============================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local MarketplaceService = game:GetService("MarketplaceService")

local LocalPlayer = Players.LocalPlayer

local Theme = {
	Background = Color3.fromRGB(24, 24, 28),
	Panel = Color3.fromRGB(32, 32, 38),
	Card = Color3.fromRGB(38, 38, 46),
	CardHover = Color3.fromRGB(46, 46, 56),
	Text = Color3.fromRGB(240, 240, 245),
	Muted = Color3.fromRGB(160, 160, 175),
	Accent = Config.AccentColor,
	Success = Color3.fromRGB(80, 200, 120),
	Error = Color3.fromRGB(235, 90, 90),
}

local premiumUnlocked = Config.PremiumUnlocked

-- ============================== HELPERS ==============================

local function create(className, properties, parent)
	local instance = Instance.new(className)
	for property, value in pairs(properties) do
		instance[property] = value
	end
	if parent then
		instance.Parent = parent
	end
	return instance
end

local function addCorner(parent, radius)
	return create("UICorner", {
		CornerRadius = UDim.new(0, radius or 8),
	}, parent)
end

local function addStroke(parent, color, transparency)
	return create("UIStroke", {
		Color = color or Color3.fromRGB(60, 60, 72),
		Thickness = 1,
		Transparency = transparency or 0,
	}, parent)
end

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

-- ============================== GUI ROOT ==============================

local guiParent = getGuiParent()

local oldGui = guiParent:FindFirstChild("LoaderUI")
if oldGui then
	oldGui:Destroy()
end

local screenGui = create("ScreenGui", {
	Name = "LoaderUI",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, guiParent)

-- ============================== TOAST ==============================

local toastHolder = create("Frame", {
	Name = "Toasts",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -16, 1, -16),
	Size = UDim2.new(0, 300, 0, 200),
	BackgroundTransparency = 1,
}, screenGui)

create("UIListLayout", {
	VerticalAlignment = Enum.VerticalAlignment.Bottom,
	HorizontalAlignment = Enum.HorizontalAlignment.Right,
	Padding = UDim.new(0, 8),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, toastHolder)

local toastCount = 0

local function toast(title, message, isError)
	toastCount = toastCount + 1

	local frame = create("Frame", {
		Name = "Toast",
		LayoutOrder = toastCount,
		Size = UDim2.new(1, 0, 0, 58),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
	}, toastHolder)
	addCorner(frame, 8)
	addStroke(frame, isError and Theme.Error or Theme.Success, 0.35)

	create("TextLabel", {
		Position = UDim2.new(0, 12, 0, 7),
		Size = UDim2.new(1, -24, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = title,
		TextColor3 = Theme.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, frame)

	create("TextLabel", {
		Position = UDim2.new(0, 12, 0, 27),
		Size = UDim2.new(1, -24, 0, 24),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = message,
		TextColor3 = Theme.Muted,
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
	}, frame)

	task.delay(3.5, function()
		if frame.Parent then
			local tween = TweenService:Create(frame, TweenInfo.new(0.3), {
				BackgroundTransparency = 1,
			})
			tween:Play()
			tween.Completed:Wait()
			frame:Destroy()
		end
	end)
end

local keyOverlay = nil

-- ============================== WINDOW ==============================

local window = create("Frame", {
	Name = "Window",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 600, 0, 430),
	BackgroundColor3 = Theme.Background,
	BorderSizePixel = 0,
}, screenGui)
addCorner(window, 12)
addStroke(window)

-- Header (drag area)
local header = create("Frame", {
	Name = "Header",
	Size = UDim2.new(1, 0, 0, 58),
	BackgroundTransparency = 1,
}, window)

local backButton = create("TextButton", {
	Name = "Back",
	Position = UDim2.new(0, 12, 0, 14),
	Size = UDim2.new(0, 30, 0, 30),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "<",
	TextColor3 = Theme.Text,
	TextSize = 18,
	AutoButtonColor = false,
	Visible = false,
}, header)

local headerLogo = create("Frame", {
	Name = "Logo",
	Position = UDim2.new(0, 46, 0, 13),
	Size = UDim2.new(0, 32, 0, 32),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
}, header)
addCorner(headerLogo, 9)
addStroke(headerLogo, Theme.Accent, 0.3)

create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "LZ",
	TextColor3 = Theme.Text,
	TextSize = 14,
}, headerLogo)

create("TextLabel", {
	Position = UDim2.new(0, 88, 0, 10),
	Size = UDim2.new(1, -280, 0, 24),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = Config.LoaderName,
	TextColor3 = Theme.Text,
	TextSize = 18,
	TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local headerSubtitle = create("TextLabel", {
	Position = UDim2.new(0, 88, 0, 34),
	Size = UDim2.new(1, -280, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = Config.Subtitle,
	TextColor3 = Theme.Muted,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local function headerButton(text, xOffset)
	local button = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, xOffset, 0, 14),
		Size = UDim2.new(0, 32, 0, 32),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = Theme.Text,
		TextSize = 15,
		AutoButtonColor = false,
	}, header)
	addCorner(button, 8)
	return button
end

local minimizeButton = headerButton("-", -54)

local logoutButton = create("TextButton", {
	Name = "Logout",
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -94, 0, 14),
	Size = UDim2.new(0, 66, 0, 32),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "Logout",
	TextColor3 = Theme.Muted,
	TextSize = 12,
	AutoButtonColor = false,
	Visible = true,
}, header)
addCorner(logoutButton, 8)

logoutButton.MouseButton1Click:Connect(function()
	premiumUnlocked = Config.PremiumUnlocked
	if keyOverlay then
		keyOverlay.Visible = true
	end
	toast(Config.LoaderName, "Logged out.")
end)
local closeButton = headerButton("×", -14)

local body = create("Frame", {
	Name = "Body",
	Position = UDim2.new(0, 0, 0, 58),
	Size = UDim2.new(1, 0, 1, -58),
	BackgroundTransparency = 1,
}, window)

local homePage = create("Frame", {
	Name = "HomePage",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
}, body)

local gamesPage = create("Frame", {
	Name = "GamesPage",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Visible = false,
}, body)

local function showPage(page)
	homePage.Visible = page == "home"
	gamesPage.Visible = page == "games"
	backButton.Visible = page == "games"
	headerSubtitle.Text = page == "games" and "Choose a game" or Config.Subtitle
end

backButton.MouseButton1Click:Connect(function()
	showPage("home")
end)

local minimized = false
minimizeButton.MouseButton1Click:Connect(function()
	minimized = not minimized
	body.Visible = not minimized
	window.Size = minimized and UDim2.new(0, 600, 0, 58) or UDim2.new(0, 600, 0, 430)
end)

closeButton.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

-- Drag the window from the header
local dragging = false
local dragStart = nil
local windowStart = nil

header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		windowStart = window.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		window.Position = UDim2.new(
			windowStart.X.Scale,
			windowStart.X.Offset + delta.X,
			windowStart.Y.Scale,
			windowStart.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

-- Toggle UI
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Config.ToggleKey then
		window.Visible = not window.Visible
	end
end)

-- ============================== SEARCH ==============================

local searchBox = create("TextBox", {
	Name = "Search",
	Position = UDim2.new(0, 16, 0, 4),
	Size = UDim2.new(1, -32, 0, 36),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.Gotham,
	PlaceholderText = "Search games...",
	Visible = false,
	PlaceholderColor3 = Theme.Muted,
	Text = "",
	TextColor3 = Theme.Text,
	TextSize = 14,
	TextXAlignment = Enum.TextXAlignment.Left,
	ClearTextOnFocus = false,
}, gamesPage)
addCorner(searchBox, 8)
addStroke(searchBox)

create("UIPadding", {
	PaddingLeft = UDim.new(0, 12),
	PaddingRight = UDim.new(0, 12),
}, searchBox)

-- ============================== GAME LIST ==============================

local gameList = create("ScrollingFrame", {
	Name = "GameList",
	Position = UDim2.new(0, 16, 0, 8),
	Size = UDim2.new(1, -32, 1, -16),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = Theme.Accent,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, gamesPage)

local gridLayout = create("UIGridLayout", {
	CellSize = UDim2.new(1, 0, 0, 88),
	CellPadding = UDim2.new(0, 0, 0, 10),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, gameList)

local cards = {}

local function executeGame(gameEntry, button)
	if gameEntry.Premium and not premiumUnlocked then
		toast("Premium", "This game is Premium only. Enter a key first.", true)
		return
	end

	if not gameEntry.ScriptUrl or gameEntry.ScriptUrl == "" then
		toast("Empty URL", "Set ScriptUrl for " .. gameEntry.Name .. " in CONFIG.", true)
		return
	end

	local originalText = button.Text
	if originalText ~= "" and originalText ~= ">" then
		button.Text = "Loading..."
	end
	button.Active = false

	task.spawn(function()
		local ok, err = pcall(function()
			local source = game:HttpGet(gameEntry.ScriptUrl)
			local chunk, compileError = loadstring(source)
			if not chunk then
				error(compileError or "Script failed to compile")
			end
			chunk()
		end)

		button.Text = originalText
		button.Active = true

		if ok then
			toast("Success", gameEntry.Name .. " executed.")
			window.Visible = false
		else
			toast("Failed", tostring(err), true)
		end
	end)
end

local function createCard(gameEntry, index)
	local card = create("Frame", {
		Name = gameEntry.Name,
		LayoutOrder = index,
		BackgroundColor3 = Theme.Card,
		BorderSizePixel = 0,
	}, gameList)
	addCorner(card, 10)
	local cardStroke = addStroke(card)

	local iconBox = create("Frame", {
		Position = UDim2.new(0, 12, 0, 13),
		Size = UDim2.new(0, 52, 0, 52),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
	}, card)
	addCorner(iconBox, 10)
	addStroke(iconBox, Theme.Accent, 0.45)

	if gameEntry.Icon and gameEntry.Icon ~= "" then
		create("ImageLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Image = gameEntry.Icon,
			ScaleType = Enum.ScaleType.Crop,
		}, iconBox)
	else
		create("TextLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = string.upper(string.sub(gameEntry.Name, 1, 1)),
			TextColor3 = Theme.Accent,
			TextSize = 24,
		}, iconBox)
	end

	create("TextLabel", {
		Position = UDim2.new(0, 78, 0, 11),
		Size = UDim2.new(1, -310, 0, 22),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = gameEntry.Name,
		TextColor3 = Theme.Text,
		TextSize = 16,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, card)

	create("TextLabel", {
		Position = UDim2.new(0, 78, 0, 36),
		Size = UDim2.new(1, -310, 0, 32),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = gameEntry.Description or "",
		TextColor3 = Theme.Muted,
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
	}, card)

	local badge = create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -48, 0, 11),
		Size = UDim2.new(0, 72, 0, 20),
		BackgroundColor3 = gameEntry.Premium and Theme.Accent or Theme.Panel,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = gameEntry.Premium and "PREMIUM" or "FREE",
		Visible = false,
		TextColor3 = gameEntry.Premium and Color3.fromRGB(255, 255, 255) or Theme.Muted,
		TextSize = 10,
	}, card)
	addCorner(badge, 6)

	local autoExecuteGameOn = false
	local autoPill = create("TextButton", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -48, 1, -11),
		Size = UDim2.new(0, 168, 0, 26),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = "Auto Execute: OFF",
		TextColor3 = Theme.Muted,
		TextSize = 11,
		AutoButtonColor = false,
	}, card)
	addCorner(autoPill, 8)

	autoPill.MouseButton1Click:Connect(function()
		if not autoExecuteGameOn and (not gameEntry.ScriptUrl or gameEntry.ScriptUrl == "") then
			toast("Empty URL", "Set ScriptUrl for " .. gameEntry.Name .. " in CONFIG.", true)
			return
		end
		autoExecuteGameOn = not autoExecuteGameOn
		if autoExecuteGameOn then
			local snippet = 'loadstring(game:HttpGet("' .. gameEntry.ScriptUrl .. '"))()'
			local wrote = false
			if typeof(writefile) == "function" then
				wrote = pcall(writefile, "autoexec/lzu_hub_game.lua", snippet)
					or pcall(writefile, "lzu_hub_game_autoexec.lua", snippet)
			end
			local queue = nil
			if typeof(queue_on_teleport) == "function" then
				queue = queue_on_teleport
			elseif typeof(syn) == "table" and typeof(syn.queue_on_teleport) == "function" then
				queue = syn.queue_on_teleport
			end
			if queue then
				pcall(queue, snippet)
			end
			if not wrote and not queue then
				autoExecuteGameOn = false
				toast("Auto Execute", "This executor does not support writefile/queue_on_teleport.", true)
			else
				toast("Auto Execute", gameEntry.Name .. " will auto execute on teleport.")
			end
		else
			if typeof(delfile) == "function" then
				pcall(delfile, "autoexec/lzu_hub_game.lua")
				pcall(delfile, "lzu_hub_game_autoexec.lua")
			end
			toast("Auto Execute", gameEntry.Name .. " auto execute off.")
		end
		autoPill.Text = "Auto Execute: " .. (autoExecuteGameOn and "ON" or "OFF")
		autoPill.BackgroundColor3 = autoExecuteGameOn and Theme.Accent or Theme.Panel
		autoPill.TextColor3 = autoExecuteGameOn and Color3.fromRGB(255, 255, 255) or Theme.Muted
	end)

	local chevron = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -8, 0.5, 0),
		Size = UDim2.new(0, 30, 0, 48),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = ">",
		TextColor3 = Theme.Muted,
		TextSize = 20,
		AutoButtonColor = false,
	}, card)
	chevron.MouseButton1Click:Connect(function()
		executeGame(gameEntry, chevron)
	end)

	local rowButton = create("TextButton", {
		Size = UDim2.new(0.55, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
	}, card)
	rowButton.MouseButton1Click:Connect(function()
		executeGame(gameEntry, rowButton)
	end)

	cards[#cards + 1] = {
		Frame = card,
		Stroke = cardStroke,
		Game = gameEntry,
		SearchText = string.lower(gameEntry.Name .. " " .. (gameEntry.Description or "")),
	}
end

for index, gameEntry in ipairs(Config.Games) do
	createCard(gameEntry, index)
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
	local query = string.lower(searchBox.Text)
	for _, card in ipairs(cards) do
		card.Frame.Visible = query == ""
			or string.find(card.SearchText, query, 1, true) ~= nil
	end
end)

-- ============================== FOOTER ==============================

local discordButton = create("TextButton", {
	Name = "Discord",
	Position = UDim2.new(0, 16, 1, -44),
	Size = UDim2.new(0, 170, 0, 32),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "Copy Discord",
	TextColor3 = Theme.Text,
	TextSize = 13,
	AutoButtonColor = false,
}, gamesPage)
addCorner(discordButton, 8)
discordButton.Visible = false
addStroke(discordButton)

discordButton.MouseButton1Click:Connect(function()
	if typeof(setclipboard) == "function" then
		setclipboard(Config.DiscordLink)
		toast("Discord", "Discord link copied to clipboard.")
	else
		toast("Discord", Config.DiscordLink)
	end
end)

create("TextLabel", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -16, 1, -38),
	Size = UDim2.new(0, 220, 0, 20),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Toggle UI: " .. Config.ToggleKey.Name,
	TextColor3 = Theme.Muted,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Right,
}, gamesPage)

-- ============================== HOME MENU ==============================

local homeLogo = create("Frame", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 34),
	Size = UDim2.new(0, 78, 0, 78),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
}, homePage)
addCorner(homeLogo, 18)
addStroke(homeLogo, Theme.Accent, 0.25)

create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "LZ",
	TextColor3 = Theme.Text,
	TextSize = 30,
}, homeLogo)

create("TextLabel", {
	Position = UDim2.new(0, 20, 0, 124),
	Size = UDim2.new(1, -40, 0, 28),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = Config.LoaderName .. " Free Script",
	TextColor3 = Theme.Text,
	TextSize = 22,
}, homePage)

local homeGameLabel = create("TextLabel", {
	Position = UDim2.new(0, 20, 0, 154),
	Size = UDim2.new(1, -40, 0, 18),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "In game: detecting...",
	TextColor3 = Theme.Muted,
	TextSize = 13,
	TextTruncate = Enum.TextTruncate.AtEnd,
}, homePage)

local chooseGameButton = create("TextButton", {
	Name = "ChooseGame",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 196),
	Size = UDim2.new(0, 440, 0, 54),
	BackgroundColor3 = Theme.Accent,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "CHOOSE GAME",
	TextColor3 = Color3.fromRGB(255, 255, 255),
	TextSize = 16,
	AutoButtonColor = false,
}, homePage)
addCorner(chooseGameButton, 12)

chooseGameButton.MouseButton1Click:Connect(function()
	showPage("games")
end)

create("TextLabel", {
	Position = UDim2.new(0, 20, 0, 262),
	Size = UDim2.new(1, -40, 0, 18),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = Config.KeySystemEnabled and "Key required to access scripts"
		or "Free access  •  No key required",
	TextColor3 = Theme.Muted,
	TextSize = 12,
}, homePage)

local homeHelpButton = create("TextButton", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 290),
	Size = UDim2.new(0, 440, 0, 22),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Need help? " .. Config.DiscordLink .. " — click to copy",
	TextColor3 = Theme.Accent,
	TextSize = 12,
	AutoButtonColor = false,
}, homePage)

homeHelpButton.MouseButton1Click:Connect(function()
	if typeof(setclipboard) == "function" then
		setclipboard(Config.DiscordLink)
		toast("Discord", "Discord link copied to clipboard.")
	else
		toast("Discord", Config.DiscordLink)
	end
end)

create("TextLabel", {
	Position = UDim2.new(0, 20, 0, 322),
	Size = UDim2.new(1, -40, 0, 18),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = tostring(#Config.Games) .. " scripts available  |  Toggle UI: " .. Config.ToggleKey.Name,
	TextColor3 = Theme.Muted,
	TextSize = 12,
}, homePage)

-- ============================== KEY GATE ==============================

if Config.KeySystemEnabled then
	local overlay = create("Frame", {
		Name = "KeyGate",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Theme.Background,
		BorderSizePixel = 0,
		ZIndex = 10,
	}, window)
	addCorner(overlay, 12)
	keyOverlay = overlay

	create("TextLabel", {
		Position = UDim2.new(0, 0, 0, 92),
		Size = UDim2.new(1, 0, 0, 28),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = Config.LoaderName,
		TextColor3 = Theme.Text,
		TextSize = 24,
		ZIndex = 11,
	}, overlay)

	create("TextLabel", {
		Position = UDim2.new(0, 0, 0, 124),
		Size = UDim2.new(1, 0, 0, 20),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = "Enter your key to open the loader",
		TextColor3 = Theme.Muted,
		TextSize = 13,
		ZIndex = 11,
	}, overlay)

	local keyBox = create("TextBox", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 164),
		Size = UDim2.new(0, 320, 0, 40),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
		Font = Enum.Font.Gotham,
		PlaceholderText = "Enter key...",
		PlaceholderColor3 = Theme.Muted,
		Text = "",
		TextColor3 = Theme.Text,
		TextSize = 14,
		ClearTextOnFocus = false,
		ZIndex = 11,
	}, overlay)
	addCorner(keyBox, 8)
	addStroke(keyBox)

	local checkButton = create("TextButton", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 216),
		Size = UDim2.new(0, 320, 0, 40),
		BackgroundColor3 = Theme.Accent,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = "Check Key",
		TextColor3 = Color3.fromRGB(20, 20, 20),
		TextSize = 15,
		AutoButtonColor = false,
		ZIndex = 11,
	}, overlay)
	addCorner(checkButton, 8)

	checkButton.MouseButton1Click:Connect(function()
		local entered = string.gsub(keyBox.Text, "^%s*(.-)%s*$", "%1")
		for _, validKey in ipairs(Config.ValidKeys) do
			if entered == validKey then
				premiumUnlocked = true
				overlay.Visible = false
				toast("Valid key", "Welcome to " .. Config.LoaderName .. ".")
				return
			end
		end
		toast("Invalid key", "Please check the key you entered.", true)
	end)
end

-- ============================== CURRENT GAME ==============================

local currentGameName = "Unknown"
do
	local ok, info = pcall(function()
		return MarketplaceService:GetProductInfo(game.PlaceId)
	end)
	if ok and info and info.Name then
		currentGameName = info.Name
	end
end
homeGameLabel.Text = "In game: " .. currentGameName

-- Highlight cards whose PlaceIds match the current game.
for _, card in ipairs(cards) do
	local placeIds = card.Game.PlaceIds
	if placeIds then
		for _, placeId in ipairs(placeIds) do
			if placeId == game.PlaceId then
				card.Stroke.Color = Theme.Accent
				card.Stroke.Thickness = 2
			end
		end
	end
end

-- ============================== WHAT'S NEW ==============================

local whatsNewPopup = create("Frame", {
	Name = "WhatsNew",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 420, 0, 280),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 20,
}, window)
addCorner(whatsNewPopup, 12)
addStroke(whatsNewPopup, Theme.Accent, 0.4)

create("TextLabel", {
	Position = UDim2.new(0, 20, 0, 16),
	Size = UDim2.new(1, -70, 0, 26),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "What's New",
	TextColor3 = Theme.Text,
	TextSize = 19,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 21,
}, whatsNewPopup)

local whatsNewClose = create("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -14, 0, 14),
	Size = UDim2.new(0, 30, 0, 30),
	BackgroundColor3 = Theme.Card,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "×",
	TextColor3 = Theme.Text,
	TextSize = 15,
	AutoButtonColor = false,
	ZIndex = 21,
}, whatsNewPopup)
addCorner(whatsNewClose, 8)

whatsNewClose.MouseButton1Click:Connect(function()
	whatsNewPopup.Visible = false
end)

local whatsNewList = create("Frame", {
	Position = UDim2.new(0, 20, 0, 56),
	Size = UDim2.new(1, -40, 1, -76),
	BackgroundTransparency = 1,
	ZIndex = 21,
}, whatsNewPopup)

create("UIListLayout", {
	Padding = UDim.new(0, 10),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, whatsNewList)

for index, entry in ipairs(Config.WhatsNew) do
	create("TextLabel", {
		LayoutOrder = index,
		Size = UDim2.new(1, 0, 0, 36),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = "•  " .. entry,
		TextColor3 = Theme.Muted,
		TextSize = 13,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 21,
	}, whatsNewList)
end

local function showWhatsNew()
	whatsNewPopup.Visible = true
end

-- ============================== SETTINGS ==============================

local settingsButton = create("TextButton", {
	Name = "Settings",
	Position = UDim2.new(0, 196, 1, -44),
	Size = UDim2.new(0, 110, 0, 32),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "Settings",
	TextColor3 = Theme.Text,
	TextSize = 13,
	AutoButtonColor = false,
}, gamesPage)
addCorner(settingsButton, 8)
settingsButton.Visible = false
addStroke(settingsButton)

local settingsPanel = create("Frame", {
	Name = "SettingsPanel",
	Position = UDim2.new(0, 0, 0, 58),
	Size = UDim2.new(1, 0, 1, -58),
	BackgroundColor3 = Theme.Background,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 5,
}, window)

create("TextLabel", {
	Position = UDim2.new(0, 18, 0, 14),
	Size = UDim2.new(1, -80, 0, 24),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "Settings",
	TextColor3 = Theme.Text,
	TextSize = 18,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, settingsPanel)

local settingsClose = create("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -14, 0, 12),
	Size = UDim2.new(0, 30, 0, 30),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "×",
	TextColor3 = Theme.Text,
	TextSize = 15,
	AutoButtonColor = false,
	ZIndex = 6,
}, settingsPanel)
addCorner(settingsClose, 8)

settingsButton.MouseButton1Click:Connect(function()
	settingsPanel.Visible = true
end)

settingsClose.MouseButton1Click:Connect(function()
	settingsPanel.Visible = false
end)

create("TextLabel", {
	Position = UDim2.new(0, 18, 0, 52),
	Size = UDim2.new(1, -36, 0, 20),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Current game: " .. currentGameName .. " (PlaceId " .. tostring(game.PlaceId) .. ")",
	TextColor3 = Theme.Muted,
	TextSize = 13,
	TextTruncate = Enum.TextTruncate.AtEnd,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, settingsPanel)

create("TextLabel", {
	Position = UDim2.new(0, 18, 0, 76),
	Size = UDim2.new(1, -36, 0, 20),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Key system: " .. (Config.KeySystemEnabled and "on" or "off")
		.. "  •  Premium: " .. (premiumUnlocked and "unlocked" or "locked"),
	TextColor3 = Theme.Muted,
	TextSize = 13,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, settingsPanel)

-- Auto Execute toggle: write/remove the autoexec file + queue_on_teleport if available.
local autoExecuteOn = false

local autoExecuteButton = create("TextButton", {
	Position = UDim2.new(0, 18, 0, 112),
	Size = UDim2.new(0, 260, 0, 38),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "Auto Execute: OFF",
	TextColor3 = Theme.Text,
	TextSize = 14,
	AutoButtonColor = false,
	ZIndex = 6,
}, settingsPanel)
addCorner(autoExecuteButton, 8)
addStroke(autoExecuteButton)

local function setAutoExecute(enabled)
	local snippet = 'loadstring(game:HttpGet("' .. Config.LoaderUrl .. '"))()'

	if enabled then
		local wrote = false
		if typeof(writefile) == "function" then
			wrote = pcall(writefile, "autoexec/lzu_hub.lua", snippet)
				or pcall(writefile, "lzu_hub_autoexec.lua", snippet)
		end
		local queue = nil
		if typeof(queue_on_teleport) == "function" then
			queue = queue_on_teleport
		elseif typeof(syn) == "table" and typeof(syn.queue_on_teleport) == "function" then
			queue = syn.queue_on_teleport
		end
		if queue then
			pcall(queue, snippet)
		end
		if wrote or queue then
			autoExecuteOn = true
			toast("Auto Execute", "On. The loader will reload on teleport.")
		else
			toast("Auto Execute", "This executor does not support writefile/queue_on_teleport.", true)
		end
	else
		if typeof(delfile) == "function" then
			pcall(delfile, "autoexec/lzu_hub.lua")
			pcall(delfile, "lzu_hub_autoexec.lua")
		end
		autoExecuteOn = false
		toast("Auto Execute", "Off.")
	end

	autoExecuteButton.Text = "Auto Execute: " .. (autoExecuteOn and "ON" or "OFF")
	autoExecuteButton.BackgroundColor3 = autoExecuteOn and Theme.Accent or Theme.Panel
	autoExecuteButton.TextColor3 = autoExecuteOn and Color3.fromRGB(20, 20, 20) or Theme.Text
end

autoExecuteButton.MouseButton1Click:Connect(function()
	setAutoExecute(not autoExecuteOn)
end)

local whatsNewButton = create("TextButton", {
	Position = UDim2.new(0, 290, 0, 112),
	Size = UDim2.new(0, 180, 0, 38),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "View What's New",
	TextColor3 = Theme.Text,
	TextSize = 14,
	AutoButtonColor = false,
	ZIndex = 6,
}, settingsPanel)
addCorner(whatsNewButton, 8)
addStroke(whatsNewButton)

whatsNewButton.MouseButton1Click:Connect(function()
	settingsPanel.Visible = false
	showWhatsNew()
end)

if Config.ShowWhatsNew then
	task.delay(0.6, showWhatsNew)
end

toast(Config.LoaderName, "Loader ready. Current game: " .. currentGameName .. ".")
