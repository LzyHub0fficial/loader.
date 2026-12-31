--[[
	Lzy Hub — Loader
	Tampilan & fitur mengikuti loader NRL (dark + purple accent, Home / Games /
	VIP page dengan slide transition, toast, auto scale, draggable window,
	Auto Execute 24 jam), TANPA key system dan TANPA link Discord.

	Halaman:
	  - Home  : game yang lagi dimainin + tombol pilih game + tombol VIP
	  - Games : semua script (search + list)
	  - VIP   : script VIP (terbuka, gak perlu key)
]]

-- ============================== CONFIG ==============================

local Config = {
	Name = "Lzy Hub",
	Subtitle = "Free Script Loader",
	ToggleKey = Enum.KeyCode.RightShift,
	LoaderUrl = "https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua",
	AutoExecFile = "lzyhub_autoexec.json",
	AutoExecSeconds = 24 * 60 * 60,
}

local RAW = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/"
local OWN = "https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/"
local LZU = "https://raw.githubusercontent.com/muhawalrajab-glitch/Lzu-hub/main/"
local LZU_CDN = "https://cdn.jsdelivr.net/gh/muhawalrajab-glitch/Lzu-hub@main/"
local LZU_GH = "https://raw.githack.com/muhawalrajab-glitch/Lzu-hub/main/"

local KEYLESS = { SCRIPT_KEY = "KEYLESS" }

local GAMES = {
	{
		Name = "Chop Tree and Grow an Egg",
		Desc = "Auto Chop / Collect Fruit / Eggs / ESP",
		Icon = "rbxthumb://type=GameIcon&id=10774649708&w=150&h=150",
		Match = { "chop a tree and grow an egg", "chop tree and grow an egg" },
		Urls = { OWN .. "games/chop-tree.lua", RAW .. "cagae.lua" },
	},
	{
		Name = "Lzy Hub Script",
		Desc = "Script dari repo Lzu-hub",
		Icon = "rbxassetid://124947058155926",
		Match = { "chop a tree and grow an egg", "chop tree and grow an egg" },
		Urls = { LZU .. "lzyhub.txt", LZU_CDN .. "lzyhub.txt", LZU_GH .. "lzyhub.txt" },
	},
	{
		Name = "Eleons",
		Desc = "Auto hunt / evolve",
		Icon = "rbxthumb://type=GameIcon&id=10066492989&w=150&h=150",
		Match = { "eleons", "eleon adventures" },
		Urls = { RAW .. "ele.lua" },
	},
	{
		Name = "Anime Pixel Legend",
		Desc = "Auto farm / battle",
		Icon = "rbxthumb://type=GameIcon&id=10774764208&w=150&h=150",
		Match = { "anime pixel legend" },
		Urls = { RAW .. "apl.lua" },
	},
	{
		Name = "Steal with Spider Arms",
		Desc = "Auto steal / train / sell",
		Icon = "rbxthumb://type=GameIcon&id=10776408857&w=150&h=150",
		Match = { "steal with spider arms", "spider arms", "spider arm" },
		Urls = { RAW .. "swsa.lua" },
	},
	{
		Name = "Throw Food For Animals",
		Desc = "Auto train / harvest / sell",
		Icon = "rbxthumb://type=GameIcon&id=10766972131&w=150&h=150",
		Match = { "throw food for animals", "throw food for animal", "throw food" },
		Urls = { RAW .. "tffa.lua" },
	},
	{
		Name = "Violent District",
		Desc = "Survivor / Killer / ESP / OP",
		Icon = "rbxthumb://type=GameIcon&id=6739698191&w=150&h=150",
		Match = { "violent district", "violence district" },
		Urls = { RAW .. "vd.lua" },
	},
	{
		Name = "Break and Steal",
		Desc = "Auto steal / farm / defense",
		Icon = "rbxthumb://type=GameIcon&id=10765288803&w=150&h=150",
		Match = { "break and steal", "break steal", "break & steal" },
		Urls = { RAW .. "bas.lua" },
	},
	{
		Name = "Anime Dice",
		Desc = "Auto roll / farm / luck",
		Icon = "rbxthumb://type=GameIcon&id=10708913337&w=150&h=150",
		Match = { "anime dice" },
		Urls = { RAW .. "ad.lua" },
	},
	{
		Name = "Capybara VS Plant",
		Desc = "Auto farm",
		Icon = "rbxassetid://105645768765428",
		Match = { "capybara", "capybara vs plant" },
		Urls = { RAW .. "cvp.lua" },
		Genv = KEYLESS,
	},
	{
		Name = "Steal an Egg",
		Desc = "Auto steal / farm",
		Icon = "rbxassetid://71490087912254",
		Match = { "steal an egg", "steal egg" },
		Urls = { RAW .. "sae.lua" },
	},
	{
		Name = "Grow a Chicken Fighter",
		Desc = "Auto farm / fight",
		Icon = "rbxassetid://94197048748373",
		Match = { "grow a chicken", "chicken fighter" },
		Urls = { RAW .. "gacf.lua" },
		Genv = KEYLESS,
	},
	{
		Name = "Anime Expedition",
		Desc = "Auto match / farm",
		Icon = "rbxassetid://131974959514318",
		Match = { "anime expedition", "expedition" },
		Urls = { RAW .. "ae.lua" },
		Genv = KEYLESS,
	},
	{
		Name = "Iron Souls",
		Desc = "Auto farm / forge / upgrade",
		Icon = "rbxassetid://114063353587790",
		Match = { "iron souls", "iron soul" },
		Urls = { RAW .. "is.lua" },
		Genv = KEYLESS,
	},
	{
		Name = "Anime Card Farm",
		Desc = "Auto farm / cards",
		Icon = "rbxassetid://115169947896689",
		Match = { "anime card" },
		Urls = { RAW .. "acf.lua" },
		Genv = KEYLESS,
	},
	{
		Name = "Roblox Anti AFK",
		Desc = "Blocks idle kick / any game",
		Icon = "rbxassetid://118103427371929",
		Match = {},
		Urls = { RAW .. "raa.lua" },
		Genv = KEYLESS,
	},
	{
		Name = "Tap Heroes: Pet Simulator 99",
		Desc = "Auto tap / farm",
		Icon = "rbxassetid://95633120003456",
		Match = { "pet simulator", "tap heroes" },
		Urls = { RAW .. "thps99.lua" },
	},
	{
		Name = "Haze Seas",
		Desc = "Auto punch / farm",
		Icon = "rbxassetid://95336994655521",
		Match = { "haze seas", "haze" },
		Urls = { RAW .. "hs.lua" },
		Genv = KEYLESS,
	},
	{
		Name = "Build a Ring Farm",
		Desc = "Auto farm",
		Icon = "rbxassetid://131809011640166",
		Match = { "build a ring", "ring farm" },
		Urls = { RAW .. "barf.lua" },
	},
	{
		Name = "Evomon",
		Desc = "Auto hunt / evolve",
		Icon = "rbxassetid://112510549708715",
		Match = { "evomon" },
		Urls = { RAW .. "e.lua" },
	},
	{
		Name = "Evomon Gold V4",
		Desc = "Auto hunt / evolve / VIP farm",
		Icon = "rbxassetid://112510549708715",
		Match = { "evomon" },
		Urls = { RAW .. "egv4.lua" },
		Vip = true,
	},
}

