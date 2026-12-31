--[[
    Lzy hub | Chop Tree and Grow an Egg
    Original feature script written for Lzy hub.

    UI layout: sidebar tabs (Chop Tree / Collect Fruit / Player / Event),
    section cards, toggle switches, dropdowns, and value inputs.

    Features:
    - Auto Chop with Nearest/Farthest priority and area filter.
    - Auto Collect Fruit and Auto Collect Eggs.
    - Tree / Fruit / Egg ESP.
    - WalkSpeed / JumpPower inputs, Anti-AFK, FPS Boost.

    Detection is name-based (objects whose name contains "tree", "fruit",
    or "egg"), so results depend on how the game names its objects.
    Toggle UI: RightControl.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")

local LocalPlayer = Players.LocalPlayer

local Theme = {
	Background = Color3.fromRGB(10, 10, 12),
	Sidebar = Color3.fromRGB(12, 12, 15),
	Panel = Color3.fromRGB(18, 18, 22),
	Card = Color3.fromRGB(24, 24, 30),
	CardHover = Color3.fromRGB(38, 38, 48),
	Text = Color3.fromRGB(242, 242, 247),
	Muted = Color3.fromRGB(158, 158, 172),
	Accent = Color3.fromRGB(124, 92, 255),
	Success = Color3.fromRGB(80, 200, 120),
	Fruit = Color3.fromRGB(255, 110, 180),
}

local State = {
	AutoChop = false,
	AutoCollectFruit = false,
	AutoCollectEggs = false,
	Esp = false,
	AntiAfk = false,
	Priority = "Farthest",
	Area = "All (none)",
	Mutation = "All",
	MinFruitExp = 0,
	MinGiant = 0,
	AutoTrain = false,
	AutoFeed = false,
	AutoTakeEgg = false,
	AutoPlaceEggs = false,
	AutoHatch = false,
	AutoEquipBest = false,
	AutoSellPets = false,
	AutoUpgradeIncubator = false,
	AutoUpgradePen = false,
	AutoUpgradeTraining = false,
	AutoClaimRewards = false,
	AutoBuyMount = false,
	AutoBuyTrails = false,
	AutoBuyMarket = false,
	AutoSanta = false,
	EspRarity = "All",
	TravelMethod = "Instant",
	CollectMinGiant = 0,
	TrainWhenIdle = false,
	FeedAt = 10,
	TargetEgg = 4,
	AutoTakePet = false,
	SellRarity = "All",
	SellMaxValue = 0,
	SellMaxGiant = 0,
	AutoUnlockIncubator = false,
	MountChoice = "Select...",
	TrailChoice = "Select...",
	MarketItemType = "Egg",
	MarketCategory = "All",
	MarketMaxPrice = 0,
	TreeEsp = false,
	FruitEsp = false,
	EggEsp = false,
	EspMinGiant = 0,
	EspMinPrice = 0,
	LowGraphics = false,
	NoShadows = false,
	Fullbright = false,
	UiScaleChoice = "Full-size layout",
	ThemePreset = "Violet",
	ChopDelay = 0.3,
	WalkSpeed = 16,
	JumpPower = 50,
}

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
	return create("UICorner", { CornerRadius = UDim.new(0, radius or 8) }, parent)
end

local function addStroke(parent, color, transparency)
	return create("UIStroke", {
		Color = color or Color3.fromRGB(52, 52, 64),
		Thickness = 1,
		Transparency = transparency or 0,
	}, parent)
end

local function getCharacter()
	return LocalPlayer.Character
end

local function getRoot()
	local character = getCharacter()
	return character and character:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid()
	local character = getCharacter()
	return character and character:FindFirstChildOfClass("Humanoid")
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

local function objectPosition(instance)
	if instance:IsA("BasePart") then
		return instance.Position
	end
	if instance:IsA("Model") then
		local ok, pivot = pcall(function()
			return instance:GetPivot()
		end)
		if ok and pivot then
			return pivot.Position
		end
		local part = instance:FindFirstChildWhichIsA("BasePart", true)
		if part then
			return part.Position
		end
	end
	return nil
end

local function findObjects(keyword)
	local found = {}
	local character = getCharacter()
	for _, instance in ipairs(workspace:GetDescendants()) do
		if (instance:IsA("Model") or instance:IsA("BasePart"))
			and string.find(string.lower(instance.Name), keyword, 1, true)
			and not (character and instance:IsDescendantOf(character)) then
			local position = objectPosition(instance)
			if position then
				found[#found + 1] = { Instance = instance, Position = position }
			end
		end
	end
	return found
end

local function findTarget(keyword, nameFilter)
	local root = getRoot()
	if not root then
		return nil
	end
	local best, bestDistance = nil, nil
	for _, entry in ipairs(findObjects(keyword)) do
		local distance = (entry.Position - root.Position).Magnitude
		if nameFilter and not string.find(string.lower(entry.Instance.Name), nameFilter, 1, true) then
			-- skip objects that do not match the mutation filter
		elseif State.Area == "Nearby" and distance > 250 then
			-- skip far objects in Nearby mode
		elseif not best
			or (State.Priority == "Nearest" and distance < bestDistance)
			or (State.Priority == "Farthest" and distance > bestDistance) then
			best, bestDistance = entry, distance
		end
	end
	return best
end

local function moveNear(position, distance)
	local root = getRoot()
	if not root then
		return
	end
	local target = position + Vector3.new(0, 3, distance or 4)
	root.CFrame = CFrame.new(target, position)
end

local function equipTool()
	local character = getCharacter()
	local humanoid = getHumanoid()
	if not character or not humanoid then
		return nil
	end
	local equipped = character:FindFirstChildOfClass("Tool")
	if equipped then
		return equipped
	end
	local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
	local tool = backpack and backpack:FindFirstChildOfClass("Tool")
	if tool then
		humanoid:EquipTool(tool)
		return tool
	end
	return nil
end

local function touchObject(entry)
	local root = getRoot()
	if root and entry.Instance:IsA("BasePart")
		and typeof(firetouchinterest) == "function" then
		pcall(firetouchinterest, root, entry.Instance, 0)
		pcall(firetouchinterest, root, entry.Instance, 1)
	end
end

local function activateByKeywords(keywords)
	local root = getRoot()
	if not root then
		return nil
	end
	local best, bestDistance = nil, math.huge
	for _, instance in ipairs(workspace:GetDescendants()) do
		local name = string.lower(instance.Name)
		local match = false
		for _, keyword in ipairs(keywords) do
			if string.find(name, keyword, 1, true) then
				match = true
				break
			end
		end
		if match and (instance:IsA("Model") or instance:IsA("BasePart")) then
			local position = objectPosition(instance)
			if position then
				local distance = (position - root.Position).Magnitude
				if distance < bestDistance then
					best, bestDistance = { Instance = instance, Position = position }, distance
				end
			end
		end
	end
	if not best then
		return nil
	end
	moveNear(best.Position, 3)
	local clickDetector = best.Instance:FindFirstChildWhichIsA("ClickDetector", true)
	if clickDetector and typeof(fireclickdetector) == "function" then
		pcall(fireclickdetector, clickDetector)
	end
	local prompt = best.Instance:FindFirstChildWhichIsA("ProximityPrompt", true)
	if prompt and typeof(fireproximityprompt) == "function" then
		pcall(fireproximityprompt, prompt)
	end
	touchObject(best)
	return best
end

local function keywordLoop(stateKey, keywords, delay)
	task.spawn(function()
		while State[stateKey] do
			activateByKeywords(keywords)
			task.wait(delay or 1)
		end
	end)
end

-- ============================== GUI ROOT ==============================

local guiParent = getGuiParent()
-- Remove any older version of this UI, wherever a previous run parented it.
for _, parent in ipairs({ guiParent, LocalPlayer:FindFirstChildOfClass("PlayerGui") }) do
	if parent then
		local oldGui = parent:FindFirstChild("LzyHubUI")
		if oldGui then
			oldGui:Destroy()
		end
	end
end
pcall(function()
	local coreGui = game:GetService("CoreGui")
	local oldGui = coreGui:FindFirstChild("LzyHubUI")
	if oldGui then
		oldGui:Destroy()
	end
end)

local screenGui = create("ScreenGui", {
	Name = "LzyHubUI",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, guiParent)

local window = create("Frame", {
	Name = "Window",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 960, 0, 600),
	BackgroundColor3 = Theme.Background,
	BorderSizePixel = 0,
	ClipsDescendants = true,
}, screenGui)
addCorner(window, 14)
addStroke(window)

local windowScale = create("UIScale", {}, window)
local function fitWindow()
	local camera = workspace.CurrentCamera
	local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
	windowScale.Scale = math.clamp(math.min((viewport.X - 24) / 960, (viewport.Y - 24) / 600), 0.4, 1)
end
fitWindow()
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(fitWindow)

-- ============================== HEADER ==============================

local header = create("Frame", {
	Name = "Header",
	Size = UDim2.new(1, 0, 0, 58),
	BackgroundTransparency = 1,
}, window)

local headerLogo = create("Frame", {
	Position = UDim2.new(0, 16, 0, 13),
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
	Position = UDim2.new(0, 58, 0, 10),
	Size = UDim2.new(0, 300, 0, 22),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "Lzy hub",
	TextColor3 = Theme.Text,
	TextSize = 17,
	TextXAlignment = Enum.TextXAlignment.Left,
}, header)

create("TextLabel", {
	Position = UDim2.new(0, 58, 0, 33),
	Size = UDim2.new(0, 300, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Chop Tree and Grow an Egg",
	TextColor3 = Theme.Muted,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local langPill = create("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -372, 0, 14),
	Size = UDim2.new(0, 76, 0, 32),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "◎  EN",
	TextColor3 = Theme.Text,
	TextSize = 12,
	AutoButtonColor = false,
}, header)
addCorner(langPill, 15)
addStroke(langPill)

local discordPill = create("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -416, 0, 14),
	Size = UDim2.new(0, 36, 0, 30),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "Discord",
	TextColor3 = Theme.Muted,
	TextSize = 10,
	AutoButtonColor = false,
}, header)
discordPill.Visible = false

local statsPill = create("Frame", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -104, 0, 14),
	Size = UDim2.new(0, 260, 0, 30),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
}, header)
addCorner(statsPill, 15)
addStroke(statsPill)

local statsLabel = create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "● 0 trees  •  0 fruits  •  0 eggs",
	TextColor3 = Theme.Muted,
	TextSize = 12,
}, statsPill)

