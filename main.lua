--[[
    Lzy Hub — Combined Loader
    ------------------------------------------------------------
    Gabungan dari:
    1) Script Chop Tree and Grow an Egg (Pastefy i75PqdR9)
       -> jadi entry pertama, URL-nya dipakai langsung.
    2) Konsep loader daftar-game (inspirasi Pastefy Xm1xcSkc)
       -> daftar game, deteksi game aktif, search, tombol RUN.
    Branding, UI, dan kode loader ini ditulis ulang untuk Lzy Hub.

    Cara pakai setelah file ini di-upload ke GitHub:
    loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua"))()
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local MarketplaceService = game:GetService("MarketplaceService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ============================================================
-- CONFIG
-- ============================================================

local CONFIG = {
    Title = "Lzy Hub",
    Subtitle = "Free Script Loader",
    ToggleKey = Enum.KeyCode.RightShift,
    -- Script Chop Tree dari link pertama yang dikasih Lou.
    ChopTreeUrl = "https://pastefy.app/i75PqdR9/raw",
}

local SCRIPTS = {
    {
        name = "Chop Tree and Grow an Egg",
        desc = "Auto Chop / ESP / Area Travel",
        icon = "rbxthumb://type=GameIcon&id=10774649708&w=150&h=150",
        match = { "chop a tree and grow an egg", "chop tree and grow an egg" },
        url = CONFIG.ChopTreeUrl,
    },
    {
        name = "Lzy Hub Script",
        desc = "Script utama Lzy Hub",
        icon = "rbxassetid://124947058155926",
        match = {},
        url = "https://raw.githubusercontent.com/muhawalrajab-glitch/Lzu-hub/main/lzyhub.txt",
    },
    {
        name = "Eleons",
        desc = "Eleons script",
        icon = "rbxthumb://type=GameIcon&id=10066492989&w=150&h=150",
        match = { "eleons", "eleon adventures" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/ele.lua",
    },
    {
        name = "Anime Pixel Legend",
        desc = "Anime Pixel Legend script",
        icon = "rbxthumb://type=GameIcon&id=10774764208&w=150&h=150",
        match = { "anime pixel legend" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/apl.lua",
    },
    {
        name = "Steal with Spider Arms",
        desc = "Auto steal / train / sell",
        icon = "rbxthumb://type=GameIcon&id=10776408857&w=150&h=150",
        match = { "steal with spider arms", "spider arms", "spider arm" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/swsa.lua",
    },
    {
        name = "Throw Food For Animals",
        desc = "Auto train / harvest / sell",
        icon = "rbxthumb://type=GameIcon&id=10766972131&w=150&h=150",
        match = { "throw food for animals", "throw food for animal", "throw food" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/tffa.lua",
    },
    {
        name = "Violent District",
        desc = "Survivor / Killer / ESP / OP",
        icon = "rbxthumb://type=GameIcon&id=6739698191&w=150&h=150",
        match = { "violent district", "violence district" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/vd.lua",
    },
    {
        name = "Break and Steal",
        desc = "Auto steal / farm / defense",
        icon = "rbxthumb://type=GameIcon&id=10765288803&w=150&h=150",
        match = { "break and steal", "break steal", "break & steal" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/bas.lua",
    },
    {
        name = "Anime Dice",
        desc = "Auto roll / farm / luck",
        icon = "rbxthumb://type=GameIcon&id=10708913337&w=150&h=150",
        match = { "anime dice" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/ad.lua",
    },
    {
        name = "Capybara VS Plant",
        desc = "Auto farm",
        icon = "rbxassetid://105645768765428",
        match = { "capybara", "capybara vs plant" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/cvp.lua",
        genv = { SCRIPT_KEY = "KEYLESS" },
    },
    {
        name = "Steal an Egg",
        desc = "Auto steal / farm",
        icon = "rbxassetid://71490087912254",
        match = { "steal an egg", "steal egg" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/sae.lua",
    },
    {
        name = "Grow a Chicken Fighter",
        desc = "Auto farm / fight",
        icon = "rbxassetid://94197048748373",
        match = { "grow a chicken", "chicken fighter" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/gacf.lua",
        genv = { SCRIPT_KEY = "KEYLESS" },
    },
    {
        name = "Anime Expedition",
        desc = "Auto match / farm",
        icon = "rbxassetid://131974959514318",
        match = { "anime expedition", "expedition" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/ae.lua",
        genv = { SCRIPT_KEY = "KEYLESS" },
    },
    {
        name = "Iron Souls",
        desc = "Auto farm / forge / upgrade",
        icon = "rbxassetid://114063353587790",
        match = { "iron souls", "iron soul" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/is.lua",
        genv = { SCRIPT_KEY = "KEYLESS" },
    },
    {
        name = "Anime Card Farm",
        desc = "Auto farm / cards",
        icon = "rbxassetid://115169947896689",
        match = { "anime card" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/acf.lua",
        genv = { SCRIPT_KEY = "KEYLESS" },
    },
    {
        name = "Roblox Anti AFK",
        desc = "Blocks idle kick / any game",
        icon = "rbxassetid://118103427371929",
        match = {},
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/raa.lua",
        genv = { SCRIPT_KEY = "KEYLESS" },
    },
    {
        name = "Tap Heroes: Pet Simulator 99",
        desc = "Auto tap / farm",
        icon = "rbxassetid://95633120003456",
        match = { "pet simulator", "tap heroes" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/thps99.lua",
    },
    {
        name = "Haze Seas",
        desc = "Auto punch / farm",
        icon = "rbxassetid://95336994655521",
        match = { "haze seas", "haze" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/hs.lua",
        genv = { SCRIPT_KEY = "KEYLESS" },
    },
    {
        name = "Build a Ring Farm",
        desc = "Auto farm",
        icon = "rbxassetid://131809011640166",
        match = { "build a ring", "ring farm" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/barf.lua",
    },
    {
        name = "Evomon",
        desc = "Auto hunt / evolve",
        icon = "rbxassetid://112510549708715",
        match = { "evomon" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/e.lua",
    },
    {
        name = "Evomon Gold V4",
        desc = "Auto hunt / evolve / VIP farm",
        icon = "rbxassetid://112510549708715",
        match = { "evomon" },
        url = "https://raw.githubusercontent.com/nrlscript/sc/refs/heads/main/egv4.lua",
        vip = true,
    },
}

-- ============================================================
-- THEME + HELPERS
-- ============================================================

local COLORS = {
    Window = Color3.fromRGB(14, 16, 15),
    TopBar = Color3.fromRGB(18, 21, 20),
    Panel = Color3.fromRGB(11, 13, 12),
    Card = Color3.fromRGB(24, 28, 26),
    CardHover = Color3.fromRGB(32, 37, 34),
    Border = Color3.fromRGB(38, 44, 41),
    Accent = Color3.fromRGB(160, 95, 245),
    AccentDim = Color3.fromRGB(58, 34, 92),
    Text = Color3.fromRGB(228, 232, 229),
    SubText = Color3.fromRGB(140, 148, 144),
    Success = Color3.fromRGB(72, 199, 116),
    Danger = Color3.fromRGB(220, 90, 90),
}

local function create(className, properties, children)
    local instance = Instance.new(className)
    for key, value in pairs(properties or {}) do
        instance[key] = value
    end
    for _, child in ipairs(children or {}) do
        child.Parent = instance
    end
    return instance
end

local function corner(radius)
    return create("UICorner", { CornerRadius = UDim.new(0, radius or 8) })
end

local function stroke(color, thickness, transparency)
    return create("UIStroke", {
        Color = color or COLORS.Border,
        Thickness = thickness or 1,
        Transparency = transparency or 0.2,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    })
end

-- Hapus loader lama kalau script dijalankan dua kali.
local oldGui = PlayerGui:FindFirstChild("LzyHubCombined")
if oldGui then
    oldGui:Destroy()
end

local gui = create("ScreenGui", {
    Name = "LzyHubCombined",
    Parent = PlayerGui,
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999,
})

-- ============================================================
-- TOAST
-- ============================================================

local toastHolder = create("Frame", {
    Name = "Toasts",
    Parent = gui,
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -12, 1, -12),
    Size = UDim2.new(0, 280, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
}, {
    create("UIListLayout", {
        Padding = UDim.new(0, 6),
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }),
})

local function toast(message, isError)
    local frame = create("Frame", {
        Parent = toastHolder,
        Size = UDim2.new(1, 0, 0, 44),
        BackgroundColor3 = COLORS.Window,
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
    }, {
        corner(8),
        stroke(isError and COLORS.Danger or COLORS.Accent, 1, 0),
    })

    create("TextLabel", {
        Parent = frame,
        Position = UDim2.new(0, 14, 0, 0),
        Size = UDim2.new(1, -24, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        Text = message,
        TextColor3 = COLORS.Text,
        TextSize = 13,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    task.delay(3.5, function()
        if frame.Parent then
            local tween = TweenService:Create(
                frame,
                TweenInfo.new(0.3, Enum.EasingStyle.Quad),
                { BackgroundTransparency = 1 }
            )
            tween:Play()
            tween.Completed:Wait()
            frame:Destroy()
        end
    end)
end

-- ============================================================
-- RUN SCRIPT
-- ============================================================

local running = {}

local function runScript(entry, button)
    if running[entry.name] then
        return
    end
    running[entry.name] = true

    local function setButton(text, color)
        if button and button.Parent then
            button.Text = text
            button.BackgroundColor3 = color
        end
    end

    setButton("...", COLORS.AccentDim)
    toast("Download script: " .. entry.name)

    task.spawn(function()
        local ok, result = pcall(function()
            if entry.genv and typeof(getgenv) == "function" then
                local env = getgenv()
                for key, value in pairs(entry.genv) do
                    env[key] = value
                end
            end

            local source = game:HttpGet(entry.url, true)
            if type(source) ~= "string" or #source < 10 then
                error("Source kosong / gagal di-download")
            end

            if typeof(loadstring) ~= "function" then
                error("loadstring tidak tersedia di environment ini")
            end

            local chunk, loadError = loadstring(source, entry.name)
            if not chunk then
                error(tostring(loadError))
            end

            return chunk()
        end)

        running[entry.name] = nil

        if ok then
            setButton("OK", COLORS.Success)
            toast(entry.name .. " berhasil dijalankan")
        else
            setButton("ERR", COLORS.Danger)
            toast(entry.name .. " gagal: " .. tostring(result), true)
            warn("[Lzy Hub] " .. entry.name .. ": " .. tostring(result))
        end

        task.delay(2, function()
            setButton(entry.vip and "VIP" or "RUN", COLORS.Accent)
        end)
    end)
end

-- ============================================================
-- DETEKSI GAME AKTIF
-- ============================================================

local currentGameName = ""
pcall(function()
    local info = MarketplaceService:GetProductInfo(game.PlaceId)
    if info and info.Name then
        currentGameName = string.lower(info.Name)
    end
end)

local function isCurrentGame(entry)
    if currentGameName == "" then
        return false
    end
    for _, keyword in ipairs(entry.match or {}) do
        if string.find(currentGameName, string.lower(keyword), 1, true) then
            return true
        end
    end
    return false
end

-- Game aktif naik ke atas, sisanya urutan asli.
local orderedScripts = {}
for _, entry in ipairs(SCRIPTS) do
    if isCurrentGame(entry) then
        table.insert(orderedScripts, entry)
    end
end
for _, entry in ipairs(SCRIPTS) do
    if not isCurrentGame(entry) then
        table.insert(orderedScripts, entry)
    end
end

-- ============================================================
-- WINDOW
-- ============================================================

local isTouch = UserInputService.TouchEnabled
local windowSize = isTouch and Vector2.new(520, 560) or Vector2.new(640, 520)

local window = create("Frame", {
    Name = "Window",
    Parent = gui,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, windowSize.X, 0, windowSize.Y),
    BackgroundColor3 = COLORS.Window,
    BorderSizePixel = 0,
    Active = true,
    ClipsDescendants = true,
}, {
    corner(14),
    stroke(COLORS.Border, 1.2, 0),
})

-- Auto-scale biar muat di layar kecil / HP.
local uiScale = create("UIScale", { Parent = window })
local function fitWindow()
    local camera = workspace.CurrentCamera
    local viewport = (camera and camera.ViewportSize) or Vector2.new(800, 600)
    local scale = math.min((viewport.X - 20) / windowSize.X, (viewport.Y - 20) / windowSize.Y, 1)
    uiScale.Scale = math.max(scale, 0.35)
end
fitWindow()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitWindow)
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    fitWindow()
    if workspace.CurrentCamera then
        workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitWindow)
    end
end)

local topBar = create("Frame", {
    Name = "TopBar",
    Parent = window,
    Size = UDim2.new(1, 0, 0, 58),
    BackgroundColor3 = COLORS.TopBar,
    BorderSizePixel = 0,
})

create("ImageLabel", {
    Parent = topBar,
    Position = UDim2.new(0, 14, 0.5, -17),
    Size = UDim2.new(0, 34, 0, 34),
    BackgroundTransparency = 1,
    Image = "rbxassetid://124947058155926",
})

create("TextLabel", {
    Parent = topBar,
    Position = UDim2.new(0, 58, 0, 8),
    Size = UDim2.new(1, -170, 0, 24),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    Text = CONFIG.Title,
    TextColor3 = COLORS.Text,
    TextSize = 19,
    TextXAlignment = Enum.TextXAlignment.Left,
})

create("TextLabel", {
    Parent = topBar,
    Position = UDim2.new(0, 58, 0, 31),
    Size = UDim2.new(1, -170, 0, 18),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    Text = CONFIG.Subtitle .. "  •  " .. tostring(#SCRIPTS) .. " script",
    TextColor3 = COLORS.SubText,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
})

local closeButton = create("TextButton", {
    Parent = topBar,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -12, 0.5, 0),
    Size = UDim2.new(0, 34, 0, 34),
    BackgroundColor3 = COLORS.Card,
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "×",
    TextColor3 = COLORS.Text,
    TextSize = 20,
    AutoButtonColor = false,
}, { corner(8), stroke() })

local minimizeButton = create("TextButton", {
    Parent = topBar,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -54, 0.5, 0),
    Size = UDim2.new(0, 34, 0, 34),
    BackgroundColor3 = COLORS.Card,
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "–",
    TextColor3 = COLORS.Text,
    TextSize = 20,
    AutoButtonColor = false,
}, { corner(8), stroke() })

-- Tombol kecil buat buka lagi di HP.
local floatButton = create("TextButton", {
    Name = "FloatButton",
    Parent = gui,
    Position = UDim2.new(0, 14, 1, -64),
    Size = UDim2.new(0, 52, 0, 52),
    BackgroundColor3 = COLORS.Accent,
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "Lzy",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 15,
    AutoButtonColor = false,
    Visible = false,
}, { corner(14), stroke(COLORS.Accent, 1, 0) })

local function setWindowVisible(visible)
    window.Visible = visible
    floatButton.Visible = not visible
end

closeButton.MouseButton1Click:Connect(function()
    setWindowVisible(false)
end)
minimizeButton.MouseButton1Click:Connect(function()
    setWindowVisible(false)
end)
floatButton.MouseButton1Click:Connect(function()
    setWindowVisible(true)
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then
        return
    end
    if input.KeyCode == CONFIG.ToggleKey then
        setWindowVisible(not window.Visible)
    end
end)

-- Drag window dari top bar.
do
    local dragging = false
    local dragStart = nil
    local startPosition = nil

    topBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = window.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if not dragging then
            return
        end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement
            and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        local delta = input.Position - dragStart
        window.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X / uiScale.Scale,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y / uiScale.Scale
        )
    end)
end

-- ============================================================
-- SEARCH + LIST
-- ============================================================

local searchBox = create("TextBox", {
    Name = "Search",
    Parent = window,
    Position = UDim2.new(0, 14, 0, 70),
    Size = UDim2.new(1, -28, 0, 38),
    BackgroundColor3 = COLORS.Panel,
    BorderSizePixel = 0,
    Font = Enum.Font.Gotham,
    PlaceholderText = "Cari script / game...",
    PlaceholderColor3 = COLORS.SubText,
    Text = "",
    TextColor3 = COLORS.Text,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
    ClearTextOnFocus = false,
}, {
    corner(9),
    stroke(),
    create("UIPadding", {
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
    }),
})

local statusLabel = create("TextLabel", {
    Parent = window,
    Position = UDim2.new(0, 14, 0, 114),
    Size = UDim2.new(1, -28, 0, 18),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    Text = currentGameName ~= ""
        and ("Game aktif: " .. currentGameName)
        or "Pilih script, lalu tekan RUN",
    TextColor3 = COLORS.SubText,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
})

local list = create("ScrollingFrame", {
    Name = "ScriptList",
    Parent = window,
    Position = UDim2.new(0, 14, 0, 138),
    Size = UDim2.new(1, -28, 1, -152),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = COLORS.Accent,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0),
}, {
    create("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }),
    create("UIPadding", {
        PaddingRight = UDim.new(0, 6),
        PaddingBottom = UDim.new(0, 4),
    }),
})

local function renderList()
    for _, child in ipairs(list:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end

    local query = string.lower(searchBox.Text)
    local shown = 0

    for index, entry in ipairs(orderedScripts) do
        local haystack = string.lower(entry.name .. " " .. entry.desc)
        if query == "" or string.find(haystack, query, 1, true) then
            shown = shown + 1
            local current = isCurrentGame(entry)

            local row = create("Frame", {
                Name = entry.name,
                Parent = list,
                LayoutOrder = index,
                Size = UDim2.new(1, 0, 0, 66),
                BackgroundColor3 = COLORS.Card,
                BorderSizePixel = 0,
            }, {
                corner(10),
                stroke(current and COLORS.Accent or COLORS.Border, current and 1.4 or 1, current and 0 or 0.25),
            })

            create("ImageLabel", {
                Parent = row,
                Position = UDim2.new(0, 10, 0.5, -23),
                Size = UDim2.new(0, 46, 0, 46),
                BackgroundColor3 = COLORS.Panel,
                BorderSizePixel = 0,
                Image = entry.icon,
            }, { corner(9) })

            create("TextLabel", {
                Parent = row,
                Position = UDim2.new(0, 68, 0, 9),
                Size = UDim2.new(1, -178, 0, 22),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = entry.name .. (current and "  •  GAME INI" or ""),
                TextColor3 = current and COLORS.Accent or COLORS.Text,
                TextSize = 14,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
            })

            create("TextLabel", {
                Parent = row,
                Position = UDim2.new(0, 68, 0, 33),
                Size = UDim2.new(1, -178, 0, 20),
                BackgroundTransparency = 1,
                Font = Enum.Font.Gotham,
                Text = entry.desc,
                TextColor3 = COLORS.SubText,
                TextSize = 12,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
            })

            local runButton = create("TextButton", {
                Parent = row,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -10, 0.5, 0),
                Size = UDim2.new(0, 82, 0, 38),
                BackgroundColor3 = COLORS.Accent,
                BorderSizePixel = 0,
                Font = Enum.Font.GothamBold,
                Text = entry.vip and "VIP" or "RUN",
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 14,
                AutoButtonColor = false,
            }, { corner(9) })

            runButton.MouseEnter:Connect(function()
                TweenService:Create(row, TweenInfo.new(0.15), {
                    BackgroundColor3 = COLORS.CardHover,
                }):Play()
            end)
            runButton.MouseLeave:Connect(function()
                TweenService:Create(row, TweenInfo.new(0.15), {
                    BackgroundColor3 = COLORS.Card,
                }):Play()
            end)
            runButton.MouseButton1Click:Connect(function()
                runScript(entry, runButton)
            end)
        end
    end

    if shown == 0 then
        local empty = create("Frame", {
            Parent = list,
            Size = UDim2.new(1, 0, 0, 66),
            BackgroundTransparency = 1,
        })
        create("TextLabel", {
            Parent = empty,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            Text = "Script tidak ditemukan.",
            TextColor3 = COLORS.SubText,
            TextSize = 14,
        })
    end
end

searchBox:GetPropertyChangedSignal("Text"):Connect(renderList)
renderList()

toast("Lzy Hub siap. RightShift buat sembunyiin / tampilin.")