-- ============================== SERVICES ==============================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")

if not game:IsLoaded() then
	game.Loaded:Wait()
end
while not Players.LocalPlayer do
	task.wait(0.1)
end
local LocalPlayer = Players.LocalPlayer

local queueOnTeleport = syn and syn.queue_on_teleport
	or queue_on_teleport
	or fluxus and fluxus.queue_on_teleport
	or queueonteleport

-- ============================== STATE ==============================

local state = {
	busy = false,
	page = "home",
	autoGame = nil,
	autoExpiresAt = nil,
}

-- ============================== AUTO EXECUTE ==============================

local function hasFileApi()
	return typeof(readfile) == "function" and typeof(writefile) == "function"
end

local function loaderSnippet()
	return 'loadstring(game:HttpGet("' .. Config.LoaderUrl .. '"))()'
end

local function clearAutoExec()
	if typeof(delfile) == "function" then
		pcall(delfile, Config.AutoExecFile)
		pcall(delfile, "autoexec/lzyhub_loader.lua")
		pcall(delfile, "autoexecute/lzyhub_loader.lua")
	end
end

local function readAutoExec()
	if not hasFileApi() then
		return nil
	end
	local ok, content = pcall(readfile, Config.AutoExecFile)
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
		clearAutoExec()
		return nil
	end
	return data
end

local function setAutoExec(gameName)
	if not gameName then
		state.autoGame, state.autoExpiresAt = nil, nil
		clearAutoExec()
		return true
	end
	if not hasFileApi() then
		return false
	end
	local data = {
		gameName = gameName,
		enabledAt = os.time(),
		expiresAt = os.time() + Config.AutoExecSeconds,
		durationHours = 24,
	}
	local ok = pcall(writefile, Config.AutoExecFile, HttpService:JSONEncode(data))
	pcall(writefile, "autoexec/lzyhub_loader.lua", loaderSnippet())
	pcall(writefile, "autoexecute/lzyhub_loader.lua", loaderSnippet())
	if typeof(queueOnTeleport) == "function" then
		pcall(queueOnTeleport, loaderSnippet())
	end
	if ok then
		state.autoGame, state.autoExpiresAt = gameName, data.expiresAt
	end
	return ok
end

-- ============================== THEME ==============================