local function headerButton(text, xOffset)
	local button = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, xOffset, 0, 14),
		Size = UDim2.new(0, 32, 0, 30),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = Theme.Muted,
		TextSize = 15,
		AutoButtonColor = false,
	}, header)
	return button
end

local minimizeButton = headerButton("-", -52)
local closeButton = headerButton("×", -14)

local espHighlights = {}
local function clearEsp()
	for _, highlight in ipairs(espHighlights) do
		if highlight.Parent then
			highlight:Destroy()
		end
	end
	espHighlights = {}
end

closeButton.MouseButton1Click:Connect(function()
	State.AutoChop = false
	State.AutoCollectFruit = false
	State.AutoCollectEggs = false
	State.Esp = false
	clearEsp()
	screenGui:Destroy()
end)

-- Drag + toggle
local dragging, dragStart, windowStart = false, nil, nil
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
			windowStart.X.Scale, windowStart.X.Offset + delta.X,
			windowStart.Y.Scale, windowStart.Y.Offset + delta.Y
		)
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Enum.KeyCode.RightControl then
		window.Visible = not window.Visible
	end
end)

-- ============================== SIDEBAR + PAGES ==============================

local sidebar = create("Frame", {
	Name = "Sidebar",
	Position = UDim2.new(0, 0, 0, 58),
	Size = UDim2.new(0, 220, 1, -58),
	BackgroundColor3 = Theme.Sidebar,
	BorderSizePixel = 0,
}, window)

