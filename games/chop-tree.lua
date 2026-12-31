--[[
	Chop Tree and Grow an Egg — Nasi Rendang UI
	Script dengan tampilan menu Nasi Rendang (dark, sidebar sempit, header
	dengan logo + badge "Lifetime") dan fitur Chop Tree / Collect Fruit.

	Halaman (sidebar):
	  - Chop Tree : Chop Tree, Collect Fruit, Eggs & Pets, Upgrade, Visual / ESP, Settings
	  - Event     : fitur event + FPS boost

	Fitur utama:
	  - Auto Chop (Prioritas Nearest/Farthest, Travel Method Instant/Walk, Godmode)
	  - Auto Collect Fruit (All Areas) + Prioritas + Area + Minimum EXP + Mutasi
	  - Auto Collect Eggs, Auto Feed, Auto Hatch, Auto Sell Pets, Upgrade otomatis
	  - ESP (Tree / Fruit / Egg), Low Graphics, Fullbright, WalkSpeed/JumpPower, Anti-AFK

	Tanpa key system, tanpa link Discord.
	Toggle UI: RightControl
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local Theme = {
	Background = Color3.fromRGB(11, 12, 16),
	Sidebar = Color3.fromRGB(15, 16, 21),
	Panel = Color3.fromRGB(20, 21, 27),
	Row = Color3.fromRGB(22, 23, 29),
	RowHover = Color3.fromRGB(32, 34, 42),
	Stroke = Color3.fromRGB(38, 40, 50),
	Text = Color3.fromRGB(242, 243, 248),
	Muted = Color3.fromRGB(138, 141, 156),
	Green = Color3.fromRGB(86, 208, 126),
	Pink = Color3.fromRGB(255, 110, 180),
	SwitchOff = Color3.fromRGB(48, 50, 62),
}

local State = {
	-- Chop Tree
	AutoChop = false,
	TravelMethod = "Instant",
	Godmode = false,
	Zona = "Auto",
	Priority = "Nearest",
	Mutation = "All (none)",
	ChopDelay = 0.3,
	MinGiant = 0,

	-- Collect Fruit
	AutoCollectFruit = false,
	FruitPriority = "Farthest",
	FruitArea = "All (none)",
	MinFruitExp = 10,
	FruitMutation = "All (none)",

	-- Eggs & Pets
	AutoCollectEggs = false,
	AutoFeed = false,
	AutoTakeEgg = false,
	AutoPlaceEggs = false,
	AutoHatch = false,
	AutoEquipBest = false,
	AutoSellPets = false,
	AutoTakePet = false,
	FeedAt = 10,
	TargetEgg = 4,

	-- Upgrade
	AutoUpgradeIncubator = false,
	AutoUpgradePen = false,
	AutoUpgradeTraining = false,
	AutoUnlockIncubator = false,
	AutoBuyMount = false,
	AutoBuyTrails = false,
	AutoBuyMarket = false,

	-- Visual / ESP
	Esp = false,
	TreeEsp = false,
	FruitEsp = false,
	EggEsp = false,
	LowGraphics = false,
	NoShadows = false,
	Fullbright = false,
	WalkSpeed = 16,
	JumpPower = 50,
	AntiAfk = false,

	-- Event
	AutoSanta = false,
	AutoTrain = false,
	AutoClaimRewards = false,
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
		Color = color or Theme.Stroke,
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

local function findTarget(keyword, nameFilter, priority, area)
	local root = getRoot()
	if not root then
		return nil
	end
	priority = priority or State.Priority
	area = area or "All (none)"
	local best, bestDistance = nil, nil
	for _, entry in ipairs(findObjects(keyword)) do
		local distance = (entry.Position - root.Position).Magnitude
		local skip = false
		if nameFilter and not string.find(string.lower(entry.Instance.Name), nameFilter, 1, true) then
			skip = true
		end
		if area == "Nearby" and distance > 250 then
			skip = true
		end
		if not skip and (not best
			or (priority == "Nearest" and distance < bestDistance)
			or (priority == "Farthest" and distance > bestDistance)) then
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

local function travelTo(position, distance)
	if State.TravelMethod == "Walk" then
		local humanoid = getHumanoid()
		if humanoid then
			pcall(function()
				humanoid:MoveTo(position)
			end)
			return
		end
	end
	moveNear(position, distance or 4)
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
		pcall(function()
			humanoid:EquipTool(tool)
		end)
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
for _, parent in ipairs({ guiParent, LocalPlayer:FindFirstChildOfClass("PlayerGui") }) do
	if parent then
		local oldGui = parent:FindFirstChild("NasiRendangUI")
		if oldGui then
			oldGui:Destroy()
		end
	end
end
pcall(function()
	local coreGui = game:GetService("CoreGui")
	local oldGui = coreGui:FindFirstChild("NasiRendangUI")
	if oldGui then
		oldGui:Destroy()
	end
end)

local screenGui = create("ScreenGui", {
	Name = "NasiRendangUI",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, guiParent)

local WINDOW_W, WINDOW_H = 600, 620

local window = create("Frame", {
	Name = "Window",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, WINDOW_W, 0, WINDOW_H),
	BackgroundColor3 = Theme.Background,
	BorderSizePixel = 0,
	ClipsDescendants = true,
}, screenGui)
addCorner(window, 14)
addStroke(window, Color3.fromRGB(44, 46, 58))

local windowScale = create("UIScale", {}, window)
local function fitWindow()
	local camera = workspace.CurrentCamera
	local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
	windowScale.Scale = math.clamp(math.min((viewport.X - 24) / WINDOW_W, (viewport.Y - 24) / WINDOW_H), 0.4, 1)
end
fitWindow()
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(fitWindow)

-- ============================== HEADER ==============================

local HEADER_H = 66
local header = create("Frame", {
	Name = "Header",
	Size = UDim2.new(1, 0, 0, HEADER_H),
	BackgroundTransparency = 1,
}, window)

-- Logo (diamond / leaf putih)
local logo = create("Frame", {
	Position = UDim2.new(0, 18, 0, 24),
	Size = UDim2.new(0, 15, 0, 15),
	BackgroundColor3 = Theme.Text,
	BorderSizePixel = 0,
	Rotation = 45,
}, header)
addCorner(logo, 3)

create("TextLabel", {
	Position = UDim2.new(0, 46, 0, 11),
	Size = UDim2.new(0, 176, 0, 20),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "Nasi Rendang",
	TextColor3 = Theme.Text,
	TextSize = 16,
	TextXAlignment = Enum.TextXAlignment.Left,
}, header)

create("TextLabel", {
	Position = UDim2.new(0, 46, 0, 31),
	Size = UDim2.new(0, 176, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Chop Tree and Grow an Egg",
	TextColor3 = Theme.Muted,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Left,
}, header)

-- Language pill
local langPill = create("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -322, 0, 16),
	Size = UDim2.new(0, 44, 0, 26),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "EN",
	TextColor3 = Theme.Muted,
	TextSize = 11,
	AutoButtonColor = false,
}, header)
addCorner(langPill, 13)

-- Avatar
local avatar = create("Frame", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -284, 0, 14),
	Size = UDim2.new(0, 30, 0, 30),
	BackgroundColor3 = Theme.Row,
	BorderSizePixel = 0,
	ClipsDescendants = true,
}, header)
addCorner(avatar, 15)
local avatarLetter = create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = string.upper(string.sub(LocalPlayer.DisplayName, 1, 1)),
	TextColor3 = Theme.Text,
	TextSize = 13,
}, avatar)
pcall(function()
	local ok, content = pcall(function()
		return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
	end)
	if ok and content then
		local image = create("ImageLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Image = content,
		}, avatar)
		avatarLetter.Visible = false
		local _ = image
	end