local Theme = {
	Window = Color3.fromRGB(14, 16, 15),
	TopBar = Color3.fromRGB(18, 21, 20),
	Panel = Color3.fromRGB(11, 13, 12),
	Control = Color3.fromRGB(24, 28, 26),
	Border = Color3.fromRGB(38, 44, 41),
	Accent = Color3.fromRGB(160, 95, 245),
	AccentDim = Color3.fromRGB(58, 34, 92),
	Text = Color3.fromRGB(228, 232, 229),
	SubText = Color3.fromRGB(120, 128, 124),
	Danger = Color3.fromRGB(220, 90, 90),
	Success = Color3.fromRGB(90, 210, 140),
	Gold = Color3.fromRGB(255, 196, 64),
}

local WINDOW_TRANSPARENCY = 0.12
local CONTROL_TRANSPARENCY = 0.2

local TWEEN_FAST = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local TWEEN_PAGE = TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local TWEEN_POP = TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local TWEEN_SOFT = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

-- ============================== GUI HELPERS ==============================

local guiParent
pcall(function()
	if typeof(gethui) == "function" then
		guiParent = gethui()
	end
end)
if not guiParent then
	pcall(function()
		local core = game:GetService("CoreGui")
		if typeof(cloneref) == "function" then
			guiParent = cloneref(core)
		else
			guiParent = core
		end
	end)
end
if not guiParent then
	guiParent = LocalPlayer:WaitForChild("PlayerGui")
end

do
	local seen = {}
	local containers = { guiParent, LocalPlayer:FindFirstChildOfClass("PlayerGui"), game:GetService("CoreGui") }
	for _, container in ipairs(containers) do
		if container and not seen[container] then
			seen[container] = true
			for _, child in ipairs(container:GetChildren()) do
				if child.Name == "LzyHubLoader" or child.Name == "NR_Loader" then
					pcall(function()
						child:Destroy()
					end)
				end
			end
		end
	end
end

local function new(className, parent, props)
	local inst = Instance.new(className)
	for key, value in pairs(props or {}) do
		inst[key] = value
	end
	inst.Parent = parent
	return inst
end

local function makeCorner(parent, radius)
	return new("UICorner", parent, { CornerRadius = UDim.new(0, radius or 8) })
end

local function makeStroke(parent, color, thickness, transparency)
	return new("UIStroke", parent, {
		Color = color or Theme.Border,
		Thickness = thickness or 1,
		Transparency = transparency or 0.2,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

local function makeLabel(parent, props)
	local defaults = {
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextColor3 = Theme.Text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextWrapped = false,
	}
	for key, value in pairs(props or {}) do
		defaults[key] = value
	end
	return new("TextLabel", parent, defaults)
end

-- ============================== WINDOW ==============================

local screenGui = new("ScreenGui", guiParent, {
	Name = "LzyHubLoader",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 1000,
})

local WINDOW_W, WINDOW_H = 420, 330

local window = new("Frame", screenGui, {
	Name = "Window",
	Active = true,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(WINDOW_W, WINDOW_H),
	BackgroundColor3 = Theme.Window,
	BackgroundTransparency = WINDOW_TRANSPARENCY,
	BorderSizePixel = 0,
	ClipsDescendants = true,
})
makeCorner(window, 14)
makeStroke(window, Theme.Border, 1, 0.2)

local uiScale = new("UIScale", window, {})

local function fitScale()
	local camera = workspace.CurrentCamera
	local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
	local scale = math.min((viewport.X - 20) / WINDOW_W, (viewport.Y - 20) / WINDOW_H)
	if UserInputService.TouchEnabled then
		scale = scale * 0.78
	end
	uiScale.Scale = math.clamp(scale, 0.34, 1)
end
fitScale()

local function hookCamera()
	local camera = workspace.CurrentCamera
	if camera then
		pcall(function()
			camera:GetPropertyChangedSignal("ViewportSize"):Connect(fitScale)
		end)
	end
end
hookCamera()
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	fitScale()
	hookCamera()
end)

-- intro animation
do
	local target = uiScale.Scale
	uiScale.Scale = target * 0.9
	window.BackgroundTransparency = 1
	window.UIStroke.Transparency = 1
	TweenService:Create(uiScale, TWEEN_POP, { Scale = target }):Play()
	TweenService:Create(window, TWEEN_SOFT, { BackgroundTransparency = WINDOW_TRANSPARENCY }):Play()
	TweenService:Create(window.UIStroke, TWEEN_SOFT, { Transparency = 0.2 }):Play()
end

-- ============================== TOASTS ==============================

local toastHolder = new("Frame", screenGui, {
	Name = "Toasts",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -12, 1, -12),
	Size = UDim2.new(0, 250, 0, 0),
	AutomaticSize = Enum.AutomaticSize.Y,
	BackgroundTransparency = 1,
})
local toastLayout = new("UIListLayout", toastHolder, {
	Padding = UDim.new(0, 6),
	VerticalAlignment = Enum.VerticalAlignment.Bottom,
	HorizontalAlignment = Enum.HorizontalAlignment.Right,
	SortOrder = Enum.SortOrder.LayoutOrder,
})
local toastCounter = 0