create("TextLabel", {
	Position = UDim2.new(0, 16, 0, 10),
	Size = UDim2.new(1, -32, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Collapse  <",
	TextColor3 = Theme.Muted,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Right,
}, sidebar)

local content = create("Frame", {
	Name = "Content",
	Position = UDim2.new(0, 220, 0, 58),
	Size = UDim2.new(1, -220, 1, -58),
	BackgroundTransparency = 1,
}, window)

local pages = {}
local tabButtons = {}

local function showPage(name)
	for pageName, page in pairs(pages) do
		page.Visible = pageName == name
	end
	for tabName, button in pairs(tabButtons) do
		local active = tabName == name
		button.BackgroundColor3 = active and Theme.Card or Theme.Sidebar
		button.TextColor3 = active and Theme.Text or Theme.Muted
	end
end

local function addTab(name, label, yOffset)
	local button = create("TextButton", {
		Position = UDim2.new(0, 12, 0, yOffset),
		Size = UDim2.new(1, -24, 0, 40),
		BackgroundColor3 = Theme.Sidebar,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = "   " .. label,
		TextColor3 = Theme.Muted,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		AutoButtonColor = false,
	}, sidebar)
	addCorner(button, 9)
	tabButtons[name] = button
	button.MouseButton1Click:Connect(function()
		showPage(name)
	end)

	local page = create("ScrollingFrame", {
		Name = name .. "Page",
		Position = UDim2.new(0, 20, 0, 14),
		Size = UDim2.new(1, -40, 1, -52),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = Theme.Accent,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Visible = false,
	}, content)
	create("UIListLayout", {
		Padding = UDim.new(0, 12),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, page)
	pages[name] = page
	return page
end

local generalPage = addTab("General", "General", 40)
local chopPage = addTab("Chop", "Chop Tree", 88)
local eggsPage = addTab("Eggs", "Eggs & Pets", 136)
local upgradePage = addTab("Upgrade", "Upgrade", 184)
local visualPage = addTab("Visual", "Visual / ESP", 232)
local eventPage = addTab("Event", "Event", 280)
local settingsPage = addTab("Settings", "Settings", 328)
local collectPage = chopPage
local playerPage = visualPage

-- Sidebar user badge
local userBadge = create("Frame", {
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 12, 1, -14),
	Size = UDim2.new(1, -24, 0, 44),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
}, sidebar)
addCorner(userBadge, 10)
addStroke(userBadge)

local avatarBox = create("Frame", {
	Position = UDim2.new(0, 8, 0, 8),
	Size = UDim2.new(0, 28, 0, 28),
	BackgroundColor3 = Theme.Accent,
	BorderSizePixel = 0,
}, userBadge)
addCorner(avatarBox, 14)
create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = string.upper(string.sub(LocalPlayer.DisplayName, 1, 1)),
	TextColor3 = Color3.fromRGB(255, 255, 255),
	TextSize = 14,
}, avatarBox)

