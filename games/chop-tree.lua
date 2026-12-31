--[[
    Lzu-hub | Chop Tree and Grow an Egg
    Original feature script written for Lzu-hub.

    Features:
    - Auto Chop: moves to the nearest tree-like object and swings your tool.
    - Auto Collect Eggs: moves to the nearest egg-like object and touches it.
    - Tree / Egg ESP: highlights tree-like and egg-like objects.
    - WalkSpeed / JumpPower controls.
    - Anti-AFK and an FPS boost button.

    Detection is name-based (objects whose name contains "tree" or "egg"),
    so results depend on how the game names its objects.
    Toggle UI: RightControl.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")

local LocalPlayer = Players.LocalPlayer

local Theme = {
	Background = Color3.fromRGB(24, 24, 28),
	Panel = Color3.fromRGB(32, 32, 38),
	Card = Color3.fromRGB(38, 38, 46),
	Text = Color3.fromRGB(240, 240, 245),
	Muted = Color3.fromRGB(160, 160, 175),
	Accent = Color3.fromRGB(255, 140, 0),
	Success = Color3.fromRGB(80, 200, 120),
}

local State = {
	AutoChop = false,
	AutoCollectEggs = false,
	Esp = false,
	AntiAfk = false,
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

local function findNearest(keyword)
	local root = getRoot()
	if not root then
		return nil
	end
	local best, bestDistance = nil, math.huge
	for _, entry in ipairs(findObjects(keyword)) do
		local distance = (entry.Position - root.Position).Magnitude
		if distance < bestDistance then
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

-- ============================== GUI ==============================

local guiParent = getGuiParent()
local oldGui = guiParent:FindFirstChild("LzuChopTree")
if oldGui then
	oldGui:Destroy()
end

local screenGui = create("ScreenGui", {
	Name = "LzuChopTree",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, guiParent)

local window = create("Frame", {
	Name = "Window",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 360, 0, 452),
	BackgroundColor3 = Theme.Background,
	BorderSizePixel = 0,
}, screenGui)
addCorner(window, 12)
create("UIStroke", { Color = Color3.fromRGB(60, 60, 72), Thickness = 1 }, window)

local header = create("Frame", {
	Name = "Header",
	Size = UDim2.new(1, 0, 0, 56),
	BackgroundTransparency = 1,
}, window)

create("TextLabel", {
	Position = UDim2.new(0, 16, 0, 9),
	Size = UDim2.new(1, -90, 0, 22),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	Text = "Chop Tree and Grow an Egg",
	TextColor3 = Theme.Text,
	TextSize = 16,
	TextTruncate = Enum.TextTruncate.AtEnd,
	TextXAlignment = Enum.TextXAlignment.Left,
}, header)

create("TextLabel", {
	Position = UDim2.new(0, 16, 0, 32),
	Size = UDim2.new(1, -90, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Lzu-hub  •  Toggle UI: RightControl",
	TextColor3 = Theme.Muted,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local closeButton = create("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -12, 0, 12),
	Size = UDim2.new(0, 32, 0, 32),
	BackgroundColor3 = Theme.Panel,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "×",
	TextColor3 = Theme.Text,
	TextSize = 15,
	AutoButtonColor = false,
}, header)
addCorner(closeButton, 8)

closeButton.MouseButton1Click:Connect(function()
	State.AutoChop = false
	State.AutoCollectEggs = false
	State.Esp = false
	screenGui:Destroy()
end)

-- Drag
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

local body = create("Frame", {
	Position = UDim2.new(0, 16, 0, 64),
	Size = UDim2.new(1, -32, 1, -80),
	BackgroundTransparency = 1,
}, window)

create("UIListLayout", {
	Padding = UDim.new(0, 8),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, body)

local statusLabel = create("TextLabel", {
	LayoutOrder = 99,
	Size = UDim2.new(1, 0, 0, 34),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	Text = "Status: idle",
	TextColor3 = Theme.Muted,
	TextSize = 12,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
}, body)

local function setStatus(text)
	statusLabel.Text = "Status: " .. text
end

local toggleOrder = 0
local function addToggle(label, stateKey, onChange)
	toggleOrder = toggleOrder + 1
	local button = create("TextButton", {
		LayoutOrder = toggleOrder,
		Size = UDim2.new(1, 0, 0, 40),
		BackgroundColor3 = Theme.Card,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = label .. ": OFF",
		TextColor3 = Theme.Text,
		TextSize = 14,
		AutoButtonColor = false,
	}, body)
	addCorner(button, 8)

	button.MouseButton1Click:Connect(function()
		State[stateKey] = not State[stateKey]
		local on = State[stateKey]
		button.Text = label .. ": " .. (on and "ON" or "OFF")
		button.BackgroundColor3 = on and Theme.Accent or Theme.Card
		button.TextColor3 = on and Color3.fromRGB(20, 20, 20) or Theme.Text
		if onChange then
			onChange(on)
		end
	end)
	return button
end

-- ============================== FEATURES ==============================

addToggle("Auto Chop", "AutoChop", function(on)
	if not on then
		setStatus("auto chop off")
		return
	end
	setStatus("auto chop on, looking for trees...")
	task.spawn(function()
		while State.AutoChop do
			local tree = findNearest("tree")
			if tree then
				moveNear(tree.Position, 4)
				local tool = equipTool()
				if tool then
					pcall(function()
						tool:Activate()
					end)
				end
				setStatus("chopping " .. tree.Instance.Name)
			else
				setStatus("no tree found nearby")
			end
			task.wait(0.3)
		end
	end)
end)

addToggle("Auto Collect Eggs", "AutoCollectEggs", function(on)
	if not on then
		setStatus("auto collect off")
		return
	end
	setStatus("auto collect on, looking for eggs...")
	task.spawn(function()
		while State.AutoCollectEggs do
			local egg = findNearest("egg")
			if egg then
				moveNear(egg.Position, 1)
				local root = getRoot()
				if root and egg.Instance:IsA("BasePart")
					and typeof(firetouchinterest) == "function" then
					pcall(firetouchinterest, root, egg.Instance, 0)
					pcall(firetouchinterest, root, egg.Instance, 1)
				end
				setStatus("collecting " .. egg.Instance.Name)
			else
				setStatus("no egg found nearby")
			end
			task.wait(0.4)
		end
	end)
end)

local espHighlights = {}
local function clearEsp()
	for _, highlight in ipairs(espHighlights) do
		if highlight.Parent then
			highlight:Destroy()
		end
	end
	espHighlights = {}
end

addToggle("Tree / Egg ESP", "Esp", function(on)
	if not on then
		clearEsp()
		setStatus("ESP off")
		return
	end
	setStatus("ESP on")
	task.spawn(function()
		while State.Esp do
			clearEsp()
			local count = 0
			for _, keyword in ipairs({ "tree", "egg" }) do
				for _, entry in ipairs(findObjects(keyword)) do
					local highlight = create("Highlight", {
						Name = "LzuEsp",
						FillColor = keyword == "egg" and Theme.Success or Theme.Accent,
						FillTransparency = 0.6,
						OutlineTransparency = 0.2,
					}, entry.Instance)
					espHighlights[#espHighlights + 1] = highlight
					count = count + 1
				end
			end
			setStatus("ESP highlighting " .. tostring(count) .. " objects")
			task.wait(2)
		end
		clearEsp()
	end)
end)

local antiAfkConnection = nil
addToggle("Anti-AFK", "AntiAfk", function(on)
	if on then
		antiAfkConnection = LocalPlayer.Idled:Connect(function()
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton2(Vector2.new())
			end)
		end)
		setStatus("anti-AFK on")
	else
		if antiAfkConnection then
			antiAfkConnection:Disconnect()
			antiAfkConnection = nil
		end
		setStatus("anti-AFK off")
	end
end)

-- WalkSpeed / JumpPower controls
local function applyMovement()
	local humanoid = getHumanoid()
	if humanoid then
		humanoid.WalkSpeed = State.WalkSpeed
		humanoid.JumpPower = State.JumpPower
	end
end

local function addStepper(label, stateKey, step, minValue, maxValue)
	toggleOrder = toggleOrder + 1
	local row = create("Frame", {
		LayoutOrder = toggleOrder,
		Size = UDim2.new(1, 0, 0, 40),
		BackgroundColor3 = Theme.Card,
		BorderSizePixel = 0,
	}, body)
	addCorner(row, 8)

	local valueLabel = create("TextLabel", {
		Position = UDim2.new(0, 12, 0, 0),
		Size = UDim2.new(1, -120, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = label .. ": " .. tostring(State[stateKey]),
		TextColor3 = Theme.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, row)

	local function stepperButton(text, xOffset, delta)
		local button = create("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, xOffset, 0.5, 0),
			Size = UDim2.new(0, 40, 0, 30),
			BackgroundColor3 = Theme.Panel,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			Text = text,
			TextColor3 = Theme.Text,
			TextSize = 16,
			AutoButtonColor = false,
		}, row)
		addCorner(button, 7)
		button.MouseButton1Click:Connect(function()
			State[stateKey] = math.clamp(State[stateKey] + delta, minValue, maxValue)
			valueLabel.Text = label .. ": " .. tostring(State[stateKey])
			applyMovement()
		end)
	end

	stepperButton("-", -56, -step)
	stepperButton("+", -10, step)
end

addStepper("WalkSpeed", "WalkSpeed", 5, 16, 150)
addStepper("JumpPower", "JumpPower", 10, 50, 300)

LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.5)
	applyMovement()
end)

toggleOrder = toggleOrder + 1
local fpsButton = create("TextButton", {
	LayoutOrder = toggleOrder,
	Size = UDim2.new(1, 0, 0, 40),
	BackgroundColor3 = Theme.Card,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	Text = "FPS Boost",
	TextColor3 = Theme.Text,
	TextSize = 14,
	AutoButtonColor = false,
}, body)
addCorner(fpsButton, 8)

fpsButton.MouseButton1Click:Connect(function()
	pcall(function()
		Lighting.GlobalShadows = false
	end)
	local disabled = 0
	for _, instance in ipairs(workspace:GetDescendants()) do
		if instance:IsA("ParticleEmitter") or instance:IsA("Trail")
			or instance:IsA("Smoke") or instance:IsA("Fire") then
			instance.Enabled = false
			disabled = disabled + 1
		end
	end
	setStatus("FPS boost applied, disabled " .. tostring(disabled) .. " effects")
end)

setStatus("ready. Trees found: " .. tostring(#findObjects("tree"))
	.. ", eggs found: " .. tostring(#findObjects("egg")) .. ".")