local function toast(message, isError)
	toastCounter = toastCounter + 1
	local accent = isError and Theme.Danger or Theme.Accent
	local frame = new("Frame", toastHolder, {
		LayoutOrder = toastCounter,
		Size = UDim2.new(1, 0, 0, 44),
		BackgroundColor3 = Theme.Window,
		BackgroundTransparency = 0.05,
		BorderSizePixel = 0,
	})
	makeCorner(frame, 8)
	makeStroke(frame, accent, 1, 0)
	new("Frame", frame, {
		Size = UDim2.new(0, 3, 1, -12),
		Position = UDim2.new(0, 6, 0.5, -16),
		BackgroundColor3 = accent,
		BorderSizePixel = 0,
	})
	makeCorner(frame:FindFirstChildOfClass("Frame"), 2)
	local text = makeLabel(frame, {
		Position = UDim2.new(0, 16, 0, 0),
		Size = UDim2.new(1, -26, 1, 0),
		Text = message,
		TextSize = 12,
		TextWrapped = true,
	})
	local scale = new("UIScale", frame, { Scale = 0.85 })
	TweenService:Create(scale, TWEEN_POP, { Scale = 1 }):Play()
	task.delay(5, function()
		if not frame.Parent then
			return
		end
		TweenService:Create(frame, TWEEN_SOFT, { BackgroundTransparency = 1 }):Play()
		TweenService:Create(frame.UIStroke, TWEEN_SOFT, { Transparency = 1 }):Play()
		TweenService:Create(text, TWEEN_SOFT, { TextTransparency = 1 }):Play()
		task.wait(0.32)
		if frame.Parent then
			frame:Destroy()
		end
	end)
end

-- ============================== TOP BAR ==============================

local topBar = new("Frame", window, {
	Name = "TopBar",
	Active = true,
	Size = UDim2.new(1, 0, 0, 52),
	BackgroundColor3 = Theme.TopBar,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
})
makeCorner(topBar, 14)
new("Frame", topBar, {
	Size = UDim2.new(1, 0, 0, 14),
	Position = UDim2.new(0, 0, 1, -14),
	BackgroundColor3 = Theme.TopBar,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
})

local backButton = new("TextButton", topBar, {
	Name = "Back",
	Size = UDim2.fromOffset(26, 26),
	Position = UDim2.new(0, 12, 0.5, -13),
	BackgroundColor3 = Theme.Control,
	BackgroundTransparency = 1,
	AutoButtonColor = false,
	Text = "<",
	Font = Enum.Font.GothamBold,
	TextSize = 14,
	TextColor3 = Theme.SubText,
	Visible = false,
})
makeCorner(backButton, 8)

local logo = new("TextLabel", topBar, {
	Size = UDim2.fromOffset(32, 32),
	Position = UDim2.new(0, 14, 0.5, -16),
	BackgroundTransparency = 0,
	BackgroundColor3 = Theme.AccentDim,
	Font = Enum.Font.GothamBlack,
	Text = "LZ",
	TextColor3 = Theme.Text,
	TextSize = 13,
})
makeCorner(logo, 8)

local titleLabel = makeLabel(topBar, {
	Size = UDim2.new(1, -76, 0, 17),
	Position = UDim2.new(0, 56, 0, 10),
	Font = Enum.Font.GothamBold,
	Text = Config.Name,
	TextSize = 14,
})

local subtitleLabel = makeLabel(topBar, {
	Size = UDim2.new(1, -76, 0, 13),
	Position = UDim2.new(0, 56, 0, 27),
	Text = Config.Subtitle,
	TextColor3 = Theme.SubText,
	TextSize = 11,
})

local closeButton = new("TextButton", topBar, {
	Size = UDim2.fromOffset(26, 26),
	Position = UDim2.new(1, -36, 0.5, -13),
	BackgroundColor3 = Theme.Control,
	BackgroundTransparency = CONTROL_TRANSPARENCY,
	Text = "x",
	Font = Enum.Font.GothamBold,
	TextSize = 14,
	TextColor3 = Theme.SubText,
	AutoButtonColor = false,
})
makeCorner(closeButton, 8)
closeButton.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

local function hookHover(button, hoverColor, idleColor)
	button.MouseEnter:Connect(function()
		TweenService:Create(button, TWEEN_FAST, { TextColor3 = hoverColor or Theme.Text }):Play()
	end)
	button.MouseLeave:Connect(function()
		TweenService:Create(button, TWEEN_FAST, { TextColor3 = idleColor or Theme.SubText }):Play()
	end)
end
hookHover(closeButton, Theme.Danger)
hookHover(backButton, Theme.Text)