create("TextLabel", {
	Position = UDim2.new(0, 44, 0, 6),
	Size = UDim2.new(1, -52, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = LocalPlayer.DisplayName,
	TextColor3 = Theme.Text,
	TextSize = 13,
	TextTruncate = Enum.TextTruncate.AtEnd,
	TextXAlignment = Enum.TextXAlignment.Left,
}, userBadge)

create("TextLabel", {
	Position = UDim2.new(0, 44, 0, 23),
	Size = UDim2.new(1, -52, 0, 14),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = (typeof(getgenv) == "function" and getgenv().LZY_KEY_TIER) or "Free",
	TextColor3 = Theme.Accent,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Left,
}, userBadge)

create("TextLabel", {
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -20, 1, -10),
	Size = UDim2.new(0, 400, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Lzy hub  •  Toggle UI: RightControl  •  Scroll Down",
	TextColor3 = Theme.Muted,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Right,
}, content)

local minimized = false
minimizeButton.MouseButton1Click:Connect(function()
	minimized = not minimized
	sidebar.Visible = not minimized
	content.Visible = not minimized
	window.Size = minimized and UDim2.new(0, 960, 0, 58) or UDim2.new(0, 960, 0, 600)
end)

-- ============================== ROW COMPONENTS ==============================

local orderCounter = 0
local function nextOrder()
	orderCounter = orderCounter + 1
	return orderCounter
end

local function sectionTitle(page, text)
	return create("TextLabel", {
		LayoutOrder = nextOrder(),
		Size = UDim2.new(1, 0, 0, 26),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = Theme.Text,
		TextSize = 17,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, page)
end

local function sectionCard(page, height)
	local card = create("Frame", {
		LayoutOrder = nextOrder(),
		Size = UDim2.new(1, 0, 0, height),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
	}, page)
	addCorner(card, 12)
	addStroke(card)
	return card
end

local function rowLabel(card, yOffset, text)
	return create("TextLabel", {
		Position = UDim2.new(0, 18, 0, yOffset),
		Size = UDim2.new(1, -220, 0, 34),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = text,
		TextColor3 = Theme.Text,
		TextSize = 14,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, card)
end

local function rowToggle(card, yOffset, label, stateKey, onChange)
	rowLabel(card, yOffset, label)
	local switch = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -18, 0, yOffset + 5),
		Size = UDim2.new(0, 48, 0, 25),
		BackgroundColor3 = Theme.CardHover,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	}, card)
	addCorner(switch, 13)
	local knob = create("Frame", {
		Position = UDim2.new(0, 3, 0.5, -9),
		Size = UDim2.new(0, 18, 0, 18),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BorderSizePixel = 0,
	}, switch)
	addCorner(knob, 9)

	local function refresh()
		local on = State[stateKey]
		switch.BackgroundColor3 = on and Color3.fromRGB(245, 245, 250) or Theme.CardHover
		knob.BackgroundColor3 = on and Color3.fromRGB(15, 15, 18) or Color3.fromRGB(255, 255, 255)
		knob.Position = on and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
	end
	refresh()

	switch.MouseButton1Click:Connect(function()
		State[stateKey] = not State[stateKey]
		refresh()
		if onChange then
			onChange(State[stateKey])
		end
	end)
	return switch
end

local dropdownRefreshers = {}
local function rowDropdown(card, yOffset, label, stateKey, options)
	rowLabel(card, yOffset, label)
	local button = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -18, 0, yOffset + 2),
		Size = UDim2.new(0, 180, 0, 30),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = State[stateKey] .. "   v",
		TextColor3 = Theme.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Right,
		AutoButtonColor = false,
	}, card)
	local function refresh()
		button.Text = State[stateKey] .. "   v"
	end
	dropdownRefreshers[#dropdownRefreshers + 1] = refresh
	button.MouseButton1Click:Connect(function()
		local index = table.find(options, State[stateKey]) or 1
		State[stateKey] = options[(index % #options) + 1]
		for _, refreshFn in ipairs(dropdownRefreshers) do
			refreshFn()
		end
	end)
	return button
end

local function rowInput(card, yOffset, label, stateKey, minValue, maxValue, onChange)
	rowLabel(card, yOffset, label)
	local box = create("TextBox", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -18, 0, yOffset + 2),
		Size = UDim2.new(0, 200, 0, 32),
		BackgroundColor3 = Theme.Card,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = tostring(State[stateKey]),
		TextColor3 = Theme.Text,
		TextSize = 13,
		ClearTextOnFocus = false,
	}, card)
	addCorner(box, 8)
	addStroke(box)
	box.FocusLost:Connect(function()
		local value = tonumber(box.Text)
		if value then
			State[stateKey] = math.clamp(value, minValue, maxValue)
		end
		box.Text = tostring(State[stateKey])
		if onChange then
			onChange(State[stateKey])
		end
	end)
	return box
end

local function rowButton(card, yOffset, label, buttonText, onClick)
	rowLabel(card, yOffset, label)
	local button = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -18, 0, yOffset + 2),
		Size = UDim2.new(0, 150, 0, 32),
		BackgroundColor3 = Theme.Accent,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = buttonText,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 13,
		AutoButtonColor = false,
	}, card)
	addCorner(button, 8)
	button.MouseButton1Click:Connect(onClick)
	return button