end)

-- Stats pill
local statsPill = create("Frame", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -76, 0, 16),
	Size = UDim2.new(0, 200, 0, 26),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
}, header)
addCorner(statsPill, 13)

local statusDot = create("Frame", {
	Position = UDim2.new(0, 10, 0.5, -3),
	Size = UDim2.new(0, 6, 0, 6),
	BackgroundColor3 = Theme.Green,
	BorderSizePixel = 0,
}, statsPill)
addCorner(statusDot, 3)

local statsLabel = create("TextLabel", {
	Position = UDim2.new(0, 22, 0, 0),
	Size = UDim2.new(1, -30, 1, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "0 stolen  •  — FPS  •  0 studs",
	TextColor3 = Theme.Muted,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Left,
}, statsPill)

local function headerButton(text, xOffset)
	return create("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, xOffset, 0, 16),
		Size = UDim2.new(0, 28, 0, 28),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = Theme.Muted,
		TextSize = 16,
		AutoButtonColor = false,
	}, header)
end

local minimizeButton = headerButton("-", -44)
local closeButton = headerButton("×", -10)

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

-- Drag + toggle key
local dragging, dragStart, windowStart = false, nil, nil
window.InputBegan:Connect(function(input)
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

-- ============================== SIDEBAR ==============================

local SIDEBAR_W = 156
local sidebar = create("Frame", {
	Name = "Sidebar",
	Position = UDim2.new(0, 0, 0, HEADER_H),
	Size = UDim2.new(0, SIDEBAR_W, 1, -HEADER_H),
	BackgroundColor3 = Theme.Sidebar,
	BorderSizePixel = 0,
}, window)

local collapseButton = create("TextButton", {
	Position = UDim2.new(0, 14, 0, 10),
	Size = UDim2.new(1, -28, 0, 20),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Collapse  <",
	TextColor3 = Theme.Muted,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Left,
	AutoButtonColor = false,
}, sidebar)

local content = create("Frame", {
	Name = "Content",
	Position = UDim2.new(0, SIDEBAR_W, 0, HEADER_H),
	Size = UDim2.new(1, -SIDEBAR_W, 1, -HEADER_H),
	BackgroundTransparency = 1,
}, window)

local expandButton = create("TextButton", {
	Position = UDim2.new(0, 6, 0, 10),
	Size = UDim2.new(0, 26, 0, 26),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = ">",
	TextColor3 = Theme.Text,
	TextSize = 13,
	AutoButtonColor = false,
	Visible = false,
}, content)
addCorner(expandButton, 8)

local pages = {}
local tabButtons = {}
local tabLabels = {}
local tabIcons = {}

local showPage

local function setTabVisual(name, active)
	local button = tabButtons[name]
	local label = tabLabels[name]
	local icon = tabIcons[name]
	if not button then
		return
	end
	button.BackgroundTransparency = active and 0 or 1
	if label then
		label.TextColor3 = active and Theme.Text or Theme.Muted
	end
	if icon then
		icon.TextColor3 = active and Theme.Text or Theme.Muted
	end
end

showPage = function(name)
	for pageName, page in pairs(pages) do
		page.Visible = pageName == name
	end
	for tabName, _ in pairs(tabButtons) do
		setTabVisual(tabName, tabName == name)
	end
end

local function newPage(name)
	local page = create("ScrollingFrame", {
		Name = name .. "Page",
		Position = UDim2.new(0, 16, 0, 12),
		Size = UDim2.new(1, -32, 1, -24),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = Color3.fromRGB(70, 72, 86),
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Visible = false,
	}, content)
	create("UIListLayout", {
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, page)
	pages[name] = page
	return page
end

local function addTab(name, label, iconText, yOffset)
	local button = create("TextButton", {
		Position = UDim2.new(0, 10, 0, yOffset),
		Size = UDim2.new(1, -20, 0, 40),
		BackgroundColor3 = Theme.Row,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	}, sidebar)
	addCorner(button, 10)

	local icon = create("TextLabel", {
		Position = UDim2.new(0, 12, 0, 0),
		Size = UDim2.new(0, 20, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = iconText,
		TextColor3 = Theme.Muted,
		TextSize = 14,
	}, button)

	local text = create("TextLabel", {
		Position = UDim2.new(0, 40, 0, 0),
		Size = UDim2.new(1, -46, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = label,
		TextColor3 = Theme.Muted,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, button)

	tabButtons[name] = button
	tabLabels[name] = text
	tabIcons[name] = icon

	button.MouseButton1Click:Connect(function()
		showPage(name)
	end)

	local page = newPage(name)
	return page
end

local chopPage = addTab("chop", "Chop Tree", "⚙", 42)
local eventPage = addTab("event", "Event", "🔔", 88)

-- Badge "Lifetime" di kiri bawah
local lifetimeCard = create("Frame", {
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 10, 1, -14),
	Size = UDim2.new(1, -20, 0, 44),
	BackgroundColor3 = Theme.Row,
	BorderSizePixel = 0,
}, sidebar)
addCorner(lifetimeCard, 10)

local lifetimeAvatar = create("Frame", {
	Position = UDim2.new(0, 8, 0.5, -13),
	Size = UDim2.new(0, 26, 0, 26),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
}, lifetimeCard)
addCorner(lifetimeAvatar, 13)
create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = string.upper(string.sub(LocalPlayer.DisplayName, 1, 1)),
	TextColor3 = Theme.Text,
	TextSize = 12,
}, lifetimeAvatar)

create("TextLabel", {
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 42, 0.5, -2),
	Size = UDim2.new(1, -48, 0, 13),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Access",
	TextColor3 = Theme.Muted,
	TextSize = 9,
	TextXAlignment = Enum.TextXAlignment.Left,
}, lifetimeCard)

create("TextLabel", {
	Position = UDim2.new(0, 42, 0.5, 0),
	Size = UDim2.new(1, -48, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "Lifetime",
	TextColor3 = Theme.Text,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
}, lifetimeCard)

-- Collapse / expand
local collapsed = false
local minimized = false

local function applyLayout()
	if minimized then
		sidebar.Visible = false
		content.Visible = false
		expandButton.Visible = false
		window.Size = UDim2.new(0, WINDOW_W, 0, HEADER_H)
		return
	end
	window.Size = UDim2.new(0, WINDOW_W, 0, WINDOW_H)
	content.Visible = true
	sidebar.Visible = not collapsed
	if collapsed then
		content.Position = UDim2.new(0, 42, 0, HEADER_H)
		content.Size = UDim2.new(1, -42, 1, -HEADER_H)
		expandButton.Visible = true
	else
		content.Position = UDim2.new(0, SIDEBAR_W, 0, HEADER_H)
		content.Size = UDim2.new(1, -SIDEBAR_W, 1, -HEADER_H)
		expandButton.Visible = false
	end
end

collapseButton.MouseButton1Click:Connect(function()
	collapsed = true
	applyLayout()
end)

expandButton.MouseButton1Click:Connect(function()
	collapsed = false
	applyLayout()
end)

minimizeButton.MouseButton1Click:Connect(function()
	minimized = not minimized
	applyLayout()
end)

-- ============================== ROW COMPONENTS ==============================

local orderCounter = 0
local function nextOrder()
	orderCounter = orderCounter + 1
	return orderCounter
end

local function sectionHeader(page, text)
	return create("TextLabel", {
		LayoutOrder = nextOrder(),
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = Theme.Text,
		TextSize = 18,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, page)
end

local function addRow(page, labelText)
	local card = create("Frame", {
		LayoutOrder = nextOrder(),
		Size = UDim2.new(1, 0, 0, 46),
		BackgroundColor3 = Theme.Row,
		BorderSizePixel = 0,
	}, page)
	addCorner(card, 10)
	local label = create("TextLabel", {
		Position = UDim2.new(0, 14, 0, 0),
		Size = UDim2.new(1, -200, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = labelText,
		TextColor3 = Theme.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, card)
	return card, label
end

local function addToggle(card, stateKey, onChange)
	local switch = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.new(0, 42, 0, 22),
		BackgroundColor3 = Theme.SwitchOff,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	}, card)
	addCorner(switch, 11)

	local knob = create("Frame", {
		Position = UDim2.new(0, 3, 0.5, -8),
		Size = UDim2.new(0, 16, 0, 16),
		BackgroundColor3 = Color3.fromRGB(190, 192, 204),
		BorderSizePixel = 0,
	}, switch)
	addCorner(knob, 8)

	local function refresh()
		local on = State[stateKey] and true or false
		switch.BackgroundColor3 = on and Theme.Text or Theme.SwitchOff
		knob.BackgroundColor3 = on and Theme.Background or Color3.fromRGB(190, 192, 204)
		knob.Position = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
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

local function addDropdown(card, stateKey, options, onChange)
	local button = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.new(0, 160, 0, 32),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = "",
		TextColor3 = Theme.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Right,
		AutoButtonColor = false,
	}, card)

	local function refresh()
		button.Text = tostring(State[stateKey]) .. "   v"
	end
	refresh()

	button.MouseButton1Click:Connect(function()
		local index = 0
		for i = 1, #options do
			if options[i] == State[stateKey] then
				index = i
				break
			end
		end
		State[stateKey] = options[(index % #options) + 1]
		refresh()
		if onChange then
			onChange(State[stateKey])
		end
	end)
	return button
end

local function addInput(card, stateKey, minValue, maxValue, onChange)
	local box = create("TextBox", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.new(0, 110, 0, 30),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
		Font = Enum.Font.Gotham,
		Text = tostring(State[stateKey]),
		TextColor3 = Theme.Text,
		TextSize = 12,
		ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Center,
	}, card)
	addCorner(box, 8)
	addStroke(box)

	box.FocusLost:Connect(function()
		local value = tonumber(box.Text)
		if value then
			State[stateKey] = math.clamp(value, minValue or 0, maxValue or 1000000000)
		end
		box.Text = tostring(State[stateKey])
		if onChange then
			onChange(State[stateKey])
		end
	end)
	return box
end

local function addButton(card, text, onClick)
	local button = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.new(0, 96, 0, 30),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = Theme.Text,
		TextSize = 12,
		AutoButtonColor = false,
	}, card)
	addCorner(button, 8)
	addStroke(button)
	button.MouseButton1Click:Connect(onClick)
	return button