-- drag
do
	local dragging = false
	local dragStart, windowStart = nil, nil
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
				windowStart.X.Scale,
				windowStart.X.Offset + delta.X,
				windowStart.Y.Scale,
				windowStart.Y.Offset + delta.Y
			)
		end
	end)
end

UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Config.ToggleKey then
		window.Visible = not window.Visible
	end
end)

-- ============================== CONTENT / PAGES ==============================

local content = new("Frame", window, {
	Name = "Content",
	Position = UDim2.new(0, 0, 0, 52),
	Size = UDim2.new(1, 0, 1, -52),
	BackgroundTransparency = 1,
	ClipsDescendants = true,
})

local pagePos = { home = 0, games = 1, vip = -1 }
local pageSubtitle = { home = Config.Subtitle, games = "Pilih game", vip = "VIP scripts" }

local function createPage(name)
	return new("Frame", content, {
		Name = name,
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromScale(pagePos[name], 0),
		BackgroundTransparency = 1,
		Visible = name == "home",
	})
end

local pages = {
	home = createPage("home"),
	games = createPage("games"),
	vip = createPage("vip"),
}

local function showPage(name)
	if state.page == name or not pages[name] then
		return
	end
	local target = pagePos[name]
	state.page = name
	for key, page in pairs(pages) do
		page.Visible = true
		TweenService:Create(page, TWEEN_PAGE, {
			Position = UDim2.fromScale(pagePos[key] - target, 0),
		}):Play()
	end
	local isHome = name == "home"
	backButton.Visible = not isHome
	local logoX = isHome and 14 or 44
	local textX = isHome and 56 or 86
	TweenService:Create(logo, TWEEN_PAGE, { Position = UDim2.new(0, logoX, 0.5, -16) }):Play()
	TweenService:Create(titleLabel, TWEEN_PAGE, { Position = UDim2.new(0, textX, 0, 10) }):Play()
	TweenService:Create(subtitleLabel, TWEEN_PAGE, { Position = UDim2.new(0, textX, 0, 27) }):Play()
	subtitleLabel.Text = pageSubtitle[name]
	task.delay(0.28, function()
		for key, page in pairs(pages) do
			if key ~= state.page then
				page.Visible = false
			end
		end
	end)
end

backButton.MouseButton1Click:Connect(function()
	showPage("home")
end)

-- ============================== CURRENT GAME ==============================

local currentGameName = "Unknown game"
pcall(function()
	local info = MarketplaceService:GetProductInfo(game.PlaceId)
	if info and info.Name then
		currentGameName = info.Name
	end
end)

local function isCurrentGame(entry)
	if not entry.Match or #entry.Match == 0 then
		return false
	end
	local haystack = string.lower(currentGameName)
	for _, keyword in ipairs(entry.Match) do
		if string.find(haystack, string.lower(keyword), 1, true) then
			return true
		end
	end
	return false
end

local function findGame(name)
	for _, entry in ipairs(GAMES) do
		if entry.Name == name then
			return entry
		end
	end
	return nil
end

-- ============================== ROWS ==============================

local statusLabels = {}
local autoButtons = {}
local gamesRows = {}
local vipRows = {}

local function setStatus(entry, text, color)
	local label = statusLabels[entry]
	if label then
		label.Text = text
		label.TextColor3 = color or Theme.SubText
	end
end