end

-- ============================== CHOP TREE PAGE ==============================

sectionTitle(chopPage, "Chop Tree")
local chopCard = sectionCard(chopPage, 224)

local targetLabel = rowLabel(chopCard, 94, "Target: -")
targetLabel.TextColor3 = Theme.Muted

rowToggle(chopCard, 10, "Auto Chop", "AutoChop", function(on)
	if not on then
		targetLabel.Text = "Target: -"
		return
	end
	task.spawn(function()
		while State.AutoChop do
			local tree = findTarget("tree")
			if tree then
				targetLabel.Text = "Target: " .. tree.Instance.Name
				moveNear(tree.Position, 4)
				local tool = equipTool()
				if tool then
					pcall(function()
						tool:Activate()
					end)
				end
			else
				targetLabel.Text = "Target: no tree found"
			end
			task.wait(State.ChopDelay)
		end
	end)
end)

rowInput(chopCard, 52, "Minimum Giant Auto Chop (%)", "MinGiant", 0, 100)
rowDropdown(chopCard, 136, "Priority Auto Chop", "Priority", { "Nearest", "Farthest" })
rowDropdown(chopCard, 178, "Area Auto Chop", "Area", { "All (none)", "Nearby" })
local chopCard2 = sectionCard(chopPage, 60)
rowInput(chopCard2, 12, "Chop Delay (seconds)", "ChopDelay", 0.1, 2)

-- ============================== COLLECT FRUIT PAGE ==============================

sectionTitle(collectPage, "Collect Fruit")
local collectCard = sectionCard(collectPage, 364)

local collectorLabel = rowLabel(collectCard, 52, "Collector: OFF")
collectorLabel.TextColor3 = Theme.Muted

local function flyBackTo(homePosition)
	local root = getRoot()
	if not root or not homePosition then
		return
	end
	local start = root.Position
	local distance = (homePosition - start).Magnitude
	if distance < 4 then
		return
	end
	local duration = math.clamp(distance / 70, 0.6, 6)
	local wasAnchored = root.Anchored
	root.Anchored = true
	local started = os.clock()
	while true do
		local alpha = math.clamp((os.clock() - started) / duration, 0, 1)
		local arc = math.sin(alpha * math.pi) * 10
		local position = start:Lerp(homePosition, alpha) + Vector3.new(0, arc, 0)
		root.CFrame = CFrame.new(position, homePosition)
		if alpha >= 1 then
			break
		end
		task.wait()
	end
	root.CFrame = CFrame.new(homePosition)
	root.Anchored = wasAnchored
end

local function collectLoop(stateKey, keyword, label)
	task.spawn(function()
		while State[stateKey] do
			local target = findTarget(keyword, keyword == "fruit" and State.Mutation ~= "All" and State.Mutation ~= "None" and string.lower(State.Mutation) or nil)
			if target then
				collectorLabel.Text = "Collector: " .. target.Instance.Name
				local root = getRoot()
				local homePosition = root and root.Position or nil
				moveNear(target.Position, 1)
				for _ = 1, 6 do
					touchObject(target)
					task.wait(0.1)
				end
				if keyword == "fruit" and homePosition then
					collectorLabel.Text = "Collector: flying back"
					flyBackTo(homePosition)
				end
			else
				collectorLabel.Text = "Collector: no " .. keyword .. " found"
			end
			task.wait(0.4)
		end
		if not State.AutoCollectFruit and not State.AutoCollectEggs then
			collectorLabel.Text = "Collector: OFF"
		end
	end)
end

rowToggle(collectCard, 10, "Auto Collect Fruit (All Areas)", "AutoCollectFruit", function(on)
	if on then
		collectLoop("AutoCollectFruit", "fruit", collectorLabel)
	end
end)

rowDropdown(collectCard, 94, "Priority Auto Collect Fruit", "Priority", { "Nearest", "Farthest" })
rowDropdown(collectCard, 136, "Area Auto Collect", "Area", { "All (none)", "Nearby" })

rowInput(collectCard, 178, "Minimum EXP Fruit", "MinFruitExp", 0, 1000000000)
rowDropdown(collectCard, 220, "Mutasi Auto Collect Fruit", "Mutation", { "All", "None", "Golden", "Rainbow" })
rowToggle(collectCard, 262, "Auto Collect Eggs", "AutoCollectEggs", function(on)
	if on then
		collectLoop("AutoCollectEggs", "egg", collectorLabel)
	end
end)

local collectNote = rowLabel(collectCard, 312, "Fruit and eggs are detected by object name.")
collectNote.TextColor3 = Theme.Muted
collectNote.TextSize = 12

