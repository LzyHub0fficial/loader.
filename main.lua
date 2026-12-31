--[[
	Lzy Hub — Loader (rebuilt from scratch)
	Compact loader: Home -> Choose Game, current-game detection,
	Auto Execute (24 hours) with cancel banner, execute status per row,
	toasts, draggable window, automatic scaling, RightShift toggle.

	No key system for now and no Discord get-key link. A key system can
	be added later in front of the Home page.
]]

-- ============================== CONFIG ==============================

local Config = {
	LoaderName = "Lzy Hub",
	Subtitle = "Free Script Loader",
	ToggleKey = Enum.KeyCode.RightShift,
	Accent = Color3.fromRGB(160, 95, 245),
	LoaderUrl = "https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua",
	Games = {
		{
			Name = "Chop Tree and Grow an Egg",
			Description = "Auto Chop / Collect Fruit / Eggs / ESP",
			Badge = "FREE",
			Initial = "CT",
			Match = { "chop a tree and grow an egg", "chop tree and grow an egg", "potong pohon" },
			Urls = {
				"https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/games/chop-tree.lua",
			},
		},
		{
			Name = "Lzy Hub Script",
			Description = "From your Lzu-hub repo",
			Badge = "PREMIUM",
			Initial = "LZ",
			Match = { "chop a tree and grow an egg", "chop tree and grow an egg", "potong pohon" },
			Urls = {
				"https://raw.githubusercontent.com/muhawalrajab-glitch/Lzu-hub/main/lzyhub.txt",
				"https://cdn.jsdelivr.net/gh/muhawalrajab-glitch/Lzu-hub@main/lzyhub.txt",
				"https://raw.githack.com/muhawalrajab-glitch/Lzu-hub/main/lzyhub.txt",
			},
		},
	},
}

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
	Window = Color3.fromRGB(14, 16, 15),
	TopBar = Color3.fromRGB(18, 21, 20),
	Panel = Color3.fromRGB(11, 13, 12),
	Control = Color3.fromRGB(24, 28, 26),
	Border = Color3.fromRGB(38, 44, 41),
	Accent = Config.Accent,
	AccentDim = Color3.fromRGB(58, 34, 92),
	Text = Color3.fromRGB(228, 232, 229),
	SubText = Color3.fromRGB(120, 128, 124),
	Danger = Color3.fromRGB(220, 90, 90),
	Success = Color3.fromRGB(90, 210, 140),
	Gold = Color3.fromRGB(255, 196, 64),
}

local state = { busy = false, autoGame = nil, autoExpiresAt = nil, page = "home" }

-- ============================== AUTO EXECUTE FILE ==============================

local function hasFileApi()
	return typeof(readfile) == "function" and typeof(writefile) == "function"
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
		state.autoGame, state.autoExpiresAt = nil, nil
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
		state.autoGame, state.autoExpiresAt = gameName, data.expiresAt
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
		if typeof(cloneref) == "function" then
			return cloneref(game:GetService("CoreGui"))
		end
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
		Transparency = transparency or 0.2,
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
		TextSize = textSize or 12,
		TextWrapped = true,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = align or Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
	}, parent)
end

local function button(parent, text, size, position, bg, textSize)
	local btn = create("TextButton", {
		Size = size,
		Position = position,
		BackgroundColor3 = bg or Theme.Control,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = Theme.Text,
		TextSize = textSize or 12,
	}, parent)
	corner(btn, 8)
	return btn
end

-- ============================== WINDOW ==============================

local guiParent = getGuiParent()
for _, parent in ipairs({ guiParent, LocalPlayer:FindFirstChildOfClass("PlayerGui") }) do
	if parent then
		for _, old in ipairs(parent:GetChildren()) do
			if old.Name == "LzyHubLoader" then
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

local WINDOW_W, WINDOW_H = 420, 330
local window = create("Frame", {
	Name = "Window",
	Active = true,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(WINDOW_W, WINDOW_H),
	BackgroundColor3 = Theme.Window,
	BackgroundTransparency = 0.12,
	BorderSizePixel = 0,
	ClipsDescendants = true,
}, screenGui)
corner(window, 14)
stroke(window)

local uiScale = create("UIScale", { Parent = window })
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
if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitScale)
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	fitScale()
	if workspace.CurrentCamera then
		workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitScale)
	end
end)