end

-- ============================== FEATURE LOOPS ==============================

local FruitsStolen = 0
local collectorLabel = nil

local function setCollectorText(text, muted)
	if collectorLabel then
		collectorLabel.Text = text
		collectorLabel.TextColor3 = muted and Theme.Muted or Theme.Text
	end
end

local function autoChopLoop()
	while State.AutoChop do
		local tree = findTarget("tree", nil, State.Priority, "All (none)")
		if tree then
			travelTo(tree.Position, 4)
			local tool = equipTool()
			if tool then
				pcall(function()
					tool:Activate()
				end)
			end
		end
		task.wait(State.ChopDelay)
	end
end

local function godmodeLoop()
	while State.Godmode do
		local humanoid = getHumanoid()
		if humanoid then
			humanoid.Health = humanoid.MaxHealth
		end
		task.wait(0.3)
	end
end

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

local function collectLoop(stateKey, keyword)
	task.spawn(function()
		while State[stateKey] do
			local priority = State.Priority
			local area = "All (none)"
			local nameFilter = nil
			if keyword == "fruit" then
				priority = State.FruitPriority
				area = State.FruitArea
				if State.FruitMutation ~= "All (none)" then
					nameFilter = string.lower(State.FruitMutation)
				end
			end

			local target = findTarget(keyword, nameFilter, priority, area)
			if target then
				setCollectorText("Collector: " .. target.Instance.Name, false)
				local root = getRoot()
				local homePosition = root and root.Position or nil
				travelTo(target.Position, 1)
				for _ = 1, 6 do
					touchObject(target)
					task.wait(0.1)
				end
				if keyword == "fruit" then
					FruitsStolen = FruitsStolen + 1
					if homePosition then
						setCollectorText("Collector: flying back", false)
						flyBackTo(homePosition)
					end
				end
			else
				setCollectorText("Collector: no " .. keyword .. " found", true)
			end
			task.wait(0.4)
		end
		if not State.AutoCollectFruit and not State.AutoCollectEggs then
			setCollectorText("Collector: OFF", true)
		end
	end)