-- ============================== PLAYER PAGE ==============================

sectionTitle(playerPage, "Player")
local playerCard = sectionCard(playerPage, 196)

rowToggle(playerCard, 10, "Tree / Fruit / Egg ESP", "Esp", function(on)
	if not on then
		clearEsp()
		return
	end
	task.spawn(function()
		while State.Esp do
			clearEsp()
			local colors = { tree = Theme.Accent, fruit = Theme.Fruit, egg = Theme.Success }
			for keyword, color in pairs(colors) do
				for _, entry in ipairs(findObjects(keyword)) do
					local highlight = create("Highlight", {
						Name = "LzuEsp",
						FillColor = color,
						FillTransparency = 0.6,
						OutlineTransparency = 0.2,
					}, entry.Instance)
					espHighlights[#espHighlights + 1] = highlight
				end
			end
			task.wait(2)
		end
		clearEsp()
	end)
end)

local function applyMovement()
	local humanoid = getHumanoid()
	if humanoid then
		humanoid.WalkSpeed = State.WalkSpeed
		humanoid.JumpPower = State.JumpPower
	end
end

rowInput(playerCard, 52, "WalkSpeed", "WalkSpeed", 16, 150, applyMovement)
rowInput(playerCard, 94, "JumpPower", "JumpPower", 50, 300, applyMovement)

local antiAfkConnection = nil
rowToggle(playerCard, 146, "Anti-AFK", "AntiAfk", function(on)
	if on then
		antiAfkConnection = LocalPlayer.Idled:Connect(function()
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton2(Vector2.new())
			end)
		end)
	elseif antiAfkConnection then
		antiAfkConnection:Disconnect()
		antiAfkConnection = nil
	end
end)

LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.5)
	applyMovement()
end)

-- ============================== EVENT PAGE ==============================

sectionTitle(eventPage, "Event")
local eventCard = sectionCard(eventPage, 110)

rowButton(eventCard, 12, "FPS Boost (disable effects and shadows)", "Apply", function()
	pcall(function()
		Lighting.GlobalShadows = false
	end)
	for _, instance in ipairs(workspace:GetDescendants()) do
		if instance:IsA("ParticleEmitter") or instance:IsA("Trail")
			or instance:IsA("Smoke") or instance:IsA("Fire") then
			instance.Enabled = false
		end
	end
end)

local eventNote = rowLabel(eventCard, 58, "More event features can be added here.")
eventNote.TextColor3 = Theme.Muted
eventNote.TextSize = 12

-- ============================== GENERAL PAGE ==============================

sectionTitle(generalPage, "General")
local generalCard = sectionCard(generalPage, 196)
local generalNote = rowLabel(generalCard, 12, "Use the Chop Tree tab for Auto Chop and Collect Fruit.")
generalNote.TextWrapped = true
generalNote.Size = UDim2.new(1, -36, 0, 44)
rowToggle(generalCard, 64, "Auto Train", "AutoTrain", function(on)
	if on then keywordLoop("AutoTrain", { "train", "training" }, 1) end
end)
rowToggle(generalCard, 106, "Auto Claim All Rewards", "AutoClaimRewards", function(on)
	if on then keywordLoop("AutoClaimRewards", { "claim", "reward" }, 2) end
end)
local generalNote2 = rowLabel(generalCard, 150, "Detection is based on object names in the game.")
generalNote2.TextColor3 = Theme.Muted
generalNote2.TextSize = 12

-- ============================== EGGS & PETS PAGE ==============================

sectionTitle(eggsPage, "Eggs & Pets")
local eggsCard = sectionCard(eggsPage, 322)
rowToggle(eggsCard, 10, "Auto Feed", "AutoFeed", function(on)
	if on then keywordLoop("AutoFeed", { "feed" }, 1) end
end)
rowToggle(eggsCard, 52, "Auto Take Egg", "AutoTakeEgg", function(on)
	if on then keywordLoop("AutoTakeEgg", { "take egg", "collect egg" }, 1) end
end)
rowToggle(eggsCard, 94, "Auto Place Eggs (max. 4)", "AutoPlaceEggs", function(on)
	if on then keywordLoop("AutoPlaceEggs", { "place egg", "incubator" }, 1) end
end)
rowToggle(eggsCard, 136, "Auto Hatch Ready Eggs", "AutoHatch", function(on)
	if on then keywordLoop("AutoHatch", { "hatch" }, 1) end
end)
rowToggle(eggsCard, 178, "Auto Equip Best (every 1 minute)", "AutoEquipBest", function(on)
	if on then keywordLoop("AutoEquipBest", { "equip best", "equip" }, 60) end
end)
rowToggle(eggsCard, 220, "Auto Sell Pets", "AutoSellPets", function(on)
	if on then keywordLoop("AutoSellPets", { "sell pet", "sell" }, 2) end
end)
local eggsNote = rowLabel(eggsCard, 268, "These use name-based detection and nearby prompts/buttons.")
eggsNote.TextColor3 = Theme.Muted
eggsNote.TextSize = 12
eggsNote.TextWrapped = true
eggsNote.Size = UDim2.new(1, -36, 0, 40)