-- Toasts
local toastHolder = create("Frame", {
	Name = "Toasts",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -12, 1, -12),
	Size = UDim2.new(0, 250, 0, 0),
	AutomaticSize = Enum.AutomaticSize.Y,
	BackgroundTransparency = 1,
}, screenGui)
create("UIListLayout", {
	Parent = toastHolder,
	Padding = UDim.new(0, 6),
	VerticalAlignment = Enum.VerticalAlignment.Bottom,
	HorizontalAlignment = Enum.HorizontalAlignment.Right,
	SortOrder = Enum.SortOrder.LayoutOrder,
})
local toastCount = 0
local function toast(message, isError)
	toastCount = toastCount + 1
	local frame = create("Frame", {
		LayoutOrder = toastCount,
		Size = UDim2.new(1, 0, 0, 44),
		BackgroundColor3 = Theme.Window,
		BackgroundTransparency = 0.05,
		BorderSizePixel = 0,
	}, toastHolder)
	corner(frame, 8)
	stroke(frame, isError and Theme.Danger or Theme.Accent)
	local bar = create("Frame", {
		Size = UDim2.new(0, 3, 1, -12),
		Position = UDim2.new(0, 6, 0.5, -16),
		BackgroundColor3 = isError and Theme.Danger or Theme.Accent,
		BorderSizePixel = 0,
	}, frame)
	corner(bar, 2)
	label(frame, message, UDim2.new(1, -26, 1, 0), UDim2.new(0, 16, 0, 0), 12)
	task.delay(5, function()
		if frame.Parent then
			frame:Destroy()
		end
	end)
end

-- Top bar
local topBar = create("Frame", {
	Name = "TopBar",
	Active = true,
	Size = UDim2.new(1, 0, 0, 52),
	BackgroundColor3 = Theme.TopBar,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
}, window)
corner(topBar, 14)
create("Frame", {
	Size = UDim2.new(1, 0, 0, 14),
	Position = UDim2.new(0, 0, 1, -14),
	BackgroundColor3 = Theme.TopBar,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
}, topBar)

local backButton = button(topBar, "<", UDim2.fromOffset(26, 26), UDim2.new(0, 12, 0.5, -13), Theme.Control, 14)
backButton.BackgroundTransparency = 1
backButton.TextColor3 = Theme.SubText
backButton.Visible = false
local logo = label(topBar, "LZ", UDim2.fromOffset(32, 32), UDim2.new(0, 14, 0.5, -16), 13, true, Theme.Text, Enum.TextXAlignment.Center)
logo.BackgroundTransparency = 0
logo.BackgroundColor3 = Theme.AccentDim
logo.Font = Enum.Font.GothamBlack
corner(logo, 8)
local titleLabel = label(topBar, Config.LoaderName, UDim2.new(1, -110, 0, 17), UDim2.new(0, 56, 0, 10), 14, true)
local subtitleLabel = label(topBar, Config.Subtitle, UDim2.new(1, -110, 0, 13), UDim2.new(0, 56, 0, 27), 11, false, Theme.SubText)
local closeButton = button(topBar, "x", UDim2.fromOffset(26, 26), UDim2.new(1, -36, 0.5, -13), Theme.Control, 14)
closeButton.TextColor3 = Theme.SubText
closeButton.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

-- Dragging
do
	local dragging, dragStart, windowStart = false, nil, nil
	topBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, windowStart = true, input.Position, window.Position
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
			window.Position = UDim2.new(windowStart.X.Scale, windowStart.X.Offset + delta.X, windowStart.Y.Scale, windowStart.Y.Offset + delta.Y)
		end
	end)
end

UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Config.ToggleKey then
		window.Visible = not window.Visible
	end
end)

-- Pages with slide transition
local content = create("Frame", {
	Name = "Content",
	Position = UDim2.new(0, 0, 0, 52),
	Size = UDim2.new(1, 0, 1, -52),
	BackgroundTransparency = 1,
	ClipsDescendants = true,
}, window)
local pageOrder = { home = 0, games = 1 }
local pages = {}
for name, order in pairs(pageOrder) do
	pages[name] = create("Frame", {
		Name = name,
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromScale(order, 0),
		BackgroundTransparency = 1,
		Visible = name == "home",
	}, content)