local function buildRow(entry, parent, order, registry)
	local isCurrent = isCurrentGame(entry)
	local row = new("TextButton", parent, {
		Name = entry.Name,
		LayoutOrder = order,
		Size = UDim2.new(1, -6, 0, 70),
		BackgroundColor3 = Theme.Panel,
		BackgroundTransparency = 0.05,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = "",
		TextTransparency = 1,
	})
	makeCorner(row, 10)
	makeStroke(row, isCurrent and Theme.Accent or Theme.Border, 1, isCurrent and 0 or 0.2)

	local iconBox = new("Frame", row, {
		Size = UDim2.fromOffset(44, 44),
		Position = UDim2.new(0, 10, 0, 13),
		BackgroundColor3 = Theme.AccentDim,
		BorderSizePixel = 0,
	})
	makeCorner(iconBox, 10)
	makeLabel(iconBox, {
		Size = UDim2.fromScale(1, 1),
		Font = Enum.Font.GothamBlack,
		Text = string.upper(string.sub(entry.Name, 1, 1)),
		TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Center,
	})
	if entry.Icon and entry.Icon ~= "" then
		local img = new("ImageLabel", iconBox, {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = entry.Icon,
		})
		makeCorner(img, 10)
	end

	makeLabel(row, {
		Position = UDim2.new(0, 64, 0, 7),
		Size = UDim2.new(1, -152, 0, 18),
		Font = Enum.Font.GothamBold,
		Text = entry.Name,
		TextSize = 13,
	})
	makeLabel(row, {
		Position = UDim2.new(0, 64, 0, 26),
		Size = UDim2.new(1, -152, 0, 14),
		Text = entry.Desc or "",
		TextColor3 = Theme.SubText,
		TextSize = 11,
	})
	statusLabels[entry] = makeLabel(row, {
		Position = UDim2.new(0, 64, 0, 44),
		Size = UDim2.new(1, -152, 0, 14),
		Font = Enum.Font.GothamBold,
		Text = isCurrent and "GAME INI" or "",
		TextColor3 = isCurrent and Theme.Accent or Theme.SubText,
		TextSize = 10,
	})

	local runButton = new("TextButton", row, {
		Size = UDim2.fromOffset(70, 28),
		Position = UDim2.new(1, -82, 0, 9),
		BackgroundColor3 = Theme.Accent,
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Font = Enum.Font.GothamBold,
		Text = "RUN",
		TextColor3 = Theme.Text,
		TextSize = 11,
	})
	makeCorner(runButton, 8)
	runButton.MouseEnter:Connect(function()
		TweenService:Create(runButton, TWEEN_FAST, { BackgroundTransparency = 0.25 }):Play()
	end)
	runButton.MouseLeave:Connect(function()
		TweenService:Create(runButton, TWEEN_FAST, { BackgroundTransparency = 0 }):Play()
	end)

	local autoButton = new("TextButton", row, {
		Size = UDim2.fromOffset(70, 22),
		Position = UDim2.new(1, -82, 0, 41),
		BackgroundColor3 = Theme.Control,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Font = Enum.Font.GothamBold,
		Text = "AUTO 24J",
		TextColor3 = Theme.SubText,
		TextSize = 9,
	})
	makeCorner(autoButton, 7)
	autoButtons[entry] = autoButton

	registry[#registry + 1] = { entry = entry, row = row }
	return row
end

-- NOTE: executeGame & row handlers are attached after they are defined below
local executeGame

local function attachRowHandlers(registry)
	for _, item in ipairs(registry) do
		local entry, row = item.entry, item.row
		local autoButton = autoButtons[entry]
		row.MouseButton1Click:Connect(function()
			executeGame(entry)
		end)
		for _, child in ipairs(row:GetChildren()) do
			if child:IsA("TextButton") and child ~= autoButton then
				child.MouseButton1Click:Connect(function()
					executeGame(entry)
				end)
			end
		end
		autoButton.MouseButton1Click:Connect(function()
			if state.autoGame == entry.Name then
				setAutoExec(nil)
			elseif setAutoExec(entry.Name) then
				toast("Auto Execute 24 jam: " .. entry.Name)
			else
				toast("Executor ini gak support writefile.", true)
			end
			refreshAutoUI()
		end)
		row.MouseEnter:Connect(function()
			TweenService:Create(row, TWEEN_FAST, { BackgroundTransparency = 0 }):Play()
		end)
		row.MouseLeave:Connect(function()
			TweenService:Create(row, TWEEN_FAST, { BackgroundTransparency = 0.05 }):Play()
		end)
	end
end

-- ============================== HOME PAGE ==============================

local homePage = pages.home

makeLabel(homePage, {
	Position = UDim2.new(0, 16, 0, 10),
	Size = UDim2.new(1, -32, 0, 14),
	Font = Enum.Font.GothamBold,
	Text = "GAME SAAT INI",
	TextColor3 = Theme.SubText,
	TextSize = 10,
})

makeLabel(homePage, {
	Position = UDim2.new(0, 16, 0, 24),
	Size = UDim2.new(1, -32, 0, 22),
	Font = Enum.Font.GothamBold,
	Text = currentGameName,
	TextSize = 15,
})

local chooseButton = new("TextButton", homePage, {
	Size = UDim2.new(1, -32, 0, 52),
	Position = UDim2.new(0, 16, 0, 54),
	BackgroundColor3 = Theme.Accent,
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "",
})
makeCorner(chooseButton, 12)
makeLabel(chooseButton, {
	Position = UDim2.new(0, 14, 0, 0),
	Size = UDim2.new(1, -100, 1, 0),
	Font = Enum.Font.GothamBold,
	Text = "PILIH GAME",
	TextSize = 15,
})
local gameCount = 0
for _, entry in ipairs(GAMES) do
	if not entry.Vip then
		gameCount = gameCount + 1
	end
end
makeLabel(chooseButton, {
	Position = UDim2.new(1, -86, 0, 0),
	Size = UDim2.fromOffset(74, 52),
	Font = Enum.Font.GothamBold,
	Text = tostring(gameCount) .. " script",
	TextColor3 = Color3.fromRGB(235, 226, 255),
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Right,
})
chooseButton.MouseButton1Click:Connect(function()
	showPage("games")
end)

local vipButton = new("TextButton", homePage, {
	Size = UDim2.new(1, -32, 0, 40),
	Position = UDim2.new(0, 16, 0, 114),
	BackgroundColor3 = Theme.Control,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "",
})
makeCorner(vipButton, 10)
makeStroke(vipButton, Theme.Border, 1, 0.2)
makeLabel(vipButton, {
	Position = UDim2.new(0, 14, 0, 0),
	Size = UDim2.new(1, -110, 1, 0),
	Font = Enum.Font.GothamBold,
	Text = "VIP SCRIPTS",
	TextColor3 = Theme.Gold,
	TextSize = 12,
})
local vipCount = 0
for _, entry in ipairs(GAMES) do
	if entry.Vip then
		vipCount = vipCount + 1
	end
end
makeLabel(vipButton, {
	Position = UDim2.new(1, -96, 0, 0),
	Size = UDim2.fromOffset(84, 40),
	Font = Enum.Font.Gotham,
	Text = tostring(vipCount) .. " script",
	TextColor3 = Theme.SubText,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Right,
})
vipButton.MouseButton1Click:Connect(function()
	showPage("vip")
end)

-- Auto execute banner
local banner = new("Frame", homePage, {
	Name = "AutoBanner",
	Size = UDim2.new(1, -32, 0, 48),
	Position = UDim2.new(0, 16, 0, 162),
	BackgroundColor3 = Theme.Panel,
	BackgroundTransparency = 0.05,
	BorderSizePixel = 0,
	Visible = false,
})
makeCorner(banner, 10)
makeStroke(banner, Theme.Accent, 1, 0)
local bannerLabel = makeLabel(banner, {
	Position = UDim2.new(0, 12, 0, 0),
	Size = UDim2.new(1, -104, 1, 0),
	Font = Enum.Font.GothamBold,
	Text = "",
	TextSize = 11,
	TextWrapped = true,
})
local cancelButton = new("TextButton", banner, {
	Size = UDim2.fromOffset(76, 28),
	Position = UDim2.new(1, -88, 0.5, -14),
	BackgroundColor3 = Theme.Control,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Font = Enum.Font.GothamBold,
	Text = "STOP",
	TextColor3 = Theme.Danger,
	TextSize = 10,
})
makeCorner(cancelButton, 8)
cancelButton.MouseButton1Click:Connect(function()
	setAutoExec(nil)
	refreshAutoUI()
	toast("Auto Execute dimatiin.")
end)

makeLabel(homePage, {
	Position = UDim2.new(0, 16, 1, -52),
	Size = UDim2.new(1, -32, 0, 18),
	Font = Enum.Font.GothamBold,
	Text = "Halo, " .. LocalPlayer.DisplayName,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Center,
})
makeLabel(homePage, {
	Position = UDim2.new(0, 16, 1, -32),
	Size = UDim2.new(1, -32, 0, 16),
	Text = "Tanpa key  •  RightShift buat sembunyiin loader",
	TextColor3 = Theme.SubText,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Center,
})

-- ============================== GAMES PAGE ==============================

local gamesPage = pages.games

local searchBox = new("TextBox", gamesPage, {
	Size = UDim2.new(1, -24, 0, 30),
	Position = UDim2.new(0, 12, 0, 10),
	BackgroundColor3 = Theme.Panel,
	BackgroundTransparency = 0.05,
	BorderSizePixel = 0,
	Font = Enum.Font.Gotham,
	PlaceholderText = "Cari script...",
	PlaceholderColor3 = Theme.SubText,
	Text = "",
	TextColor3 = Theme.Text,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	ClearTextOnFocus = false,
})
makeCorner(searchBox, 8)
makeStroke(searchBox, Theme.Border, 1, 0.2)
new("UIPadding", searchBox, { PaddingLeft = UDim.new(0, 10) })

local gamesList = new("ScrollingFrame", gamesPage, {
	Size = UDim2.new(1, -24, 1, -58),
	Position = UDim2.new(0, 12, 0, 48),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = Theme.Accent,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
})
new("UIListLayout", gamesList, {
	Padding = UDim.new(0, 8),
	SortOrder = Enum.SortOrder.LayoutOrder,
})

-- current game first
local sortedGames = {}
for _, entry in ipairs(GAMES) do
	if not entry.Vip then
		sortedGames[#sortedGames + 1] = entry
	end
end
table.sort(sortedGames, function(a, b)
	local ac, bc = isCurrentGame(a), isCurrentGame(b)
	if ac ~= bc then
		return ac
	end
	return a.Name < b.Name
end)

for index, entry in ipairs(sortedGames) do
	buildRow(entry, gamesList, index, gamesRows)
end

local vipList = new("ScrollingFrame", pages.vip, {
	Size = UDim2.new(1, -24, 1, -24),
	Position = UDim2.new(0, 12, 0, 12),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = Theme.Gold,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
})
new("UIListLayout", vipList, {
	Padding = UDim.new(0, 8),
	SortOrder = Enum.SortOrder.LayoutOrder,
})

local vipOrder = 0
for _, entry in ipairs(GAMES) do
	if entry.Vip then
		vipOrder = vipOrder + 1
		buildRow(entry, vipList, vipOrder, vipRows)
	end
end

local function filterGames(query)
	query = string.lower(query or "")
	for _, item in ipairs(gamesRows) do
		local entry = item.entry
		local haystack = string.lower(entry.Name .. " " .. (entry.Desc or ""))
		local visible = query == "" or string.find(haystack, query, 1, true) ~= nil
		item.row.Visible = visible
	end
end

searchBox.Changed:Connect(function(property)
	if property == "Text" then
		filterGames(searchBox.Text)
	end
end)

-- ============================== EXECUTE ==============================

local function applyGenv(entry)
	if not entry.Genv then
		return
	end
	local targets = {}
	pcall(function()
		if typeof(getgenv) == "function" then
			targets[#targets + 1] = getgenv()
		end
	end)
	targets[#targets + 1] = _G
	for _, env in ipairs(targets) do
		if type(env) == "table" then
			for key, value in pairs(entry.Genv) do
				env[key] = value
			end
		end
	end
end

function executeGame(entry)
	if state.busy then
		toast("Sabar, masih loading...", true)
		return
	end
	state.busy = true
	setStatus(entry, "Mengunduh...", Theme.Accent)

	local source = nil
	for _, url in ipairs(entry.Urls) do
		local ok, body = pcall(function()
			return game:HttpGet(url .. "?t=" .. tostring(os.time()), true)
		end)
		if ok and type(body) == "string" and #body > 200 then
			local head = string.sub(body, 1, 200)
			if not string.find(head, "<!DOCTYPE", 1, true) and not string.find(head, "<html", 1, true) then
				source = body
				break
			end
		end
	end

	if not source then
		state.busy = false
		setStatus(entry, "Gagal unduh", Theme.Danger)
		toast("Gagal download script.", true)
		return
	end

	setStatus(entry, "Menjalankan...", Theme.Accent)
	applyGenv(entry)

	local chunk, compileError = loadstring(source, "LzyHub_" .. entry.Name)
	if not chunk then
		state.busy = false
		setStatus(entry, "Script rusak", Theme.Danger)
		warn("[Lzy Hub] Compile error (" .. entry.Name .. "): " .. tostring(compileError))
		toast("Script rusak / gagal compile.", true)
		return
	end

	local ok, runError = pcall(chunk)
	state.busy = false
	if not ok then
		setStatus(entry, "Error (F9)", Theme.Danger)
		warn("[Lzy Hub] Runtime error (" .. entry.Name .. "): " .. tostring(runError))
		toast("Error pas jalan, cek F9.", true)
		return
	end

	setStatus(entry, "Loaded", Theme.Success)
	toast(entry.Name .. " loaded.")
	window.Visible = false
end

attachRowHandlers(gamesRows)
attachRowHandlers(vipRows)

-- ============================== AUTO UI ==============================

local function hoursLeft()
	if not state.autoExpiresAt then
		return 0
	end
	return math.max(0, math.ceil((state.autoExpiresAt - os.time()) / 3600))
end

function refreshAutoUI()
	for entry, button in pairs(autoButtons) do
		if state.autoGame == entry.Name then
			button.Text = "AUTO ON"
			button.BackgroundColor3 = Theme.Accent
			button.TextColor3 = Theme.Text
		else
			button.Text = "AUTO 24J"
			button.BackgroundColor3 = Theme.Control
			button.TextColor3 = Theme.SubText
		end
	end
	if state.autoGame then
		bannerLabel.Text = "Auto Execute: " .. state.autoGame .. " (" .. tostring(hoursLeft()) .. " jam lagi)"
		banner.Visible = true
	else
		banner.Visible = false
	end
end

local savedAuto = readAutoExec()
if savedAuto then
	state.autoGame = savedAuto.gameName
	state.autoExpiresAt = savedAuto.expiresAt
end
refreshAutoUI()

task.spawn(function()
	while screenGui.Parent do
		task.wait(30)
		if state.autoGame then
			bannerLabel.Text = "Auto Execute: " .. state.autoGame .. " (" .. tostring(hoursLeft()) .. " jam lagi)"
		end
	end
end)

-- auto run kalau game yang sama dibuka lagi
if savedAuto then
	local entry = findGame(savedAuto.gameName)
	if entry and isCurrentGame(entry) then
		task.spawn(function()
			for seconds = 2, 1, -1 do
				if state.autoGame ~= entry.Name then
					return
				end
				bannerLabel.Text = "Auto Execute: " .. entry.Name .. " mulai " .. tostring(seconds) .. "..."
				task.wait(1)
			end
			if state.autoGame == entry.Name then
				executeGame(entry)
			end
		end)
	end
end