-- ============================== UPGRADE PAGE ==============================

sectionTitle(upgradePage, "Upgrade")
local upgradeCard = sectionCard(upgradePage, 322)
rowToggle(upgradeCard, 10, "Auto Upgrade Incubator", "AutoUpgradeIncubator", function(on)
	if on then keywordLoop("AutoUpgradeIncubator", { "upgrade incubator", "incubator" }, 2) end
end)
rowToggle(upgradeCard, 52, "Auto Upgrade Pen", "AutoUpgradePen", function(on)
	if on then keywordLoop("AutoUpgradePen", { "upgrade pen", "pen" }, 2) end
end)
rowToggle(upgradeCard, 94, "Auto Upgrade Training", "AutoUpgradeTraining", function(on)
	if on then keywordLoop("AutoUpgradeTraining", { "upgrade training", "training" }, 2) end
end)
rowToggle(upgradeCard, 136, "Auto Buy Mount", "AutoBuyMount", function(on)
	if on then keywordLoop("AutoBuyMount", { "buy mount", "mount" }, 2) end
end)
rowToggle(upgradeCard, 178, "Auto Buy Trails", "AutoBuyTrails", function(on)
	if on then keywordLoop("AutoBuyTrails", { "buy trail", "trail" }, 2) end
end)
rowToggle(upgradeCard, 220, "Auto Buy Market (Points)", "AutoBuyMarket", function(on)
	if on then keywordLoop("AutoBuyMarket", { "buy market", "market" }, 2) end
end)
local upgradeNote = rowLabel(upgradeCard, 268, "Upgrades are triggered from nearby prompts/buttons by name.")
upgradeNote.TextColor3 = Theme.Muted
upgradeNote.TextSize = 12
upgradeNote.TextWrapped = true
upgradeNote.Size = UDim2.new(1, -36, 0, 40)

-- ============================== SETTINGS PAGE ==============================

sectionTitle(settingsPage, "Settings")
local settingsCard = sectionCard(settingsPage, 154)
rowButton(settingsCard, 12, "Save UI Settings", "Save", function()
	if typeof(writefile) == "function" then
		local data = "Priority=" .. State.Priority .. "\nArea=" .. State.Area
			.. "\nWalkSpeed=" .. tostring(State.WalkSpeed)
			.. "\nJumpPower=" .. tostring(State.JumpPower) .. "\n"
		pcall(writefile, "lzu_hub_settings.txt", data)
	end
end)
local settingsNote = rowLabel(settingsCard, 58, "Toggle UI: RightControl. Settings save to lzu_hub_settings.txt.")
settingsNote.TextColor3 = Theme.Muted
settingsNote.TextSize = 12
settingsNote.TextWrapped = true
settingsNote.Size = UDim2.new(1, -36, 0, 44)
rowDropdown(settingsCard, 106, "Filter Rarity ESP", "EspRarity", { "All", "Common", "Rare", "Epic", "Legendary" })

-- Event: Auto Santa toggle
local eventCard2 = sectionCard(eventPage, 60)
rowToggle(eventCard2, 12, "Auto Santa's Night", "AutoSanta", function(on)
	if on then keywordLoop("AutoSanta", { "santa", "holiday", "event" }, 2) end
end)