end
local subtitles = { home = Config.Subtitle, games = "Choose a game" }
local function showPage(name)
	if state.page == name then
		return
	end
	state.page = name
	local target = pageOrder[name]
	for pageName, page in pairs(pages) do
		page.Visible = true
		TweenService:Create(page, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = UDim2.fromScale(pageOrder[pageName] - target, 0),
		}):Play()
	end
	local isHome = name == "home"
	backButton.Visible = not isHome
	local logoX = isHome and 14 or 44
	local textX = isHome and 56 or 86
	TweenService:Create(logo, TweenInfo.new(0.26), { Position = UDim2.new(0, logoX, 0.5, -16) }):Play()
	TweenService:Create(titleLabel, TweenInfo.new(0.26), { Position = UDim2.new(0, textX, 0, 10) }):Play()
	TweenService:Create(subtitleLabel, TweenInfo.new(0.26), { Position = UDim2.new(0, textX, 0, 27) }):Play()
	subtitleLabel.Text = subtitles[name]
	task.delay(0.28, function()
		for pageName, page in pairs(pages) do
			if pageName ~= state.page then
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
	local haystack = string.lower(currentGameName)
	for _, keyword in ipairs(entry.Match or {}) do
		if string.find(haystack, string.lower(keyword), 1, true) then
			return true
		end
	end
	return false
end
local function findGame(name)
	for _, entry in ipairs(Config.Games) do
		if entry.Name == name then
			return entry
		end
	end
	return nil
end

-- ============================== HOME ==============================

local home = pages.home
label(home, "Current game", UDim2.new(1, -32, 0, 16), UDim2.new(0, 16, 0, 16), 11, true, Theme.SubText)
label(home, currentGameName, UDim2.new(1, -32, 0, 22), UDim2.new(0, 16, 0, 34), 15, true)
local chooseButton = button(home, "CHOOSE GAME", UDim2.new(1, -32, 0, 52), UDim2.new(0, 16, 0, 78), Theme.Accent, 16)
chooseButton.BackgroundTransparency = 0
chooseButton.MouseButton1Click:Connect(function()
	showPage("games")
end)
label(home, tostring(#Config.Games) .. " scripts available", UDim2.new(1, -32, 0, 18), UDim2.new(0, 16, 0, 142), 12, false, Theme.SubText, Enum.TextXAlignment.Center)
local userLabel = label(home, LocalPlayer.DisplayName, UDim2.new(1, -32, 0, 20), UDim2.new(0, 16, 1, -64), 13, true, Theme.Text, Enum.TextXAlignment.Center)
label(home, "No key needed for now  •  RightShift to hide / show", UDim2.new(1, -32, 0, 16), UDim2.new(0, 16, 1, -40), 11, false, Theme.SubText, Enum.TextXAlignment.Center)

-- Auto Execute banner (countdown + cancel)
local banner = create("Frame", {
	Name = "AutoBanner",
	Size = UDim2.new(1, -32, 0, 46),
	Position = UDim2.new(0, 16, 0, 168),
	BackgroundColor3 = Theme.Panel,
	BackgroundTransparency = 0.05,
	BorderSizePixel = 0,
	Visible = false,
}, home)
corner(banner, 10)
stroke(banner, Theme.Accent)
local bannerLabel = label(banner, "", UDim2.new(1, -110, 1, 0), UDim2.new(0, 12, 0, 0), 12, true)
local cancelButton = button(banner, "CANCEL", UDim2.fromOffset(82, 30), UDim2.new(1, -94, 0.5, -15), Theme.Control, 11)
cancelButton.TextColor3 = Theme.Danger
local autoCancelled = false
cancelButton.MouseButton1Click:Connect(function()
	autoCancelled = true
	banner.Visible = false
	toast("Auto Execute cancelled.")
end)

-- ============================== EXECUTE ==============================

local rowStatus = {}
local function setStatus(entry, text, color)
	local status = rowStatus[entry.Name]
	if status then
		status.Text = text
		status.TextColor3 = color or Theme.SubText
	end
end

local function executeGame(entry)
	if state.busy then
		return
	end
	state.busy = true
	setStatus(entry, "Fetching...", Theme.Accent)
	local source, lastError = nil, nil
	for _, url in ipairs(entry.Urls) do
		local ok, body = pcall(function()
			return game:HttpGet(url .. "?t=" .. tostring(os.time()), true)
		end)
		if ok and type(body) == "string" and #body > 200
			and not string.find(string.sub(body, 1, 200), "<!DOCTYPE", 1, true)
			and not string.find(string.sub(body, 1, 200), "<html", 1, true) then
			source = body
			break
		end
		lastError = body
	end
	if not source then
		state.busy = false
		warn("[Lzy Hub] Download failed: " .. tostring(lastError))
		setStatus(entry, "Download failed", Theme.Danger)
		toast("Failed to download script.", true)
		return
	end
	setStatus(entry, "Loading...", Theme.Accent)
	local chunk, compileError = loadstring(source, "LzyHub")
	if not chunk then
		state.busy = false
		warn("[Lzy Hub] Compile error: " .. tostring(compileError))
		setStatus(entry, "Script corrupt", Theme.Danger)
		toast("Script corrupt, try again.", true)
		return
	end
	local ok, runError = pcall(chunk)
	state.busy = false
	if not ok then
		warn("[Lzy Hub] Runtime error: " .. tostring(runError))
		setStatus(entry, "Error (F9)", Theme.Danger)
		toast("Script error. Check console (F9).", true)
		return
	end
	setStatus(entry, "Loaded", Theme.Success)
	window.Visible = false
	toast(entry.Name .. " loaded. RightShift shows the loader.")
end

-- ============================== GAMES ==============================

local gameList = create("ScrollingFrame", {
	Size = UDim2.new(1, -24, 1, -24),
	Position = UDim2.new(0, 12, 0, 12),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = Theme.Accent,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, pages.games)
create("UIListLayout", {
	Parent = gameList,
	Padding = UDim.new(0, 8),
	SortOrder = Enum.SortOrder.LayoutOrder,
})

local autoPills = {}
local function refreshAutoPills()
	for name, pill in pairs(autoPills) do
		if state.autoGame == name and state.autoExpiresAt then
			local hoursLeft = math.max(0, math.ceil((state.autoExpiresAt - os.time()) / 3600))
			pill.Text = "Auto Execute: " .. tostring(hoursLeft) .. "h left"
			pill.BackgroundColor3 = Theme.Accent
			pill.BackgroundTransparency = 0
		else
			pill.Text = "Auto Execute: OFF"
			pill.BackgroundColor3 = Theme.Control
			pill.BackgroundTransparency = 0.1
		end
	end
end

-- Current game rows first
local sortedGames = {}
for _, entry in ipairs(Config.Games) do
	table.insert(sortedGames, entry)
end
table.sort(sortedGames, function(a, b)
	return isCurrentGame(a) and not isCurrentGame(b)
end)

for index, entry in ipairs(sortedGames) do
	local current = isCurrentGame(entry)
	local row = create("TextButton", {
		Name = entry.Name,
		LayoutOrder = index,
		Size = UDim2.new(1, -6, 0, 84),
		BackgroundColor3 = Theme.Panel,
		BackgroundTransparency = 0.05,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = "",
	}, gameList)
	corner(row, 10)
	stroke(row, current and Theme.Accent or Theme.Border, current and 0 or 0.2)
	local icon = label(row, entry.Initial, UDim2.fromOffset(44, 44), UDim2.new(0, 10, 0, 10), 14, true, Theme.Text, Enum.TextXAlignment.Center)
	icon.BackgroundTransparency = 0
	icon.BackgroundColor3 = Theme.AccentDim
	icon.Font = Enum.Font.GothamBlack
	corner(icon, 10)
	label(row, entry.Name, UDim2.new(1, -180, 0, 20), UDim2.new(0, 64, 0, 8), 13, true)
	label(row, entry.Description, UDim2.new(1, -180, 0, 18), UDim2.new(0, 64, 0, 28), 11, false, Theme.SubText)
	local badgeText = current and "CURRENT GAME" or entry.Badge
	local badge = label(row, badgeText, UDim2.fromOffset(96, 20), UDim2.new(1, -140, 0, 10), 9, true,
		current and Theme.Accent or (entry.Badge == "PREMIUM" and Theme.Gold or Theme.Success),
		Enum.TextXAlignment.Center)
	badge.BackgroundTransparency = 0
	badge.BackgroundColor3 = Theme.Control
	corner(badge, 10)
	local chevron = label(row, ">", UDim2.fromOffset(28, 28), UDim2.new(1, -38, 0, 8), 16, true, Theme.SubText, Enum.TextXAlignment.Center)
	rowStatus[entry.Name] = label(row, "", UDim2.fromOffset(110, 18), UDim2.new(1, -122, 1, -26), 11, true, Theme.SubText, Enum.TextXAlignment.Right)
	local autoPill = button(row, "Auto Execute: OFF", UDim2.fromOffset(150, 24), UDim2.new(0, 64, 1, -32), Theme.Control, 11)
	autoPills[entry.Name] = autoPill
	autoPill.MouseButton1Click:Connect(function()
		if state.autoGame == entry.Name then
			setAutoExecute(nil)
			toast("Auto Execute off for " .. entry.Name .. ".")
		elseif setAutoExecute(entry.Name) then
			toast(entry.Name .. " will auto execute for 24 hours.")
		else
			toast("This executor does not support writefile.", true)
		end
		refreshAutoPills()
	end)
	row.MouseButton1Click:Connect(function()
		executeGame(entry)
	end)
	row.MouseEnter:Connect(function()
		chevron.TextColor3 = Theme.Text
	end)
	row.MouseLeave:Connect(function()
		chevron.TextColor3 = Theme.SubText
	end)
end

-- ============================== START ==============================

local savedAuto = readAutoExecute()
if savedAuto then
	state.autoGame, state.autoExpiresAt = savedAuto.gameName, savedAuto.expiresAt
end
refreshAutoPills()

if savedAuto then
	local entry = findGame(savedAuto.gameName)
	if entry and isCurrentGame(entry) then
		banner.Visible = true
		task.spawn(function()
			for seconds = 2, 1, -1 do
				if autoCancelled then
					return
				end
				bannerLabel.Text = "Auto Execute: " .. entry.Name .. " in " .. tostring(seconds) .. "..."
				task.wait(1)
			end
			if not autoCancelled then
				banner.Visible = false
				executeGame(entry)
			end
		end)
	end
end