end

local function applyMovement()
	local humanoid = getHumanoid()
	if humanoid then
		humanoid.WalkSpeed = State.WalkSpeed
		humanoid.JumpPower = State.JumpPower
	end
end

local antiAfkConnection = nil
local function toggleAntiAfk(on)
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

local function startEsp()
	task.spawn(function()
		while State.Esp do
			clearEsp()
			local groups = {}
			if State.TreeEsp then
				groups[#groups + 1] = { keyword = "tree", color = Theme.Text }
			end
			if State.FruitEsp then
				groups[#groups + 1] = { keyword = "fruit", color = Theme.Pink }
			end
			if State.EggEsp then
				groups[#groups + 1] = { keyword = "egg", color = Theme.Green }
			end
			for _, group in ipairs(groups) do
				for _, entry in ipairs(findObjects(group.keyword)) do
					local highlight = create("Highlight", {
						Name = "NrlEsp",
						FillColor = group.color,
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

LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.5)
	applyMovement()
end)

-- ============================== CHOP TREE PAGE ==============================

sectionHeader(chopPage, "Chop Tree")

local card = addRow(chopPage, "Auto Chop")
addToggle(card, "AutoChop", function(on)
	if on then
		task.spawn(autoChopLoop)
	end
end)

card = addRow(chopPage, "Travel Method")
addDropdown(card, "TravelMethod", { "Instant", "Walk" })

card = addRow(chopPage, "Godmode")
addToggle(card, "Godmode", function(on)
	if on then
		task.spawn(godmodeLoop)
	end
end)

card = addRow(chopPage, "Zona tujuan (multi-select)")
addDropdown(card, "Zona", { "Auto", "Zona 1", "Zona 2", "Zona 3", "All" })

card = addRow(chopPage, "Prioritas")
addDropdown(card, "Priority", { "Nearest", "Farthest" })

card = addRow(chopPage, "Mutasi")
addDropdown(card, "Mutation", { "All (none)", "Golden", "Rainbow" })

-- Collect Fruit
sectionHeader(chopPage, "Collect Fruit")

card = addRow(chopPage, "Auto Collect Fruit (All Areas)")
addToggle(card, "AutoCollectFruit", function(on)
	if on then
		collectLoop("AutoCollectFruit", "fruit")
	end
end)

local _, collectorRowLabel = addRow(chopPage, "Collector: OFF")
collectorLabel = collectorRowLabel
collectorLabel.TextColor3 = Theme.Muted

card = addRow(chopPage, "Prioritas Auto Collect Fruit")
addDropdown(card, "FruitPriority", { "Farthest", "Nearest" })

card = addRow(chopPage, "Area Auto Collect")
addDropdown(card, "FruitArea", { "All (none)", "Nearby" })

card = addRow(chopPage, "Minimum EXP Fruit")
addInput(card, "MinFruitExp", 0, 1000000000)

card = addRow(chopPage, "Mutasi Auto Collect Fruit")
addDropdown(card, "FruitMutation", { "All (none)", "Golden", "Rainbow" })

-- Eggs & Pets
sectionHeader(chopPage, "Eggs & Pets")

card = addRow(chopPage, "Auto Collect Eggs")
addToggle(card, "AutoCollectEggs", function(on)
	if on then
		collectLoop("AutoCollectEggs", "egg")
	end
end)

card = addRow(chopPage, "Auto Feed")
addToggle(card, "AutoFeed", function(on)
	if on then
		keywordLoop("AutoFeed", { "feed" }, 1)
	end
end)

card = addRow(chopPage, "Auto Take Egg")
addToggle(card, "AutoTakeEgg", function(on)
	if on then
		keywordLoop("AutoTakeEgg", { "take egg", "collect egg" }, 1)
	end
end)

card = addRow(chopPage, "Auto Place Eggs (max. 4)")
addToggle(card, "AutoPlaceEggs", function(on)
	if on then
		keywordLoop("AutoPlaceEggs", { "place egg", "incubator" }, 1)
	end
end)

card = addRow(chopPage, "Auto Hatch Ready Eggs")
addToggle(card, "AutoHatch", function(on)
	if on then
		keywordLoop("AutoHatch", { "hatch" }, 1)
	end
end)

card = addRow(chopPage, "Auto Equip Best (1 min)")
addToggle(card, "AutoEquipBest", function(on)
	if on then
		keywordLoop("AutoEquipBest", { "equip best", "equip" }, 60)
	end
end)

card = addRow(chopPage, "Auto Sell Pets")
addToggle(card, "AutoSellPets", function(on)
	if on then
		keywordLoop("AutoSellPets", { "sell pet", "sell" }, 2)
	end
end)

card = addRow(chopPage, "Auto Take Pet from Pen")
addToggle(card, "AutoTakePet", function(on)
	if on then
		keywordLoop("AutoTakePet", { "take pet", "pen" }, 2)
	end
end)

-- Upgrade
sectionHeader(chopPage, "Upgrade")

card = addRow(chopPage, "Auto Upgrade Incubator")
addToggle(card, "AutoUpgradeIncubator", function(on)
	if on then
		keywordLoop("AutoUpgradeIncubator", { "upgrade incubator", "incubator" }, 2)
	end
end)

card = addRow(chopPage, "Auto Upgrade Pen")
addToggle(card, "AutoUpgradePen", function(on)
	if on then
		keywordLoop("AutoUpgradePen", { "upgrade pen", "pen" }, 2)
	end
end)

card = addRow(chopPage, "Auto Upgrade Training")
addToggle(card, "AutoUpgradeTraining", function(on)
	if on then
		keywordLoop("AutoUpgradeTraining", { "upgrade training", "training" }, 2)
	end
end)

card = addRow(chopPage, "Auto Unlock Incubator")
addToggle(card, "AutoUnlockIncubator", function(on)
	if on then
		keywordLoop("AutoUnlockIncubator", { "unlock incubator", "incubator" }, 2)
	end
end)

card = addRow(chopPage, "Auto Buy Mount")
addToggle(card, "AutoBuyMount", function(on)
	if on then
		keywordLoop("AutoBuyMount", { "buy mount", "mount" }, 2)
	end
end)

card = addRow(chopPage, "Auto Buy Trails")
addToggle(card, "AutoBuyTrails", function(on)
	if on then
		keywordLoop("AutoBuyTrails", { "buy trail", "trail" }, 2)
	end
end)

card = addRow(chopPage, "Auto Buy Market (Points)")
addToggle(card, "AutoBuyMarket", function(on)
	if on then
		keywordLoop("AutoBuyMarket", { "buy market", "market" }, 2)
	end
end)

-- Visual / ESP
sectionHeader(chopPage, "Visual / ESP")

card = addRow(chopPage, "Tree ESP")
addToggle(card, "TreeEsp", function(on)
	if on then
		State.Esp = true
		startEsp()
	elseif not (State.FruitEsp or State.EggEsp) then
		State.Esp = false
	end
end)

card = addRow(chopPage, "Ground Fruit ESP")
addToggle(card, "FruitEsp", function(on)
	if on then
		State.Esp = true
		startEsp()
	elseif not (State.TreeEsp or State.EggEsp) then
		State.Esp = false
	end
end)

card = addRow(chopPage, "Egg ESP")
addToggle(card, "EggEsp", function(on)
	if on then
		State.Esp = true
		startEsp()
	elseif not (State.TreeEsp or State.FruitEsp) then
		State.Esp = false
	end
end)

card = addRow(chopPage, "Low Graphics")
addToggle(card, "LowGraphics", function(on)
	if on then
		fpsBoost()
	end
end)

card = addRow(chopPage, "Disable Global Shadows")
addToggle(card, "NoShadows", function(on)
	pcall(function()
		Lighting.GlobalShadows = not on
	end)
end)

card = addRow(chopPage, "Fullbright")
addToggle(card, "Fullbright", function(on)
	pcall(function()
		Lighting.Brightness = on and 2 or 1
		Lighting.ClockTime = on and 14 or Lighting.ClockTime
	end)
end)

card = addRow(chopPage, "WalkSpeed")
addInput(card, "WalkSpeed", 16, 250, applyMovement)

card = addRow(chopPage, "JumpPower")
addInput(card, "JumpPower", 50, 400, applyMovement)

card = addRow(chopPage, "Anti-AFK")
addToggle(card, "AntiAfk", toggleAntiAfk)

-- Settings
sectionHeader(chopPage, "Settings")

card = addRow(chopPage, "Save UI Settings")
addButton(card, "Save", function()
	if typeof(writefile) == "function" then
		local data = "Priority=" .. State.Priority .. "\nArea=" .. State.FruitArea
			.. "\nWalkSpeed=" .. tostring(State.WalkSpeed)
			.. "\nJumpPower=" .. tostring(State.JumpPower) .. "\n"
		pcall(writefile, "nasi_rendang_settings.txt", data)
	end
end)

card = addRow(chopPage, "Stop All Automation")
addButton(card, "Stop", function()
	for key, value in pairs(State) do
		if type(value) == "boolean" then
			State[key] = false
		end
	end
	State.Esp = false
	clearEsp()
end)

card = addRow(chopPage, "Unload Hub")
addButton(card, "Unload", function()
	clearEsp()
	screenGui:Destroy()
end)

local scrollHint = create("TextLabel", {
	LayoutOrder = nextOrder(),
	Size = UDim2.new(1, 0, 0, 26),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Scroll Down  v",
	TextColor3 = Theme.Muted,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Center,
}, chopPage)
local _ = scrollHint

-- ============================== EVENT PAGE ==============================

sectionHeader(eventPage, "Event")

card = addRow(eventPage, "Auto Santa's Night")
addToggle(card, "AutoSanta", function(on)
	if on then
		keywordLoop("AutoSanta", { "santa", "holiday", "event" }, 2)
	end
end)

card = addRow(eventPage, "Auto Train When Idle")
addToggle(card, "AutoTrain", function(on)
	if on then
		keywordLoop("AutoTrain", { "train", "training" }, 2)
	end
end)

card = addRow(eventPage, "Auto Claim All Rewards")
addToggle(card, "AutoClaimRewards", function(on)
	if on then
		keywordLoop("AutoClaimRewards", { "claim", "reward" }, 2)
	end
end)

card = addRow(eventPage, "FPS Boost")
addButton(card, "Apply", fpsBoost)

-- ============================== STATS + START ==============================

local fpsFrames = 0
local fpsValue = 0
pcall(function()
	RunService.RenderStepped:Connect(function()
		fpsFrames = fpsFrames + 1
	end)
end)

task.spawn(function()
	while screenGui.Parent do
		task.wait(1)
		fpsValue = fpsFrames
		fpsFrames = 0
	end
end)

task.spawn(function()
	while screenGui.Parent do
		local root = getRoot()
		local tree = findTarget("tree", nil, "Nearest", "All (none)")
		local studs = 0
		if root and tree then
			studs = math.floor((tree.Position - root.Position).Magnitude)
		end
		statsLabel.Text = tostring(FruitsStolen) .. " stolen  •  "
			.. (fpsValue > 0 and tostring(fpsValue) or "—") .. " FPS  •  "
			.. tostring(studs) .. " studs"
		task.wait(1)
	end
end)

applyLayout()
showPage("chop")