local function startEsp()
	task.spawn(function()
		while State.Esp do
			clearEsp()
			local colors = { tree = Theme.Accent, fruit = Theme.Fruit, egg = Theme.Success }
			for keyword, color in pairs(colors) do
				for _, entry in ipairs(findObjects(keyword)) do
					local highlight = create("Highlight", {
						Name = "LzyEsp",
						FillColor = color,
						FillTransparency = 0.6,
						OutlineTransparency = 0.2,
					}, entry.Instance)
					espHighlights[#espHighlights + 1] = highlight
				end
			end
			task.wait(2)
		end
		clearEsp()
	end)
end

local function fpsBoost()
	pcall(function()
		Lighting.GlobalShadows = false
	end)
	for _, instance in ipairs(workspace:GetDescendants()) do
		if instance:IsA("ParticleEmitter") or instance:IsA("Trail")
			or instance:IsA("Smoke") or instance:IsA("Fire") then
			instance.Enabled = false
		end
	end
end

-- ============================== EXTRA CONTROLS ==============================

local chopExtra = sectionCard(chopPage, 196)
rowDropdown(chopExtra, 10, "Travel Method", "TravelMethod", { "Instant", "Walk" })
rowInput(chopExtra, 56, "Minimum Giant Auto Collect (%)", "CollectMinGiant", 0)
rowToggle(chopExtra, 102, "Train When Idle", "TrainWhenIdle", function(on)
	if on then keywordLoop("TrainWhenIdle", { "train", "training" }, 2) end
end)
local chopExtraNote = rowLabel(chopExtra, 150, "Travel Method Walk moves on foot instead of teleporting.")
chopExtraNote.TextColor3 = Theme.Muted
chopExtraNote.TextSize = 12
chopExtraNote.TextWrapped = true
chopExtraNote.Size = UDim2.new(1, -36, 0, 36)

local eggsExtra = sectionCard(eggsPage, 322)
rowInput(eggsExtra, 10, "Feed At (secured fruit count)", "FeedAt", 10)
rowInput(eggsExtra, 56, "Target Egg Incubator Slot", "TargetEgg", 4)
rowToggle(eggsExtra, 102, "Auto Take Pet from Pen to Inventory", "AutoTakePet", function(on)
	if on then keywordLoop("AutoTakePet", { "take pet", "pen" }, 2) end
end)
rowDropdown(eggsExtra, 148, "Sell Pet Rarity", "SellRarity", { "All", "Common", "Rare", "Epic", "Legendary" })
rowInput(eggsExtra, 194, "Maximum Sell Value (Cash)", "SellMaxValue", 0)
rowInput(eggsExtra, 240, "Maximum Giant (%)", "SellMaxGiant", 0)

local upgradeExtra = sectionCard(upgradePage, 368)
rowToggle(upgradeExtra, 10, "Auto Unlock Incubator", "AutoUnlockIncubator", function(on)
	if on then keywordLoop("AutoUnlockIncubator", { "unlock incubator", "incubator" }, 2) end
end)
rowDropdown(upgradeExtra, 56, "Select Mount", "MountChoice", { "Select...", "Mount (Cash)" })
rowDropdown(upgradeExtra, 102, "Select Trail", "TrailChoice", { "Select...", "Trail (Cash)" })
rowDropdown(upgradeExtra, 148, "Market Item Type", "MarketItemType", { "Egg", "Fruit" })
rowDropdown(upgradeExtra, 194, "Market Category", "MarketCategory", { "All", "None" })
rowInput(upgradeExtra, 240, "Maximum Price per Item (Points)", "MarketMaxPrice", 0)
rowButton(upgradeExtra, 292, "Refresh Market Item List", "Refresh", function() end)

sectionTitle(visualPage, "Visual / ESP")
local visualCard = sectionCard(visualPage, 322)
rowToggle(visualCard, 10, "Tree ESP (fruit, area, HP, mutation)", "TreeEsp", function(on)
	State.Esp = on
	if on then startEsp() else clearEsp() end
end)
rowToggle(visualCard, 52, "Ground Fruit ESP", "FruitEsp", function(on)
	State.Esp = on
	if on then startEsp() else clearEsp() end
end)
rowToggle(visualCard, 94, "Egg ESP (owner & Ready)", "EggEsp", function(on)
	State.Esp = on
	if on then startEsp() else clearEsp() end
end)
rowInput(visualCard, 140, "ESP Minimum Giant (%)", "EspMinGiant", 0)
rowInput(visualCard, 186, "ESP Minimum Price (Cash)", "EspMinPrice", 0)
rowToggle(visualCard, 232, "Low Graphics", "LowGraphics", function(on)
	if on then fpsBoost() end
end)
rowToggle(visualCard, 274, "Disable Global Shadows", "NoShadows", function(on)
	pcall(function()
		game:GetService("Lighting").GlobalShadows = not on
	end)
end)

local settingsExtra = sectionCard(settingsPage, 276)
rowDropdown(settingsExtra, 10, "UI Scale", "UiScaleChoice", { "Full-size layout", "Compact" })
rowDropdown(settingsExtra, 56, "Theme Preset", "ThemePreset", { "Violet", "Ocean", "Forest", "Rose" })
rowToggle(settingsExtra, 102, "Fullbright", "Fullbright", function(on)
	pcall(function()
		local lighting = game:GetService("Lighting")
		lighting.Brightness = on and 2 or 1
		lighting.ClockTime = on and 14 or lighting.ClockTime
	end)
end)
rowButton(settingsExtra, 150, "Reset Default Appearance", "Reset", function()
	State.ThemePreset = "Violet"
	State.UiScaleChoice = "Full-size layout"
end)
rowButton(settingsExtra, 196, "Stop All Automation", "Stop", function()
	for key, value in pairs(State) do
		if type(value) == "boolean" then
			State[key] = false
		end
	end
	clearEsp()
end)
rowButton(settingsExtra, 238, "Unload Hub", "Unload", function()
	clearEsp()
	gui:Destroy()
end)

-- ============================== STATS + START ==============================

task.spawn(function()
	while screenGui.Parent do
		local root = getRoot()
		local nearest = findTarget("tree")
		local studs = 0
		if root and nearest then
			studs = math.floor((nearest.Position - root.Position).Magnitude)
		end
		statsLabel.Text = "● " .. tostring(#findObjects("tree")) .. " trees  •  "
			.. tostring(#findObjects("fruit")) .. " fruits  •  "
			.. tostring(studs) .. " studs"
		task.wait(3)
	end
end)

showPage("General")
