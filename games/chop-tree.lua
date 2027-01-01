local I = (function()
    local S = game:GetService("Players")
    local I = game:GetService("UserInputService")
    local G = game:GetService("RunService")
    local p = game:GetService("TweenService")
    local u = game:GetService("SoundService")
    local F = S.LocalPlayer
    local C
    do
        local O, r = {
        }, true
        local function n(M)
            if M then
                O[#O + 1] = M
            end
            return M
        end
        local o, A = Instance.new("Sound"), Instance.new("Sound")
        o.SoundId, o.Volume = "rbxassetid://10066931761", 0.35
        A.SoundId, A.Volume = "rbxassetid://121348992695732", 0.5
        local function N()
            pcall(function()
                u:PlayLocalSound(o)
            end)
        end
        local function V()
            pcall(function()
                u:PlayLocalSound(A)
            end)
        end
        local function Y(M, S, I)
            local p = Instance.new(M)
            if p:IsA("GuiBase2d") then
                pcall(function()
                    p.AutoLocalize = false
                end)
            end
            for M, z in pairs(S or {
            }) do
                p[M] = z
            end
            if C and C.registerAppearanceInstance then
                C.registerAppearanceInstance(p)
            end
            for M, S in ipairs(I or {
            }) do
                S.Parent = p
            end
            if M == "TextButton" or M == "ImageButton" then
                p.MouseEnter:Connect(N)
                p.MouseButton1Click:Connect(V)
            end
            return p
        end
        local function Z(M)
            return Y("UICorner", {
                CornerRadius = UDim.new(0, M or 10),
            })
        end
        local function m(M, S)
            return Y("UIStroke", {
                Color = M or Color3.fromRGB(30, 30, 38),
                Thickness = S or 1,
                Transparency = 0,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            })
        end
        local K, d = Enum.Font.BuilderSansMedium, Enum.Font.BuilderSansBold
        local g = {
            Logo = "rbxassetid://124947058155926",
            General = "rbxassetid://136127143111895",
            Account = "rbxassetid://104393022470870",
            Changelog = "rbxassetid://103804716016841",
            Recent = "rbxassetid://76012717110003",
            Settings = "rbxassetid://135306776138575",
            Discord = "rbxassetid://103385895626663",
            Website = "rbxassetid://105345745320241",
            Config = "rbxassetid://105075600358691",
            Upgrades = "rbxassetid://82956444540457",
            FPS = "rbxassetid://123623357851005",
        }
        local E = {
            Background = Color3.fromRGB(10, 10, 12),
            Window = Color3.fromRGB(10, 10, 12),
            TopBar = Color3.fromRGB(10, 10, 12),
            Sidebar = Color3.fromRGB(13, 13, 16),
            Card = Color3.fromRGB(18, 18, 23),
            Control = Color3.fromRGB(18, 18, 23),
            CardHover = Color3.fromRGB(25, 25, 33),
            CardActive = Color3.fromRGB(30, 30, 40),
            Border = Color3.fromRGB(30, 30, 38),
            BorderLight = Color3.fromRGB(48, 48, 62),
            Text = Color3.fromRGB(255, 255, 255),
            SubText = Color3.fromRGB(145, 145, 160),
            TextSecondary = Color3.fromRGB(145, 145, 160),
            TextDisabled = Color3.fromRGB(85, 85, 100),
            Accent = Color3.fromRGB(255, 255, 255),
            AccentDim = Color3.fromRGB(24, 24, 32),
            Money = Color3.fromRGB(48, 209, 88),
            Success = Color3.fromRGB(48, 209, 88),
            Danger = Color3.fromRGB(255, 69, 58),
        }
        local k
        pcall(function()
            k = F:WaitForChild("PlayerGui", 5)
        end)
        if not k then
            pcall(function()
                if typeof(gethui) == "function" then
                    k = gethui()
                end
            end)
        end
        if not k then
            pcall(function()
                local M = game:GetService("CoreGui")
                k = (M and typeof(cloneref) == "function") and cloneref(M) or M
            end)
        end
        if not k then
            k = F:WaitForChild("PlayerGui")
        end
        local t = "CTGE_AREA_TRAVEL_TAG"
        do
            local S, I = {
            }, {
                k,
            }
            pcall(function()
                if gethui then
                    I[#I + 1] = gethui()
                end
            end)
            pcall(function()
                I[#I + 1] = game:GetService("CoreGui")
            end)
            for M, I in ipairs(I) do
                if I and not S[I] then
                    S[I] = true
                    pcall(function()
                        for M, S in ipairs(I:GetChildren()) do
                            if S:GetAttribute(t) or S.Name == "CTGE_AreaTravel_Legacy" then
                                pcall(function()
                                    S:Destroy()
                                end)
                            end
                        end
                    end)
                end
            end
        end
        local L = ""
        for M = 1, 16, 1 do

        end
        local s = Y("ScreenGui", {
            Name = L,
            Parent = k,
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            DisplayOrder = 999,
        })
        s:SetAttribute(t, true)
        o.Parent, A.Parent = s, s
        local H = Vector2.new(650, 390)
        local Q = Vector2.new(860, 700)
        local w = 0.88
        local e = not I.TouchEnabled
        local l = Y("Frame", {
            Name = "Window",
            Parent = s,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(0, H.X, 0, H.Y),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundColor3 = E.Window,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Active = true,
            ClipsDescendants = true,
            Visible = true,
        }, {
            Z(14),
            m(E.Border, 1.2),
        })
        local W = Y("UIScale", {
            Parent = l,
        })
        local function D()
            local S = e and Q or H
            l.Size = UDim2.new(0, S.X, 0, S.Y)
            local G = workspace.CurrentCamera
            local p = (G and G.ViewportSize) or Vector2.new(800, 600)
            local u = math.min((p.X - 20) / S.X, (p.Y - 20) / S.Y)
            if I.TouchEnabled then
                u = u * 0.88
            end
            local F = l:GetAttribute("UserZoom") or 1
            local C = math.clamp(math.min(u, (e and w or 0.88) * F), 0.25, 1.5)
            W:SetAttribute("TargetScale", C)
            W.Scale = C
        end
        local function h()
            l.Position = UDim2.new(0.5, 0, 0.5, 0)
        end
        D()
        local function j()
            local M = workspace.CurrentCamera
            if M then
                pcall(function()
                    n((M:GetPropertyChangedSignal("ViewportSize")):Connect(D))
                end)
            end
        end
        j()
        n((workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
            D()
            j()
        end))
        task.spawn(function()
            for M = 1, 10, 1 do
                task.wait(1)
                if not r then
                    return 
                end
                local S
                pcall(function()
                    S = F:WaitForChild("PlayerGui", 5)
                end)
                if not S then
                    return 
                end
                if not s.Parent then
                    pcall(function()
                        s.Parent = S
                    end)
                    pcall(D)
                elseif l.Visible and l.AbsoluteSize.X < 1 then
                    if s.Parent ~= S then
                        pcall(function()
                            s.Parent = S
                        end)
                        pcall(D)
                    end
                end
            end
        end)
        local v = Y("Frame", {
            Name = "Toasts",
            Parent = s,
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, -12, 1, -12),
            Size = UDim2.new(0, 250, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
        }, {
            Y("UIListLayout", {
                Padding = UDim.new(0, 6),
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }),
        })
        local function T(M, S)
            local G = Y("Frame", {
                Parent = v,
                Size = UDim2.new(1, 0, 0, 44),
                BackgroundColor3 = E.Window,
                BackgroundTransparency = 0.05,
                BorderSizePixel = 0,
            }, {
                Z(8),
                m(E.Accent, 1),
            })
            Y("Frame", {
                Parent = G,
                Size = UDim2.new(0, 3, 1, -12),
                Position = UDim2.new(0, 6, 0.5, -16),
                BackgroundColor3 = E.Accent,
                BorderSizePixel = 0,
            }, {
                Z(2),
            })
            local u = Y("TextLabel", {
                Parent = G,
                Position = UDim2.new(0, 16, 0, 0),
                Size = UDim2.new(1, -26, 1, 0),
                BackgroundTransparency = 1,
                Font = K,
                Text = M,
                TextColor3 = E.Text,
                TextSize = 14,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
            })
            local F = Y("UIScale", {
                Parent = G,
            })
            F.Scale = 0.85
            _G._lzy_fix = (p:Create(F, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1,
            })):Play()
            task.delay(S or 3, function()
                if not G.Parent then
                    return 
                end
                local S = TweenInfo.new(0.3, Enum.EasingStyle.Quad)
                _G._lzy_fix = (p:Create(G, S, {
                    BackgroundTransparency = 1,
                })):Play()
                _G._lzy_fix = (p:Create(G.UIStroke, S, {
                    Transparency = 1,
                })):Play()
                _G._lzy_fix = (p:Create(u, S, {
                    TextTransparency = 1,
                })):Play()
                task.wait(0.32)
                if G.Parent then
                    G:Destroy()
                end
            end)
        end
        local function B(M, S, I)
            local u = Y("Frame", {
                Parent = l,
                Size = UDim2.new(0, 380, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                BackgroundColor3 = Color3.fromRGB(24, 16, 20),
                BackgroundTransparency = 0.05,
                BorderSizePixel = 0,
                ZIndex = 80,
            }, {
                Z(12),
                m(Color3.fromRGB(255, 75, 75), 1.5),
                Y("UIPadding", {
                    PaddingTop = UDim.new(0, 14),
                    PaddingBottom = UDim.new(0, 14),
                    PaddingLeft = UDim.new(0, 16),
                    PaddingRight = UDim.new(0, 16),
                }),
                Y("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 6),
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }),
            })
            local F = Y("Frame", {
                Parent = u,
                Size = UDim2.new(1, 0, 0, 20),
                BackgroundTransparency = 1,
                LayoutOrder = 1,
            }, {
                Y("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 6),
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }),
            })
            Y("TextLabel", {
                Parent = F,
                Size = UDim2.new(0, 16, 0, 16),
                BackgroundTransparency = 1,
                Font = d,
                Text = "!",
                TextColor3 = Color3.fromRGB(255, 75, 75),
                TextSize = 16,
            })
            Y("TextLabel", {
                Parent = F,
                Size = UDim2.new(0, 300, 1, 0),
                BackgroundTransparency = 1,
                Font = d,
                Text = M or "WARNING",
                TextColor3 = Color3.fromRGB(255, 95, 95),
                TextSize = 15,
                TextXAlignment = Enum.TextXAlignment.Center,
            })
            Y("TextLabel", {
                Parent = u,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Font = K,
                Text = S,
                TextColor3 = Color3.fromRGB(240, 240, 245),
                TextSize = 14,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Center,
                LayoutOrder = 2,
            })
            local C = Y("UIScale", {
                Parent = u,
            })
            C.Scale = 0.8
            _G._lzy_fix = (p:Create(C, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1,
            })):Play()
            task.delay(I or 3, function()
                if not u.Parent then
                    return 
                end
                local S = TweenInfo.new(0.25, Enum.EasingStyle.Quad)
                _G._lzy_fix = (p:Create(C, S, {
                    Scale = 0.8,
                })):Play()
                _G._lzy_fix = (p:Create(u, S, {
                    BackgroundTransparency = 1,
                })):Play()
                task.wait(0.26)
                if u.Parent then
                    u:Destroy()
                end
            end)
        end
        local f = Y("Frame", {
            Name = "TopBar",
            Parent = l,
            Size = UDim2.new(1, 0, 0, 40),
            BackgroundColor3 = E.TopBar,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ZIndex = 20,
        }, {
            Z(14),
            Y("Frame", {
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 1, -1),
                BackgroundColor3 = E.Border,
                BorderSizePixel = 0,
                ZIndex = 21,
            }),
        })
        Y("ImageLabel", {
            Parent = f,
            Size = UDim2.fromOffset(28, 28),
            Position = UDim2.new(0, 14, 0.5, -14),
            BackgroundTransparency = 1,
            Image = g.Logo,
            ImageColor3 = E.Text,
            ScaleType = Enum.ScaleType.Fit,
            ResampleMode = Enum.ResamplerMode.Pixelated,
            ZIndex = 23,
        })
        local U = Y("TextLabel", {
            Name = "BrandTitle",
            Parent = f,
            Size = UDim2.new(0, 200, 0, 14),
            Position = UDim2.new(0, 48, 0, 6),
            BackgroundTransparency = 1,
            Font = d,
            Text = "Lzy hub",
            TextColor3 = E.Text,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 23,
        })
        local b = Y("TextLabel", {
            Name = "BrandSubtitle",
            Parent = f,
            Size = UDim2.new(0, 200, 0, 12),
            Position = UDim2.new(0, 48, 0, 20),
            BackgroundTransparency = 1,
            Font = K,
            Text = "Chop Tree and Grow an Egg",
            TextColor3 = E.SubText,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 23,
        })
        local q = 32
        local x = 6
        local P = 20
        local y = q + x
        local i = Y("Frame", {
            Parent = f,
            Size = UDim2.new(0, 0, 1, 0),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            ZIndex = 22,
        })
        local J = Y("Frame", {
            Parent = i,
            Size = UDim2.new(0, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            ZIndex = 23,
        }, {
            Y("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, x),
            }),
        })
        local R = Y("Frame", {
            Parent = i,
            Size = UDim2.fromOffset(P, 2),
            Position = UDim2.new(0, 6, 1, -2),
            BackgroundColor3 = E.Text,
            BorderSizePixel = 0,
            ZIndex = 25,
        }, {
            Z(2),
        })
        local a = {
        }
        local Mp = 1
        local function zp(M, S)
            local G = #a + 1
            local u = (G == 1)
            local F = Y("TextButton", {
                Parent = J,
                Size = UDim2.fromOffset(q, 32),
                BackgroundColor3 = E.Card,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 24,
            }, {
                Z(6),
            })
            local C = Y("ImageLabel", {
                Parent = F,
                Size = UDim2.fromOffset(16, 16),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                Image = M,
                ImageColor3 = u and E.Text or E.TextSecondary,
                ZIndex = 25,
            })
            F.MouseEnter:Connect(function()
                if Mp ~= G then
                    (p:Create(F, TweenInfo.new(0.18), {
                        BackgroundTransparency = 0.85,
                    })):Play()
                    _G._lzy_fix = (p:Create(C, TweenInfo.new(0.18), {
                        ImageColor3 = Color3.fromRGB(220, 220, 235),
                    })):Play()
                end
            end)
            F.MouseLeave:Connect(function()
                if Mp ~= G then
                    (p:Create(F, TweenInfo.new(0.18), {
                        BackgroundTransparency = 1,
                    })):Play()
                    _G._lzy_fix = (p:Create(C, TweenInfo.new(0.18), {
                        ImageColor3 = E.TextSecondary,
                    })):Play()
                end
            end)
            F.MouseButton1Click:Connect(function()
                Mp = G
                for M, S in ipairs(a) do
                    local I = (S.id == G)
                    _G._lzy_fix = (p:Create(S.icon, TweenInfo.new(0.18), {
                        ImageColor3 = I and E.Text or E.TextSecondary,
                    })):Play()
                end
                local I = (G - 1) * y + math.floor((q - P) / 2)
                _G._lzy_fix = (p:Create(R, TweenInfo.new(0.28, Enum.EasingStyle.Cubic), {
                    Position = UDim2.new(0, I, 1, -2),
                })):Play()
                if S then
                    S()
                end
            end)
            table.insert(a, {
                btn = F,
                icon = C,
                id = G,
            })
            return F
        end
        local function Xp(M)
            Mp = M
            for S, I in ipairs(a) do
                local G = (I.id == M)
                _G._lzy_fix = (p:Create(I.icon, TweenInfo.new(0.18), {
                    ImageColor3 = G and E.Text or E.TextSecondary,
                })):Play()
            end
            local I = (M - 1) * y + math.floor((q - P) / 2)
            _G._lzy_fix = (p:Create(R, TweenInfo.new(0.28, Enum.EasingStyle.Cubic), {
                Position = UDim2.new(0, I, 1, -2),
            })):Play()
        end
        local cp = Y("Frame", {
            Parent = f,
            Size = UDim2.new(0, 168, 0, 24),
            Position = UDim2.new(1, -264, 0.5, -12),
            BackgroundColor3 = E.Control,
            BackgroundTransparency = 0,
            ZIndex = 22,
        }, {
            Z(6),
            m(E.Border, 1),
        })
        Y("Frame", {
            Parent = cp,
            Size = UDim2.new(0, 6, 0, 6),
            Position = UDim2.new(0, 7, 0.5, -3),
            BackgroundColor3 = E.Money,
            ZIndex = 23,
        }, {
            Z(3),
        })
        local Sp = Y("TextLabel", {
            Parent = cp,
            Size = UDim2.new(1, -18, 1, 0),
            Position = UDim2.new(0, 16, 0, 0),
            BackgroundTransparency = 1,
            Font = d,
            Text = "0 stolen  •  -- FPS  •  0 studs",
            TextColor3 = E.Text,
            TextSize = 12.5,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 23,
        })
        local Ip = Y("Frame", {
            Parent = f,
            Size = UDim2.new(0, 90, 1, 0),
            Position = UDim2.new(1, -90, 0, 0),
            BackgroundTransparency = 1,
            ZIndex = 22,
        }, {
            Y("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 4),
            }),
            Y("UIPadding", {
                PaddingRight = UDim.new(0, 10),
            }),
        })
        local function Gp(M, S)
            local I = Y("TextButton", {
                Parent = Ip,
                Size = UDim2.fromOffset(24, 24),
                BackgroundColor3 = E.Card,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = M,
                Font = d,
                TextColor3 = E.TextSecondary,
                TextSize = 13,
                ZIndex = 23,
            }, {
                Z(6),
            })
            I.MouseEnter:Connect(function()
                local G = S and E.Danger or E.CardHover
                _G._lzy_fix = (p:Create(I, TweenInfo.new(0.18), {
                    BackgroundColor3 = G,
                    BackgroundTransparency = S and 0.2 or 0,
                    TextColor3 = E.Text,
                })):Play()
            end)
            I.MouseLeave:Connect(function()
                (p:Create(I, TweenInfo.new(0.18), {
                    BackgroundTransparency = 1,
                    TextColor3 = E.TextSecondary,
                })):Play()
            end)
            return I
        end
        local pp = Gp("-")
        local up = Gp("x", true)
        local Fp = Y("Frame", {
            Name = "Sidebar",
            Parent = l,
            Size = UDim2.new(0, 150, 1, -68),
            Position = UDim2.new(0, 0, 0, 40),
            BackgroundColor3 = E.Sidebar,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 10,
        }, {
            Z(14),
            Y("Frame", {
                Size = UDim2.new(0, 1, 1, 0),
                Position = UDim2.new(1, -1, 0, 0),
                BackgroundColor3 = E.Border,
                BorderSizePixel = 0,
                ZIndex = 11,
            }),
        })
        local Cp = Y("TextButton", {
            Name = "SidebarCollapse",
            Parent = Fp,
            Size = UDim2.fromOffset(76, 20),
            Position = UDim2.new(1, -82, 0, 6),
            BackgroundTransparency = 1,
            Text = "Collapse <",
            Font = d,
            TextSize = 11,
            TextColor3 = E.SubText,
            ZIndex = 12,
        })
        local Op = false
        local rp = Y("ScrollingFrame", {
            Parent = Fp,
            Size = UDim2.new(1, 0, 1, -78),
            Position = UDim2.new(0, 0, 0, 28),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = E.Border,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ZIndex = 12,
        })
        local np = Y("Frame", {
            Parent = rp,
            BackgroundColor3 = Color3.fromRGB(22, 22, 28),
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ZIndex = 13,
            Size = UDim2.new(1, -12, 0, 32),
            Position = UDim2.new(0, 6, 0, 4),
            Visible = true,
        }, {
            Z(8),
            m(E.BorderLight, 1, 0.4),
        })
        local op = Y("Frame", {
            Parent = rp,
            Name = "NavList",
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            ZIndex = 14,
        }, {
            Y("UIListLayout", {
                Padding = UDim.new(0, 3),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }),
            Y("UIPadding", {
                PaddingTop = UDim.new(0, 4),
                PaddingLeft = UDim.new(0, 6),
                PaddingRight = UDim.new(0, 6),
            }),
        })
        local Ap = Y("TextButton", {
            Parent = Fp,
            Size = UDim2.new(1, -20, 0, 18),
            Position = UDim2.new(0, 10, 1, -64),
            BackgroundColor3 = E.CardHover,
            BackgroundTransparency = 0.2,
            AutoButtonColor = false,
            Text = "",
            ZIndex = 20,
            Visible = false,
        }, {
            Z(9),
            m(E.Border, 1),
        })
        local Np = Y("TextLabel", {
            Parent = Ap,
            Size = UDim2.new(0, 14, 1, 0),
            Position = UDim2.new(0, 8, 0, 0),
            BackgroundTransparency = 1,
            Font = d,
            Text = "v",
            TextColor3 = E.SubText,
            TextSize = 12,
            ZIndex = 21,
        })
        local Vp = Y("TextLabel", {
            Parent = Ap,
            Size = UDim2.new(1, -26, 1, 0),
            Position = UDim2.new(0, 24, 0, 0),
            BackgroundTransparency = 1,
            Font = K,
            Text = "Scroll Down",
            TextColor3 = E.SubText,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 21,
        })
        local function Yp()
            local S = math.max(0, rp.AbsoluteCanvasSize.Y - rp.AbsoluteWindowSize.Y)
            if S > 10 then
                Ap.Visible = not Op
                if rp.CanvasPosition.Y >= S - 6 then
                    Np.Text = "^"
                    Vp.Text = "Scroll Up"
                    Ap.Position = UDim2.new(0, 10, 0, 6)
                else
                    Np.Text = "v"
                    Vp.Text = "Scroll Down"
                    Ap.Position = UDim2.new(0, 10, 1, -64)
                end
            else
                Ap.Visible = false
            end
        end
        n((rp:GetPropertyChangedSignal("CanvasPosition")):Connect(Yp))
        n((rp:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(Yp))
        Ap.MouseButton1Click:Connect(function()
            local S = math.max(0, rp.AbsoluteCanvasSize.Y - rp.AbsoluteWindowSize.Y)
            local I = (rp.CanvasPosition.Y >= S - 6) and 0 or S
            _G._lzy_fix = (p:Create(rp, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
                CanvasPosition = Vector2.new(0, I),
            })):Play()
        end)
        local Zp = Y("Frame", {
            Name = "TopAccount",
            Parent = i,
            Size = UDim2.fromOffset(28, 32),
            Position = UDim2.new(0, 88, 0.5, -16),
            BackgroundTransparency = 1,
            ZIndex = 12,
        }, {
            Y("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }),
        })
        local function mp(M, S, I, G)
            local F = Y("TextButton", {
                Name = "Discord",
                Parent = Zp,
                Size = UDim2.fromOffset(28, 28),
                LayoutOrder = 1,
                BackgroundColor3 = E.CardHover,
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 24,
            }, {
                Z(7),
            })
            local C = Y("ImageLabel", {
                Parent = F,
                Size = UDim2.fromOffset(17, 17),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                Image = M,
                ImageColor3 = E.SubText,
                ZIndex = 25,
            })
            F.MouseEnter:Connect(function()
                _G._lzy_fix = (p:Create(F, TweenInfo.new(0.18), {
                    BackgroundTransparency = 0.6,
                })):Play()
                _G._lzy_fix = (p:Create(C, TweenInfo.new(0.18), {
                    ImageColor3 = E.Text,
                })):Play()
            end)
            F.MouseLeave:Connect(function()
                (p:Create(F, TweenInfo.new(0.18), {
                    BackgroundTransparency = 1,
                })):Play()
                _G._lzy_fix = (p:Create(C, TweenInfo.new(0.18), {
                    ImageColor3 = E.SubText,
                })):Play()
            end)
            F.MouseButton1Click:Connect(function()
                if G and setclipboard then
                    pcall(function()
                        setclipboard(G)
                    end)
                end
                T("Discord Link Copied")
            end)
        end
        mp(g.Discord, "Discord", "discord.gg/s8Vf4Zj78", "https://discord.gg/s8Vf4Zj78")
        local Kp = "nrlscript"
        local dp = E.Text
        local gp = d
        pcall(function()
            local S = nil
            if typeof(isfile) == "function" and (isfile("nr_loader_key.txt") and typeof(readfile) == "function") then
                S = readfile("nr_loader_key.txt")
            end
            if S and S ~= "" then
                local I = S:lower()
                if I:find("lifetime") then
                    Kp = "Lifetime"
                    dp = Color3.fromRGB(0, 180, 255)
                    gp = d
                elseif I:find("premium") then
                    Kp = "Premium"
                    dp = Color3.fromRGB(255, 215, 0)
                    gp = d
                elseif I:find("gold") then
                    Kp = "Gold"
                    dp = Color3.fromRGB(255, 215, 0)
                    gp = d
                else
                    local I = S:match("^([^|\r\n]+)") or S
                    Kp = I
                    dp = Color3.fromRGB(255, 255, 255)
                    gp = d
                end
            end
        end)
        local Ep = Y("Frame", {
            Name = "UserCard",
            Parent = Fp,
            Size = UDim2.new(1, -12, 0, 32),
            Position = UDim2.new(0, 6, 1, -38),
            LayoutOrder = 2,
            BackgroundColor3 = E.Control,
            BackgroundTransparency = 0.5,
            ZIndex = 24,
        }, {
            Z(8),
            m(E.Border, 1),
        })
        local kp = Y("Frame", {
            Parent = Ep,
            Size = UDim2.fromOffset(24, 24),
            Position = UDim2.new(0, 6, 0.5, -12),
            BackgroundColor3 = E.Border,
            ClipsDescendants = true,
            ZIndex = 25,
        }, {
            Z(12),
        })
        local tp = Y("ImageLabel", {
            Parent = kp,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Image = "rbxthumb://type=AvatarHeadShot&id=" .. (tostring(F.UserId) .. "&w=48&h=48"),
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = 26,
        })
        task.spawn(function()
            pcall(function()
                local I = S:GetUserThumbnailAsync(F.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
                if I and tp then
                    tp.Image = I
                end
            end)
        end)
        Y("TextLabel", {
            Parent = Ep,
            Size = UDim2.new(1, -38, 0, 13),
            Position = UDim2.new(0, 36, 0.5, -6.5),
            BackgroundTransparency = 1,
            Font = gp,
            Text = Kp,
            TextColor3 = dp,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 25,
        })
        local Lp = TweenInfo.new(0.16, Enum.EasingStyle.Quad)
        local sp = TweenInfo.new(0.22, Enum.EasingStyle.Quad)
        local Hp = TweenInfo.new(0.24, Enum.EasingStyle.Quint)
        local Qp, wp = {
        }, {
        }
        local ep
        local lp, Wp, Dp, hp = 4, 6, 32, 3
        local function jp(M, S)
            if not M or not M.Parent then
                return 
            end
            np.Visible = true
            local G = math.max(1, M.LayoutOrder)
            local u = lp + (G - 1) * (Dp + hp)
            local F = UDim2.new(0, Wp, 0, u)
            local C = UDim2.new(1, -Wp * 2, 0, Dp)
            if S then
                (p:Create(np, sp, {
                    Position = F,
                    Size = C,
                })):Play()
            else
                np.Position = F
                np.Size = C
            end
        end
        local function vp(M)
            for S, I in pairs(Qp) do
                if S ~= M then
                    I.Visible = false
                end
            end
            for S, I in pairs(wp) do
                local G = (S == M)
                local p = I:FindFirstChild("Label")
                local u = I:FindFirstChild("Icon")
                if p then
                    p.TextColor3 = G and E.Text or E.TextSecondary
                    p.Font = G and d or K
                end
                if u then
                    u.ImageColor3 = G and E.Text or E.TextSecondary
                end
                if not G then
                    I.BackgroundTransparency = 1
                end
                if G then
                    ep = I
                end
            end
            jp(ep, true)
            local I = Qp[M]
            if I then
                I.Position = UDim2.new(0, 22, 0, 0)
                I.Visible = true
                _G._lzy_fix = (p:Create(I, Hp, {
                    Position = UDim2.new(0, 0, 0, 0),
                })):Play()
                if M == "Predict" and (UIX and UIX.refreshPredict) then
                    task.spawn(UIX.refreshPredict)
                end
            end
            if Xp then
                if M == "Settings" then
                    Xp(1)
                elseif M == "Steal" then
                    Xp(2)
                elseif M == "FPS Boost" then
                    Xp(3)
                end
            end
        end
        J.Visible = false
        R.Visible = false
        i.AutomaticSize = Enum.AutomaticSize.None
        i.Size = UDim2.fromOffset(116, 32)
        i.AnchorPoint = Vector2.new(0, 0.5)
        i.Position = UDim2.new(1, -368, 0.5, 0)
        cp.Size = UDim2.fromOffset(146, 24)
        cp.Position = UDim2.new(1, -244, 0.5, -12)
        cp.ClipsDescendants = true
        Sp.TextSize = 11
        local function Tp()
            local S = math.max(40, l.Size.X.Offset - 424)
            U.Size = UDim2.fromOffset(S, 14)
            b.Size = UDim2.fromOffset(S, 12)
        end
        Tp()
        n((l:GetPropertyChangedSignal("Size")):Connect(Tp))
        local Bp = {
            {
                code = "EN",
                label = "🇬🇧 EN",
            },
            {
                code = "VI",
                label = "🇻🇳 VI",
            },
            {
                code = "TH",
                label = "🇹🇭 TH",
            },
            {
                code = "ID",
                label = "🇮🇩 ID",
            },
            {
                code = "PH",
                label = "🇵🇭 PH",
            },
        }
        local fp = "EN"
        local Up = Instance.new("BindableEvent")
        Up.Name = "LanguageChanged"
        Up.Parent = s
        local bp = Y("TextButton", {
            Name = "LanguagePicker",
            Parent = i,
            Size = UDim2.fromOffset(82, 28),
            Position = UDim2.new(0, 0, 0.5, -14),
            BackgroundColor3 = E.Card,
            BackgroundTransparency = 0.2,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            Font = d,
            TextSize = 13,
            TextColor3 = E.Text,
            ZIndex = 26,
        }, {
            Z(14),
            m(E.BorderLight, 1),
        })
        local qp = Y("Frame", {
            Name = "Globe",
            Parent = bp,
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(14, 14),
            Position = UDim2.new(0, 10, 0.5, -7),
            ZIndex = 27,
        }, {
            Z(7),
            m(E.TextSecondary, 1.2),
        })
        Y("Frame", {
            Parent = qp,
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(6, 14),
            Position = UDim2.fromOffset(4, 0),
            ZIndex = 27,
        }, {
            Z(7),
            m(E.TextSecondary, 1),
        })
        Y("Frame", {
            Parent = qp,
            BorderSizePixel = 0,
            BackgroundColor3 = E.TextSecondary,
            Size = UDim2.new(1, 0, 0, 1),
            Position = UDim2.new(0, 0, 0.5, 0),
            ZIndex = 27,
        })
        local xp = Y("TextLabel", {
            Name = "Code",
            Parent = bp,
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(30, 0),
            Size = UDim2.new(1, -36, 1, 0),
            Font = d,
            TextSize = 11,
            Text = "🇬🇧 EN",
            TextColor3 = E.Text,
            TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = 27,
        })
        bp.MouseEnter:Connect(function()
            _G._lzy_fix = (p:Create(bp, TweenInfo.new(0.12), {
                BackgroundColor3 = E.CardHover,
            })):Play()
        end)
        bp.MouseLeave:Connect(function()
            _G._lzy_fix = (p:Create(bp, TweenInfo.new(0.12), {
                BackgroundColor3 = E.Card,
            })):Play()
        end)
        local Pp = Y("Frame", {
            Name = "LanguageMenu",
            Parent = s,
            Visible = false,
            Size = UDim2.fromOffset(126, 172),
            BackgroundColor3 = E.Sidebar,
            BorderSizePixel = 0,
            ZIndex = 400,
        }, {
            Z(9),
            m(E.BorderLight, 1),
            Y("UIPadding", {
                PaddingTop = UDim.new(0, 6),
                PaddingBottom = UDim.new(0, 6),
                PaddingLeft = UDim.new(0, 6),
                PaddingRight = UDim.new(0, 6),
            }),
            Y("UIListLayout", {
                Padding = UDim.new(0, 2),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }),
        })
        local yp = {
        }
        local function ip(M, S)
            local G
            for S, I in ipairs(Bp) do
                if I.code == M then
                    G = I
                    break
                end
            end
            if not G then
                return false
            end
            local p = fp ~= M
            fp = M
            xp.Text = G.label
            Pp.Visible = false
            for S, I in pairs(yp) do
                I.BackgroundTransparency = S == M and 0 or 1
                I.TextColor3 = S == M and E.Text or E.SubText
            end
            if p and not S then
                Up:Fire(M)
            end
            return true
        end
        for M, S in ipairs(Bp) do
            local I = S.code
            local G = Y("TextButton", {
                Name = I,
                Parent = Pp,
                Size = UDim2.new(1, 0, 0, 30),
                LayoutOrder = M,
                BackgroundColor3 = E.CardActive,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = S.label,
                Font = d,
                TextSize = 14,
                TextColor3 = E.SubText,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 401,
            }, {
                Z(6),
                Y("UIPadding", {
                    PaddingLeft = UDim.new(0, 10),
                }),
            })
            yp[I] = G
            G.MouseButton1Click:Connect(function()
                ip(I)
            end)
        end
        ip(fp, true)
        bp.MouseButton1Click:Connect(function()
            Pp.Visible = not Pp.Visible
        end)
        n(G.RenderStepped:Connect(function()
            if not Pp.Visible then
                return 
            end
            if not l.Visible or not s.Enabled then
                Pp.Visible = false
                return 
            end
            local S, I = bp.AbsolutePosition, bp.AbsoluteSize
            local G = workspace.CurrentCamera
            local p = G and G.ViewportSize or Vector2.new(1280, 720)
            Pp.Position = UDim2.fromOffset(math.clamp((S.X + I.X / 2) - 63, 4, math.max(4, p.X - 130)), math.clamp((S.Y + I.Y) + 6, 4, math.max(4, p.Y - 176)))
        end))
        n(I.InputBegan:Connect(function(M)
            if not Pp.Visible then
                return 
            end
            if M.KeyCode == Enum.KeyCode.Escape then
                Pp.Visible = false
                return 
            end
            if M.UserInputType ~= Enum.UserInputType.MouseButton1 and M.UserInputType ~= Enum.UserInputType.Touch then
                return 
            end
            local I = M.Position
            local function G(M)
                local G, p = M.AbsolutePosition, M.AbsoluteSize
                return I.X >= G.X and (I.X <= G.X + p.X and (I.Y >= G.Y and I.Y <= G.Y + p.Y))
            end
            if not G(bp) and not G(Pp) then
                Pp.Visible = false
            end
        end))
        local function Jp(M, S, I, G)
            local F = Y("TextButton", {
                Parent = op,
                Size = UDim2.new(1, 0, 0, 32),
                LayoutOrder = I,
                BackgroundColor3 = E.CardHover,
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 15,
            }, {
                Z(8),
            })
            local C = 10
            local O
            if G then
                O = Y("ImageLabel", {
                    Parent = F,
                    Name = "Icon",
                    Size = UDim2.new(0, 15, 0, 15),
                    Position = UDim2.new(0, 8, 0.5, -7),
                    BackgroundTransparency = 1,
                    Image = G,
                    ImageColor3 = E.TextSecondary,
                    ScaleType = Enum.ScaleType.Fit,
                    ZIndex = 16,
                })
                C = 30
            end
            local r = Y("TextLabel", {
                Parent = F,
                Name = "Label",
                Size = UDim2.new(1, -(C + 6), 1, 0),
                Position = UDim2.new(0, C, 0, 0),
                BackgroundTransparency = 1,
                Font = K,
                Text = M,
                TextSize = 14,
                TextColor3 = E.TextSecondary,
                ZIndex = 16,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            })
            F.MouseEnter:Connect(function()
                if ep ~= F then
                    (p:Create(F, TweenInfo.new(0.18), {
                        BackgroundTransparency = 0.55,
                    })):Play()
                    _G._lzy_fix = (p:Create(r, TweenInfo.new(0.18), {
                        TextColor3 = Color3.fromRGB(210, 210, 225),
                    })):Play()
                    if O then
                        _G._lzy_fix = (p:Create(O, TweenInfo.new(0.18), {
                            ImageColor3 = Color3.fromRGB(210, 210, 225),
                        })):Play()
                    end
                end
            end)
            F.MouseLeave:Connect(function()
                if ep ~= F then
                    (p:Create(F, TweenInfo.new(0.18), {
                        BackgroundTransparency = 1,
                    })):Play()
                    _G._lzy_fix = (p:Create(r, TweenInfo.new(0.18), {
                        TextColor3 = E.TextSecondary,
                    })):Play()
                    if O then
                        (p:Create(O, TweenInfo.new(0.18), {
                            ImageColor3 = E.TextSecondary,
                        })):Play()
                    end
                end
            end)
            F.MouseButton1Click:Connect(function()
                vp(S)
            end)
            wp[S] = F
            return F
        end
        local Rp = Y("Frame", {
            Name = "Content",
            Parent = l,
            Size = UDim2.new(1, -150, 1, -68),
            Position = UDim2.new(0, 150, 0, 40),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            ZIndex = 10,
        })
        Cp.MouseButton1Click:Connect(function()
            Op = not Op
            local S = Op and 46 or 150
            _G._lzy_fix = (p:Create(Fp, TweenInfo.new(0.28, Enum.EasingStyle.Cubic), {
                Size = UDim2.new(0, S, 1, -68),
            })):Play()
            _G._lzy_fix = (p:Create(Rp, TweenInfo.new(0.28, Enum.EasingStyle.Cubic), {
                Size = UDim2.new(1, -S, 1, -68),
                Position = UDim2.new(0, S, 0, 40),
            })):Play()
            Cp.Text = Op and ">" or "Collapse <"
            Cp.Size = UDim2.fromOffset(Op and 20 or 76, 20)
            Cp.Position = UDim2.new(1, Op and -26 or -82, 0, 6)
            Ep.Visible = not Op
        end)
        local ap = Y("Frame", {
            Name = "FooterTicker",
            Parent = l,
            Size = UDim2.new(1, 0, 0, 28),
            Position = UDim2.new(0, 0, 1, -28),
            BackgroundColor3 = E.TopBar,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 35,
        }, {
            Z(14),
        })
        Y("Frame", {
            Name = "TopFill",
            Parent = ap,
            Size = UDim2.new(1, 0, 0, 14),
            BackgroundColor3 = E.TopBar,
            BorderSizePixel = 0,
            ZIndex = 35,
        })
        Y("Frame", {
            Parent = ap,
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = E.Border,
            BorderSizePixel = 0,
            ZIndex = 36,
        })
        local MN = "Visit www.nrlscript.com to get key and more new game script"
        local zN = math.ceil(((game:GetService("TextService")):GetTextSize(MN, 12, K, Vector2.new(10000, 28))).X) + 8
        local XN = Y("TextLabel", {
            Name = "RunningText",
            Parent = ap,
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(zN, 27),
            Position = UDim2.new(1, 0, 0, 1),
            Font = K,
            Text = MN,
            TextSize = 12,
            TextColor3 = E.SubText,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = false,
            ZIndex = 36,
        })
        local cN = 12
        n(G.RenderStepped:Connect(function(M)
            if not r or not l.Visible or not s.Enabled then
                return 
            end
            local I = l.Size.X.Offset
            cN = cN - 42 * math.min(M, 0.1)
            if cN < -zN - 16 then
                cN = I + 16
            end
            XN.Position = UDim2.fromOffset(cN, 1)
        end))
        Y("UIPadding", {
            Parent = Rp,
            PaddingTop = UDim.new(0, 14),
            PaddingLeft = UDim.new(0, 18),
            PaddingRight = UDim.new(0, 18),
            PaddingBottom = UDim.new(0, 14),
        })
        local function SN(M)
            local I = Y("ScrollingFrame", {
                Name = M,
                Parent = Rp,
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Visible = false,
                BorderSizePixel = 0,
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ScrollBarThickness = 4,
                ScrollBarImageColor3 = E.Border,
                ScrollBarImageTransparency = 0.3,
            })
            Y("UIListLayout", {
                Parent = I,
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder,
            })
            Y("UIPadding", {
                Parent = I,
                PaddingTop = UDim.new(0, 4),
                PaddingBottom = UDim.new(0, 24),
                PaddingLeft = UDim.new(0, 4),
                PaddingRight = UDim.new(0, 8),
            })
            local G = Y("TextButton", {
                Parent = Rp,
                Size = UDim2.new(0, 95, 0, 22),
                Position = UDim2.new(1, -105, 1, -28),
                BackgroundColor3 = E.Window,
                BackgroundTransparency = 0.15,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 30,
                Visible = false,
            }, {
                Z(11),
                m(E.Border, 1),
            })
            local u = Y("TextLabel", {
                Parent = G,
                Size = UDim2.new(0, 14, 1, 0),
                Position = UDim2.new(0, 8, 0, 0),
                BackgroundTransparency = 1,
                Font = d,
                Text = "v",
                TextColor3 = E.Text,
                TextSize = 13,
                ZIndex = 31,
            })
            local F = Y("TextLabel", {
                Parent = G,
                Size = UDim2.new(1, -26, 1, 0),
                Position = UDim2.new(0, 22, 0, 0),
                BackgroundTransparency = 1,
                Font = K,
                Text = "Scroll Down",
                TextColor3 = E.Text,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 31,
            })
            local function C()
                if not I.Visible then
                    G.Visible = false
                    return 
                end
                local S = math.max(0, I.AbsoluteCanvasSize.Y - I.AbsoluteWindowSize.Y)
                if S > 20 then
                    G.Visible = true
                    if I.CanvasPosition.Y >= S - 12 then
                        u.Text = "^"
                        F.Text = "Scroll Up"
                        G.Position = UDim2.new(1, -105, 0, 10)
                    else
                        u.Text = "v"
                        F.Text = "Scroll Down"
                        G.Position = UDim2.new(1, -105, 1, -28)
                    end
                else
                    G.Visible = false
                end
            end
            n((I:GetPropertyChangedSignal("CanvasPosition")):Connect(C))
            n((I:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(C))
            n((I:GetPropertyChangedSignal("Visible")):Connect(C))
            G.MouseButton1Click:Connect(function()
                local S = math.max(0, I.AbsoluteCanvasSize.Y - I.AbsoluteWindowSize.Y)
                local G = (I.CanvasPosition.Y >= S - 12) and 0 or S
                _G._lzy_fix = (p:Create(I, TweenInfo.new(0.28, Enum.EasingStyle.Quad), {
                    CanvasPosition = Vector2.new(0, G),
                })):Play()
            end)
            Qp[M] = I
            return I
        end
        local IN = {
        }
        local function GN(M, S, I)
            local u = Y("Frame", {
                Name = "SectionHeader",
                Parent = M,
                Size = UDim2.new(1, 0, 0, 28),
                LayoutOrder = I or 1,
                BackgroundTransparency = 1,
                ZIndex = 12,
            })
            local F = Y("TextLabel", {
                Name = "Title",
                Parent = u,
                Size = UDim2.new(1, -30, 1, 0),
                Position = UDim2.new(0, 0, 0, 0),
                BackgroundTransparency = 1,
                Font = d,
                Text = S,
                TextColor3 = E.Text,
                TextSize = 16,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 13,
            })
            local C = Y("Frame", {
                Parent = M,
                Size = UDim2.new(1, 0, 0, 0),
                LayoutOrder = (I or 1) + 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = E.Card,
                BorderSizePixel = 0,
                ZIndex = 12,
            }, {
                Z(10),
                m(E.Border, 1, 0.6),
                Y("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 6),
                }),
                Y("UIPadding", {
                    PaddingTop = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 12),
                }),
            })
            C.Name = "SectionContent"
            C:SetAttribute("Expanded", false)
            C.Visible = false
            local O = Y("Frame", {
                Name = "Arrow",
                Parent = u,
                Size = UDim2.fromOffset(16, 16),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(1, -12, 0.5, 0),
                BackgroundTransparency = 1,
                Rotation = 0,
                ZIndex = 13,
            })
            local r = {
            }
            for M, S in ipairs({
                45,
                -45,
            }) do
                r[M] = Y("Frame", {
                    Name = "Line" .. M,
                    Parent = O,
                    BorderSizePixel = 0,
                    BackgroundColor3 = E.SubText,
                    Size = UDim2.fromOffset(8, 2),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromOffset(8, M == 1 and 5.5 or 10.5),
                    Rotation = S,
                    ZIndex = 13,
                }, {
                    Z(1),
                })
            end
            local o = Y("TextButton", {
                Name = "SectionToggle",
                Parent = u,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 14,
            })
            local function A()
                local S = C:GetAttribute("Expanded") ~= false
                C.Visible = S
                _G._lzy_fix = (p:Create(O, TweenInfo.new(0.15), {
                    Rotation = S and 90 or 0,
                })):Play()
            end
            n((C:GetAttributeChangedSignal("Expanded")):Connect(A))
            o.MouseButton1Click:Connect(function()
                C:SetAttribute("Expanded", C:GetAttribute("Expanded") == false)
            end)
            o.MouseEnter:Connect(function()
                for M, S in ipairs(r) do
                    (p:Create(S, TweenInfo.new(0.12), {
                        BackgroundColor3 = E.Text,
                    })):Play()
                end
            end)
            o.MouseLeave:Connect(function()
                for M, S in ipairs(r) do
                    (p:Create(S, TweenInfo.new(0.12), {
                        BackgroundColor3 = E.SubText,
                    })):Play()
                end
            end)
            IN[M] = C
            return C
        end
        local function pN(M, z, X)
            return GN(M, z, X)
        end
        local function uN(M, S)
            if IN[M] and IN[M].Parent == M then
                return IN[M]
            end
            return GN(M, "General", S or 1)
        end
        local function FN(M, S, I, G)
            local u = M:IsA("ScrollingFrame") and uN(M, I) or M
            return Y("TextLabel", {
                Parent = u,
                Size = UDim2.new(1, 0, 0, 24),
                LayoutOrder = I,
                BackgroundTransparency = 1,
                Font = K,
                Text = S,
                TextColor3 = G or E.TextSecondary,
                TextSize = 14.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextWrapped = true,
            })
        end
        local function CN(M, S, I, G)
            local u = M:IsA("ScrollingFrame") and uN(M, I) or M
            local F = Y("TextButton", {
                Parent = u,
                Size = UDim2.new(1, 0, 0, 32),
                LayoutOrder = I,
                BackgroundColor3 = E.CardHover,
                BackgroundTransparency = 0.5,
                AutoButtonColor = false,
                Font = d,
                Text = S,
                TextColor3 = E.Text,
                TextSize = 15,
            }, {
                Z(8),
                m(E.BorderLight, 1, 0.4),
            })
            F.MouseButton1Click:Connect(function()
                local M, S = pcall(G, F)
                if not M then
                    warn("[UI] button error: " .. tostring(S))
                end
            end)
            return F
        end
        local function ON(M, S, I, G, u, F)
            local O = M:IsA("ScrollingFrame") and uN(M, I) or M
            local r = Y("Frame", {
                Parent = O,
                Size = UDim2.new(1, 0, 0, F and 36 or 28),
                LayoutOrder = I,
                BackgroundTransparency = 1,
            })
            Y("TextLabel", {
                Parent = r,
                Size = UDim2.new(1, -50, 0, 16),
                Position = UDim2.new(0, 0, 0, F and 2 or 6),
                BackgroundTransparency = 1,
                Font = K,
                Text = S,
                TextColor3 = E.TextSecondary,
                TextSize = 14.5,
                TextXAlignment = Enum.TextXAlignment.Left,
            })
            if F then
                Y("TextLabel", {
                    Parent = r,
                    Size = UDim2.new(1, -50, 0, 14),
                    Position = UDim2.new(0, 0, 0, 20),
                    BackgroundTransparency = 1,
                    Font = K,
                    Text = F,
                    TextColor3 = E.TextDisabled,
                    TextSize = 12.5,
                    TextXAlignment = Enum.TextXAlignment.Left,
                })
            end
            local n = not (not u)
            local o = Y("TextButton", {
                Parent = r,
                Size = UDim2.fromOffset(32, 16),
                Position = UDim2.new(1, -34, 0.5, -8),
                BackgroundColor3 = n and E.Accent or E.CardHover,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 13,
            }, {
                Z(8),
                m(E.BorderLight, 1, 0.5),
            })
            local A = Y("Frame", {
                Parent = o,
                Size = UDim2.fromOffset(12, 12),
                Position = n and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6),
                BackgroundColor3 = n and E.Background or E.TextSecondary,
                BorderSizePixel = 0,
                ZIndex = 14,
            }, {
                Z(6),
            })
            local function N()
                local S = n and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
                local I = n and E.Accent or E.CardHover
                local G = n and E.Background or E.TextSecondary
                _G._lzy_fix = (p:Create(A, TweenInfo.new(0.18), {
                    Position = S,
                    BackgroundColor3 = G,
                })):Play()
                _G._lzy_fix = (p:Create(o, TweenInfo.new(0.18), {
                    BackgroundColor3 = I,
                })):Play()
            end
            o.MouseButton1Click:Connect(function()
                n = not n
                N()
                if G then
                    G(n)
                end
            end)
            return {
                Set = function(M)
                    n = not (not M)
                    N()
                end,
                Get = function()
                    return n
                end,
                Row = r,
            }
        end
        local function rN(M, S, I, G)
            local F = M:IsA("ScrollingFrame") and uN(M, S) or M
            local C = Y("Frame", {
                Parent = F,
                Size = UDim2.new(1, 0, 0, I and (G and 62) or 28),
                LayoutOrder = S,
                BackgroundTransparency = 1,
            })
            local function O(M, S)
                if not M then
                    return 
                end
                local u = Y("Frame", {
                    Parent = C,
                    Size = UDim2.new(1, 0, 0, 28),
                    Position = UDim2.fromOffset(0, S and (I and 34) or 0),
                    BackgroundTransparency = 1,
                })
                local F = M.label .. (M.locked and " 🔒" or "")
                Y("TextLabel", {
                    Parent = u,
                    Size = UDim2.new(1, -40, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    BackgroundTransparency = 1,
                    Font = K,
                    Text = F,
                    TextColor3 = M.locked and Color3.fromRGB(255, 216, 92) or E.TextSecondary,
                    TextSize = 14.5,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                })
                local O = (not M.locked) and (not (not M.initial))
                local r = Y("TextButton", {
                    Parent = u,
                    Size = UDim2.fromOffset(32, 16),
                    Position = UDim2.new(1, -32, 0.5, -8),
                    BackgroundColor3 = O and E.Accent or E.CardHover,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Text = "",
                    ZIndex = 13,
                }, {
                    Z(8),
                    m(M.locked and Color3.fromRGB(255, 216, 92) or E.BorderLight, 1, 0.5),
                })
                local n = Y("Frame", {
                    Parent = r,
                    Size = UDim2.fromOffset(12, 12),
                    Position = O and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6),
                    BackgroundColor3 = O and E.Background or E.TextSecondary,
                    BorderSizePixel = 0,
                    ZIndex = 14,
                }, {
                    Z(6),
                })
                local function o()
                    local M = O and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
                    local S = O and E.Accent or E.CardHover
                    local I = O and E.Background or E.TextSecondary
                    _G._lzy_fix = (p:Create(n, TweenInfo.new(0.18), {
                        Position = M,
                        BackgroundColor3 = I,
                    })):Play()
                    _G._lzy_fix = (p:Create(r, TweenInfo.new(0.18), {
                        BackgroundColor3 = S,
                    })):Play()
                end
                r.MouseButton1Click:Connect(function()
                    if M.locked then
                        if M.onLockClick then
                            M.onLockClick()
                        else
                            pcall(function()
                                T(tostring(M.label) .. " is locked (Lifetime/Premium/Gold required)")
                            end)
                        end
                        return 
                    end
                    O = not O
                    o()
                    if M.onChange then
                        M.onChange(O)
                    end
                end)
                return {
                    Set = function(S)
                        if M.locked and S then
                            return 
                        end
                        O = not (not S)
                        o()
                    end,
                    Get = function()
                        return O
                    end,
                }
            end
            local r = O(I, false)
            local n = O(G, true)
            return {
                c1 = r,
                c2 = n,
                Row = C,
            }
        end
        local function nN(M, S)
            local I = Y("Frame", {
                Parent = M,
                Size = UDim2.new(1, 0, 0, 0),
                LayoutOrder = S,
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
            })
            Y("UIGridLayout", {
                Parent = I,
                CellSize = UDim2.new(1, 0, 0, 32),
                CellPadding = UDim2.new(0, 0, 0, 6),
                FillDirectionMaxCells = 1,
                SortOrder = Enum.SortOrder.LayoutOrder,
            })
            return I
        end
        local function oN(M, S, I, G)
            local F = Y("TextButton", {
                Parent = M,
                LayoutOrder = I,
                BackgroundColor3 = E.Control,
                BackgroundTransparency = 0.4,
                AutoButtonColor = false,
                Text = "",
            }, {
                Z(8),
                m(E.Border, 1),
            })
            local C = Y("Frame", {
                Parent = F,
                Size = UDim2.new(0, 6, 0, 6),
                Position = UDim2.new(0, 8, 0.5, -3),
                BackgroundColor3 = E.SubText,
            }, {
                Z(3),
            })
            local O = Y("TextLabel", {
                Parent = F,
                Size = UDim2.new(1, -22, 1, 0),
                Position = UDim2.new(0, 18, 0, 0),
                BackgroundTransparency = 1,
                Font = K,
                Text = S,
                TextColor3 = E.SubText,
                TextSize = 14.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            })
            local r = false
            local function n()
                _G._lzy_fix = (p:Create(F, Lp, {
                    BackgroundColor3 = r and E.AccentDim or E.Control,
                })):Play()
                _G._lzy_fix = (p:Create(C, Lp, {
                    BackgroundColor3 = r and E.Accent or E.SubText,
                })):Play()
                O.TextColor3 = r and E.Text or E.SubText
            end
            F.MouseButton1Click:Connect(function()
                r = not r
                n()
                if G then
                    G(r)
                end
            end)
            return {
                Set = function(M)
                    r = not (not M)
                    n()
                end,
                Get = function()
                    return r
                end,
            }
        end
        local function AN(M, S, G, p, u, F, C, O)
            local o = M:IsA("ScrollingFrame") and uN(M, G) or M
            p, u = p or 1, u or 100
            local A = O or ""
            local N = math.clamp(F or p, p, u)
            local V = Y("Frame", {
                Parent = o,
                Size = UDim2.new(1, 0, 0, 44),
                LayoutOrder = G,
                BackgroundTransparency = 1,
            })
            Y("TextLabel", {
                Parent = V,
                Size = UDim2.new(0.7, 0, 0, 16),
                Position = UDim2.new(0, 0, 0, 3),
                BackgroundTransparency = 1,
                Font = K,
                Text = S,
                TextColor3 = E.TextSecondary,
                TextSize = 14.5,
                TextXAlignment = Enum.TextXAlignment.Left,
            })
            local g = Y("TextLabel", {
                Parent = V,
                Size = UDim2.new(0.3, 0, 0, 16),
                Position = UDim2.new(0.7, 0, 0, 3),
                BackgroundTransparency = 1,
                Font = d,
                Text = tostring(N) .. A,
                TextColor3 = E.Text,
                TextSize = 14.5,
                TextXAlignment = Enum.TextXAlignment.Right,
            })
            local k = Y("Frame", {
                Parent = V,
                Size = UDim2.new(1, 0, 0, 4),
                Position = UDim2.new(0, 0, 0, 26),
                BackgroundColor3 = E.CardHover,
                BorderSizePixel = 0,
                ZIndex = 13,
            }, {
                Z(2),
            })
            local t = math.clamp((N - p) / (u - p), 0, 1)
            local L = Y("Frame", {
                Parent = k,
                Size = UDim2.new(t, 0, 1, 0),
                BackgroundColor3 = E.Accent,
                BorderSizePixel = 0,
                ZIndex = 14,
            }, {
                Z(2),
            })
            local s = Y("Frame", {
                Parent = k,
                Size = UDim2.fromOffset(12, 12),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(t, 0, 0.5, 0),
                BackgroundColor3 = E.Accent,
                BorderSizePixel = 0,
                ZIndex = 16,
            }, {
                Z(6),
                m(E.Window, 1.5),
            })
            local H = Y("TextButton", {
                Parent = k,
                Size = UDim2.new(1, 12, 1, 16),
                Position = UDim2.new(0, -6, 0, -8),
                BackgroundTransparency = 1,
                Text = "",
                ZIndex = 17,
            })
            local Q = false
            local function w(M)
                local I = math.clamp((M - k.AbsolutePosition.X) / k.AbsoluteSize.X, 0, 1)
                N = math.floor((p + (u - p) * I) + 0.5)
                L.Size = UDim2.new(I, 0, 1, 0)
                s.Position = UDim2.new(I, 0, 0.5, 0)
                g.Text = tostring(N) .. A
                if C then
                    C(N)
                end
            end
            H.InputBegan:Connect(function(M)
                if M.UserInputType == Enum.UserInputType.MouseButton1 or M.UserInputType == Enum.UserInputType.Touch then
                    Q = true
                    w(M.Position.X)
                end
            end)
            n(I.InputChanged:Connect(function(M)
                if Q and (M.UserInputType == Enum.UserInputType.MouseMovement or M.UserInputType == Enum.UserInputType.Touch) then
                    w(M.Position.X)
                end
            end))
            n(I.InputEnded:Connect(function(M)
                if M.UserInputType == Enum.UserInputType.MouseButton1 or M.UserInputType == Enum.UserInputType.Touch then
                    Q = false
                end
            end))
            return {
                Set = function(M)
                    N = math.clamp(M, p, u)
                    local I = (N - p) / (u - p)
                    L.Size = UDim2.new(I, 0, 1, 0)
                    g.Text = tostring(N) .. A
                end,
                Get = function()
                    return N
                end,
            }
        end
        local function NN(M, S, I, G, p, u)
            local C = M:IsA("ScrollingFrame") and uN(M, I) or M
            local O = Y("Frame", {
                Parent = C,
                Size = UDim2.new(1, 0, 0, 34),
                LayoutOrder = I,
                BackgroundTransparency = 1,
            })
            Y("TextLabel", {
                Parent = O,
                Size = UDim2.new(0.4, 0, 1, 0),
                Position = UDim2.new(0, 0, 0, 0),
                BackgroundTransparency = 1,
                Font = K,
                Text = S,
                TextColor3 = E.TextSecondary,
                TextSize = 14.5,
                TextXAlignment = Enum.TextXAlignment.Left,
            })
            local r = Y("TextBox", {
                Parent = O,
                Size = UDim2.new(0.6, 0, 0, 24),
                Position = UDim2.new(0.4, 0, 0.5, -12),
                BackgroundColor3 = E.CardHover,
                BackgroundTransparency = 0.5,
                Font = K,
                Text = G or "",
                PlaceholderText = p or "...",
                TextColor3 = E.Text,
                PlaceholderColor3 = E.TextDisabled,
                TextSize = 14,
                ClearTextOnFocus = false,
            }, {
                Z(5),
                m(E.BorderLight, 1, 0.4),
            })
            Y("UIPadding", {
                Parent = r,
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
            })
            r.FocusLost:Connect(function(M)
                if u then
                    u(r.Text, M)
                end
            end)
            return {
                Set = function(M)
                    r.Text = tostring(M)
                end,
                Get = function()
                    return r.Text
                end,
            }
        end
        local function VN(M, S, I, G, p, u)
            local C = Y("ScrollingFrame", {
                Parent = M,
                Size = UDim2.new(1, 0, 0, I or 120),
                LayoutOrder = S,
                BackgroundColor3 = E.Control,
                BackgroundTransparency = 0.5,
                BorderSizePixel = 0,
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarThickness = 3,
                ScrollBarImageColor3 = E.Border,
            }, {
                Z(8),
                m(E.Border, 1),
            })
            Y("UIListLayout", {
                Parent = C,
                Padding = UDim.new(0, 2),
            })
            Y("UIPadding", {
                Parent = C,
                PaddingTop = UDim.new(0, 4),
                PaddingBottom = UDim.new(0, 4),
                PaddingLeft = UDim.new(0, 6),
                PaddingRight = UDim.new(0, 6),
            })
            local function O()
                for M, S in ipairs(C:GetChildren()) do
                    if S:IsA("TextButton") then
                        S:Destroy()
                    end
                end
                local S = G()
                for M, S in ipairs(S) do
                    local I, G = S, S
                    if type(S) == "table" then
                        I, G = S.key or S[1], S.label or S[2] or S.key or S[1]
                    end
                    local F = p[I] == true
                    local r = Y("TextButton", {
                        Parent = C,
                        Size = UDim2.new(1, 0, 0, 24),
                        BackgroundColor3 = F and E.AccentDim or E.Control,
                        BackgroundTransparency = F and 0.2 or 0.7,
                        AutoButtonColor = false,
                        Text = "",
                    }, {
                        Z(6),
                    })
                    local n = Y("Frame", {
                        Parent = r,
                        Size = UDim2.new(0, 12, 0, 12),
                        Position = UDim2.new(0, 6, 0.5, -6),
                        BackgroundColor3 = F and E.Accent or E.Border,
                    }, {
                        Z(3),
                    })
                    Y("TextLabel", {
                        Parent = r,
                        Size = UDim2.new(1, -26, 1, 0),
                        Position = UDim2.new(0, 24, 0, 0),
                        BackgroundTransparency = 1,
                        Font = K,
                        Text = tostring(G),
                        TextColor3 = F and E.Text or E.SubText,
                        TextSize = 14.5,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    })
                    r.MouseButton1Click:Connect(function()
                        p[I] = not p[I]
                        if not p[I] then
                            p[I] = nil
                        end
                        O()
                        if u then
                            u(p)
                        end
                    end)
                end
            end
            O()
            return {
                Refresh = O,
                Frame = C,
            }
        end
        local function YN(M, S, I, G, p, u, F, C)
            local r = M:IsA("ScrollingFrame") and uN(M, I) or M
            local n = false
            local o = Y("Frame", {
                Parent = r,
                Size = UDim2.new(1, 0, 0, 34),
                LayoutOrder = I,
                BackgroundColor3 = E.CardHover,
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                ZIndex = 12,
            }, {
                Z(6),
            })
            local A = Y("TextButton", {
                Parent = o,
                Size = UDim2.new(1, 0, 0, 34),
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 13,
            })
            Y("TextLabel", {
                Parent = A,
                Size = UDim2.new(0.45, 0, 1, 0),
                Position = UDim2.new(0, 0, 0, 0),
                BackgroundTransparency = 1,
                Font = K,
                Text = S,
                TextColor3 = E.TextSecondary,
                TextSize = 14.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 14,
            })
            local N = Y("TextLabel", {
                Parent = A,
                Size = UDim2.new(0.55, -24, 1, 0),
                Position = UDim2.new(0.45, 0, 0, 0),
                BackgroundTransparency = 1,
                Font = K,
                Text = "All",
                TextColor3 = E.TextSecondary,
                TextSize = 14.5,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 14,
            })
            local V = Y("TextLabel", {
                Parent = A,
                Size = UDim2.fromOffset(16, 16),
                Position = UDim2.new(1, -16, 0.5, -8),
                BackgroundTransparency = 1,
                Font = d,
                Text = "v",
                TextColor3 = E.TextSecondary,
                TextSize = 12,
                ZIndex = 14,
            })
            local m = Y("Frame", {
                Parent = o,
                Size = UDim2.new(1, -8, 0, 26),
                Position = UDim2.new(0, 4, 0, 34),
                BackgroundColor3 = E.CardHover,
                BackgroundTransparency = 0.35,
                BorderSizePixel = 0,
                Visible = false,
                ZIndex = 13,
            }, {
                Z(5),
            })
            local g = Y("TextBox", {
                Parent = m,
                Size = UDim2.new(1, -16, 1, 0),
                Position = UDim2.new(0, 8, 0, 0),
                BackgroundTransparency = 1,
                Font = K,
                PlaceholderText = "Search...",
                Text = "",
                TextColor3 = E.Text,
                PlaceholderColor3 = E.TextSecondary,
                TextSize = 13,
                ClearTextOnFocus = false,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 14,
            })
            local k = Y("ScrollingFrame", {
                Parent = o,
                Size = UDim2.new(1, 0, 0, 0),
                Position = UDim2.new(0, 0, 0, 64),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 3,
                ScrollBarImageColor3 = E.Border,
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ZIndex = 13,
            }, {
                Y("UIListLayout", {
                    Padding = UDim.new(0, 2),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }),
                Y("UIPadding", {
                    PaddingTop = UDim.new(0, 2),
                    PaddingBottom = UDim.new(0, 4),
                }),
            })
            local function t()
                local I = {
                }
                local u = {
                }
                for M, S in ipairs(G()) do
                    u[S.key] = S.label or tostring(S.key)
                end
                for M, S in pairs(p) do
                    if S then
                        table.insert(I, u[M] or tostring(M))
                    end
                end
                table.sort(I)
                if #I == 0 then
                    N.Text = S == "Item Market" and "Tidak ada item dipilih" or "All (none)"
                    N.TextColor3 = E.TextSecondary
                else
                    N.Text = table.concat(I, ", ")
                    N.TextColor3 = E.Text
                end
            end
            t()
            local function L()
                for M, S in ipairs(k:GetChildren()) do
                    if S:IsA("TextButton") or S:IsA("TextLabel") then
                        S:Destroy()
                    end
                end
                local S = G() or {
                }
                local I = string.lower(tostring(g.Text or ""))
                local F = {
                }
                local C = nil
                for M, S in ipairs(S) do
                    if type(S) == "table" and S.header then
                        C = S.header
                    else
                        local M = type(S) == "table" and (S.key or S[1]) or S
                        local G = type(S) == "table" and (S.label or S[2] or M) or M
                        if I == "" or string.find(string.lower(tostring(G)), I, 1, true) then
                            if C then
                                F[#F + 1] = {
                                    header = C,
                                }
                                C = nil
                            end
                            F[#F + 1] = {
                                key = M,
                                label = G,
                            }
                        end
                    end
                end
                local O = 6
                for M, S in ipairs(F) do
                    if S.header then
                        Y("TextLabel", {
                            Parent = k,
                            Size = UDim2.new(1, -8, 0, 20),
                            LayoutOrder = M,
                            BackgroundTransparency = 1,
                            Font = d,
                            Text = string.upper(tostring(S.header)),
                            TextColor3 = E.Text,
                            TextSize = 12,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            ZIndex = 15,
                        })
                        O = O + 22
                        continue
                    end
                    O = O + 28
                    local I = S.key
                    local G = S.label
                    local F = p[I] == true
                    local C = Y("TextButton", {
                        Parent = k,
                        LayoutOrder = M,
                        Size = UDim2.new(1, 0, 0, 26),
                        BackgroundColor3 = F and E.CardActive or E.CardHover,
                        BackgroundTransparency = F and 0.2 or 0.8,
                        BorderSizePixel = 0,
                        AutoButtonColor = false,
                        Text = "",
                        ZIndex = 14,
                    }, {
                        Z(5),
                    })
                    local r = Y("Frame", {
                        Parent = C,
                        Size = UDim2.new(0, 11, 0, 11),
                        Position = UDim2.new(0, 8, 0.5, -5),
                        BackgroundColor3 = F and E.Accent or E.BorderLight,
                        ZIndex = 15,
                    }, {
                        Z(2),
                    })
                    local n = Y("TextLabel", {
                        Parent = C,
                        Size = UDim2.new(1, -28, 1, 0),
                        Position = UDim2.new(0, 28, 0, 0),
                        BackgroundTransparency = 1,
                        Font = F and d or K,
                        Text = tostring(G),
                        TextColor3 = F and E.Text or E.TextSecondary,
                        TextSize = 14,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        ZIndex = 15,
                    })
                    C.MouseButton1Click:Connect(function()
                        p[I] = not p[I]
                        if not p[I] then
                            p[I] = nil
                        end
                        local S = p[I] == true
                        r.BackgroundColor3 = S and E.Accent or E.BorderLight
                        C.BackgroundColor3 = S and E.CardActive or E.CardHover
                        C.BackgroundTransparency = S and 0.2 or 0.8
                        n.TextColor3 = S and E.Text or E.TextSecondary
                        n.Font = S and d or K
                        pcall(t)
                        if u then
                            pcall(u, p)
                        end
                    end)
                end
                if #F == 0 then
                    Y("TextLabel", {
                        Parent = k,
                        Size = UDim2.new(1, 0, 0, 24),
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        Font = K,
                        Text = "tidak ada hasil",
                        TextColor3 = E.TextSecondary,
                        TextSize = 13,
                        ZIndex = 15,
                    })
                    O = O + 26
                end
                local r = math.min(O, 200)
                k.Size = UDim2.new(1, 0, 0, r)
                return r
            end
            local function s(M)
                o.Size = UDim2.new(1, 0, 0, M)
                if C then
                    pcall(C, M)
                end
            end
            local function H()
                local S = L()
                s((64 + S) + 6)
            end
            _G._lzy_fix = (g:GetPropertyChangedSignal("Text")):Connect(function()
                if n then
                    H()
                end
            end)
            A.MouseButton1Click:Connect(function()
                n = not n
                V.Text = n and "^" or "v"
                m.Visible = n
                if n then
                    H()
                else
                    g.Text = ""
                    s(34)
                end
            end)
            return {
                Update = t,
                Row = o,
            }
        end
        local function ZN(M, S, I, G)
            local u = M:IsA("ScrollingFrame") and uN(M, S) or M
            local F = Y("Frame", {
                Parent = u,
                Size = UDim2.new(1, 0, 0, 34),
                LayoutOrder = S,
                BackgroundTransparency = 1,
                ZIndex = 12,
            })
            local C, O = I and 34 or 0, G and 34 or 0
            local r, n
            local function o()
                local M = I and (G and 6) or 0
                if r then
                    r.Size = UDim2.new(1, 0, 0, C)
                end
                if n then
                    n.Size = UDim2.new(1, 0, 0, O)
                    n.Position = UDim2.fromOffset(0, C + M)
                end
                F.Size = UDim2.new(1, 0, 0, (C + O) + M)
            end
            local function A(M)
                return Y("Frame", {
                    Parent = F,
                    Size = UDim2.new(1, 0, 0, 34),
                    Position = UDim2.fromOffset(0, 0),
                    BackgroundTransparency = 1,
                    ZIndex = 12,
                })
            end
            if I then
                r = A(false)
                I(r, function(M)
                    C = M
                    o()
                end)
            end
            if G then
                n = A(true)
                G(n, function(M)
                    O = M
                    o()
                end)
            end
            o()
            return F
        end
        local function mN(M, S, I, G)
            return ZN(M, S, I and function(M, S)
                YN(M, I.label, 1, I.getItems, I.setRef, I.onChange, nil, S)
            end or nil, G and function(M, S)
                YN(M, G.label, 1, G.getItems, G.setRef, G.onChange, nil, S)
            end or nil)
        end
        local function KN(M, S, I, G, u, F, C, O)
            local n = M:IsA("ScrollingFrame") and uN(M, I) or M
            local o = false
            local A = F
            local function N(M)
                if O then
                    pcall(O, M)
                end
            end
            local V = Y("Frame", {
                Parent = n,
                Size = UDim2.new(1, 0, 0, 34),
                LayoutOrder = I,
                BackgroundColor3 = E.CardHover,
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                ZIndex = 12,
            }, {
                Z(6),
            })
            local m = Y("TextButton", {
                Parent = V,
                Size = UDim2.new(1, 0, 0, 34),
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 13,
            })
            Y("TextLabel", {
                Parent = m,
                Size = UDim2.new(0.45, 0, 1, 0),
                Position = UDim2.new(0, 0, 0, 0),
                BackgroundTransparency = 1,
                Font = K,
                Text = S,
                TextColor3 = E.TextSecondary,
                TextSize = 14.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 14,
            })
            local g = Y("TextLabel", {
                Parent = m,
                Size = UDim2.new(0.55, -24, 1, 0),
                Position = UDim2.new(0.45, 0, 0, 0),
                BackgroundTransparency = 1,
                Font = K,
                Text = tostring(F or "Select..."),
                TextColor3 = F and E.Text or E.TextSecondary,
                TextSize = 14.5,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 14,
            })
            local k = Y("TextLabel", {
                Parent = m,
                Size = UDim2.fromOffset(16, 16),
                Position = UDim2.new(1, -16, 0.5, -8),
                BackgroundTransparency = 1,
                Font = d,
                Text = "v",
                TextColor3 = E.TextSecondary,
                TextSize = 12,
                ZIndex = 14,
            })
            local t = Y("Frame", {
                Parent = V,
                Size = UDim2.new(1, 0, 0, 0),
                Position = UDim2.new(0, 0, 0, 34),
                BackgroundTransparency = 1,
                ZIndex = 13,
            }, {
                Y("UIListLayout", {
                    Padding = UDim.new(0, 2),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }),
            })
            local function L()
                for M, S in ipairs(t:GetChildren()) do
                    if S:IsA("TextButton") then
                        S:Destroy()
                    end
                end
                local M = G() or {
                }
                for M, S in ipairs(M) do
                    local I = type(S) == "table" and (S.key or S[1]) or S
                    local G = type(S) == "table" and (S.label or S[2] or I) or I
                    local F = type(S) == "table" and S.locked
                    local C = (A == I)
                    local O = Y("TextButton", {
                        Parent = t,
                        Size = UDim2.new(1, 0, 0, 26),
                        BackgroundColor3 = C and E.CardActive or E.CardHover,
                        BackgroundTransparency = C and 0.2 or 0.8,
                        BorderSizePixel = 0,
                        AutoButtonColor = false,
                        Text = "",
                        ZIndex = 14,
                    }, {
                        Z(5),
                    })
                    Y("TextLabel", {
                        Parent = O,
                        Size = UDim2.new(1, F and -40 or -16, 1, 0),
                        Position = UDim2.new(0, 8, 0, 0),
                        BackgroundTransparency = 1,
                        Font = C and d or K,
                        Text = tostring(G),
                        TextColor3 = F and E.SubText or (C and E.Text or E.TextSecondary),
                        TextSize = 14,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        ZIndex = 15,
                    })
                    if F then
                        Y("TextLabel", {
                            Parent = O,
                            Size = UDim2.new(0, 28, 1, 0),
                            Position = UDim2.new(1, -30, 0, 0),
                            BackgroundTransparency = 1,
                            Font = d,
                            Text = "🔒",
                            TextColor3 = Color3.fromRGB(255, 216, 92),
                            TextSize = 12,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            ZIndex = 15,
                        })
                    end
                    O.MouseButton1Click:Connect(function()
                        if F then
                            if S.onLockClick then
                                S.onLockClick()
                            else
                                T(tostring(G) .. " is locked (Gold/Lifetime Key required)")
                            end
                            return 
                        end
                        A = I
                        g.Text = tostring(G)
                        g.TextColor3 = E.Text
                        o = false
                        k.Text = "v"
                        _G._lzy_fix = (p:Create(V, TweenInfo.new(0.2, Enum.EasingStyle.Cubic), {
                            Size = UDim2.new(1, 0, 0, 34),
                        })):Play()
                        N(34)
                        if u then
                            u(type(S) == "table" and S or {
                                key = I,
                                label = G,
                            })
                        end
                    end)
                end
                local S = #M * 28
                t.Size = UDim2.new(1, 0, 0, S)
                return S
            end
            m.MouseButton1Click:Connect(function()
                o = not o
                k.Text = o and "^" or "v"
                if o then
                    local S = L()
                    _G._lzy_fix = (p:Create(V, TweenInfo.new(0.24, Enum.EasingStyle.Cubic), {
                        Size = UDim2.new(1, 0, 0, (34 + S) + 6),
                    })):Play()
                    N((34 + S) + 6)
                else
                    (p:Create(V, TweenInfo.new(0.2, Enum.EasingStyle.Cubic), {
                        Size = UDim2.new(1, 0, 0, 34),
                    })):Play()
                    N(34)
                end
            end)
            return {
                Set = function(M, S)
                    A = M
                    g.Text = tostring(S or M or "None")
                    g.TextColor3 = M and E.Text or E.TextSecondary
                end,
                Get = function()
                    return A
                end,
                Row = V,
            }
        end
        local function dN()
            r = false
            for M, z in ipairs(O) do
                pcall(function()
                    z:Disconnect()
                end)
            end
            if s and s.Parent then
                s:Destroy()
            end
        end
        local gN, EN, kN = false, nil, nil
        local function tN(M)
            local I = M.Position - EN
            local G = W.Scale
            if G <= 0 then
                G = 1
            end
            l.Position = UDim2.new(kN.X.Scale, kN.X.Offset + (I.X / G), kN.Y.Scale, kN.Y.Offset + (I.Y / G))
        end
        f.InputBegan:Connect(function(M)
            if M.UserInputType == Enum.UserInputType.MouseButton1 or M.UserInputType == Enum.UserInputType.Touch then
                gN = true
                EN = M.Position
                kN = l.Position
                M.Changed:Connect(function()
                    if M.UserInputState == Enum.UserInputState.End then
                        gN = false
                    end
                end)
            end
        end)
        n(I.InputChanged:Connect(function(M)
            if gN and (M.UserInputType == Enum.UserInputType.MouseMovement or M.UserInputType == Enum.UserInputType.Touch) then
                tN(M)
            end
        end))
        local LN = Y("ImageButton", {
            Name = "FloatingToggle",
            Parent = s,
            Size = UDim2.fromOffset(42, 42),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundColor3 = E.Control,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Image = "",
            ZIndex = 300,
            Active = true,
            Draggable = false,
            Visible = false,
        }, {
            Z(21),
            m(E.Border, 1.2),
        })
        local sN = Y("UIScale", {
            Parent = LN,
        })
        local HN = Y("ImageLabel", {
            Parent = LN,
            Size = UDim2.fromOffset(24, 24),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            Image = g.Logo,
            ImageColor3 = E.Text,
            ZIndex = 301,
        })
        local QN = nil
        local function wN()
            LN.Visible = false
            l.Visible = true
            local S = W:GetAttribute("TargetScale") or 0.88
            W.Scale = S * 0.85
            l.BackgroundTransparency = 1
            _G._lzy_fix = (p:Create(W, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = S,
            })):Play()
            _G._lzy_fix = (p:Create(l, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                BackgroundTransparency = 0,
            })):Play()
        end
        if dismissAnnouncement then
            dismissAnnouncement = function()
                if not AnnounceModal or not AnnounceModal.Parent then
                    return 
                end
                local S = TweenInfo.new(0.2, Enum.EasingStyle.Quad)
                _G._lzy_fix = (p:Create(AnnounceScale, S, {
                    Scale = 0.85,
                })):Play()
                _G._lzy_fix = (p:Create(AnnounceModal, S, {
                    BackgroundTransparency = 1,
                })):Play()
                task.delay(0.22, function()
                    if AnnounceModal and AnnounceModal.Parent then
                        AnnounceModal:Destroy()
                    end
                end)
                wN()
            end
        end
        local function eN()
            local S = W:GetAttribute("TargetScale") or 0.88
            _G._lzy_fix = (p:Create(W, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
                Scale = S * 0.85,
            })):Play()
            _G._lzy_fix = (p:Create(l, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
                BackgroundTransparency = 1,
            })):Play()
            task.delay(0.18, function()
                l.Visible = false
                LN.Position = QN or l.Position
                LN.Visible = true
                sN.Scale = 0.5
                _G._lzy_fix = (p:Create(sN, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Scale = 1,
                })):Play()
                T("Window Minimized - Click bubble to restore")
            end)
        end
        local lN = nil
        local WN, DN, hN = false, nil, nil
        LN.InputBegan:Connect(function(M)
            if M.UserInputType == Enum.UserInputType.MouseButton1 or M.UserInputType == Enum.UserInputType.Touch then
                lN = LN.AbsolutePosition
                WN = true
                DN = M.Position
                hN = LN.Position
                M.Changed:Connect(function()
                    if M.UserInputState == Enum.UserInputState.End then
                        WN = false
                        QN = LN.Position
                    end
                end)
            end
        end)
        n(I.InputChanged:Connect(function(M)
            if WN and (DN and (M.UserInputType == Enum.UserInputType.MouseMovement or M.UserInputType == Enum.UserInputType.Touch)) then
                local I = M.Position - DN
                LN.Position = UDim2.new(hN.X.Scale, hN.X.Offset + I.X, hN.Y.Scale, hN.Y.Offset + I.Y)
            end
        end))
        n((LN:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
            if WN or not LN.Visible then
                return 
            end
            local S = workspace.CurrentCamera
            local I = (S and S.ViewportSize) or Vector2.new(1280, 720)
            local G, p = LN.AbsolutePosition, LN.AbsoluteSize
            if G.X + p.X < 8 or G.Y + p.Y < 8 or G.X > I.X - 8 or G.Y > I.Y - 8 then
                LN.Position = UDim2.new(0.5, 0, 0.5, 0)
                QN = LN.Position
            end
        end))
        LN.MouseButton1Click:Connect(function()
            if lN then
                local S = (LN.AbsolutePosition - lN).Magnitude
                lN = nil
                if S > 3 then
                    return 
                end
            end
            wN()
        end)
        LN.MouseEnter:Connect(function()
            _G._lzy_fix = (p:Create(LN, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {
                BackgroundColor3 = E.AccentDim,
            })):Play()
            _G._lzy_fix = (p:Create(sN, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {
                Scale = 1.08,
            })):Play()
        end)
        LN.MouseLeave:Connect(function()
            _G._lzy_fix = (p:Create(LN, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {
                BackgroundColor3 = E.Control,
            })):Play()
            _G._lzy_fix = (p:Create(sN, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {
                Scale = 1,
            })):Play()
        end)
        pp.MouseButton1Click:Connect(eN)
        up.MouseButton1Click:Connect(function()
            dN()
            if LN and LN.Parent then
                LN:Destroy()
            end
        end)
        n(I.InputBegan:Connect(function(M, S)
            if not S and M.KeyCode == Enum.KeyCode.RightShift then
                if l.Visible then
                    eN()
                else
                    wN()
                end
            end
        end))
        C = {
            makePage = SN,
            navItem = Jp,
            sectionLabel = pN,
            createSection = GN,
            textRow = FN,
            buttonRow = CN,
            toggleRow = ON,
            toggleDual = rN,
            toggleGrid = nN,
            toggleCell = oN,
            sliderRow = AN,
            inputRow = NN,
            multiSelectList = VN,
            dropdownMulti = YN,
            dropdownDual = mN,
            dualRow = ZN,
            dropdownSingle = KN,
            showToast = T,
            showCenterModalWarning = B,
            destroyPanel = dN,
            Theme = E,
            Icons = g,
            isAlive = function()
                return r
            end,
            trackConn = n,
            FONT = K,
            FONT_BOLD = d,
            Pages = Qp,
            NavButtons = wp,
            switchPage = vp,
            moveHighlightTo = jp,
            new = Y,
            corner = Z,
            stroke = m,
            ScreenGui = s,
            Window = l,
            PillLabel = Sp,
            LanguageChanged = Up.Event,
            LanguageButton = bp,
            LanguageMenu = Pp,
            setLanguage = ip,
            getLanguage = function()
                return fp
            end,
            setWindowMode = function(M)
                e = not (not M)
                D()
                h()
            end,
            getWindowMode = function()
                return e
            end,
            refreshLayout = D,
            WIN_T = 0,
            CTRL_T = 0,
        }
    end
    do
        local S = {
            FontOffset = 0,
            Zoom = 100,
            FullSize = C.getWindowMode(),
            Preset = "Black",
            Background = "0A0A0C",
            Text = "FFFFFF",
            Accent = "FFFFFF",
        }
        local I = table.clone(S)
        local G = setmetatable({
        }, {
            __mode = "k",
        })
        local p = table.clone(C.Theme)
        local u = {
        }
        local function F(M)
            return string.format("%.5f:%.5f:%.5f", M.R, M.G, M.B)
        end
        local function O(M)
            return u[F(M)] or M
        end
        local r = {
        }
        local n = {
            Black = {
                "0A0A0C",
                "FFFFFF",
                "FFFFFF",
            },
            Ocean = {
                "0A111C",
                "EAF2FF",
                "60A5FA",
            },
            Violet = {
                "100C19",
                "F4EDFF",
                "B794F6",
            },
            Forest = {
                "0A1510",
                "ECFFF3",
                "4ADE80",
            },
            Rose = {
                "190D12",
                "FFF0F5",
                "FB7185",
            },
        }
        local o = "nrl_ui_appearance.json"
        local function A(M)
            return Color3.fromHex(M)
        end
        local function N(M)
            if type(M) ~= "string" then
                return nil
            end
            M = (M:gsub("#", "")):upper()
            return #M == 6 and (M:match("^%x+$") and M) or nil
        end
        local function V(M)
            if G[M] then
                return 
            end
            local I = {
            }
            if M:IsA("TextLabel") or M:IsA("TextButton") or M:IsA("TextBox") then
                I.TextSize = M.TextSize
                I.TextColor3 = M.TextColor3
                if M:IsA("TextBox") then
                    I.PlaceholderColor3 = M.PlaceholderColor3
                end
            end
            if M:IsA("GuiObject") then
                I.BackgroundColor3 = M.BackgroundColor3
            end
            if M:IsA("ImageLabel") or M:IsA("ImageButton") then
                I.ImageColor3 = M.ImageColor3
            end
            if M:IsA("UIStroke") then
                I.Color = M.Color
            end
            if M:IsA("ScrollingFrame") then
                I.ScrollBarImageColor3 = M.ScrollBarImageColor3
            end
            for M, S in pairs(I) do
                if typeof(S) == "Color3" then
                    I[M] = O(S)
                end
            end
            G[M] = I
        end
        local function Y(M, G)
            if M == p.Text then
                return (G == "BackgroundColor3" or G == "Color") and A(I.Accent) or A(I.Text)
            end
            local F = {
                Background = 0,
                Sidebar = 0.012,
                Card = 0.03,
                CardHover = 0.055,
                CardActive = 0.075,
                Border = 0.08,
                BorderLight = 0.14,
                AccentDim = 0.045,
            }
            for G, u in pairs(F) do
                if M == p[G] then
                    if I.Background == S.Background then
                        return M
                    end
                    local G = A(I.Background)
                    return G:Lerp(Color3.new(1, 1, 1), u)
                end
            end
            if M == p.SubText then
                return (A(I.Text)):Lerp(A(I.Background), 0.42)
            end
            if M == p.TextDisabled then
                return (A(I.Text)):Lerp(A(I.Background), 0.65)
            end
            return M
        end
        local function Z(M, S)
            if not M.Parent then
                return 
            end
            V(M)
            for p, u in pairs(G[M]) do
                if p == "TextSize" then
                    M.TextSize = math.clamp(u + I.FontOffset, 8, 24)
                else
                    if S then
                        u = O(M[p])
                        G[M][p] = u
                    end
                    M[p] = Y(u, p)
                end
            end
        end
        local function m()
            for M, z in ipairs(C.ScreenGui:GetDescendants()) do
                V(z)
            end
            local S = {
            }
            for M, G in pairs(p) do
                if typeof(G) == "Color3" then
                    local p = M == "Accent" and A(I.Accent) or Y(G, "TextColor3")
                    S[M] = p
                end
            end
            for M, z in ipairs(C.ScreenGui:GetDescendants()) do
                Z(z, true)
            end
            for M, S in pairs(S) do
                C.Theme[M] = S
            end
            for M, z in pairs(S) do
                u[F(z)] = p[M]
            end
            C.Window:SetAttribute("UserZoom", I.Zoom / 100)
            if C.getWindowMode() ~= I.FullSize then
                C.setWindowMode(I.FullSize)
            else
                C.refreshLayout()
            end
        end
        local function K()
            for M, S in pairs(r) do
                if S.Set then
                    S.Set(I[M])
                end
            end
        end
        local function d(M)
            if type(M) ~= "table" then
                return false
            end
            for z, X in ipairs({
                "Background",
                "Text",
                "Accent",
            }) do
                local c = N(M[X])
                if c then
                    I[X] = c
                end
            end
            if type(M.FontOffset) == "number" and M.FontOffset == M.FontOffset then
                I.FontOffset = math.clamp(M.FontOffset, -2, 4)
            end
            if type(M.Zoom) == "number" and M.Zoom == M.Zoom then
                I.Zoom = math.clamp(M.Zoom, 70, 120)
            end
            if type(M.FullSize) == "boolean" then
                I.FullSize = M.FullSize
            end
            if n[M.Preset] then
                I.Preset = M.Preset
            end
            m()
            K()
            return true
        end
        C.setAppearance = d
        C.registerAppearanceInstance = function(M)
            V(M)
            Z(M)
        end
        C.getAppearance = function()
            return table.clone(I)
        end
        C.createUISettingsPage = function(M)
            if C.Pages["UI Setting"] then
                return C.Pages["UI Setting"]
            end
            local p = C.makePage("UI Setting")
            C.navItem("UI Setting", "UI Setting", M or 6, C.Icons.Config)
            C.createSection(p, "Size & Font", 1)
            r.FontOffset = C.sliderRow(p, "Font size adjustment", 1, -2, 4, I.FontOffset, function(M)
                I.FontOffset = M
                m()
            end, " px")
            r.Zoom = C.sliderRow(p, "UI scale", 2, 70, 120, I.Zoom, function(M)
                I.Zoom = M
                m()
            end, "%")
            r.FullSize = C.toggleRow(p, "Full-size layout", 3, function(M)
                I.FullSize = M
                m()
            end, I.FullSize)
            C.textRow(p, "UI scale stays within your screen size.", 4)
            C.createSection(p, "Colors", 10)
            r.Preset = C.dropdownSingle(p, "Theme preset", 1, function()
                return {
                    "Black",
                    "Ocean",
                    "Violet",
                    "Forest",
                    "Rose",
                }
            end, function(M)
                local S = n[M.key]
                d({
                    Preset = M.key,
                    Background = S[1],
                    Text = S[2],
                    Accent = S[3],
                })
            end, I.Preset)
            for M, S in ipairs({
                "Background",
                "Text",
                "Accent",
            }) do
                r[S] = C.inputRow(p, S .. " HEX", M + 1, I[S], "#RRGGBB", function(M)
                    local p = N(M)
                    if not p then
                        C.showToast("Invalid HEX. Use six digits, e.g. #60A5FA")
                        r[S].Set(I[S])
                        return 
                    end
                    d({
                        [S] = p,
                    })
                end)
            end
            C.createSection(p, "Preferences", 20)
            C.buttonRow(p, "Save UI Settings", 1, function()
                if type(writefile) ~= "function" then
                    C.showToast("File saving is unavailable")
                    return 
                end
                local S = pcall(function()
                    writefile(o, (game:GetService("HttpService")):JSONEncode(I))
                end)
                C.showToast(S and "UI settings saved" or "Could not save UI settings")
            end)
            C.buttonRow(p, "Reset Default", 2, function()
                d(S)
                C.showToast("Default appearance restored")
            end)
            for M, z in ipairs(C.ScreenGui:GetDescendants()) do
                V(z)
            end
            if type(isfile) == "function" and type(readfile) == "function" then
                local M, S = pcall(function()
                    if isfile(o) then
                        return (game:GetService("HttpService")):JSONDecode(readfile(o))
                    end
                end)
                if M and type(S) == "table" then
                    d(S)
                end
            end
            return p
        end
        C.trackConn(C.ScreenGui.DescendantAdded:Connect(function(M)
            task.defer(function()
                if C.isAlive() and (M:IsDescendantOf(C.ScreenGui) and not G[M]) then
                    Z(M)
                end
            end)
        end))
    end
    return C
end)()
local G = (function()
    return function(M, S, I, G, p, u, F)
        local O = M.createSection
        local r = setmetatable({
        }, {
            __mode = "k",
        })
        M.createSection = function(M, S)
            local G = (r[M] or 0) + 1
            r[M] = G
            local p = O(M, S, G * 10)
            if G == 1 then
                p:SetAttribute("Expanded", true)
            end
            return p
        end
        local n = game:GetService("Players")
        local o = game:GetService("ReplicatedStorage")
        local A = game:GetService("CollectionService")
        local N = game:GetService("HttpService")
        local V = game:GetService("Lighting")
        local Y = n.LocalPlayer
        local Z = o.EggGame.Remotes
        local m = require(o.EggGame.Trees)
        local K = require(o.EggGame.Config)
        local d = require(o.EggGame.Zones)
        local g = require((((Y:WaitForChild("PlayerScripts")):WaitForChild("Client")):WaitForChild("Controllers")):WaitForChild("Guide"))
        local E = {
            AutoChop = false,
            AutoCollect = false,
            AutoReturn = false,
            AutoHatch = false,
            AutoEquip = false,
            AutoTake = false,
            TreeESP = false,
            FruitESP = false,
            EggESP = false,
            PlayerESP = false,
            LowGraphics = false,
            NoShadows = false,
            Fullbright = false,
            Zone = 0,
            Priority = "Nearest",
            Mutation = "All",
            Range = 250,
            MinHealth = 25,
            CollectRange = 10,
            AutoFruitRun = false,
            MaxHits = 37,
            AutoTrain = false,
            TrainIdle = false,
            AutoFeed = false,
            FeedAt = 10,
            TargetEgg = "Sakura",
            AutoTakeEgg = false,
            AutoPlaceEggs = false,
            LeaveBefore = 12,
            AutoCollectAll = false,
            AutoBuyMarket = false,
            AutoSanta = false,
        }
        local k, t = true, false
        local L, s = nil, "Siap; semua otomatisasi OFF"
        local H, Q, w, e = {
        }, {
        }, {
        }, {
        }
        local l = {
            chops = 0,
            hatches = 0,
            collects = 0,
            errors = 0,
        }
        local W = os.clock()
        local D = Y:GetAttribute("CarriedFruit") ~= nil
        local h, j, v = 0, 0, 0
        local T = tonumber(Y:GetAttribute("Force")) or 0
        local B, f
        local U = false
        local b
        local q = {
            Auto = true,
        }
        local x = true
        local P = {
        }
        local function y()
            local S = {
            }
            if q.Auto then
                local M = tonumber(Y:GetAttribute("Force")) or 0
                local I
                for S, G in ipairs(m.Zones) do
                    if M >= m.recommendedForce(G) then
                        I = S
                    end
                end
                S[I or 1] = true
            else
                for M, I in pairs(q) do
                    if type(M) == "number" and I then
                        S[M] = true
                    end
                end
            end
            P = S
        end
        y()
        local i = {
        }
        local J = false
        local R, a, Mp = 0, false, 0
        local zp, Xp
        local cp = {
            NextAt = 0,
            Failures = 0,
            WalkOnly = false,
        }
        function cp.Text(S, I)
            local p = type(M.getLanguage) == "function" and M.getLanguage() or "EN"
            local u = {
                retry = {
                    EN = "Auto Chop paused; retrying in %d seconds.",
                    ID = "Auto Chop dijeda; mencoba lagi dalam %d detik.",
                    VI = "Tự chặt tạm dừng; thử lại sau %d giây.",
                    TH = "พักตัดไม้อัตโนมัติ จะลองใหม่ใน %d วินาที",
                    PH = "Naka-pause ang Auto Chop; susubok muli sa loob ng %d segundo.",
                },
                walk = {
                    EN = "Auto Chop: continuing on foot to %s",
                    ID = "Auto Chop: melanjutkan dengan berjalan ke %s",
                    VI = "Tự chặt: tiếp tục đi bộ đến %s",
                    TH = "ตัดไม้อัตโนมัติ: เดินต่อไปยัง %s",
                    PH = "Auto Chop: maglalakad papunta sa %s",
                },
            }
            return string.format(u[S][p] or u[S].EN, I)
        end
        local Sp
        local Ip = false
        S.CanStart = function()
            return not a and (not Ip and not (E.Santa and (E.Santa.Busy or E.Santa.Wants())))
        end
        S.ExternalPause = function()
            return Y:GetAttribute("CarriedGift") ~= nil or E.Santa and (E.Santa.Busy or E.Santa.Wants())
        end
        S.SmartArea = function(M, S)
            if not E.AutoChop or not M then
                return false
            end
            local G = workspace:FindFirstChild("Lobby")
            G = G and G:FindFirstChild("TreeZones")
            if not G then
                return false
            end
            for I, G in ipairs(G:GetChildren()) do
                local p = G:GetAttribute("Zone")
                local u = G:FindFirstChild("Ground")
                if p and (P[p] and (u and u:IsA("BasePart"))) then
                    local I = u.CFrame:PointToObjectSpace(S)
                    if math.abs(I.X) <= u.Size.X / 2 and math.abs(I.Z) <= u.Size.Z / 2 then
                        return math.abs(M - p) <= 1
                    end
                end
            end
            return false
        end
        local Gp = {
            GlobalShadows = V.GlobalShadows,
            Brightness = V.Brightness,
            ClockTime = V.ClockTime,
            Ambient = V.Ambient,
            LowGraphics = Y:GetAttribute("SettingLowGraphics"),
        }
        local pp = Instance.new("Folder")
        pp.Name = "CTGE_Hub_ESP"
        pp.Parent = M.ScreenGui
        local up = {
        }
        local Fp = Instance.new("Highlight")
        Fp.Name = "AutoChopTarget"
        Fp.FillColor = Color3.fromRGB(255, 190, 70)
        Fp.FillTransparency = 0.8
        Fp.OutlineColor = Color3.fromRGB(255, 220, 120)
        Fp.Enabled = false
        Fp.Parent = pp
        local Cp, Op, rp, np, op, Ap
        local Np = "Tidak ada"
        local function Vp(M, S)
            local G = M:Connect(S)
            H[#H + 1] = G
            return G
        end
        local function Yp(M)
            l.errors = l.errors + 1
            Np = (tostring(M)):sub(1, 240)
            warn("[CTGE Hub] " .. Np)
        end
        local function Zp(M, S, ...)
            local G = os.clock()
            if G - (w[M] or -math.huge) < S then
                return false
            end
            local p = Z:FindFirstChild(M)
            assert(p and p:IsA("RemoteEvent"), "Remote tidak tersedia: " .. M)
            w[M] = G
            p:FireServer(...)
            return true
        end
        local function mp()
            local S = Y.Character
            local I = S and S:FindFirstChildOfClass("Humanoid")
            local G = S and S:FindFirstChild("HumanoidRootPart")
            if I and (G and I.Health > 0) then
                return S, I, G
            end
        end
        local function Kp(M)
            if M:IsA("BasePart") then
                return M.Position
            end
            if M:IsA("Attachment") then
                return M.WorldPosition
            end
            if M:IsA("Model") then
                return (M:GetPivot()).Position
            end
        end
        local function dp(M)
            if M:IsA("BasePart") then
                return M
            end
            return M:FindFirstChild("Hitbox") or M:FindFirstChildWhichIsA("BasePart", true)
        end
        local function gp(M)
            local I = Y:GetAttribute(M)
            if typeof(I) ~= "string" then
                return {
                }
            end
            local G, p = pcall(N.JSONDecode, N, I)
            return G and (type(p) == "table" and p) or {
            }
        end
        local Ep = 0
        local function kp(S, I, G)
            Ep = Ep + 1
            local p = M.makePage(S)
            M.navItem(S, S, Ep, G or M.Icons.General)
            return p
        end
        local function tp(S, I, G, p)
            local F = M.textRow(S, I, G)
            F.Size = UDim2.new(1, 0, 0, 0)
            F.AutomaticSize = Enum.AutomaticSize.Y
            F.TextSize = 13
            return F
        end
        local Lp = {
        }
        local sp = "ctge_active_features.json"
        if type(readfile) == "function" then
            local M, S = pcall(function()
                return N:JSONDecode(readfile(sp))
            end)
            if M and type(S) == "table" then
                Lp = S
            end
        end
        if Lp.TreeHealthBar == nil then
            Lp.TreeHealthBar = true
        end
        Lp.StopOnRollback = false
        local Hp = true
        local function Qp()
            if not k or Hp or type(writefile) ~= "function" then
                return 
            end
            pcall(function()
                writefile(sp, N:JSONEncode(Lp))
            end)
        end
        local wp = type(Lp.Values) == "table" and Lp.Values or {
        }
        Lp.Values = wp
        local ep, lp, Wp = M.inputRow, M.dropdownSingle, M.dropdownMulti
        M.inputRow = function(M, S, I, G, p, u)
            local C = wp[S]
            if type(C) == "string" then
                G = C
                u(C)
            end
            return ep(M, S, I, G, p, function(M)
                if u(M) == false then
                    return 
                end
                wp[S] = tostring(M)
                Qp()
            end)
        end
        M.dropdownSingle = function(M, S, I, G, p, u, ...)
            local C = wp[S]
            if type(C) == "string" or type(C) == "number" then
                u = C
                pcall(p, {key = C})
            end
            local O = lp(M, S, I, G, function(M)
                p(M)
                wp[S] = M.key
                Qp()
            end, u, ...)
            local r = type(G) == "function" and G() or G
            for M, S in ipairs(r) do
                local I = type(S) == "table" and S or {
                    key = S,
                    label = S,
                }
                if I.key == u then
                    p(I)
                    O.Set(I.key, I.label or tostring(I.key))
                    break
                end
            end
            return O
        end
        M.dropdownMulti = function(M, S, I, G, p, u, ...)
            local C = wp[S]
            if type(C) == "table" then
                table.clear(p)
                for M, z in pairs(C) do
                    p[tonumber(M) or M] = z == true
                end
                u()
            end
            return Wp(M, S, I, G, p, function(...)
                u(...)
                local M = {
                }
                for z, X in pairs(p) do
                    M[tostring(z)] = X
                end
                wp[S] = M
                Qp()
            end, ...)
        end
        local function Dp(G, p, u, F)
            local function O(G)
                if E[F] == G then
                    return 
                end
                E[F] = G
                if k and not Hp then
                    Lp[F] = G
                    Qp()
                end
                M.ScreenGui:SetAttribute("Setting_" .. F, G)
                if F == "AntiAFK" and E.AntiIdle then
                    E.AntiIdle.Changed()
                end
                if F == "AutoSanta" and (not G and E.Santa) then
                    E.Santa.Cancel()
                end
                if F == "AutoTrain" and not G then
                    E.TrainIdle = false
                    if Q.TrainIdle then
                        Q.TrainIdle.Set(false)
                    end
                    I.Stop()
                    local M = Y.Character
                    local S = M and M:FindFirstChildOfClass("Humanoid")
                    if S and Y:GetAttribute("Training") == true then
                        S.Jump = true
                    end
                end
                if F == "AutoEquip" and G then
                    w.EquipBestPets = nil
                    Zp("EquipBestPets", 60)
                end
                if F == "AutoChop" then
                    R = R + 1
                    cp.NextAt, cp.Failures, cp.WalkOnly = 0, 0, false
                    M.ScreenGui:SetAttribute("ChopRetryAt", nil)
                    M.ScreenGui:SetAttribute("ChopRetryReason", nil)
                    if not G then
                        Fp.Enabled = false
                    end
                end
                if F == "AutoCollectAll" then
                    E.AutoCollect = G
                    S.Set(G)
                    if G then
                        M.showToast("Travel Method untuk berangkat saja; pickup hold dan pulang berjalan.", 6)
                    end
                end
                if F == "LowGraphics" then
                    Y:SetAttribute("SettingLowGraphics", G and true or Gp.LowGraphics)
                elseif F == "NoShadows" then
                    V.GlobalShadows = not G and Gp.GlobalShadows
                elseif F == "Fullbright" then
                    V.Brightness = G and 2 or Gp.Brightness
                    V.ClockTime = G and 14 or Gp.ClockTime
                    V.Ambient = G and Color3.fromRGB(160, 160, 160) or Gp.Ambient
                end
            end
            local r = M.toggleRow(G, p, u, O, false)
            local n = r.Set
            r.Set = function(M)
                n(M)
                O(not (not M))
            end
            r.Apply = O
            Q[F] = r
        end
        local function hp(S, I, G, p, u, F, C, O)
            local n = O or (u .. ("-" .. F))
            M.inputRow(S, I, G, tostring(E[p]), n, function(S)
                local G = tonumber(S)
                if not G or G ~= G or G < u or G > F then
                    M.showToast("Nilai harus " .. n)
                    return false
                end
                E[p] = G
                if C then
                    C(G)
                end
            end)
        end
        local function jp()
            I.Stop()
            if t then
                local S, I, G = mp()
                if I then
                    I:MoveTo(G.Position)
                end
                t = false
            end
        end
        S.BeforeGlide = jp
        local function vp()
            if Q.AutoBuyMarket then
                Q.AutoBuyMarket.Set(false)
            end
            if Q.AutoSanta then
                Q.AutoSanta.Set(false)
            end
            R = R + 1
            Fp.Enabled = false
            for M, S in ipairs({
                "AutoChop",
                "AutoCollect",
                "AutoReturn",
                "AutoHatch",
                "AutoEquip",
                "AutoTake",
                "AutoFruitRun",
                "AutoTrain",
                "TrainIdle",
                "AutoFeed",
                "AutoTakeEgg",
                "AutoPlaceEggs",
                "UpgradeIncubator",
                "UpgradePen",
                "UpgradeTraining",
                "UnlockIncubator",
                "AutoSellPets",
                "AutoClaimRewards",
                "AutoBuyMount",
                "AutoBuyTrail",
                "AutoBuyMarket",
                "AutoSanta",
                "AntiAFK",
                "Godmode",
            }) do
                E[S] = false
                if Q[S] and Q[S].Set then
                    Q[S].Set(false)
                end
            end
            jp()
            E.AutoCollectAll = false
            if Q.AutoCollectAll then
                Q.AutoCollectAll.Set(false)
            end
            S.Set(false)
            U = false
            J = false
            s = "Semua otomatisasi dihentikan"
        end
        local function Tp(S, I, G, p)
            return M.buttonRow(S, I, G, function()
                local I, G = pcall(p)
                if not I then
                    Yp(G)
                    M.showToast(tostring(G), 5)
                end
            end)
        end
        local function Bp(M)
            local I = Y.PlayerScripts.Client.UI:FindFirstChild(M)
            assert(I, "Menu tidak tersedia")
            local G = require(I)
            assert(type(G.open) == "function", "Menu tidak mempunyai API open")
            G.open()
        end
        local fp = kp("Chop Tree", 1)
        M.createSection(fp, "Chop Tree", 1)
        Dp(fp, "Auto Chop", -1, "AutoChop")
        M.dropdownSingle(fp, "Travel Method", 0, function()
            return {
                "Reset",
                "Instant",
            }
        end, function(M)
            I.SetTravelMethod(M.key)
        end, "Instant", false)
        Dp(fp, "Godmode", 1, "Godmode")
        M.dropdownMulti(fp, "Zona tujuan (multi-select)", 2, function()
            local S = {
                {
                    key = "Auto",
                    label = "Auto",
                },
            }
            for M, I in ipairs(m.Zones) do
                S[#S + 1] = {
                    key = M,
                    label = I.Name,
                }
            end
            return S
        end, q, function()
            local S = false
            for M, I in pairs(q) do
                if type(M) == "number" and I then
                    S = true
                    break
                end
            end
            if S and q.Auto then
                if not x then
                    for M in pairs(q) do
                        if type(M) == "number" then
                            q[M] = nil
                        end
                    end
                else
                    q.Auto = nil
                end
            end
            x = q.Auto == true
            y()
            R = R + 1
            L = nil
        end, false)
        M.dropdownSingle(fp, "Prioritas", 4, function()
            return {
                "Nearest",
                "Lowest Health",
                "Highest Zone",
            }
        end, function(M)
            E.Priority = M.key
        end, "Nearest", false)
        local function Up()
            local M = {
                {
                    key = "Normal",
                    label = "Normal",
                },
                {
                    key = "Mutated",
                    label = "Mutated",
                },
                {
                    key = "Giant",
                    label = "Giant",
                },
            }
            local S = {
                Normal = true,
                Mutated = true,
                Giant = true,
            }
            for I, G in ipairs(K.Mutations) do
                if not S[G.Name] then
                    S[G.Name] = true
                    M[#M + 1] = {
                        key = G.Name,
                        label = G.Name,
                    }
                end
            end
            return M
        end
        local function bp(M, S, I, G)
            if (tonumber(I) or 0) < (G or 0) then
                return false
            end
            if type(S) == "table" then
                if not next(S) then
                    return true
                end
                for z, X in pairs(S) do
                    if X and bp(M, z, I) then
                        return true
                    end
                end
                return false
            end
            if S == "All" then
                return true
            end
            if S == "Giant" then
                return (tonumber(I) or 0) > 0
            end
            if S == "Normal" then
                return M == "Normal"
            end
            if S == "Mutated" then
                return M ~= "Normal"
            end
            for M, z in ipairs(K.mutationParts(M)) do
                if z == S then
                    return true
                end
            end
            return M == S
        end
        local qp, xp = {
        }, {
        }
        for M, S in ipairs({
            {
                "Mutasi",
                qp,
            },
            {
                "Mutasi Auto Collect Fruit",
                xp,
            },
        }) do
            local I = wp[S[1]]
            if type(I) == "string" and I ~= "All" then
                wp[S[1]] = {
                    [I] = true,
                }
            end
        end
        E.Mutation = qp
        M.dropdownMulti(fp, "Mutasi", 5, Up, qp, function()
            E.Mutation = qp
            L = nil
        end, false)
        E.ChopMinimumGiant = 0
        hp(fp, "Minimum Giant Auto Chop (%)", 6, "ChopMinimumGiant", 0, 1000000000000, function()
            L = nil
        end, "0 - 1000000000000")
        op = tp(fp, "Target: -", 8, 48)
        M.createSection(fp, "Collect Fruit", 0)
        Dp(fp, "Auto Collect Fruit (All Areas)", -2, "AutoCollectAll")
        S.SetMutation(xp)
        M.dropdownMulti(fp, "Mutasi Auto Collect Fruit", 2, Up, xp, function()
            S.SetMutation(xp)
        end, false)
        E.CollectMinimumGiant = 0
        hp(fp, "Minimum Giant Auto Collect (%)", 3, "CollectMinimumGiant", 0, 1000000000000, function(M)
            S.SetMinimumGiant(M)
        end, "0 - 1000000000000")
        Ap = tp(fp, "Collector: OFF", -1, 48)
        M.dropdownSingle(fp, "Prioritas Auto Collect Fruit", -1, function()
            return {
                "Farthest",
                "Nearest",
            }
        end, function(M)
            S.SetPriority(M.key)
        end, "Farthest", false)
        M.dropdownMulti(fp, "Area Auto Collect", 0, function()
            local S = {
            }
            for M, I in ipairs(m.Zones) do
                S[#S + 1] = {
                    key = M,
                    label = M .. (" - " .. I.Name),
                }
            end
            return S
        end, i, function()
            S.SetAreas(i)
        end, false)
        M.inputRow(fp, "Minimum EXP Fruit", 1, "0", "0 / 100K / 1M / 1B / 1T", function(I)
            local G = ((tostring(I)):upper()):gsub("%s+", "")
            local p, u = G:match("^(%d*%.?%d+)([KMBT]?)$")
            local F = ({
                K = 1000,
                M = 1000000,
                B = 1000000000,
                T = 1000000000000,
            })[u] or 1
            local C = p and (tonumber(p) and tonumber(p) * F)
            if C and C < math.huge then
                S.SetMinimumXP(C)
            else
                M.showToast("EXP tidak valid. Contoh: 100K, 1M, 1B, 1T")
            end
        end)
        M.createSection(fp, "Auto Train", 1)
        Dp(fp, "Auto Train + Bubble", 1, "AutoTrain")
        Dp(fp, "Train When Idle", 2, "TrainIdle")
        tp(fp, "Jalan ke training log sendiri. Auto Train mengambil giliran sebelum Fruit Run; Train When Idle hanya ketika tidak ada pekerjaan lain.", 3)
        E.Event = p((require(o.Shared.Config)).Holiday, {
            Now = function()
                return workspace:GetServerTimeNow()
            end,
            Names = (require(o.Shared.Strings)).Holiday.Events,
            Event = function()
                local M = o:FindFirstChild("Holiday")
                return M and M:GetAttributes()
            end,
            Player = function()
                return {
                    HolidaySpins = Y:GetAttribute("HolidaySpins"),
                    HolidayKeys = Y:GetAttribute("HolidayKeys"),
                    CarriedGift = Y:GetAttribute("CarriedGift"),
                }
            end,
            Counts = function(M)
                local I = {
                    Ground = 0,
                    Pen = 0,
                    Ready = 0,
                }
                local G = workspace:FindFirstChild("MyHolidayGifts")
                if G then
                    for M, S in ipairs(G:GetChildren()) do
                        if S:IsA("Model") then
                            I.Ground = I.Ground + 1
                        end
                    end
                end
                for S, G in ipairs(A:GetTagged("PenGift")) do
                    if G:IsDescendantOf(workspace) and (G:GetAttribute("OwnerUserId") == Y.UserId and G:GetAttribute("OpenedAt") == nil) then
                        I.Pen = I.Pen + 1
                        local S = G:GetAttribute("ReadyAt")
                        if type(S) == "number" and S <= M then
                            I.Ready = I.Ready + 1
                        end
                    end
                end
                return I
            end,
        })
        E.Santa = u((require(o.Shared.Config)).Holiday, {
            Player = Y,
            Navigation = I,
            HitCooldown = m.HitCooldown,
            Alive = function()
                return k and (M.isAlive() and Y.Parent == n)
            end,
            Enabled = function()
                return E.AutoSanta
            end,
            Blocked = function()
                return S.IsBusy() or a or Ip
            end,
            BeforeMove = jp,
            FormatStatus = function(S)
                return E.Event.FormatAuto(S, type(M.getLanguage) == "function" and M.getLanguage() or "EN")
            end,
            PenPoint = function(M)
                local I = d.frameOf(M)
                assert(I, "Frame pen sendiri belum tersedia")
                return g.penSpot(I)
            end,
            Report = Yp,
            Stop = function()
                if Q.AutoSanta then
                    Q.AutoSanta.Set(false)
                end
            end,
        })
        E.Event.Page = kp("Event", 2, M.Icons.Config)
        E.Event.Content = Instance.new("Frame")
        E.Event.Content.Name = "EventContent"
        E.Event.Content.BackgroundTransparency = 1
        E.Event.Content.Size = UDim2.new(1, 0, 0, 0)
        E.Event.Content.AutomaticSize = Enum.AutomaticSize.Y
        E.Event.Content.LayoutOrder = 1
        E.Event.Content.Parent = E.Event.Page
        E.Event.Layout = Instance.new("UIListLayout")
        E.Event.Layout.SortOrder = Enum.SortOrder.LayoutOrder
        E.Event.Layout.Padding = UDim.new(0, 8)
        E.Event.Layout.Parent = E.Event.Content
        Dp(E.Event.Content, "Auto Santa's Night", 1, "AutoSanta")
        E.Santa.Info = tp(E.Event.Content, "Auto Santa: OFF", 2)
        E.Event.Rows = {
        }
        E.Event.Rows.Status = tp(E.Event.Content, "Menunggu data event", 3)
        E.Event.Rows.Remaining = tp(E.Event.Content, "", 4)
        E.Event.Rows.Next = tp(E.Event.Content, "", 5)
        E.Event.Rows.Progress = tp(E.Event.Content, "", 6)
        E.Event.Rows.Inventory = tp(E.Event.Content, "", 7)
        E.Event.Rows.World = tp(E.Event.Content, "", 8)
        Tp(E.Event.Content, "Refresh status Event", 9, function()
            E.Event.Update()
        end)
        E.Event.Rows.Odds = tp(E.Event.Content, "", 10)
        E.Event.Update = function()
            local I = E.Event.Read()
            local G = type(M.getLanguage) == "function" and M.getLanguage() or "EN"
            local p = E.Event.Format(I, G)
            p.Odds = (E.Event.Text("oddsTitle(", G) or "") .. ("): " .. tostring(p.Odds or ""):gsub("\n", "  •  "))
            for M, S in pairs(E.Event.Rows) do
                if S.Parent then
                    S:SetAttribute("CTGE_LocalizedText", true)
                    S.Text = p[M] or ""
                    S.Visible = S.Text ~= ""
                end
            end
            if E.Santa.Info.Parent then
                E.Santa.Info:SetAttribute("CTGE_LocalizedText", true)
                E.Santa.Info.Text = tostring(E.Santa.Status() or "")
            end
        end
        local _lzy_event_ok, _lzy_event_err = pcall(E.Event.Update)
        if not _lzy_event_ok then
            warn("[Lzy hub] Event update gagal: " .. tostring(_lzy_event_err))
        end
        Vp(M.LanguageChanged, function()
            task.defer(function()
                if k and M.isAlive() then
                    pcall(E.Event.Update)
                end
            end)
        end)
        local Pp = kp("Eggs & Pets", 3, M.Icons.Upgrades)
        M.createSection(Pp, "Eggs & Pets", 0)
        Dp(Pp, "Auto Feed", 1, "AutoFeed")
        hp(Pp, "Feed At (jumlah buah secured)", 2, "FeedAt", 1, 100)
        local yp = {
        }
        for S = 1, 4, 1 do
            local I = S
            local G = "Target Egg Incubator " .. I
            if wp[G] == nil then
                wp[G] = wp["Target Egg"] or "Sakura"
            end
            M.dropdownSingle(Pp, G, 2 + I, function()
                local S = {
                }
                for M, I in ipairs(K.Eggs) do
                    S[#S + 1] = {
                        key = I.Key,
                        label = I.Name,
                    }
                end
                return S
            end, function(M)
                yp[I] = M.key
            end, "Sakura", false)
        end
        local function ip(M)
            local slot = tonumber(M:GetAttribute("Slot"))
            return yp[slot] or wp["Target Egg Incubator " .. tostring(slot)] or wp["Target Egg"] or E.TargetEgg
        end
        local function Jp(M)
            return table.find(K.EggKeys, ip(M)) or 6
        end
        Dp(Pp, "Auto Take Egg (sudah mencapai target)", 7, "AutoTakeEgg")
        Dp(Pp, "Auto Place Eggs (maks. 4)", 8, "AutoPlaceEggs")
        Dp(Pp, "Auto Hatch egg siap", 9, "AutoHatch")
        Dp(Pp, "Auto Equip Best (setiap 1 menit)", 10, "AutoEquip")
        Dp(Pp, "Auto Take pet dari pen ke inventory", 11, "AutoTake")
        M.createSection(Pp, "Auto Sell", 1)
        Dp(Pp, "Auto Sell Pets", 1, "AutoSellPets")
        local Rp = {
        }
        M.dropdownMulti(Pp, "Rarity pet dijual", 2, function()
            local S = {
            }
            for M, I in ipairs(K.Tiers) do
                S[#S + 1] = {
                    key = I,
                    label = I,
                }
            end
            return S
        end, Rp, function()

        end, false)
        E.SellMaxValue = 0
        E.SellMaxGiant = 0
        hp(Pp, "Maksimum value jual (Cash)", 3, "SellMaxValue", 0, 1e+30)
        hp(Pp, "Maksimum Giant (%)", 4, "SellMaxGiant", 0, 100000)
        local ap = tp(Pp, "Pilih rarity dan batas value; semua filter harus cocok.", 5, 48)
        local MN = kp("Upgrade", 4, M.Icons.Upgrades)
        M.createSection(MN, "Auto Upgrade", 1)
        Dp(MN, "Auto Upgrade Incubator", 1, "UpgradeIncubator")
        Dp(MN, "Auto Upgrade Pen", 2, "UpgradePen")
        Dp(MN, "Auto Upgrade Training", 3, "UpgradeTraining")
        Dp(MN, "Auto Unlock Incubator", 4, "UnlockIncubator")
        local zN = tp(MN, "Upgrade: OFF", 4, 48)
        local XN = kp("Inventory", 4, M.Icons.Account)
        M.createSection(XN, "Ringkasan akun", 1)
        rp = tp(XN, "Memuat...", 1, 120)
        tp(XN, "Auto Sell tidak diaktifkan: menjual pet bersifat destruktif. Kelola penjualan melalui menu Sell asli game setelah memeriksa favorit/lock.", 2, 84)
        Tp(XN, "Buka Index asli game", 3, function()
            Bp("IndexMenu")
        end)
        local cN = kp("Shop and Rewards", 5, M.Icons.Config)
        local SN = require(o.EggGame.Mounts)
        local IN = require(o.Shared.Config)
        local GN, pN
        local function uN(M, S, I)
            local p = {
                "",
                "K",
                "M",
                "B",
                "T",
                "Qa",
                "Qi",
                "Sx",
                "Sp",
                "Oc",
                "No",
                "Dc",
            }
            local u, F = tonumber(I) or 0, 1
            while u >= 1000 and F < #p do
                u = u / 1000
                F = F + 1
            end
            local C = ((string.format("%.2f", u)):gsub("0+$", "")):gsub("%.$", "")
            return string.format("%s  •  %s  •  $%s%s", M, S or "Unknown", C, p[F])
        end
        M.createSection(cN, "Rewards", 1)
        Dp(cN, "Auto Claim All Rewards", 1, "AutoClaimRewards")
        local FN = tp(cN, "Rewards: OFF", 2, 48)
        M.createSection(cN, "Shop", 2)
        Dp(cN, "Auto Buy Mount", 1, "AutoBuyMount")
        M.dropdownSingle(cN, "Mount (Cash)", 2, function()
            local M = {
                {
                    key = "None",
                    label = "Pilih Mount",
                },
            }
            for S, I in ipairs(SN.List) do
                if I.Source == "Shop" and (type(I.Price) == "number" and (not I.Robux and not I.PassId)) then
                    M[#M + 1] = {
                        key = I.Key,
                        label = uN(I.DisplayName or I.Key, I.Tier, SN.shopPrice(I.Key)),
                    }
                end
            end
            return M
        end, function(M)
            GN = M.key
        end, "None", false)
        Dp(cN, "Auto Buy Trails", 3, "AutoBuyTrail")
        M.dropdownSingle(cN, "Trail (Cash)", 4, function()
            local S = {
                {
                    key = "None",
                    label = "Pilih Trail",
                },
            }
            for M, I in ipairs(IN.Trails) do
                if type(I.Price) == "number" and (I.Price >= 0 and (not I.Robux and (not I.PassId and not I.ProductId))) then
                    S[#S + 1] = {
                        key = I.Key,
                        label = uN(I.Name or I.Key, I.Tier, I.Price),
                    }
                end
            end
            return S
        end, function(M)
            pN = M.key
        end, "None", false)
        local CN = tp(cN, "Shop: OFF", 5, 48)
        E.MarketMaxPrice, E.MarketSessionBudget = 0, 0
        E.Market = G(K, {
            GetSetting = function(M)
                return E[M]
            end,
            Alive = function()
                return k and (M.isAlive() and Y.Parent == n)
            end,
            Clock = os.clock,
            ServerTime = function()
                return workspace:GetServerTimeNow()
            end,
            Balance = function()
                return Y:GetAttribute("TimePoints")
            end,
            Encode = function(M)
                return N:JSONEncode(M)
            end,
            Decode = function(M)
                return N:JSONDecode(M)
            end,
            Catalog = function(M, S)
                local G = {
                }
                if M ~= "Pet" then
                    return G
                end
                local p = IN.Holiday
                local u = p and p.Goblin
                if not u or type(u.Pets) ~= "table" then
                    return G
                end
                local F = require(o.Shared.MarketKey)
                for M, I in ipairs(u.Pets) do
                    if I.Tier == S and type(I.Species) == "string" then
                        for M, S in ipairs(K.Mutations) do
                            local p = F.item("Pet", I.Species, S.Name, 0)
                            if p then
                                G[#G + 1] = {
                                    Key = p,
                                    Name = I.Species,
                                    Tier = I.Tier,
                                    Mutation = S.Name,
                                    Giant = 0,
                                    Source = "Goblin Key",
                                }
                            end
                        end
                    end
                end
                return G
            end,
            Request = function(M, ...)
                local S = Z:FindFirstChild("Market")
                assert(S and S:IsA("RemoteFunction"), "Remote Market tidak tersedia")
                return S:InvokeServer(M, ...)
            end,
            Halt = function()
                if Q.AutoBuyMarket then
                    Q.AutoBuyMarket.Set(false)
                end
            end,
            Ledger = (function()
                local S = getgenv()
                local I = S.CTGE_MarketBudget
                if type(I) ~= "table" or I.Job ~= game.JobId or I.UserId ~= Y.UserId then
                    I = {
                        Job = game.JobId,
                        UserId = Y.UserId,
                        Spent = 0,
                        Bought = 0,
                        Attempts = {
                        },
                    }
                    S.CTGE_MarketBudget = I
                end
                return I
            end)(),
        })
        E.Market.Controls = {
        }
        M.createSection(cN, "Market", 3)
        Dp(cN, "Auto Buy Market (Poin)", 1, "AutoBuyMarket")
        M.dropdownSingle(cN, "Jenis item Market", 2, function()
            return {
                {
                    key = "Pet",
                    label = "Pet",
                },
                {
                    key = "Egg",
                    label = "Egg",
                },
                {
                    key = "Fruit",
                    label = "Fruit",
                },
            }
        end, function(M)
            if not E.Market.SetKind(M.key) then
                return 
            end
            if E.Market.Controls.Category then
                for M, S in ipairs(E.Market.CategoryOptions()) do
                    if S.key == E.Market.Category then
                        E.Market.Controls.Category.Set(S.key, S.label)
                        break
                    end
                end
                wp["Kategori Market"] = E.Market.Category
            end
        end, "Fruit", false)
        E.Market.Controls.Category = M.dropdownSingle(cN, "Kategori Market", 3, E.Market.CategoryOptions, function(M)
            if not E.Market.SetCategory(M.key) then
                return 
            end
        end, E.Market.Category, false)
        if type(wp["Item Market"]) == "string" then
            local M = wp["Item Market"]
            wp["Item Market"] = M ~= "None" and {
                [M] = true,
            } or {
            }
        end
        E.Market.Controls.Item = M.dropdownMulti(cN, "Item Market", 4, E.Market.ItemOptions, E.Market.Selected, function()
            E.Market.SetSelection(E.Market.Selected)
        end, false)
        hp(cN, "Maksimum harga per item (Poin)", 5, "MarketMaxPrice", 0, 1000000000000, nil, "0 - 1000000000000")
        hp(cN, "Batas belanja sesi (0 = tanpa batas)", 6, "MarketSessionBudget", 0, 1000000000000, nil, "0 - 1000000000000")
        Tp(cN, "Refresh daftar item Market", 7, E.Market.Refresh)
        E.Market.Info = tp(cN, "Market: OFF", 8, 48)
        local ON = kp("Visual / ESP", 6, M.Icons.FPS)
        local rN = {
        }
        M.createSection(ON, "ESP objek termuat", 1)
        M.dropdownMulti(ON, "Filter Rarity ESP", 0, function()
            local S = {
            }
            for M, I in ipairs(K.Tiers) do
                S[#S + 1] = {
                    key = I,
                    label = I,
                }
            end
            S[#S + 1] = {
                key = "Unknown",
                label = "Unknown (tanpa data rarity)",
            }
            return S
        end, rN, function()

        end, false)
        Dp(ON, "Tree ESP (buah, area, HP, mutasi)", 1, "TreeESP")
        Dp(ON, "Ground Fruit ESP", 2, "FruitESP")
        Dp(ON, "Egg ESP (pemilik & Ready)", 3, "EggESP")
        Dp(ON, "Player ESP", 4, "PlayerESP")
        Dp(ON, "Health Bar", 7, "TreeHealthBar")
        E.ESPMinGiant, E.ESPMinPrice = 0, 0
        hp(ON, "ESP Minimum Giant (%)", 5, "ESPMinGiant", 0, 100000)
        hp(ON, "ESP Minimum Harga (Cash)", 6, "ESPMinPrice", 0, 1e+30)
        tp(ON, "Maksimal 100 label, radius 1.200 studs. Hanya instance yang sudah direplikasi/termuat.", 5, 48)
        local nN = kp("Performance", 7, M.Icons.FPS)
        M.createSection(nN, "Pengaturan lokal yang dapat dipulihkan", 1)
        Dp(nN, "Low Graphics (atribut bawaan game)", 1, "LowGraphics")
        Dp(nN, "Matikan Global Shadows", 2, "NoShadows")
        Dp(nN, "Fullbright", 3, "Fullbright")
        tp(nN, "Tidak menghapus map/effect atau mematikan script game. Nilai sebelum hub dimuat dipulihkan saat ditutup.", 4, 60)
        local oN = kp("Settings", 8, M.Icons.Settings)
        M.createSection(oN, "Settings", 0)
        Dp(oN, "Stop on rollback", 1, "StopOnRollback")
        tp(oN, "Turns everything off if the server snaps you back", 2, 36)
        E.AntiIdle = F({
            Player = Y,
            Enabled = function()
                return E.AntiAFK == true
            end,
            Alive = function()
                return k and (M.isAlive() and Y.Parent == n)
            end,
            Updated = function(S)
                if not k or not M.isAlive() then
                    return 
                end
                M.ScreenGui:SetAttribute("RuntimeAntiAFK", S.Enabled and S.Ready)
                M.ScreenGui:SetAttribute("AntiAFKPulses", S.Pulses)
                M.ScreenGui:SetAttribute("AntiAFKLastPulse", S.LastSuccess)
                M.ScreenGui:SetAttribute("AntiAFKMethod", S.Method)
                M.ScreenGui:SetAttribute("AntiAFKLastError", S.LastError)
                if S.Enabled and (not S.Ready and (S.LastError ~= "" and (E.AntiIdle and os.clock() - (E.AntiIdle.LastWarning or -math.huge) >= 60))) then
                    E.AntiIdle.LastWarning = os.clock()
                    Yp("Anti-AFK: " .. S.LastError)
                    M.showToast("Anti-AFK: aktivitas belum terkonfirmasi. Periksa diagnostik.", 6)
                end
            end,
        })
        Dp(oN, "Anti-AFK", 3, "AntiAFK")
        M.createSection(oN, "Session", 1)
        Op = tp(oN, "Memuat statistik...", -2, 72)
        Cp = tp(oN, s, -1, 48)
        Tp(oN, "Stop semua otomatisasi", 1, vp)
        Tp(oN, "Unload hub", 2, function()
            M.destroyPanel()
        end)
        M.createSection(oN, "Simpan filter (opsional)", 2)
        local AN = "ctge_hub_filters.json"
        Tp(oN, "Save filter ke executor workspace", 1, function()
            assert(type(writefile) == "function", "writefile tidak tersedia")
            writefile(AN, N:JSONEncode({
                Zones = P,
                Priority = E.Priority,
                Mutation = E.Mutation,
            }))
            M.showToast("Filter tersimpan; toggle otomatisasi tidak disimpan")
        end)
        M.createSection(oN, "Diagnostik", 3)
        np = tp(oN, "Error terakhir: Tidak ada", 1, 96)
        if type(M.createUISettingsPage) == "function" then
            M.createUISettingsPage(Ep + 1)
        end
        local function NN(M, S)
            for I, G in ipairs({
                M,
                Y:FindFirstChildOfClass("Backpack"),
            }) do
                for I, G in ipairs(G:GetChildren()) do
                    if G:IsA("Tool") and A:HasTag(G, "EggGameAxe") then
                        if G.Parent ~= M then
                            S:EquipTool(G)
                        end
                        return G
                    end
                end
            end
        end
        local function VN(M)
            local I = {
            }
            for S, G in ipairs(A:GetTagged("FruitTree")) do
                if G:IsDescendantOf(workspace) and G:GetAttribute("State") == "Standing" then
                    local S = G:GetAttribute("Zone") or 0
                    local p = G:GetAttribute("Mutation") or "Normal"
                    local u = P[S] == true
                    u = u and bp(p, E.Mutation, G:GetAttribute("Giant"), E.ChopMinimumGiant)
                    local F = Kp(G)
                    local C = F and (M.Position - F).Magnitude or math.huge
                    if u and not (G == zp and os.clock() - (Xp or 0) < 30) then
                        local M = C
                        if E.Priority == "Lowest Health" then
                            M = (G:GetAttribute("Health") or math.huge) + C * 0.0001
                        elseif E.Priority == "Highest Zone" then
                            M = -S * 10000 + C
                        end
                        local p = I[S]
                        if not p or M < p.score then
                            I[S] = {
                                model = G,
                                score = M,
                                point = F,
                            }
                        end
                    end
                end
            end
            local G = {
            }
            for M, z in pairs(P) do
                if z then
                    G[#G + 1] = M
                end
            end
            table.sort(G)
            local p = table.find(G, Sp) or 0
            for M = 1, #G, 1 do
                local S = G[((p + M) - 1) % #G + 1]
                local u = I[S]
                if u then
                    Sp = S
                    return u.model, u.point
                end
            end
        end
        local function YN(M)
            local I = workspace.Lobby:FindFirstChild("ForestCurtain")
            if not I then
                return nil
            end
            local G = (I:GetPivot()).Position
            local p = Vector3.new(G.X, 0, G.Z)
            if p.Magnitude < 1 then
                return nil
            end
            local u = -p.Unit
            local F = Vector3.new(-u.Z, 0, u.X)
            return (p + F * math.clamp((M.Position - p):Dot(F), -45, 45)) + u * 12
        end
        local function ZN()
            y()
            if S.IsWaitingForChop() then
                jp()
                return 
            end
            if S.IsBusy() then
                return 
            end
            if b then
                return 
            end
            local p, u, F = mp()
            if not p or u.SeatPart or Y:GetAttribute("TutorialStep") ~= nil then
                jp()
                return 
            end
            if Y:GetAttribute("CarriedFruit") ~= nil then
                if E.AutoReturn then
                    local M = YN(F)
                    if M then
                        I.Go(M, u, F)
                        t = true
                        s = "Membawa buah: jalan kembali melewati curtain"
                    end
                else
                    jp()
                end
                return 
            end
            if not E.AutoChop then
                jp()
                return 
            end
            if os.clock() < cp.NextAt then
                s = cp.Text("retry", math.ceil(cp.NextAt - os.clock()))
                op.Text = s
                return 
            end
            if not next(P) then
                s = "Pilih minimal satu zona untuk Auto Chop"
                return 
            end
            local C, O
            if L and (L:IsDescendantOf(workspace) and (L:GetAttribute("State") == "Standing" and P[L:GetAttribute("Zone")])) then
                C, O = L, Kp(L)
            else
                C, O = VN(F)
            end
            L = C
            Fp.Adornee = C
            Fp.Enabled = C ~= nil
            if not C then
                s = "Memuat pohon di zona pilihan..."
                local M = {
                }
                for z, X in pairs(P) do
                    if X then
                        M[#M + 1] = z
                    end
                end
                table.sort(M)
                Mp = Mp % #M + 1
                local S = M[Mp]
                local I = workspace.Lobby.TreeZones:FindFirstChild("Zone" .. S)
                local p = I and I:FindFirstChild("Ground")
                local u = workspace:FindFirstChild("ForceGates")
                local F = u and u:FindFirstChild("ForceGate" .. S)
                local C = p and p.Position or F and F.Position
                if not C then
                    local M = {
                    }
                    for S, I in ipairs(workspace.Lobby.TreeZones:GetChildren()) do
                        local G = tonumber(I:GetAttribute("Zone"))
                        local p = I:FindFirstChild("Ground")
                        if G and (G >= 2 and (p and p:IsA("BasePart"))) then
                            M[#M + 1] = {
                                id = G,
                                p = p.Position,
                            }
                        end
                    end
                    table.sort(M, function(M, S)
                        return M.id < S.id
                    end)
                    if #M >= 2 then
                        local I, p = M[1], M[2]
                        C = I.p + ((p.p - I.p) / (p.id - I.id)) * (S - I.id)
                    end
                end
                if C then
                    s = "Memuat pohon zona " .. (S .. "...")
                    op.Text = s
                    local M = false
                    task.spawn(function()
                        pcall(function()
                            Y:RequestStreamAroundAsync(C, 2)
                        end)
                        M = true
                    end)
                    local I = os.clock() + 2
                    while k and (E.AutoChop and (not M and os.clock() < I)) do
                        task.wait(0.05)
                    end
                else
                    s = "Koordinat zona " .. (S .. " belum tersedia; dekati area untuk memuat map")
                    op.Text = s
                end
                return 
            end
            local r = Vector3.new(O.X - F.Position.X, 0, O.Z - F.Position.Z)
            local n = ((m.Reach or 12) + (C:GetAttribute("TrunkRadius") or 2)) - 1
            op.Text = string.format("Target: %s | Area %s | HP %s", C:GetAttribute("Fruit") or C.Name, tostring(C:GetAttribute("Zone")), tostring(C:GetAttribute("Health")))
            if r.Magnitude > n then
                if I.InTreeZone() or cp.WalkOnly then
                    local S = O - r.Unit * math.max(5, n - 3)
                    I.Go(S, u, F)
                    t = true
                    s = cp.Text("walk", C.Name)
                    if cp.WalkOnly then
                        M.ScreenGui:SetAttribute("ChopStage", "Recovering")
                    end
                    return 
                end
                local S = R
                local o = O - r.Unit * math.max(5, n - 3)
                local function A()
                    return k and (M.isAlive() and (E.AutoChop and S == R))
                end
                a = true
                local N = false
                local V, Z = pcall(function()
                    jp()
                    local G = RaycastParams.new()
                    G.FilterType = Enum.RaycastFilterType.Exclude
                    local O = {
                        p,
                        C,
                    }
                    if workspace:FindFirstChild("GroundFruits") then
                        O[#O + 1] = workspace.GroundFruits
                    end
                    G.FilterDescendantsInstances = O
                    G.RespectCanCollide = true
                    local r = workspace:Raycast(o + Vector3.new(0, 35, 0), Vector3.new(0, -100, 0), G)
                    assert(r, "Lantai pohon belum termuat")
                    local n = r.Position
                    assert(C.Parent and C:GetAttribute("State") == "Standing", "Pohon target sudah hilang/tumbang")
                    s = "Auto Chop: " .. (I.GetTravelMethod() .. (" menuju " .. C.Name))
                    N = true
                    I.Depart(o, A, C.Name)
                    p, u, F = mp()
                    assert(p and F, "Karakter belum siap setelah berangkat")
                    if not A() then
                        return 
                    end
                    assert(Y.Character == p and u.Health > 0, "Karakter berubah sebelum teleport")
                    local V = n + Vector3.new(0, (u.HipHeight + F.Size.Y / 2) + 0.4, 0)
                    M.ScreenGui:SetAttribute("ChopStage", "Teleported")
                    F.AssemblyLinearVelocity = Vector3.zero
                    F.AssemblyAngularVelocity = Vector3.zero
                    task.wait(0.8)
                    if not A() then
                        return 
                    end
                    assert((F.Position - V).Magnitude < 8, "Teleport Auto Chop terkoreksi; tidak memakai fallback Glide")
                    L = C
                end)
                a = false
                if not V and A() then
                    zp, Xp = C, os.clock()
                    L = nil
                    jp()
                    Yp(Z)
                    if E.StopOnRollback and ((tostring(Z)):lower()):find("koreksi", 1, true) then
                        s = tostring(Z)
                        vp()
                        return 
                    end
                    cp.Failures = math.min(cp.Failures + 1, 4)
                    local S = math.min(30, 5 * 2 ^ (cp.Failures - 1))
                    cp.NextAt = os.clock() + S
                    cp.WalkOnly = cp.WalkOnly or N
                    M.ScreenGui:SetAttribute("ChopStage", "Retrying")
                    M.ScreenGui:SetAttribute("ChopRetryAt", cp.NextAt)
                    M.ScreenGui:SetAttribute("ChopRetryReason", tostring(Z))
                    s = cp.Text("retry", S)
                    op.Text = s
                    M.showToast(s, 5)
                end
                return 
            end
            jp()
            local o = NN(p, u)
            if not o then
                s = "Axe tidak tersedia"
                return 
            end
            u.AutoRotate = true
            o:Activate()
            cp.NextAt, cp.Failures, cp.WalkOnly = 0, 0, false
            M.ScreenGui:SetAttribute("ChopRetryAt", nil)
            M.ScreenGui:SetAttribute("ChopRetryReason", nil)
            M.ScreenGui:SetAttribute("ChopStage", "Chopping")
            l.chops = l.chops + 1
            s = "Chop " .. C.Name
        end
        local function mN()
            if a then
                return 
            end
            if S.IsBusy() then
                return 
            end
            if b then
                return 
            end
            if not E.AutoCollect or Y:GetAttribute("CarriedFruit") ~= nil then
                return 
            end
            local p, u, F = mp()
            local C = workspace:FindFirstChild("GroundFruits")
            if not F or not C then
                return 
            end
            for S, G in ipairs(C:GetDescendants()) do
                if G:IsA("ProximityPrompt") and G.Enabled then
                    local S = Kp(G.Parent)
                    if S and (S - F.Position).Magnitude <= math.min(E.CollectRange, G.MaxActivationDistance) then
                        if os.clock() - (e[G] or -math.huge) >= 3 then
                            e[G] = os.clock()
                            jp()
                            I.HoldPrompt(G, function()
                                return k and (M.isAlive() and E.AutoCollect)
                            end)
                            l.collects = l.collects + 1
                            return 
                        end
                    end
                end
            end
        end
        local function KN()
            if E.AutoEquip then
                Zp("EquipBestPets", 60)
            end
            if E.Santa and E.Santa.Busy then
                return 
            end
            if a then
                return 
            end
            if S.IsBusy() then
                return 
            end
            if E.AutoHatch then
                for M, S in ipairs(gp("PenEggs")) do
                    if S.Id and (tonumber(S.ReadyAt) and S.ReadyAt <= workspace:GetServerTimeNow()) then
                        local M = "egg:" .. tostring(S.Id)
                        if os.clock() - (e[M] or -math.huge) > 15 then
                            if Zp("HatchEgg", 2, S.Id) then
                                e[M] = os.clock()
                                l.hatches = l.hatches + 1
                            end
                            break
                        end
                    end
                end
            end
            if E.AutoTake then
                for M, S in ipairs(gp("PenPets")) do
                    if S.Id then
                        local M = "pet:" .. tostring(S.Id)
                        if os.clock() - (e[M] or -math.huge) > 15 and Zp("TakePet", 2, S.Id) then
                            e[M] = os.clock()
                            break
                        end
                    end
                end
            end
        end
        local function dN()
            for M, S in ipairs(workspace.Plots:GetChildren()) do
                if S:GetAttribute("OwnerUserId") == Y.UserId then
                    return S
                end
            end
        end
        local function gN(M)
            local I = {
            }
            local G = {
                Y:FindFirstChildOfClass("Backpack"),
                Y.Character,
            }
            for S, G in pairs(G) do
                for S, G in ipairs(G:GetChildren()) do
                    if G:IsA("Tool") and G:GetAttribute(M) ~= nil then
                        I[#I + 1] = G
                    end
                end
            end
            return I
        end
        S.ShouldPause = function()
            if k then
                local S = E.AutoPlaceEggs and (#gp("PenEggs") < (K.PenEggsMax or 4) and #gN("EggTier") > 0)
                if not S and E.AutoTakeEgg then
                    local I = dN()
                    local G = I and I:FindFirstChild("Incubators")
                    if G then
                        for M, I in ipairs(G:GetChildren()) do
                            local G = table.find(K.EggKeys, I:GetAttribute("EggTier")) or 0
                            if I:GetAttribute("Locked") ~= true and (I:GetAttribute("EggInside") and (I:GetAttribute("Slot") and G >= Jp(I))) then
                                S = true
                                break
                            end
                        end
                    end
                end
                if S then
                    J = true
                    return true
                end
            end
            if not k or not E.AutoFeed then
                U, J = false, false
                return false
            end
            local S = 0
            for M, I in ipairs(gN("Fruit")) do
                if I:GetAttribute("Secured") == true then
                    S = S + 1
                end
            end
            if S == 0 then
                U, J = false, false
                return false
            end
            local I = dN()
            local G = I and I:FindFirstChild("Incubators")
            local p = false
            if G then
                for M, S in ipairs(G:GetChildren()) do
                    local I = table.find(K.EggKeys, S:GetAttribute("EggTier")) or 0
                    if S:GetAttribute("Slot") and (S:GetAttribute("Locked") ~= true and I < Jp(S)) then
                        p = true
                        break
                    end
                end
            end
            if not p then
                U, J = false, false
                return false
            end
            if S >= E.FeedAt then
                U = true
            end
            J = U
            return J
        end
        S.OnResume = function()
            I.Stop()
            t = false
            J = false
        end
        local function EN(M, S, G)
            t = true
            I.Go(M, S, G)
            return true
        end
        local function kN(M, S, I)
            return ((M - S.Position) * Vector3.new(1, 0, 1)).Magnitude <= I
        end
        local tN = setmetatable({
        }, {
            __mode = "k",
        })
        local LN = 0
        local function sN(G)
            if I.BaseReady(G) then
                return true
            end
            if os.clock() < LN then
                return false
            end
            local function u()
                return k and (M.isAlive() and ((E.AutoFeed or E.AutoTakeEgg or E.AutoPlaceEggs or E.AutoTrain or E.TrainIdle or S.IsSearching()) and not S.IsBusy()))
            end
            jp()
            s = "Jalan Safe Zone -> Travel Base -> tujuan"
            Ip = true
            local F, C = pcall(I.TravelBase, G, u)
            Ip = false
            if not F then
                LN = os.clock() + 15
                s = tostring(C)
                Yp(C)
                M.showToast(s, 5)
            end
            return false
        end
        local function HN(M, S, I, G)
            local u = math.max(1, M.MaxActivationDistance - 1)
            local F = (S - I.Position) * Vector3.new(1, 0, 1)
            local C = F.Magnitude > 0.1 and S - F.Unit * math.max(2, u - 2) or S
            if not sN(C) then
                return false
            end
            if (I.Position - S).Magnitude <= u then
                return true
            end
            local O = (S - I.Position) * Vector3.new(1, 0, 1)
            if O.Magnitude > 0.1 then
                EN(S - O.Unit * math.max(2, u - 2), G, I)
            end
            return false
        end
        local function QN(M, S, I, G)
            local u = math.max(1, M.MaxActivationDistance - 1)
            if (I.Position - S).Magnitude <= u then
                return true
            end
            local F = tN[M]
            if not F or os.clock() - F.at > 8 then
                local G = game:GetService("PathfindingService")
                local C = {
                }
                local O = math.max(1, u - 2)
                local r = RaycastParams.new()
                r.FilterType = Enum.RaycastFilterType.Exclude
                r.FilterDescendantsInstances = {
                    Y.Character,
                }
                r.RespectCanCollide = true
                for M = 0, 11, 1 do
                    local G = (M * math.pi) / 6
                    local p = S + Vector3.new(math.cos(G) * O, 0, math.sin(G) * O)
                    local u = workspace:Raycast(p + Vector3.new(0, 8, 0), Vector3.new(0, -24, 0), r)
                    if u then
                        p = u.Position
                        C[#C + 1] = {
                            point = p,
                            distance = (p - I.Position).Magnitude,
                        }
                    end
                end
                table.sort(C, function(M, S)
                    return M.distance < S.distance
                end)
                for S, p in ipairs(C) do
                    local u = G:CreatePath({
                        AgentRadius = 2.5,
                        AgentHeight = 5,
                        AgentCanJump = true,
                    })
                    local C = pcall(function()
                        u:ComputeAsync(I.Position, p.point)
                    end)
                    if C and u.Status == Enum.PathStatus.Success then
                        F = {
                            point = p.point,
                            at = os.clock(),
                        }
                        tN[M] = F
                        break
                    end
                end
            end
            if F then
                EN(F.point, G, I)
            else
                s = "Tidak ada titik interaksi bebas; pindahkan karakter sedikit"
                jp()
            end
            return false
        end
        local function wN(S)
            if not S or not S.Enabled then
                return false
            end
            if os.clock() - (e[S] or -math.huge) < math.max(2, S.HoldDuration + 1) then
                return false
            end
            e[S] = os.clock()
            I.HoldPrompt(S, function()
                return k and (M.isAlive() and (E.AutoFeed or E.AutoTakeEgg or E.AutoPlaceEggs or E.AutoFruitRun))
            end, true)
            return true
        end
        local function eN(M, S)
            local G = workspace:FindFirstChild("GroundFruits")
            local p, u, F
            if not G then
                return 
            end
            for I, C in ipairs(G:GetDescendants()) do
                if C:IsA("ProximityPrompt") and C.Enabled then
                    local I = Kp(C.Parent)
                    if I then
                        local O = (I - M.Position).Magnitude
                        local r = 0
                        local n = C.Parent
                        while n and n ~= G do
                            r = n:GetAttribute("Zone") or r
                            n = n.Parent
                        end
                        local o = m.Zones[r]
                        local A = not o or (tonumber(Y:GetAttribute("Force")) or 0) >= m.recommendedForce(o)
                        if A and (O <= (S and E.CollectRange or E.Range) and (not F or O < F)) then
                            p, u, F = C, I, O
                        end
                    end
                end
            end
            return p, u
        end
        local function lN(M, S, I)
            local p = M.Base and M.Base:FindFirstChild("Training")
            p = p and p:FindFirstChild("TrainingSpot")
            if not p then
                s = "TrainingSpot belum termuat"
                return 
            end
            if not sN(p.Position) then
                return 
            end
            s = "Training di log sendiri"
            if not kN(p.Position, I, 1.5) then
                EN(p.Position, S, I)
            else
                jp()
            end
        end
        local function WN()
            b = nil
            if E.Santa and (E.Santa.Busy or E.Santa.Wants()) then
                b = "Santa event"
                E.Santa.Step()
                s = E.Santa.Status()
                return 
            end
            if Y:GetAttribute("CarriedGift") ~= nil then
                b = "carry gift"
                return 
            end
            if S.IsWaitingForChop() then
                b = "collector handoff"
                jp()
                return 
            end
            if S.IsBusy() then
                b = "collector"
                return 
            end
            if E.AutoChop and not J then
                -- Refresh Feed/Take/Place pause state even when the
                -- collector loop is not running to call ShouldPause.
                if E.AutoFeed or E.AutoTakeEgg or E.AutoPlaceEggs then
                    pcall(S.ShouldPause)
                end
                if not J then
                    return 
                end
            end
            local G, p, u = mp()
            if not G then
                return 
            end
            local F = E.AutoFruitRun or E.AutoTrain or E.TrainIdle or E.AutoFeed or E.AutoTakeEgg or E.AutoPlaceEggs or S.IsSearching()
            if not F then
                return 
            end
            b = "cycle"
            if p.SeatPart then
                s = "Turun dari mount untuk otomatisasi"
                jp()
                return 
            end
            if Y:GetAttribute("TutorialStep") ~= nil then
                s = "Tutorial masih aktif; selesaikan panduan asli dahulu"
                jp()
                return 
            end
            local C = dN()
            if not C then
                s = "Plot sendiri belum tersedia"
                return 
            end
            if Y:GetAttribute("CarriedFruit") ~= nil then
                s = "Fruit Run: membawa buah keluar hutan"
                local S = YN(u)
                if S then
                    EN(S, p, u)
                end
                return 
            end
            local O = C:FindFirstChild("Incubators")
            local r = {
            }
            for M, S in ipairs(gN("Fruit")) do
                if S:GetAttribute("Secured") == true then
                    r[#r + 1] = S
                end
            end
            if O and E.AutoTakeEgg then
                for M, S in ipairs(O:GetChildren()) do
                    local I = table.find(K.EggKeys, S:GetAttribute("EggTier")) or 0
                    if S:GetAttribute("Slot") and (S:GetAttribute("Locked") ~= true and (S:GetAttribute("EggInside") and I >= Jp(S))) then
                        local M = S:FindFirstChild("EggPrompt", true)
                        local I = M and Kp(M.Parent)
                        if I then
                            s = "Mengambil egg target: " .. S.Name
                            if HN(M, I, u, p) then
                                p:UnequipTools()
                                jp()
                                wN(M)
                            end
                            return 
                        end
                    end
                end
            end
            if E.AutoPlaceEggs and #gp("PenEggs") < (K.PenEggsMax or 4) then
                local S = gN("EggTier")
                table.sort(S, function(M, S)
                    return (table.find(K.EggKeys, M:GetAttribute("EggTier")) or 0) > (table.find(K.EggKeys, S:GetAttribute("EggTier")) or 0)
                end)
                local I = S[1]
                local G = d.frameOf(C)
                if I and G then
                    local S = g.penSpot(G)
                    if not sN(S) then
                        return 
                    end
                    s = "Menaruh egg terbaik di pen (satu per giliran)"
                    if not kN(S, u, 3) then
                        EN(S, p, u)
                    elseif os.clock() - (e.placeEgg or -math.huge) > 5 then
                        jp()
                        p:EquipTool(I)
                        I:Activate()
                        e.placeEgg = os.clock()
                    end
                    return 
                end
            end
            if E.AutoFeed and #r >= E.FeedAt then
                U = true
            end
            if #r == 0 or not E.AutoFeed then
                U = false
            end
            if E.AutoFeed and (U and (#r > 0 and O)) then
                for M, S in ipairs(O:GetChildren()) do
                    local I = table.find(K.EggKeys, S:GetAttribute("EggTier")) or 0
                    if S:GetAttribute("Slot") and (S:GetAttribute("Locked") ~= true and I < Jp(S)) then
                        local M = S:FindFirstChild("EggPrompt", true)
                        local I = M and Kp(M.Parent)
                        if I then
                            s = "Feed " .. (S.Name .. (" menuju " .. ip(S)))
                            if HN(M, I, u, p) then
                                jp()
                                p:EquipTool(r[1])
                                wN(M)
                            end
                            return 
                        end
                    end
                end
            end
            if E.AutoTrain then
                lN(C, p, u)
                return 
            end
            if E.AutoFruitRun then
                local S = g.curtainClosesIn()
                local F = d.isPvP(u.Position)
                if g.curtainClosed() or S <= E.LeaveBefore then
                    B = nil
                    if F then
                        local S = YN(u)
                        s = "Keluar sebelum curtain menutup"
                        if S then
                            EN(S, p, u)
                        end
                    elseif E.TrainIdle then
                        lN(C, p, u)
                    else
                        s = "Menunggu curtain terbuka"
                        jp()
                    end
                    return 
                end
                if not F and (not I.InTreeZone() and ((u.Position - Vector3.new(82.6, u.Position.Y, 0)) * Vector3.new(1, 0, 1)).Magnitude > 6) then
                    jp()
                    s = "Travel Farm (Trees)"
                    Zp("Travel", 8, "Trees")
                    return 
                end
                local O, r = eN(u, not E.AutoCollect)
                if O and (E.AutoCollect or f) then
                    s = "Fruit Run: mengambil buah jatuh"
                    if not kN(r, u, math.min(O.MaxActivationDistance, 7)) then
                        EN(r, p, u)
                    else
                        jp()
                        wN(O)
                    end
                    return 
                end
                if f and os.clock() < f then
                    s = "Menunggu buah pohon jatuh"
                    jp()
                    return 
                end
                f = nil
                local n = tonumber(Y:GetAttribute("Force")) or 0
                local o, N, V
                for M, S in ipairs(A:GetTagged("FruitTree")) do
                    local I = S:GetAttribute("Zone") or 1
                    local G = S:GetAttribute("Health") or math.huge
                    local p = m.Zones[I]
                    local F = S:IsDescendantOf(workspace) and Kp(S)
                    local C = F and (F - u.Position).Magnitude or math.huge
                    local O = S:GetAttribute("Mutation") or "Normal"
                    local r = (E.Zone == 0 or E.Zone == I) and (E.Mutation == "All" or E.Mutation == "Normal" and O == "Normal" or E.Mutation == "Mutated" and O ~= "Normal")
                    if F and (r and (S:GetAttribute("State") == "Standing" and (C <= E.Range and (n > 0 and (G / n <= E.MaxHits and (not p or n >= m.recommendedForce(p))))))) then
                        local M = ((I * 10000 + (O ~= "Normal" and 1000000 or 0)) + (tonumber(S:GetAttribute("Giant")) or 0) * 1000) - C
                        if not V or M > V then
                            o, N, V = S, F, M
                        end
                    end
                end
                B = o
                if o then
                    s = "Fruit Run: " .. (o.Name .. (" (zone " .. (tostring(o:GetAttribute("Zone")) .. ")")))
                    op.Text = s
                    local S = (N - u.Position) * Vector3.new(1, 0, 1)
                    local I = ((m.Reach or 12) + (o:GetAttribute("TrunkRadius") or 2)) - 2
                    if S.Magnitude > I then
                        EN(N - S.Unit * math.max(4, I - 2), p, u)
                    else
                        jp()
                        local S = NN(G, p)
                        if S then
                            p.AutoRotate = true
                            S:Activate()
                            l.chops = l.chops + 1
                        end
                    end
                    return 
                end
            end
            if E.TrainIdle then
                lN(C, p, u)
            else
                s = "Idle: tidak ada tugas yang memenuhi syarat"
                jp()
            end
        end
        local DN, hN = {
        }, {
        }
        local function jN(M)
            M = tonumber(M)
            if not M then
                return "Unknown"
            end
            local I = n:GetPlayerByUserId(M)
            if I then
                return I.DisplayName
            end
            if DN[M] then
                return DN[M]
            end
            if not hN[M] then
                hN[M] = true
                task.spawn(function()
                    local S, I = pcall(function()
                        return n:GetNameFromUserIdAsync(M)
                    end)
                    DN[M] = S and I or "Unknown"
                    hN[M] = nil
                end)
            end
            return "Loading..."
        end
        local vN = {
        }
        local TN, BN, fN = nil, 0, 0
        local UN = setmetatable({
        }, {
            __mode = "k",
        })
        local function bN(M)
            local I = vN[M]
            if not I then
                return 
            end
            for M, z in ipairs(I.connections) do
                z:Disconnect()
            end
            if I.tween then
                I.tween:Cancel()
            end
            I.gui:Destroy()
            if I.groundPanel then
                I.groundPanel:Destroy()
            end
            vN[M] = nil
        end
        local function qN(M)
            local I, G = {
            }, 0
            local p = Y.Character
            if p then
                for M, S in ipairs(p:GetChildren()) do
                    if S:IsA("Tool") and (A:HasTag(S, "EggGameAxe") and not UN[S]) then
                        UN[S] = true
                        Vp(S.Activated, function()
                            fN = os.clock()
                        end)
                    end
                end
            end
            if E.TreeHealthBar and M then
                for S, u in ipairs(A:GetTagged("FruitTree")) do
                    local F = u:IsDescendantOf(workspace) and dp(u)
                    if F and (u:GetAttribute("State") == "Standing" and ((M.Position - F.Position).Magnitude <= 250 and G < 60)) then
                        I[u], G = true, G + 1
                        if not vN[u] then
                            local S = Instance.new("BillboardGui")
                            S.Name = "CTGE_TreeHealth"
                            S.Size = UDim2.fromOffset(180, 65)
                            S.StudsOffsetWorldSpace = Vector3.new(0, 2.6, 0)
                            S.AlwaysOnTop = false
                            S.MaxDistance = 90
                            S.Adornee = p and p:FindFirstChild("Head") or M
                            S.Enabled = false
                            S.Parent = pp
                            local I = Instance.new("Frame")
                            I.Size = UDim2.fromScale(1, 1)
                            I.AnchorPoint = Vector2.new(0.5, 0.5)
                            I.Position = UDim2.fromScale(0.5, 0.5)
                            I.BackgroundColor3 = Color3.fromRGB(19, 20, 26)
                            I.BackgroundTransparency = 0.1
                            I.BorderSizePixel = 0
                            I.Parent = S
                            local G = Instance.new("UICorner", I)
                            G.CornerRadius = UDim.new(0, 7)
                            local C = Instance.new("UIStroke", I)
                            C.Color = Color3.fromRGB(65, 68, 80)
                            C.Transparency = 0.3
                            local O = Instance.new("TextLabel", I)
                            local r = Instance.new("TextLabel", I)
                            r.BackgroundTransparency = 1
                            r.Position = UDim2.fromOffset(10, 5)
                            r.Size = UDim2.new(1, -20, 0, 18)
                            r.Font = Enum.Font.BuilderSansBold
                            r.TextColor3 = Color3.new(1, 1, 1)
                            r.TextSize = 13
                            r.TextTruncate = Enum.TextTruncate.AtEnd
                            r.Text = tostring(u:GetAttribute("Fruit") or u.Name) .. " Tree"
                            O.BackgroundTransparency = 1
                            O.Position = UDim2.fromOffset(10, 26)
                            O.Size = UDim2.new(1, -20, 0, 16)
                            O.Font = Enum.Font.BuilderSansBold
                            O.TextSize = 11
                            O.TextColor3 = Color3.new(1, 1, 1)
                            O.TextTruncate = Enum.TextTruncate.AtEnd
                            local n = Instance.new("Frame", I)
                            n.Position = UDim2.fromOffset(10, 49)
                            n.Size = UDim2.new(1, -20, 0, 8)
                            n.BackgroundColor3 = Color3.fromRGB(42, 44, 53)
                            n.BorderSizePixel = 0
                            do local _lzy_fix = (Instance.new("UICorner", n)) _lzy_fix.CornerRadius = UDim.new(1, 0) end
                            local o = Instance.new("Frame", n)
                            o.Size = UDim2.fromScale(1, 1)
                            o.BorderSizePixel = 0
                            do local _lzy_fix = (Instance.new("UICorner", o)) _lzy_fix.CornerRadius = UDim.new(1, 0) end
                            local A = {
                                gui = S,
                                connections = {
                                },
                            }
                            vN[u] = A
                            local N = tonumber(u:GetAttribute("Health")) or 0
                            local function V()
                                local I = math.max(0, tonumber(u:GetAttribute("Health")) or 0)
                                local G, p, C = mp()
                                if I < N and (C and (os.clock() - fN < 2 and (C.Position - F.Position).Magnitude <= ((m.Reach or 12) + (tonumber(u:GetAttribute("TrunkRadius")) or 2)) + 3)) then
                                    TN, BN = u, os.clock() + 4
                                    for M, S in pairs(vN) do
                                        S.gui.Enabled = M == u
                                    end
                                end
                                N = I
                                local r = math.max(1, tonumber(u:GetAttribute("MaxHealth")) or I)
                                local n = math.clamp(I / r, 0, 1)
                                O.Text = string.format("HP %s / %s", K.formatCash(I), K.formatCash(r))
                                if A.tween then
                                    A.tween:Cancel()
                                end
                                A.tween = (game:GetService("TweenService")):Create(o, TweenInfo.new(0.15), {
                                    Size = UDim2.fromScale(n, 1),
                                    BackgroundColor3 = (Color3.fromRGB(235, 75, 85)):Lerp(Color3.fromRGB(75, 215, 145), n),
                                })
                                A.tween:Play()
                                S.Enabled = E.TreeHealthBar and (TN == u and os.clock() < BN)
                            end
                            for M, S in ipairs({
                                "Health",
                                "MaxHealth",
                                "State",
                            }) do
                                A.connections[#A.connections + 1] = (u:GetAttributeChangedSignal(S)):Connect(V)
                            end
                            V()
                        end
                        local S = vN[u]
                        S.gui.Adornee = p and p:FindFirstChild("Head") or M
                        S.gui.Enabled = TN == u and os.clock() < BN
                    end
                end
            end
            for M in pairs(vN) do
                if not I[M] then
                    bN(M)
                end
            end
        end
        Vp(M.ScreenGui.Destroying, function()
            for M in pairs(vN) do
                bN(M)
            end
        end)
        local function xN()
            local S, I, G = mp()
            qN(G)
            local p, u = {
            }, 0
            local function F(M, S, I)
                if not G or u >= 100 or not M:IsDescendantOf(workspace) then
                    return 
                end
                local C = tonumber(M:GetAttribute("Giant"))
                local O = tonumber(M:GetAttribute("Price"))
                local r = n:GetPlayerFromCharacter(M) ~= nil
                if not r then
                    if (E.ESPMinGiant or 0) > 0 and (not C or C < E.ESPMinGiant) then
                        return 
                    end
                    if (E.ESPMinPrice or 0) > 0 and (not O or O < E.ESPMinPrice) then
                        return 
                    end
                end
                if next(rN) and not n:GetPlayerFromCharacter(M) then
                    local S = M:GetAttribute("Rarity") or M:GetAttribute("PetTier") or M:GetAttribute("Tier")
                    if not S then
                        local I = tonumber(M:GetAttribute("Zone"))
                        local G = I and m.Zones[I]
                        if G then
                            S = G.Rarity or G.Tier
                        end
                    end
                    if not rN[S or "Unknown"] then
                        return 
                    end
                end
                local o = dp(M)
                if not o or (G.Position - o.Position).Magnitude > 1200 then
                    return 
                end
                p[M] = true
                u = u + 1
                local A = up[M]
                if not A then
                    A = Instance.new("BillboardGui")
                    A.Name = "CTGE_Label"
                    A.Size = UDim2.fromOffset(155, 55)
                    A.AlwaysOnTop = true
                    A.MaxDistance = 1200
                    A.StudsOffsetWorldSpace = Vector3.new(0, 6, 0)
                    A.Parent = pp
                    local S = Instance.new("Frame")
                    S.Name = "Card"
                    S.Size = UDim2.fromScale(1, 1)
                    S.BackgroundColor3 = Color3.fromRGB(19, 20, 26)
                    S.BackgroundTransparency = 0.12
                    S.BorderSizePixel = 0
                    S.Parent = A
                    local I = Instance.new("UICorner")
                    I.CornerRadius = UDim.new(0, 6)
                    I.Parent = S
                    local G = Instance.new("UIStroke")
                    G.Color = Color3.fromRGB(75, 77, 90)
                    G.Transparency = 0.35
                    G.Thickness = 1
                    G.Parent = S
                    for M, I in ipairs({
                        "Title",
                        "Details",
                    }) do
                        local G = Instance.new("TextLabel")
                        G.Name = I
                        G.Size = UDim2.new(1, -14, 0, I == "Title" and 15 or 30)
                        G.Position = UDim2.fromOffset(7, I == "Title" and 5 or 22)
                        G.BackgroundTransparency = 1
                        G.TextColor3 = Color3.new(1, 1, 1)
                        G.TextSize = I == "Title" and 11 or 10
                        G.Font = I == "Title" and Enum.Font.BuilderSansBold or Enum.Font.BuilderSans
                        G.TextXAlignment = Enum.TextXAlignment.Left
                        G.TextYAlignment = Enum.TextYAlignment.Top
                        G.TextWrapped = true
                        G.TextTruncate = Enum.TextTruncate.AtEnd
                        G.AutoLocalize = false
                        G.Parent = S
                    end
                    up[M] = A
                end
                A.Adornee = o
                if r then
                    local S = n:GetPlayerFromCharacter(M)
                    A.Size = UDim2.fromOffset(126, 85)
                    A.Card.Title.Visible = true
                    A.Card.Title.Position = UDim2.fromOffset(7, 46)
                    A.Card.Title.TextXAlignment = Enum.TextXAlignment.Center
                    A.Card.Title.Text = S.DisplayName
                    A.Card.Details.Visible = false
                    local I = A.Card:FindFirstChild("Avatar")
                    if not I then
                        I = Instance.new("ImageLabel")
                        I.Name = "Avatar"
                        I.Size = UDim2.fromOffset(38, 38)
                        I.Position = UDim2.new(0.5, -19, 0, 5)
                        I.BackgroundTransparency = 1
                        I.Parent = A.Card
                        local M = Instance.new("UICorner")
                        M.CornerRadius = UDim.new(1, 0)
                        M.Parent = I
                        local G = Instance.new("TextLabel")
                        G.Name = "Distance"
                        G.Size = UDim2.new(1, -8, 0, 16)
                        G.Position = UDim2.fromOffset(4, 65)
                        G.BackgroundTransparency = 1
                        G.TextColor3 = Color3.new(1, 1, 1)
                        G.Font = Enum.Font.BuilderSansBold
                        G.TextSize = 11
                        G.Parent = A.Card
                        task.spawn(function()
                            local G, p = pcall(function()
                                return n:GetUserThumbnailAsync(S.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
                            end)
                            if G and I.Parent then
                                I.Image = p
                            end
                        end)
                    end
                    A.Card.Distance.Text = string.format("%.0f studs", (G.Position - o.Position).Magnitude)
                    return 
                end
                local N, V = S:match("^([^\n]*)\n?(.*)$")
                A.Card.Title.Text = N or S
                if not r then
                    local M = "Harga —"
                    if O then
                        local S = K.formatCash(O)
                        M = "$" .. tostring(S)
                    end
                    V = (V or "") .. ("\nGiant " .. (tostring(C or 0) .. ("%  |  " .. M)))
                end
                A.Card.Details.Text = V or ""
            end
            if E.TreeESP then
                for M, S in ipairs(A:GetTagged("FruitTree")) do
                    F(S, string.format("%s | Z%s | %s\nHP %s | %s", S:GetAttribute("Fruit") or S.Name, tostring(S:GetAttribute("Zone")), S:GetAttribute("State") or "-", tostring(S:GetAttribute("Health")), S:GetAttribute("Mutation") or "Normal"), Color3.fromRGB(110, 240, 140))
                end
            end
            if E.EggESP then
                for M, S in ipairs(A:GetTagged("PenEgg")) do
                    F(S, string.format("%s | %s\nOwner %s | %s", S:GetAttribute("DisplayName") or S.Name, S:GetAttribute("Ready") and "READY" or "Growing", jN(S:GetAttribute("OwnerUserId")), S:GetAttribute("Mutation") or "Normal"), Color3.fromRGB(255, 210, 100))
                end
            end
            if E.FruitESP and workspace:FindFirstChild("GroundFruits") then
                for M, S in ipairs(workspace.GroundFruits:GetChildren()) do
                    F(S, S.Name .. ("\n" .. (S:GetAttribute("Mutation") or "Normal")), Color3.fromRGB(255, 150, 120))
                end
            end
            if E.PlayerESP then
                for M, S in ipairs(n:GetPlayers()) do
                    if S ~= Y and S.Character then
                        F(S.Character, S.DisplayName .. ("\nForce " .. tostring(S:GetAttribute("Force") or 0)), Color3.fromRGB(140, 195, 255))
                    end
                end
            end
            for M, z in pairs(up) do
                if not p[M] then
                    z:Destroy()
                    up[M] = nil
                end
            end
        end
        local PN, yN, iN, JN = 0, 0, 0, 0
        local RN, aN
        Vp((game:GetService("RunService")).Heartbeat, function(M)
            PN, yN = PN + 1, yN + M
            if yN >= 0.5 then
                iN = math.floor(PN / yN + 0.5)
                PN, yN = 0, 0
            end
            local G, p, u = mp()
            if u and (u == RN and (aN and not I.IsTraveling())) then
                local I = (u.Position - aN).Magnitude
                if I <= math.max(10, 200 * M) then
                    JN = JN + I
                end
            end
            RN, aN = u, u and u.Position
        end)
        local function Ml()
            local p, u = gp("PenEggs"), gp("PenPets")
            local F = 0
            for M, S in ipairs(u) do
                F = F + (tonumber(S.Income) or 0)
            end
            Op.Text = string.format("Session %.0fs | Force %s | Carry %s\nChop attempts %d | Hatch requests %d | Collect attempts %d\nError %d", os.clock() - W, tostring(Y:GetAttribute("Force") or 0), Y:GetAttribute("CarriedFruit") ~= nil and "Ya" or "Tidak", l.chops, l.hatches, l.collects, l.errors)
            local C, O = S.Status()
            if M.PillLabel then
                M.PillLabel.Text = string.format("%d secured  •  %d FPS  •  %.0f studs", O, iN, JN)
            end
            Ap.Text = "Collector: " .. (C .. (" | Secured +" .. O))
            Cp.Text = E.AutoCollectAll and ("Collector: " .. (C .. (" | Secured +" .. (O .. (J and ("\n" .. (s .. (" | " .. I.Status()))) or ""))))) or (s .. (t and (" | " .. I.Status()) or ""))
            rp.Text = string.format("Egg di pen: %d\nPet di pen: %d\nTotal Income atribut pet: %s\nForce: %s\nAngka pen berasal dari atribut akun, bukan seluruh backpack.", #p, #u, tostring(F), tostring(Y:GetAttribute("Force") or 0))
            np.Text = "Error terakhir: " .. Np
            local r = Y:GetAttribute("CarriedFruit") ~= nil
            if D and not r then
                h = h + 1
            end
            D = r
            local n = g.curtainClosesIn()
            local o = tonumber(Y:GetAttribute("Force")) or 0
            local A = (o - T) / math.max((os.clock() - W) / 60, 0.016666666666666666)
            Op.Text = string.format("Session %.0fs | Strength %s (%+.1f/min)\nCash %s | Carry ended %d | Trees %d | Eggs removed after request %d\nCurtain %s | Errors %d", os.clock() - W, tostring(o), A, tostring(Y:GetAttribute("Cash") or 0), h, j, v, g.curtainClosed() and "CLOSED" or n == math.huge and "?" or string.format("closes in %.0fs", n), l.errors)
        end
        local function zl(S, I)
            task.spawn(function()
                while k and M.isAlive() do
                    local M, G = pcall(I)
                    if not M then
                        Yp(G)
                    end
                    task.wait(S)
                end
            end)
        end
        zl(1, E.Event.Update)
        zl(1, E.AntiIdle.Tick)
        zl(1, function()
            E.Market.Tick()
            if k and E.Market.Info.Parent then
                E.Market.Info.Text = E.Market.Status()
            end
        end)
        zl(0.1, function()
            for M, S in pairs(Q) do
                local I = S.Get()
                if E[M] ~= I then
                    S.Apply(I)
                end
            end
            M.ScreenGui:SetAttribute("RuntimeAutoChop", E.AutoChop)
            M.ScreenGui:SetAttribute("RuntimeAutoCollect", S.IsEnabled())
            if E.AutoCollectAll ~= S.IsEnabled() then
                E.AutoCollectAll = S.IsEnabled()
                Q.AutoCollectAll.Set(E.AutoCollectAll)
            end
        end)
        local function Xl(M, S)
            local G = Y:GetAttribute(M)
            if type(G) ~= "string" then
                return false
            end
            if G == S then
                return true
            end
            local p, u = pcall(N.JSONDecode, N, G)
            if not p or type(u) ~= "table" then
                return false
            end
            return u[S] == true or table.find(u, S) ~= nil
        end
        zl(10, function()
            if not (E.AutoBuyMount or E.AutoBuyTrail) then
                CN.Text = "Shop: OFF"
                return 
            end
            local S = Y:FindFirstChild("Wallet")
            local I = S and S:FindFirstChild("Cash")
            local G = I and tonumber(I.Value) or 0
            CN.Text = "Menunggu pilihan / Cash / stok"
            if E.AutoBuyMount and (GN and (GN ~= "None" and not Xl("MountsOwned", GN))) then
                local S = SN.byKey[GN]
                if S and (S.Source == "Shop" and (not S.Robux and not S.PassId)) then
                    local S = SN.shopPrice(GN)
                    local I = SN.currentShopSet(workspace:GetServerTimeNow())
                    local p = type(I) == "table" and (I[GN] or table.find(I, GN))
                    if p and (type(S) == "number" and (S >= 0 and G >= S)) then
                        local S = Z:FindFirstChild("MountShop")
                        if S and S:IsA("RemoteFunction") then
                            S:InvokeServer("Buy", GN)
                            CN.Text = "Meminta beli Mount: " .. GN
                            return 
                        end
                    end
                end
            end
            if E.AutoBuyTrail and (pN and not Xl("Trails", pN)) then
                for M, S in ipairs(IN.Trails) do
                    if S.Key == pN and (type(S.Price) == "number" and (S.Price >= 0 and (not S.Robux and (not S.PassId and (not S.ProductId and G >= S.Price))))) then
                        Zp("Trail", 10, "buy", pN)
                        CN.Text = "Meminta beli Trail: " .. pN
                        return 
                    end
                end
            end
        end)
        zl(15, function()
            if not E.AutoClaimRewards then
                FN.Text = "Rewards: OFF"
                return 
            end
            FN.Text = "Memeriksa Index, Daily, Quest, Free Gift"
            local S = {
            }
            for M, z in ipairs(gp("IndexClaimed")) do
                S[z] = true
            end
            for M, I in ipairs(gp("IndexFound")) do
                if type(I) == "string" and not S[I] then
                    Zp("ClaimIndex", 2, I)
                    break
                end
            end
            local I = tonumber(Y:GetAttribute("DailyNext"))
            if I and I <= workspace:GetServerTimeNow() then
                local S = Z:FindFirstChild("Daily")
                if S and S:IsA("RemoteFunction") then
                    S:InvokeServer("claim")
                end
            end
            if Y:GetAttribute("FreeGiftClaimed") == false then
                Zp("FreeGift", 30, "claim")
            end
            for M, S in ipairs(gp("Quests")) do
                if type(S) == "table" and (S.done ~= true and (type(S.id) == "string" and (tonumber(S.p) and (tonumber(S.g) and S.p >= S.g)))) then
                    Zp("ClaimQuest", 3, S.id)
                    break
                end
            end
        end)
        local function cl()
            if not k then
                return 
            end
            Qp()
            k = false
            E.AntiIdle.Destroy()
            E.Market.Close()
            E.Santa.Cancel()
            vp()
            I.Destroy()
            for M, z in ipairs(H) do
                z:Disconnect()
            end
            pp:Destroy()
            Y:SetAttribute("SettingLowGraphics", Gp.LowGraphics)
            if E.NoShadows then
                V.GlobalShadows = Gp.GlobalShadows
            end
            if E.Fullbright then
                V.Brightness, V.ClockTime, V.Ambient = Gp.Brightness, Gp.ClockTime, Gp.Ambient
            end
            table.clear(e)
        end
        local Sl, Il, Gl
        local pl = Y:GetAttribute("CarriedFruit")
        local ul, Fl, Cl = 0, nil, nil
        local Ol = setmetatable({
        }, {
            __mode = "k",
        })
        local rl = false
        Vp(Y:GetAttributeChangedSignal("CarriedFruit"), function()
            local S = Y:GetAttribute("CarriedFruit")
            if S ~= nil then
                pl = S
                ul = 0
                Ol = setmetatable({
                }, {
                    __mode = "k",
                })
                local I = workspace:FindFirstChild("GroundFruits")
                if I then
                    for M, z in ipairs(I:GetChildren()) do
                        Ol[z] = true
                    end
                end
            elseif pl ~= nil then
                Fl, pl = tostring(pl), nil
                Cl = Y.Character
                ul = E.Godmode and os.clock() + 4 or 0
            end
        end)
        zl(0.05, function()
            if rl or not E.Godmode or os.clock() >= ul or Y:GetAttribute("CarriedFruit") ~= nil then
                return 
            end
            local S, I, G = mp()
            if not G or S ~= Cl then
                ul = 0
                return 
            end
            local p = workspace:FindFirstChild("GroundFruits")
            if not p then
                return 
            end
            for M, I in ipairs(p:GetChildren()) do
                local p = tostring(I:GetAttribute("FruitUid")) == Fl or tostring(I:GetAttribute("Fruit")) == Fl or I.Name == Fl
                if not Ol[I] and p then
                    local M = I:FindFirstChildWhichIsA("ProximityPrompt", true)
                    local p = M and Kp(M.Parent)
                    if M and (M.Enabled and (p and (G.Position - p).Magnitude <= M.MaxActivationDistance)) then
                        rl = true
                        jp()
                        local I, G = pcall(function()
                            assert(type(fireproximityprompt) == "function", "Instant pickup tidak tersedia")
                            if not k or not E.Godmode or Y.Character ~= S or Y:GetAttribute("CarriedFruit") ~= nil then
                                return 
                            end
                            fireproximityprompt(M, 0)
                        end)
                        rl = false
                        if not I then
                            s = "Ambil ulang: " .. tostring(G)
                        end
                        return 
                    end
                end
            end
        end)
        zl(0.15, function()
            local G, p, u = mp()
            local F = os.clock()
            if u and (u == Sl and (Il and (Gl and (E.StopOnRollback and not I.IsTraveling())))) then
                local I = ((u.Position - Il) * Vector3.new(1, 0, 1)).Magnitude
                local G = u.AssemblyLinearVelocity.Magnitude
                local p = math.max(35, (G + 30) * (F - Gl) + 20)
                if I > p then
                    vp()
                    s = "Stop on rollback: perpindahan mendadak terdeteksi"
                    M.showToast(s, 6)
                end
            end
            Sl, Il, Gl = u, u and u.Position, F
        end)
        zl(5, function()
            if not E.AutoSellPets then
                ap.Text = "Auto Sell: OFF"
                return 
            end
            if not next(Rp) or E.SellMaxValue <= 0 then
                ap.Text = "Pilih rarity dan maksimum value di atas 0"
                return 
            end
            local S = Y:FindFirstChildOfClass("Backpack")
            if not S then
                return 
            end
            ap.Text = "Menunggu pet sesuai semua filter"
            for M, S in ipairs(S:GetChildren()) do
                if S:IsA("Tool") then
                    local M, I, G = S:GetAttribute("PetId"), S:GetAttribute("PetTier"), S:GetAttribute("PetSpecies")
                    local p = false
                    for M, S in pairs(S:GetAttributes()) do
                        local I = M:lower()
                        if (I:find("lock", 1, true) or I:find("favor", 1, true)) and (S ~= false and (S ~= 0 and S ~= "")) then
                            p = true
                        end
                    end
                    local u = S:GetAttribute("PetGiant") or 0
                    if type(M) == "string" and (type(G) == "string" and (Rp[I] == true and (not p and (type(u) == "number" and u <= E.SellMaxGiant)))) then
                        local p, F = pcall(K.petSellPrice, I, S:GetAttribute("PetMutation") or "Normal", u, G)
                        if p and (type(F) == "number" and (F > 0 and F <= E.SellMaxValue)) then
                            if Zp("SellPets", 5, {
                                M,
                            }) then
                                ap.Text = "Meminta jual: " .. (S.Name .. (" | Cash " .. tostring(F)))
                            end
                            return 
                        end
                    end
                end
            end
        end)
        zl(5, function()
            if not (E.UpgradeIncubator or E.UpgradePen or E.UpgradeTraining or E.UnlockIncubator) then
                zN.Text = "Upgrade: OFF"
                return 
            end
            local S = dN()
            if not S then
                zN.Text = "Menunggu plot sendiri"
                return 
            end
            local I = Y:FindFirstChild("Wallet")
            local G = I and I:FindFirstChild("Cash")
            local p = G and tonumber(G.Value) or 0
            zN.Text = "Menunggu Cash / upgrade tersedia"
            for M, S in ipairs(S:GetDescendants()) do
                if S:GetAttribute("OwnerUserId") == Y.UserId then
                    local M, I, G = S:GetAttribute("Kind"), S:GetAttribute("Slot"), S:GetAttribute("Price")
                    local u = S:GetAttribute("Locked") == true
                    local F
                    if not u and (M == "Pen" and E.UpgradePen) then
                        F = "UpgradePen"
                    elseif not u and (M == "Training" and E.UpgradeTraining) then
                        F = "TrainUpgrade"
                    elseif M ~= "Pen" and (M ~= "Training" and (I and ((u and E.UnlockIncubator) or (not u and E.UpgradeIncubator)))) then
                        F = "UpgradeIncubator"
                    end
                    if F and (type(G) == "number" and (G >= 0 and G <= p)) then
                        if F == "UpgradeIncubator" then
                            Zp(F, 5, I)
                        else
                            Zp(F, 5)
                        end
                        zN.Text = "Meminta upgrade: " .. (S.Name .. (" | Cash " .. tostring(G)))
                        return 
                    end
                end
            end
        end)
        Vp(n.PlayerRemoving, function(M)
            if M == Y then
                cl()
            end
        end)
        Vp(M.ScreenGui.Destroying, cl)
        S.OnStop = function()
            local I = Lp.AutoCollectAll
            E.AutoCollectAll = false
            if Q.AutoCollectAll then
                Q.AutoCollectAll.Set(false)
            end
            Lp.AutoCollectAll = I
            Qp()
            s = "Collector dihentikan: " .. S.Status()
            if E.StopOnRollback and ((S.Status()):lower()):find("koreksi", 1, true) then
                vp()
            end
        end
        Vp(Y.CharacterRemoving, function()
            L = nil
            t = false
            I.Stop()
        end)
        task.defer(function()
            for M, S in pairs(Q) do
                if Lp[M] == true then
                    S.Set(true)
                end
            end
            Hp = false
        end)
        local function nl(M, S)
            local G = Z:FindFirstChild(M)
            if G and G:IsA("RemoteEvent") then
                Vp(G.OnClientEvent, S)
            end
        end
        local ol = setmetatable({
        }, {
            __mode = "k",
        })
        zl(0.3, function()
            if not (E.AutoTrain or E.TrainIdle) or Y:GetAttribute("Training") ~= true then
                return 
            end
            local S = Y.PlayerGui:FindFirstChild("TrainPops")
            if not S or not S.Enabled or type(getconnections) ~= "function" then
                return 
            end
            for M, S in ipairs(S:GetChildren()) do
                if S.Name == "Pop" and (S:IsA("GuiObject") and (S.Visible and not ol[S])) then
                    local M = S:FindFirstChild("Button")
                    local I = S:FindFirstChild("Times", true)
                    local G = S:FindFirstChild("Price", true) ~= nil
                    for M, S in ipairs(S:GetDescendants()) do
                        if S:IsA("TextLabel") and ((S.Text:lower()):find("robux", 1, true) or S.Text:find(utf8.char(57346), 1, true)) then
                            G = true
                        end
                    end
                    if not G and (I and (M and (M:IsA("GuiButton") and M.Interactable))) then
                        ol[S] = true
                        for M, S in ipairs(getconnections(M.Activated)) do
                            if type(S.Function) == "function" then
                                S.Function()
                                break
                            end
                        end
                    end
                end
            end
        end)
        nl("TreeFell", function(M)
            if M == B then
                j = j + 1
                f = os.clock() + 6
                B = nil
            end
        end)
        local Al = {
        }
        Vp(Y:GetAttributeChangedSignal("PenEggs"), function()
            local S = {
            }
            for M, I in ipairs(gp("PenEggs")) do
                S[I.Id] = true
            end
            for M in pairs(Al) do
                if not S[M] and e["egg:" .. tostring(M)] then
                    v = v + 1
                end
            end
            Al = S
        end)
        for M, S in ipairs(gp("PenEggs")) do
            Al[S.Id] = true
        end
        zl(math.max(m.HitCooldown or 0.35, 0.35), function()
            WN()
            if not b then
                ZN()
            end
        end)
        zl(0.75, mN)
        zl(2, KN)
        zl(1, xN)
        zl(1, Ml)
        local Nl = M.Window:FindFirstChild("BrandTitle", true)
        if Nl then
            Nl.Text = "Lzy hub"
        end
        local Vl = M.Window:FindFirstChild("BrandSubtitle", true)
        if Vl then
            Vl.Text = "Chop Tree and Grow an Egg"
        end
        M.switchPage("Chop Tree")
        return {
            Stop = vp,
            Destroy = cl,
            Settings = E,
        }
    end
end)()
local p = (function()
    return function(M, S)
        local G = (game:GetService("Players")).LocalPlayer
        local p, u, F, C = false, false, 0, 1
        local O, r = "OFF", 0
        local n = setmetatable({
        }, {
            __mode = "k",
        })
        local o = {
        }
        local A = "Farthest"
        local N = "All"
        local V = 0
        local Y = require((game:GetService("ReplicatedStorage")).EggGame.Config)
        local function Z(M)
            local I, G, p = M.Parent, nil, nil
            local u = workspace:FindFirstChild("GroundFruits")
            while I and I ~= u do
                G = G or I:GetAttribute("Mutation")
                if p == nil then
                    p = I:GetAttribute("Giant")
                end
                I = I.Parent
            end
            if (tonumber(p) or 0) < V then
                return false
            end
            if N == "All" or type(N) == "table" and not next(N) then
                return true
            end
            G = G or "Normal"
            if type(N) == "table" then
                if (N.Giant and (tonumber(p) or 0) > 0) or N[G] or (N.Normal and G == "Normal") or (N.Mutated and G ~= "Normal") then
                    return true
                end
                for M, z in ipairs(Y.mutationParts(G)) do
                    if N[z] then
                        return true
                    end
                end
                return false
            end
            if N == "Giant" then
                return (tonumber(p) or 0) > 0
            end
            if N == "Normal" then
                return G == "Normal"
            end
            if N == "Mutated" then
                return G ~= "Normal"
            end
            if G == N then
                return true
            end
            for M, z in ipairs(Y.mutationParts(G)) do
                if z == N then
                    return true
                end
            end
            return false
        end
        local m = false
        local K = false
        local function d(M, S, I)
            local u = false
            task.spawn(function()
                pcall(function()
                    G:RequestStreamAroundAsync(M, S)
                end)
                u = true
            end)
            local C = os.clock() + S
            while not u and (p and (F == I and os.clock() < C)) do
                task.wait(0.05)
            end
        end
        local g, E = {
        }, 0
        local k = (require((game:GetService("ReplicatedStorage")).EggGame.Trees)).Zones
        local function t(M, S)
            local G = workspace:FindFirstChild("GroundFruits")
            local p, u, F, C = M.Parent
            while p and p ~= G do
                u = u or p:GetAttribute("Fruit")
                F = F or p:GetAttribute("XP")
                C = C or p:GetAttribute("Zone")
                p = p.Parent
            end
            if not C and u then
                for M, S in ipairs(k) do
                    if S.Fruit == u then
                        C = M
                        break
                    end
                end
            end
            if not C then
                local M = workspace:FindFirstChild("Lobby")
                local G = M and M:FindFirstChild("TreeZones")
                if G then
                    for M, I in ipairs(G:GetChildren()) do
                        local G = I:FindFirstChild("Ground")
                        if G and G:IsA("BasePart") then
                            local M = G.CFrame:PointToObjectSpace(S)
                            if math.abs(M.X) <= G.Size.X / 2 and math.abs(M.Z) <= G.Size.Z / 2 then
                                C = I:GetAttribute("Zone")
                                break
                            end
                        end
                    end
                end
            end
            return tonumber(C), tonumber(F) or 0
        end
        local L = Vector3.new(66.777214050293, 3.0566403865814, -0.73816424608231)
        local function s()
            local S = G.Character
            local I = S and S:FindFirstChildOfClass("Humanoid")
            local p = S and S:FindFirstChild("HumanoidRootPart")
            if I and (p and I.Health > 0) then
                return S, I, p
            end
        end
        local function H(S)
            return p and (F == S and M.isAlive())
        end
        local function Q(M)
            if not H(M) then
                error("Dibatalkan", 0)
            end
        end
        local function w(M)
            if M:IsA("Attachment") then
                return M.WorldPosition
            end
            if M:IsA("BasePart") then
                return M.Position
            end
            if M:IsA("Model") then
                return (M:GetPivot()).Position
            end
        end
        local function e()
            local S = 0
            for M, I in pairs({
                G:FindFirstChildOfClass("Backpack"),
                G.Character,
            }) do
                for M, I in ipairs(I:GetChildren()) do
                    if I:IsA("Tool") and (I:GetAttribute("Fruit") and I:GetAttribute("Secured")) then
                        S = S + 1
                    end
                end
            end
            return S
        end
        local function l(M, I, G)
            Q(I)
            if o.BeforeGlide then
                o.BeforeGlide()
            end
            d(M, 4, I)
            Q(I)
            S.Depart(M, function()
                return H(I)
            end, G)
            local u, F, C = s()
            assert(C, "Karakter tidak siap setelah berangkat")
            return C
        end
        local function W()
            return L
        end
        local function D(M, I, G, p)
            return S.Walk(M, function()
                return H(I)
            end, G, p or "Jalan pulang")
        end
        local function h()
            local S = workspace:FindFirstChild("GroundFruits")
            local I, G, p = s()
            local u, F, C, O
            if not S or not p then
                return 
            end
            for M, S in ipairs(S:GetDescendants()) do
                if S:IsA("ProximityPrompt") and (S.Enabled and os.clock() >= (n[S] or 0)) then
                    local M = w(S.Parent)
                    if M then
                        local I, G = t(S, M)
                        local r = (not next(g) or g[I] == true) and (G >= E and Z(S))
                        local n = (p.Position - M).Magnitude
                        if r and (not O or (A == "Farthest" and n > O) or (A == "Nearest" and n < O)) then
                            u, F, C, O = S, M, I, n
                        end
                    end
                end
            end
            return u, F, C
        end
        local function j(M)
            local I = workspace:FindFirstChild("Lobby")
            local G = I and I:FindFirstChild("TreeZones")
            if not G then
                return 
            end
            local p = C
            C = C % #k + 1
            if next(g) and not g[p] then
                return 
            end
            local u = G:FindFirstChild("Zone" .. p)
            local F = u and u:FindFirstChild("Ground")
            local r = F and (F:IsA("BasePart") and F.Position)
            if not r then
                local M = workspace:FindFirstChild("ForceGates")
                local I = M and M:FindFirstChild("ForceGate" .. p)
                if I and I:IsA("BasePart") then
                    r = I.Position
                end
            end
            if not r then
                local M = {
                }
                for S, I in ipairs(G:GetChildren()) do
                    local G = tonumber(I:GetAttribute("Zone"))
                    local p = I:FindFirstChild("Ground")
                    if G and (G >= 2 and (p and p:IsA("BasePart"))) then
                        M[#M + 1] = {
                            id = G,
                            p = p.Position,
                        }
                    end
                end
                table.sort(M, function(M, S)
                    return M.id < S.id
                end)
                if #M >= 2 then
                    local I, G = M[1], M[2]
                    r = I.p + ((G.p - I.p) / (G.id - I.id)) * (p - I.id)
                end
            end
            if r then
                O = "Belum ada buah cocok; scan area " .. (p .. ("/" .. #k))
                d(r, 2, M)
                Q(M)
            else
                O = "Area (" .. (p .. "): koordinat belum tersedia")
            end
        end
        function o.Set(I)
            p = not (not I)
            F = F + 1
            if not p then
                m = false
            end
            if not p then
                O = "OFF (kematian yang sudah terjadi tidak dapat dibatalkan)"
                return 
            end
            local A = F
            task.spawn(function()
                while K and H(A) do
                    task.wait(0.1)
                end
                if not H(A) then
                    return 
                end
                K = true
                u = false
                local C, N = pcall(function()
                    while H(A) do
                        m = false
                        u = false
                        if o.ExternalPause and o.ExternalPause() then
                            O = "Jeda: giliran Event / carry gift"
                            repeat
                                task.wait(0.1)
                                Q(A)
                            until not o.ExternalPause or not o.ExternalPause()
                            if o.OnResume then
                                o.OnResume()
                            end
                            Q(A)
                        end
                        if o.ShouldPause and o.ShouldPause() then
                            u = false
                            O = "Jeda: menyelesaikan Feed / Take / Place Egg"
                            repeat
                                task.wait(0.1)
                                Q(A)
                            until not o.ShouldPause or not o.ShouldPause()
                            if o.OnResume then
                                o.OnResume()
                            end
                            Q(A)
                            u = true
                        end
                        local M, I = s()
                        if not I then
                            u = false
                            O = "Menunggu karakter"
                            task.wait(0.5)
                        elseif I.SeatPart then
                            error("Turun dari mount sebelum koleksi", 0)
                        elseif G:GetAttribute("TutorialStep") ~= nil then
                            error("Selesaikan tutorial dahulu", 0)
                        elseif G:GetAttribute("CarriedGift") ~= nil then
                            O = "Jeda: membawa event gift"
                            task.wait(0.2)
                        elseif G:GetAttribute("CarriedFruit") ~= nil then
                            error("Selesaikan carry yang ada sebelum mengaktifkan kolektor", 0)
                        else
                            local M, I, p = h()
                            if not M then
                                u = false
                                j(A)
                                task.wait(0.5)
                            else
                                if o.CanStart and not o.CanStart() then
                                    u = false
                                    m = true
                                    O = "Menunggu perpindahan Auto Chop selesai"
                                    local M = os.clock() + 18
                                    repeat
                                        task.wait(0.05)
                                        Q(A)
                                        if o.ExternalPause and o.ExternalPause() then
                                            m = false
                                            O = "Jeda: giliran Event"
                                            M = os.clock() + 18
                                        else
                                            m = true
                                            assert(os.clock() < M, "Perpindahan Chop tidak selesai dalam 18 detik; kolektor dihentikan, bukan menunggu selamanya")
                                        end
                                    until o.CanStart()
                                    m = false
                                    u = true
                                end
                                u = true
                                n[M] = os.clock() + 30
                                local p = e()
                                local F = W()
                                local C, N, V = s()
                                local Y = V and S.InTreeZone()
                                if Y then
                                    if o.BeforeGlide then
                                        o.BeforeGlide()
                                    end
                                    D(I, A, V, "Jalan ke buah")
                                else
                                    V = l(I, A, "menuju buah")
                                end
                                Q(A)
                                if M.Parent and M.Enabled then
                                    local I = w(M.Parent)
                                    assert(I, "Posisi buah tidak tersedia")
                                    S.Walk(I, function()
                                        return H(A) and M.Parent ~= nil
                                    end, V, "Jalan mendekati buah", math.max(1, math.min(3, M.MaxActivationDistance - 1)))
                                end
                                if M.Parent and M.Enabled then
                                    local I = w(M.Parent)
                                    assert(I and (V.Position - I).Magnitude <= M.MaxActivationDistance, "Prompt di luar jangkauan setelah teleport")
                                    O = "Mengambil buah"
                                    local u, F = s()
                                    assert(F, "Karakter tidak siap saat pickup")
                                    F:UnequipTools()
                                    S.HoldPrompt(M, function()
                                        return H(A)
                                    end)
                                    local C = os.clock() + 4
                                    while G:GetAttribute("CarriedFruit") == nil and (e() <= p and os.clock() < C) do
                                        task.wait()
                                        Q(A)
                                    end
                                end
                                local Z = G:GetAttribute("CarriedFruit") ~= nil or e() > p
                                if not Z then
                                    Q(A)
                                    local M, S = s()
                                    if G:GetAttribute("CarriedFruit") ~= nil or e() > p then
                                        Z = true
                                    else
                                        assert(M and S, "Karakter tidak siap untuk retry pickup")
                                        O = "Pickup gagal: respawn ke base lalu ulang"
                                        S.Health = 0
                                        local I = os.clock() + 15
                                        local G
                                        repeat
                                            task.wait(0.05)
                                            Q(A)
                                            G = s()
                                        until (G and G ~= M) or os.clock() >= I
                                        assert(G and G ~= M, "Respawn retry pickup timeout")
                                        O = "Respawn selesai; mencari buah lagi"
                                    end
                                end
                                if Z then
                                    Q(A)
                                    local M, I, u = s()
                                    assert(u == V, "Karakter berubah setelah pickup; return dibatalkan")
                                    O = "Carry terdeteksi: jalan kembali Lobby"
                                    Q(A)
                                    S.GiftReturnBase(F, function()
                                        return H(A)
                                    end, u)
                                    Q(A)
                                    local C = os.clock() + 4
                                    while (e() <= p or G:GetAttribute("CarriedFruit") ~= nil) and os.clock() < C do
                                        task.wait()
                                        Q(A)
                                    end
                                    local n = e()
                                    if n <= p or G:GetAttribute("CarriedFruit") ~= nil then
                                        error("Tiba di titik pulang, tetapi buah belum secured; reset berikutnya ditahan agar carry tidak hilang", 0)
                                    end
                                    if n > p then
                                        r = (r + n) - p
                                    end
                                    S.CompleteReturn(F)
                                    O = "Jalan kembali lobby; secured terdeteksi"
                                end
                            end
                        end
                    end
                end)
                u = false
                m = false
                K = false
                if not C and F == A then
                    p = false
                    O = tostring(N)
                    M.showToast("Collector: " .. O, 6)
                    if o.OnStop then
                        o.OnStop()
                    end
                end
            end)
        end
        function o.IsBusy()
            return u
        end
        function o.IsSearching()
            return p and (not u and not m)
        end
        function o.IsEnabled()
            return p
        end
        function o.IsWaitingForChop()
            return m
        end
        function o.SetPriority(M)
            assert(M == "Farthest" or M == "Nearest", "Prioritas buah tidak valid")
            A = M
        end
        function o.SetAreas(M)
            g = M
        end
        function o.SetMutation(M)
            N = M
        end
        function o.SetMinimumGiant(M)
            assert(type(M) == "number" and (M == M and (M >= 0 and M <= 1000000000000)), "Giant minimum tidak valid")
            V = M
        end
        function o.SetMinimumXP(M)
            assert(type(M) == "number" and (M >= 0 and M < math.huge), "EXP minimum tidak valid")
            E = M
        end
        function o.Status()
            return O, r
        end
        return o
    end
end)()
local u = (function()
    return function()
        local S = (game:GetService("Players")).LocalPlayer
        local I = {
        }
        local G, p, u = true, 0, false
        local F, C, O
        local r, n = "Idle", "Instant"
        local o
        local A = 0
        function I.IsTraveling()
            return os.clock() < A
        end
        local function N()
            local I = S.Character
            local G = I and I:FindFirstChildOfClass("Humanoid")
            local p = I and I:FindFirstChild("HumanoidRootPart")
            if G and (p and G.Health > 0) then
                return I, G, p
            end
        end
        local function V(M)
            local I = workspace:FindFirstChild("Lobby")
            local G = I and I:FindFirstChild("TreeZones")
            if G then
                for S, I in ipairs(G:GetChildren()) do
                    local G = I:FindFirstChild("Ground")
                    if G and G:IsA("BasePart") then
                        local S = G.CFrame:PointToObjectSpace(M.Position)
                        if math.abs(S.X) <= G.Size.X / 2 and math.abs(S.Z) <= G.Size.Z / 2 then
                            return true
                        end
                    end
                end
            end
            return false
        end
        function I.InTreeZone()
            local I, G, p = N()
            if not p then
                return false
            end
            if o == I then
                if not V(p) and (S:GetAttribute("CarriedFruit") == nil and S:GetAttribute("CarriedGift") == nil) then
                    o = nil
                else
                    return true
                end
            end
            if V(p) then
                o = I
                return true
            end
            return false
        end
        function I.CompleteReturn(M)
            local S, I, G = N()
            if G and (((G.Position - M) * Vector3.new(1, 0, 1)).Magnitude < 5 and (not V(G) and o == S)) then
                o = nil
            end
        end
        function I.SetTravelMethod(M)
            assert(M == "Reset" or M == "Instant", "Travel Method tidak valid")
            n = M
        end
        function I.GetTravelMethod()
            return n
        end
        local Y
        function I.BaseReady(M)
            local G, p, u = N()
            if I.InTreeZone() then
                Y = nil
                return false
            end
            return G ~= nil and (Y == G and (M ~= nil and ((u.Position - M) * Vector3.new(1, 0, 1)).Magnitude <= 15))
        end
        function I.TravelBase(M, p)
            local F = Vector3.new(66.777214050293, 3.0566403865814, -0.73816424608231)
            local C, O, n = N()
            assert(C and p(), "Karakter belum siap / dibatalkan")
            if I.BaseReady(M) then
                return true
            end
            I.Stop()
            local V = I.InTreeZone() or S:GetAttribute("CarriedFruit") ~= nil or S:GetAttribute("CarriedGift") ~= nil
            if V then
                r = "Jalan ke Safe Zone sebelum Travel Base"
                if not I.Walk(Vector3.new(F.X, n.Position.Y, F.Z), p, n, r) then
                    return false
                end
            end
            local Z = os.clock() + 5
            while (S:GetAttribute("CarriedFruit") ~= nil or S:GetAttribute("CarriedGift") ~= nil) and os.clock() < Z do
                if not G or not p() then
                    return false
                end
                task.wait(0.1)
            end
            assert(S:GetAttribute("CarriedFruit") == nil and S:GetAttribute("CarriedGift") == nil, "Buah/gift belum secured; Travel Base dibatalkan")
            if not G or not p() then
                return false
            end
            C, O, n = N()
            assert(n and (not V or ((n.Position - F) * Vector3.new(1, 0, 1)).Magnitude <= 6), "Belum sampai titik Safe Zone; Travel Base dibatalkan")
            local m = n.Position
            local K = false
            local d = workspace:FindFirstChild("Plots")
            if d and not V then
                for M, I in ipairs(d:GetChildren()) do
                    if I:GetAttribute("OwnerUserId") == S.UserId then
                        local M = I:FindFirstChild("TrainingSpot", true)
                        if M and M:IsA("BasePart") then
                            K = ((m - M.Position) * Vector3.new(1, 0, 1)).Magnitude <= 65
                        end
                        break
                    end
                end
            end
            r = "Travel Base"
            local g = (game:GetService("ReplicatedStorage")).EggGame.Remotes:FindFirstChild("Travel")
            assert(g and g:IsA("RemoteEvent"), "Remote Travel tidak tersedia")
            g:FireServer("Base")
            A = os.clock() + 12
            local E = false
            Z = os.clock() + 8
            repeat
                if not G or not p() then
                    return false
                end
                local M, S, I = N()
                assert(M == C, "Karakter berubah saat Travel Base")
                if I and (I.Position - m).Magnitude > 8 then
                    E = true
                    break
                end
                if K and (I and (I.Position - m).Magnitude <= 8) then
                    task.wait(0.35)
                    if not G or not p() then
                        return false
                    end
                    E = true
                    break
                end
                task.wait(0.05)
            until os.clock() >= Z
            assert(E, "Travel Base tidak terkonfirmasi; pivot dibatalkan")
            task.wait(0.35)
            if not G or not p() then
                return false
            end
            local k
            k, O, n = N()
            assert(k == C and n, "Karakter berubah sebelum pivot Base")
            local t = RaycastParams.new()
            t.FilterType = Enum.RaycastFilterType.Exclude
            t.FilterDescendantsInstances = {
                C,
            }
            t.RespectCanCollide = true
            local L = workspace:Raycast(M + Vector3.new(0, 20, 0), Vector3.new(0, -70, 0), t)
            assert(L, "Lantai tujuan Base belum termuat; pivot dibatalkan")
            local s = L.Position + Vector3.new(0, (O.HipHeight + n.Size.Y / 2) + 0.4, 0)
            C:PivotTo((CFrame.new(s) * n.CFrame.Rotation) * n.CFrame:ToObjectSpace(C:GetPivot()))
            n.AssemblyLinearVelocity = Vector3.zero
            n.AssemblyAngularVelocity = Vector3.zero
            o = nil
            Y = C
            r = "Tiba di Base"
            return true
        end
        function I.Stop()
            local S = F ~= nil
            p = p + 1
            F = nil
            if S and (C and (O and O.Parent)) then
                pcall(function()
                    C:MoveTo(O.Position)
                end)
            end
            r = "Idle"
        end
        function I.Walk(M, p, u, F, n)
            n = n or 3
            local function A()
                return G and (not p or p())
            end
            local function V(M, S)
                return ((M - S) * Vector3.new(1, 0, 1)).Magnitude
            end
            local Y = os.clock() + 300
            local Z = 0
            while A() do
                local G, p, o = N()
                assert(o and (not u or o == u), "Karakter berubah saat berjalan")
                assert(not p.SeatPart, "Turun dari mount sebelum berjalan")
                C, O = p, o
                I.InTreeZone()
                if V(o.Position, M) <= n then
                    p:MoveTo(o.Position)
                    return true
                end
                local m = os.clock() + 12
                while A() and (p.Health > 0 and (p.WalkSpeed <= 0 or o.Anchored or p.PlatformStand)) do
                    r = "Menunggu gerak bebas (WalkSpeed=" .. (tostring(p.WalkSpeed) .. ")")
                    assert(os.clock() < m, "Karakter tertahan: WalkSpeed 0 / Anchored / PlatformStand; cek script lain atau training")
                    task.wait(0.15)
                end
                if not A() then
                    break
                end
                assert(os.clock() < Y, "Jalan timeout; tidak ada fallback teleport")
                r = (F or "Jalan") .. string.format(" %.0f studs", V(o.Position, M))
                local K = M - o.Position
                local d = K.Magnitude > 100 and o.Position + K.Unit * 100 or M
                local g = (game:GetService("PathfindingService")):CreatePath({
                    AgentRadius = 2,
                    AgentHeight = 5,
                    AgentCanJump = true,
                })
                local E = pcall(function()
                    g:ComputeAsync(o.Position, d)
                end)
                if not A() then
                    break
                end
                local k = E and (g.Status == Enum.PathStatus.Success and g:GetWaypoints()) or {
                    {
                        Position = d,
                    },
                }
                local t = o.Position
                for I, G in ipairs(k) do
                    if not A() then
                        break
                    end
                    if V(o.Position, M) <= n then
                        p:MoveTo(o.Position)
                        return true
                    end
                    if G.Action == Enum.PathWaypointAction.Jump then
                        p.Jump = true
                    end
                    p:MoveTo(G.Position)
                    local u = os.clock() + 4
                    while A() and (o.Parent and (p.Health > 0 and (os.clock() < u and V(o.Position, G.Position) > 3))) do
                        task.wait(0.1)
                    end
                    assert(o.Parent == S.Character and p.Health > 0, "Karakter berubah saat berjalan")
                    if V(o.Position, G.Position) > 4 then
                        break
                    end
                end
                if A() and V(o.Position, M) <= n then
                    p:MoveTo(o.Position)
                    return true
                end
                if A() then
                    if (o.Position - t).Magnitude <= 0.5 then
                        Z = Z + 1
                        r = "Tidak bergerak; hitung ulang jalur " .. (Z .. "/3")
                        assert(Z < 3, "Karakter tidak merespons MoveTo; kemungkinan gerakan ditahan/ditimpa script lain")
                        task.wait(0.2)
                    else
                        Z = 0
                    end
                end
            end
            local m, K, d = N()
            if K then
                K:MoveTo(d.Position)
            end
            return false
        end
        function I.GiftReturnBase(M, S, I)
            local u, F, C = N()
            assert(C and C == I, "Karakter berubah sebelum return")
            local O, n = F.WalkSpeed, {
            }
            local o = os.clock() + 90
            local function A()
                return G and S()
            end
            local V, Y = pcall(function()
                F.WalkSpeed = 150
                F:MoveTo(M)
                C.AssemblyLinearVelocity = Vector3.new(C.AssemblyLinearVelocity.X, 180, C.AssemblyLinearVelocity.Z)
                local I, G = os.clock() + 0.3, nil
                while A() do
                    local S = N()
                    assert(S == u and (C.Parent == u and F.Health > 0), "Karakter berubah saat return")
                    local p = (M - C.Position) * Vector3.new(1, 0, 1)
                    if p.Magnitude <= 2 then
                        return true
                    end
                    assert(os.clock() < o, "Fast return timeout")
                    for M, S in ipairs(u:GetDescendants()) do
                        if S:IsA("BasePart") then
                            if n[S] == nil then
                                n[S] = S.CanCollide
                            end
                            S.CanCollide = false
                        end
                    end
                    local O = p.Unit * math.min(150, p.Magnitude * 5)
                    local A = os.clock()
                    local V = C.AssemblyLinearVelocity.Y
                    if A >= I then
                        V = 55
                        I, G = A + 0.33, A + 0.035
                    elseif G and A >= G then
                        V, G = 25, nil
                    end
                    C.AssemblyLinearVelocity = O + Vector3.new(0, V, 0)
                    r = string.format("giftReturnBase: %.0f studs", p.Magnitude)
                    _G._lzy_fix = (game:GetService("RunService")).Heartbeat:Wait()
                end
                return false
            end)
            for M, S in pairs(n) do
                pcall(function()
                    M.CanCollide = S
                end)
            end
            pcall(function()
                F.WalkSpeed = O
                if C.Parent == u then
                    F:MoveTo(C.Position)
                    C.AssemblyLinearVelocity = Vector3.zero
                end
            end)
            if not V then
                error(Y, 0)
            end
            return Y
        end
        function I.Go(M, S, n)
            if not G then
                return 
            end
            if not F or O ~= n or (F - M).Magnitude > 3 then
                p = p + 1
                F, C, O = M, S, n
            end
            if u then
                return 
            end
            u = true
            task.spawn(function()
                while G and F do
                    local M, S, u = p, F, O
                    local function C()
                        return G and (F ~= nil and p == M)
                    end
                    local n, o = pcall(I.Walk, S, C, u)
                    if p == M then
                        F = nil
                        r = n and (o and "Tiba") or tostring(o)
                    end
                end
                u = false
            end)
        end
        function I.Depart(M, p, u)
            assert(G and p(), "Dibatalkan")
            if I.InTreeZone() then
                return false
            end
            local C, O, V = N()
            assert(C and not O.SeatPart, "Karakter belum siap")
            assert(S:GetAttribute("CarriedFruit") == nil and S:GetAttribute("CarriedGift") == nil, "Dilarang teleport/reset saat membawa buah/gift")
            local Y = n
            A = os.clock() + 20
            local Z = RaycastParams.new()
            Z.FilterType = Enum.RaycastFilterType.Exclude
            local m = {
                C,
            }
            if workspace:FindFirstChild("GroundFruits") then
                m[#m + 1] = workspace.GroundFruits
            end
            Z.FilterDescendantsInstances = m
            Z.RespectCanCollide = true
            local K = workspace:Raycast(M + Vector3.new(0, 40, 0), Vector3.new(0, -120, 0), Z)
            assert(K, "Lantai tujuan belum termuat; keberangkatan dibatalkan(")
            r = Y .. ("): " .. (u or "berangkat"))
            local d
            if Y == "Reset" then
                O.Health = 0
                local M = os.clock() + 15
                repeat
                    if not G or not p() then
                        return false
                    end
                    d, O, V = N()
                    if d and d ~= C then
                        break
                    end
                    task.wait(0.05)
                until os.clock() >= M
                assert(d and d ~= C, "Respawn timeout")
            else
                local M = V.Position
                local S = Vector3.new(82.6, M.Y, 0)
                local I = ((M - S) * Vector3.new(1, 0, 1)).Magnitude <= 6
                local u = (game:GetService("ReplicatedStorage")).EggGame.Remotes:FindFirstChild("Travel")
                assert(u and u:IsA("RemoteEvent"), "Remote Travel tidak tersedia")
                u:FireServer("Trees")
                local r, n = os.clock() + 8, false
                repeat
                    if not G or not p() then
                        return false
                    end
                    d, O, V = N()
                    if V and (d ~= C or (V.Position - M).Magnitude > 8) then
                        n = true
                        break
                    end
                    if I and (V and (d == C and ((V.Position - S) * Vector3.new(1, 0, 1)).Magnitude <= 6)) then
                        task.wait(0.35)
                        if not G or not p() then
                            return false
                        end
                        d, O, V = N()
                        if V and ((V.Position - S) * Vector3.new(1, 0, 1)).Magnitude <= 6 then
                            n = true
                            break
                        end
                    end
                    task.wait(0.05)
                until os.clock() >= r
                assert(n, "Travel tidak terkonfirmasi; pivot dibatalkan")
                task.wait(0.35)
            end
            if not G or not p() then
                return false
            end
            assert(d == S.Character and (O.Health > 0 and V.Parent == d), "Karakter berubah sebelum pivot")
            local g = K.Position + Vector3.new(0, (O.HipHeight + V.Size.Y / 2) + 0.4, 0)
            local E = CFrame.new(g) * V.CFrame.Rotation
            d:PivotTo(E * V.CFrame:ToObjectSpace(d:GetPivot()))
            V.AssemblyLinearVelocity = Vector3.zero
            V.AssemblyAngularVelocity = Vector3.zero
            o = d
            task.wait(0.8)
            assert(S.Character == d and (V.Position - g).Magnitude < 10, "Keberangkatan dikoreksi server; tidak mengulang pivot")
            return true
        end
        function I.HoldPrompt(M, I, p)
            local F, C, O = N()
            assert(O and (M.Parent and M.Enabled), "Prompt/karakter tidak siap")
            local function r()
                local I = M.Parent
                if I:IsA("Attachment") then
                    return I.WorldPosition
                end
                if I:IsA("BasePart") then
                    return I.Position
                end
                if I:IsA("Model") then
                    return (I:GetPivot()).Position
                end
            end
            local function n()
                local u = M.Parent and r()
                return G and (I() and (O.Parent == S.Character and (C.Health > 0 and (M.Enabled and (u and (O.Position - u).Magnitude <= M.MaxActivationDistance)))))
            end
            assert(n(), "Prompt di luar jangkauan")
            C:MoveTo(O.Position)
            if not p then
                C:UnequipTools()
            end
            M:InputHoldBegin()
            local o, A = pcall(function()
                local I = (os.clock() + math.max(0, M.HoldDuration)) + 0.1
                repeat
                    task.wait(0.03)
                    if not M.Parent or not M.Enabled then
                        return 
                    end
                    assert(n(), "Hold buah dibatalkan/keluar jangkauan")
                until os.clock() >= I
            end)
            pcall(function()
                M:InputHoldEnd()
            end)
            if not o then
                error(A, 0)
            end
        end
        function I.Status()
            return r
        end
        function I.Destroy()
            G = false
            I.Stop()
        end
        return I
    end
end)()
local F = u()
local C = (function()
    return function(M, S)
        local G = {
            Kind = "Fruit",
            Category = M.Fruits[1].Name,
            Selected = {
            },
            Targets = {
            },
        }
        local p, u, F, C = {
        }, true, false, 0
        local O, r, n, o = 0, 0, {
        }, "Market: OFF"
        local A = S.Ledger or {
            Spent = 0,
            Bought = 0,
            Attempts = {
            },
        }
        A.Spent, A.Bought, A.Attempts = A.Spent or 0, A.Bought or 0, A.Attempts or {
        }
        local function N(M)
            return type(M) == "number" and (M == M and (M > -math.huge and M < math.huge))
        end
        local function V(M)
            return S.Alive() and (M == nil or M == C)
        end
        local function Y(M, ...)
            local I, G = pcall(S.Request, M, ...)
            if I and type(G) == "table" then
                return G
            end
        end
        local function Z(M)
            C, O = C + 1, 0
            if M then
                r, n = 0, {
                }
            end
        end
        local function m(I)
            if type(I) ~= "string" or #I > 2048 then
                return 
            end
            local p, u = pcall(S.Decode, I)
            if not p or type(u) ~= "table" or #u ~= 4 or type(u[3]) ~= "string" or u[3] == "" or #u[3] > 512 or type(u[4]) ~= "string" then
                return 
            end
            local F = false
            if u[1] == "Pet" then
                for M, z in ipairs(M.Tiers) do
                    if z == u[2] then
                        F = true
                        break
                    end
                end
            elseif u[1] == "Egg" then
                for M, S in ipairs(M.Eggs) do
                    if S.Key == u[2] then
                        F = true
                        break
                    end
                end
            elseif u[1] == "Fruit" then
                for M, S in ipairs(M.Fruits) do
                    if S.Name == u[2] then
                        F = true
                        break
                    end
                end
            end
            if F then
                return {
                    Kind = u[1],
                    Category = u[2],
                    Key = u[3],
                    Label = u[4],
                    Choice = I,
                }
            end
        end
        local function K(S)
            local p = S.Name or G.Category
            if G.Kind == "Egg" then
                for M, S in ipairs(M.Eggs) do
                    if S.Key == G.Category then
                        p = S.Name
                        break
                    end
                end
            end
            local u = string.format("%s | %s | Giant %s%%", tostring(p), tostring(S.Mutation or "Normal"), tostring(S.Giant or 0))
            if N(S.XP) then

            end
            return u
        end
        function G.CategoryOptions()
            local I = {
            }
            if G.Kind == "Pet" then
                for M, S in ipairs(M.Tiers) do
                    I[#I + 1] = {
                        key = S,
                        label = S,
                    }
                end
            elseif G.Kind == "Egg" then
                for M, S in ipairs(M.Eggs) do
                    I[#I + 1] = {
                        key = S.Key,
                        label = S.Name,
                    }
                end
            else
                for M, S in ipairs(M.Fruits) do
                    I[#I + 1] = {
                        key = S.Name,
                        label = S.Name,
                    }
                end
            end
            return I
        end
        function G.SetKind(M)
            if M ~= "Pet" and (M ~= "Egg" and M ~= "Fruit") then
                return false
            end
            if G.Kind == M then
                return true
            end
            G.Kind = M
            G.Category = (G.CategoryOptions())[1].key
            p, u = {
            }, true
            Z()
            return true
        end
        function G.SetCategory(M)
            for S, I in ipairs(G.CategoryOptions()) do
                if I.key == M then
                    if G.Category ~= M then
                        G.Category, p, u = M, {
                        }, true
                        Z()
                    end
                    return true
                end
            end
            return false
        end
        function G.SetSelection(M)
            local p, u, F = {
            }, {
            }, {
            }
            local C = {
            }
            if type(M) == "table" then
                for M, S in pairs(M) do
                    if type(M) == "string" and S == true then
                        C[#C + 1] = M
                    end
                end
            end
            table.sort(C)
            for M, I in ipairs(C) do
                local G = m(I)
                if G then
                    local M = S.Encode({
                        G.Kind,
                        G.Category,
                        G.Key,
                    })
                    if not F[M] then
                        F[M], u[I] = true, true
                        p[#p + 1] = G
                    end
                end
            end
            table.clear(G.Selected)
            for M in pairs(u) do
                G.Selected[M] = true
            end
            G.Targets = p
            Z(true)
            return #p
        end
        function G.Pick(M)
            if M == "None" then
                G.SetSelection({
                })
                return true
            end
            local I = m(M)
            if not I or I.Kind ~= G.Kind or I.Category ~= G.Category then
                return false
            end
            G.SetSelection({
                [M] = true,
            })
            return true
        end
        function G.ItemOptions()
            local M, I, u, F, C = {
            }, {
            }, {
            }, {
            }, {
            }
            local O = S.Catalog and S.Catalog(G.Kind, G.Category) or {
            }
            for M, S in ipairs(O) do
                if type(S.Key) == "string" and type(S.Source) == "string" then
                    C[S.Key] = S.Source
                end
            end
            for M, S in ipairs({
                p,
                O,
            }) do
                for M, S in ipairs(S) do
                    if type(S.Key) == "string" and (S.Key ~= "" and not F[S.Key]) then
                        F[S.Key] = true
                        u[#u + 1] = S
                    end
                end
            end
            for p, u in ipairs(u) do
                if type(u.Key) == "string" and u.Key ~= "" then
                    local p = K(u)
                    if C[u.Key] then

                    end
                    local F = S.Encode({
                        G.Kind,
                        G.Category,
                        u.Key,
                        p,
                    })
                    for M, S in ipairs(G.Targets) do
                        if S.Kind == G.Kind and (S.Category == G.Category and u.Key == S.Key) then
                            F, I[S.Choice] = S.Choice, true
                            break
                        end
                    end
                    M[#M + 1] = {
                        key = F,
                        label = G.Kind .. (" | " .. (G.Category .. (" | " .. p))),
                    }
                end
            end
            for S, G in ipairs(G.Targets) do
                if not I[G.Choice] then
                    M[#M + 1] = {
                        key = G.Choice,
                        label = G.Kind .. (" | " .. (G.Category .. (" | " .. G.Label))),
                    }
                end
            end
            return M
        end
        function G.Refresh()
            u = true
        end
        function G.Eligible(M, I)
            I = I or G.Targets[1]
            if not S.GetSetting("AutoBuyMarket") or not I or G.Selected[I.Choice] ~= true or A.Uncertain then
                return false
            end
            local u = S.GetSetting("MarketMaxPrice")
            local F = S.GetSetting("MarketSessionBudget")
            local C = S.Balance()
            if not N(u) or u <= 0 or u > 1000000000000 or not N(F) or F < 0 or not N(C) or C < 0 then
                return false
            end
            if type(M) ~= "table" or type(M.Id) ~= "string" or M.Id == "" or M.Mine ~= false or M.Currency ~= nil and M.Currency ~= "Points" or not N(M.Price) or M.Price <= 0 or M.Price > u or M.Price > C or F > 0 and A.Spent + M.Price > F then
                return false
            end
            if M.EndsAt ~= nil and (not N(M.EndsAt) or M.EndsAt <= S.ServerTime()) then
                return false
            end
            if A.Attempts[M.Id] then
                return false
            end
            return true
        end
        local function d()
            local I, F = S.Clock(), C
            if I < O or not V(F) then
                return 
            end
            O = I + 10
            for M, S in pairs(A.Attempts) do
                if N(S) and S <= I then
                    A.Attempts[M] = nil
                end
            end
            if u then
                u = false
                o = "Market: memuat daftar item"
                local S = Y("groups", G.Kind, "Points", G.Category, true)
                if not V(F) then
                    return 
                end
                if S and (S.ok == true and type(S.groups) == "table") then
                    p = S.groups
                else
                    u = true
                    o = "Market: gagal memuat daftar; mencoba lagi"
                    return 
                end
            end
            if not S.GetSetting("AutoBuyMarket") then
                o = "Market: OFF"
                return 
            end
            if A.Uncertain then
                o = "Market: hasil beli belum jelas; periksa transaksi game"
                return 
            end
            local Z = S.GetSetting("MarketMaxPrice")
            if not N(Z) or Z <= 0 or Z > 1000000000000 then
                o = "Market: isi maksimum harga Poin di atas 0"
                return 
            end
            if #G.Targets == 0 then
                o = "Market: pilih minimal satu item"
                return 
            end
            r = r % #G.Targets + 1
            local m = G.Targets[r]
            local K = n[m.Choice] or 1
            local d = S.GetSetting("MarketSessionBudget")
            if not N(d) or d < 0 then
                o = "Market: batas belanja tidak valid"
                return 
            end
            if d > 0 and A.Spent >= d then
                o = "Market: batas belanja sesi tercapai"
                return 
            end
            o = "Market: menunggu listing sesuai batas harga"
            local g = Y("offers", m.Kind, "Points", m.Category, m.Key, K)
            if not V(F) or not S.GetSetting("AutoBuyMarket") then
                return 
            end
            if not g or g.ok ~= true or type(g.entries) ~= "table" then
                o = "Market: " .. tostring(g and g.code or "gagal membaca listing")
                return 
            end
            local E
            for M, S in ipairs(g.entries) do
                if G.Eligible(S, m) and (not E or S.Price < E.Price) then
                    E = S
                end
            end
            if not E then
                local M = N(g.pages) and math.max(1, math.floor(g.pages)) or 1
                n[m.Choice] = K < M and K + 1 or 1
                return 
            end
            if not V(F) or not G.Eligible(E, m) then
                return 
            end
            A.Attempts[E.Id] = math.huge
            A.Uncertain = {
                Id = E.Id,
                Price = E.Price,
            }
            o = "Market: memproses pembelian " .. (tostring(E.Price) .. " Poin")
            local k = Y("buy", E.Id, "Points", E.Price)
            local t = k and k.code
            if t == "Bought" or t == "Inbox" then
                A.Spent, A.Bought = A.Spent + E.Price, A.Bought + 1
                A.Uncertain = nil
                A.Attempts[E.Id] = S.Clock() + 1800
                o = string.format("Market: %s | %d item | %s Poin", t, A.Bought, tostring(A.Spent))
            elseif t == "Refunded" or t == "Gone" or t == "PriceUp" or t == "NoPoints" or t == "Own" or t == "Bad" or t == "Locked" or t == "Trading" or t == "Carrying" or t == "Tutorial" or t == "BagFull" or t == "NoCash" or t == "Busy" or t == "Later" then
                A.Uncertain = nil
                A.Attempts[E.Id] = S.Clock() + (t == "Gone" and 1800 or 30)
                o = "Market: " .. t
            else
                o = "Market: hasil beli belum jelas; Auto Buy dihentikan"
                if V() then
                    S.Halt()
                end
            end
            n[m.Choice] = 1
        end
        function G.Tick()
            if F or not V() then
                return 
            end
            F = true
            local S, I = pcall(d)
            F = false
            if not S then
                error(I)
            end
        end
        function G.Status()
            return o
        end
        function G.Close()
            C = C + 1
        end
        return G
    end
end)()
local O = (function()
    return function(M, S)
        local G = {
        }
        local p = {
            EN = {
                waiting = "Waiting for event data",
                active = "Active",
                idle = "Inactive",
                ended = "The event season has ended",
                upcoming = "The event season has not started",
                status = "%s | %s",
                remaining = "Time remaining: %s",
                next = "Next event: %s | %s",
                noNext = "Waiting for the next event schedule",
                progress = "Christmas Tree: %s / %s chops",
                noProgress = "Christmas Tree: waiting for the event",
                inventory = "Spins: %s | Goblin Keys: %s | Carrying a gift: %s",
                yes = "Yes",
                no = "No",
                world = "Gifts on the ground: %s | Gifts in your pen: %s / %s | Ready to open: %s",
                mechanics = "Use an axe to chop the event Christmas Tree. Hold the pickup prompt to collect gifts, then place them in your pen. Santa's Gift takes %s to open; other gifts take %s. Gifts contain mutated Chestnut. Your pen holds up to %s gifts.",
                oddsTitle = "Santa's Gift odds",
                autoTitle = "Auto Santa",
                autoOff = "Off",
                autoWait = "Waiting for the event or an available gift",
                autoCounters = "Collected: %d | Placed: %d | Opened: %d",
                autoLoading = "Loading the Christmas Tree",
                autoWaitingTree = "Waiting for your plot or the Christmas Tree to load",
                autoApproaching = "Moving to the Christmas Tree",
                autoChopping = "Chopping the Christmas Tree: %s / %s",
                autoCollecting = "Collecting an event gift",
                autoReturning = "Returning with the gift",
                autoSecured = "The gift is secured in your inventory",
                autoPlacing = "Placing the gift in your pen",
                autoOpening = "Opening your ready gift",
                autoCharacter = "Waiting for your character",
                autoStopped = "Stopped: %s",
                autoUnconfirmed = "The action could not be confirmed. See diagnostics.",
                errorCharacter = "Your character is not ready.",
                errorRange = "The Christmas Tree is out of axe range.",
                errorAxe = "No axe was found.",
                errorPickup = "The gift pickup was not confirmed.",
                errorChanged = "Your character changed before the gift was secured.",
                errorUnsecured = "The gift is not secured yet. Travel and reset are blocked.",
                errorPlot = "Your plot is not available yet.",
                errorFull = "Your gift pen is full.",
                errorOwnership = "The gift does not belong to your inventory.",
                errorPlace = "The gift placement was not confirmed.",
                errorGiftId = "The gift owner or ID is invalid.",
                errorNotReady = "The gift is not ready to open.",
                errorOpenRange = "The gift is out of opening range.",
                errorRemote = "The gift service is unavailable.",
                errorOpen = "The gift opening was not confirmed.",
                errorMounted = "Dismount before starting Auto Santa.",
                errorTutorial = "Finish the tutorial before starting Auto Santa.",
            },
            ID = {
                waiting = "Menunggu data event",
                active = "Sedang berlangsung",
                idle = "Belum berlangsung",
                ended = "Periode event telah berakhir",
                upcoming = "Periode event belum dimulai",
                status = "%s | %s",
                remaining = "Waktu tersisa: %s",
                next = "Event berikutnya: %s | %s",
                noNext = "Menunggu jadwal event berikutnya",
                progress = "Pohon Natal: %s / %s tebasan",
                noProgress = "Pohon Natal: menunggu event dimulai",
                inventory = "Putaran: %s | Kunci Goblin: %s | Membawa hadiah: %s",
                yes = "Ya",
                no = "Tidak",
                world = "Hadiah di tanah: %s | Hadiah di kandang: %s / %s | Siap dibuka: %s",
                mechanics = "Gunakan kapak untuk menebang pohon Natal event. Tahan tombol interaksi untuk mengambil hadiah, lalu letakkan di kandang. Santa's Gift perlu %s sebelum dapat dibuka; hadiah lainnya perlu %s. Hadiah berisi Chestnut bermutasi. Kandang menampung hingga %s hadiah.",
                oddsTitle = "Peluang hadiah Santa's Gift",
                autoTitle = "Santa Otomatis",
                autoOff = "Nonaktif",
                autoWait = "Menunggu event atau hadiah yang tersedia",
                autoCounters = "Diambil: %d | Diletakkan: %d | Dibuka: %d",
                autoLoading = "Memuat pohon Natal",
                autoWaitingTree = "Menunggu lahan sendiri atau pohon Natal dimuat",
                autoApproaching = "Menuju pohon Natal",
                autoChopping = "Menebang pohon Natal: %s / %s",
                autoCollecting = "Mengambil hadiah event",
                autoReturning = "Membawa hadiah pulang",
                autoSecured = "Hadiah sudah tersimpan di inventaris",
                autoPlacing = "Meletakkan hadiah di kandang sendiri",
                autoOpening = "Membuka hadiah sendiri yang sudah matang",
                autoCharacter = "Menunggu karakter siap",
                autoStopped = "Dihentikan: %s",
                autoUnconfirmed = "Tindakan belum terkonfirmasi. Lihat diagnostik.",
                errorCharacter = "Karakter belum siap.",
                errorRange = "Pohon Natal berada di luar jangkauan kapak.",
                errorAxe = "Kapak tidak ditemukan.",
                errorPickup = "Pengambilan hadiah belum terkonfirmasi.",
                errorChanged = "Karakter berubah sebelum hadiah tersimpan.",
                errorUnsecured = "Hadiah belum tersimpan. Travel dan reset ditahan.",
                errorPlot = "Lahan sendiri belum tersedia.",
                errorFull = "Kandang hadiah sudah penuh.",
                errorOwnership = "Hadiah bukan milik inventaris sendiri.",
                errorPlace = "Penempatan hadiah belum terkonfirmasi.",
                errorGiftId = "Pemilik atau ID hadiah tidak valid.",
                errorNotReady = "Hadiah belum siap dibuka.",
                errorOpenRange = "Hadiah berada di luar jangkauan buka.",
                errorRemote = "Layanan hadiah tidak tersedia.",
                errorOpen = "Pembukaan hadiah belum terkonfirmasi.",
                errorMounted = "Turun dari tunggangan sebelum menjalankan Santa Otomatis.",
                errorTutorial = "Selesaikan tutorial sebelum menjalankan Santa Otomatis.",
            },
            VI = {
                waiting = "Đang chờ dữ liệu sự kiện",
                active = "Đang diễn ra",
                idle = "Chưa diễn ra",
                ended = "Mùa sự kiện đã kết thúc",
                upcoming = "Mùa sự kiện chưa bắt đầu",
                status = "%s | %s",
                remaining = "Thời gian còn lại: %s",
                next = "Sự kiện tiếp theo: %s | %s",
                noNext = "Đang chờ lịch sự kiện tiếp theo",
                progress = "Cây Giáng Sinh: %s / %s nhát chặt",
                noProgress = "Cây Giáng Sinh: đang chờ sự kiện",
                inventory = "Lượt quay: %s | Chìa khóa Goblin: %s | Đang mang quà: %s",
                yes = "Có",
                no = "Không",
                world = "Quà trên mặt đất: %s | Quà trong chuồng: %s / %s | Có thể mở: %s",
                mechanics = "Dùng rìu chặt cây Giáng Sinh của sự kiện. Giữ nút tương tác để nhặt quà rồi đặt vào chuồng. Quà Santa cần %s trước khi mở; các quà khác cần %s. Quà chứa Chestnut đột biến. Chuồng chứa tối đa %s phần quà.",
                oddsTitle = "Tỷ lệ phần thưởng từ Quà Santa",
                autoTitle = "Santa tự động",
                autoOff = "Tắt",
                autoWait = "Đang chờ sự kiện hoặc quà có sẵn",
                autoCounters = "Đã nhặt: %d | Đã đặt: %d | Đã mở: %d",
                autoLoading = "Đang tải cây Giáng Sinh",
                autoWaitingTree = "Đang chờ tải khu đất của bạn hoặc cây Giáng Sinh",
                autoApproaching = "Đang đến cây Giáng Sinh",
                autoChopping = "Đang chặt cây Giáng Sinh: %s / %s",
                autoCollecting = "Đang nhặt quà sự kiện",
                autoReturning = "Đang mang quà về",
                autoSecured = "Quà đã được cất vào túi đồ",
                autoPlacing = "Đang đặt quà vào chuồng của bạn",
                autoOpening = "Đang mở quà đã sẵn sàng của bạn",
                autoCharacter = "Đang chờ nhân vật sẵn sàng",
                autoStopped = "Đã dừng: %s",
                autoUnconfirmed = "Chưa xác nhận được thao tác. Hãy xem chẩn đoán.",
                errorCharacter = "Nhân vật chưa sẵn sàng.",
                errorRange = "Cây Giáng Sinh nằm ngoài tầm rìu.",
                errorAxe = "Không tìm thấy rìu.",
                errorPickup = "Chưa xác nhận được việc nhặt quà.",
                errorChanged = "Nhân vật đã thay đổi trước khi cất được quà.",
                errorUnsecured = "Quà chưa được cất. Di chuyển nhanh và đặt lại bị chặn.",
                errorPlot = "Khu đất của bạn chưa sẵn sàng.",
                errorFull = "Chuồng quà đã đầy.",
                errorOwnership = "Quà không thuộc túi đồ của bạn.",
                errorPlace = "Chưa xác nhận được việc đặt quà.",
                errorGiftId = "Chủ sở hữu hoặc mã quà không hợp lệ.",
                errorNotReady = "Quà chưa thể mở.",
                errorOpenRange = "Quà nằm ngoài phạm vi mở.",
                errorRemote = "Dịch vụ quà tặng chưa khả dụng.",
                errorOpen = "Chưa xác nhận được việc mở quà.",
                errorMounted = "Hãy xuống thú cưỡi trước khi bật Santa tự động.",
                errorTutorial = "Hãy hoàn thành hướng dẫn trước khi bật Santa tự động.",
            },
            TH = {
                waiting = "กำลังรอข้อมูลอีเวนต์",
                active = "กำลังดำเนินอยู่",
                idle = "ยังไม่เริ่ม",
                ended = "ฤดูกาลอีเวนต์สิ้นสุดแล้ว",
                upcoming = "ฤดูกาลอีเวนต์ยังไม่เริ่ม",
                status = "%s | %s",
                remaining = "เวลาที่เหลือ: %s",
                next = "อีเวนต์ถัดไป: %s | %s",
                noNext = "กำลังรอตารางอีเวนต์ถัดไป",
                progress = "ต้นคริสต์มาส: %s / %s ครั้ง",
                noProgress = "ต้นคริสต์มาส: รออีเวนต์เริ่ม",
                inventory = "จำนวนสปิน: %s | กุญแจ Goblin: %s | กำลังถือของขวัญ: %s",
                yes = "ใช่",
                no = "ไม่",
                world = "ของขวัญบนพื้น: %s | ของขวัญในคอก: %s / %s | พร้อมเปิด: %s",
                mechanics = "ใช้ขวานตัดต้นคริสต์มาสของอีเวนต์ กดปุ่มโต้ตอบค้างไว้เพื่อเก็บของขวัญแล้วนำไปวางในคอก ของขวัญ Santa ใช้เวลา %s ก่อนเปิด ส่วนของขวัญอื่นใช้เวลา %s ของขวัญมี Chestnut กลายพันธุ์ คอกรองรับของขวัญได้สูงสุด %s ชิ้น",
                oddsTitle = "โอกาสได้รับรางวัลจากของขวัญ Santa",
                autoTitle = "Santa อัตโนมัติ",
                autoOff = "ปิด",
                autoWait = "กำลังรออีเวนต์หรือของขวัญ",
                autoCounters = "เก็บแล้ว: %d | วางแล้ว: %d | เปิดแล้ว: %d",
                autoLoading = "กำลังโหลดต้นคริสต์มาส",
                autoWaitingTree = "กำลังรอโหลดแปลงของคุณหรือต้นคริสต์มาส",
                autoApproaching = "กำลังไปยังต้นคริสต์มาส",
                autoChopping = "กำลังตัดต้นคริสต์มาส: %s / %s",
                autoCollecting = "กำลังเก็บของขวัญอีเวนต์",
                autoReturning = "กำลังนำของขวัญกลับ",
                autoSecured = "ของขวัญอยู่ในคลังแล้ว",
                autoPlacing = "กำลังวางของขวัญในคอกของคุณ",
                autoOpening = "กำลังเปิดของขวัญของคุณที่พร้อมแล้ว",
                autoCharacter = "กำลังรอตัวละครพร้อม",
                autoStopped = "หยุดแล้ว: %s",
                autoUnconfirmed = "ยังยืนยันการทำงานไม่ได้ โปรดดูข้อมูลวินิจฉัย",
                errorCharacter = "ตัวละครยังไม่พร้อม",
                errorRange = "ต้นคริสต์มาสอยู่นอกระยะขวาน",
                errorAxe = "ไม่พบขวาน",
                errorPickup = "ยังไม่ยืนยันการเก็บของขวัญ",
                errorChanged = "ตัวละครเปลี่ยนก่อนเก็บของขวัญสำเร็จ",
                errorUnsecured = "ยังเก็บของขวัญไม่สำเร็จ จึงระงับการเดินทางและรีเซ็ต",
                errorPlot = "แปลงของคุณยังไม่พร้อม",
                errorFull = "คอกของขวัญเต็มแล้ว",
                errorOwnership = "ของขวัญไม่ได้อยู่ในคลังของคุณ",
                errorPlace = "ยังไม่ยืนยันการวางของขวัญ",
                errorGiftId = "เจ้าของหรือรหัสของขวัญไม่ถูกต้อง",
                errorNotReady = "ของขวัญยังไม่พร้อมเปิด",
                errorOpenRange = "ของขวัญอยู่นอกระยะเปิด",
                errorRemote = "บริการของขวัญไม่พร้อมใช้งาน",
                errorOpen = "ยังไม่ยืนยันการเปิดของขวัญ",
                errorMounted = "ลงจากสัตว์ขี่ก่อนเปิด Santa อัตโนมัติ",
                errorTutorial = "ทำบทสอนให้เสร็จก่อนเปิด Santa อัตโนมัติ",
            },
            PH = {
                waiting = "Naghihintay ng datos ng event",
                active = "Kasalukuyang nagaganap",
                idle = "Hindi pa nagsisimula",
                ended = "Tapos na ang season ng event",
                upcoming = "Hindi pa nagsisimula ang season ng event",
                status = "%s | %s",
                remaining = "Natitirang oras: %s",
                next = "Susunod na event: %s | %s",
                noNext = "Naghihintay ng iskedyul ng susunod na event",
                progress = "Christmas Tree: %s / %s na taga",
                noProgress = "Christmas Tree: hinihintay ang pagsisimula ng event",
                inventory = "Mga spin: %s | Mga susi ng Goblin: %s | May dalang regalo: %s",
                yes = "Oo",
                no = "Wala",
                world = "Mga regalo sa lupa: %s | Mga regalo sa iyong pen: %s / %s | Handa nang buksan: %s",
                mechanics = "Gumamit ng palakol para putulin ang Christmas Tree ng event. Pindutin nang matagal ang interaction button para kunin ang regalo, saka ilagay ito sa pen. Aabutin ng %s bago mabuksan ang Santa's Gift; %s naman para sa ibang regalo. May mutated Chestnut sa mga regalo. Hanggang %s regalo ang kasya sa pen.",
                oddsTitle = "Mga tsansa ng Santa's Gift",
                autoTitle = "Awtomatikong Santa",
                autoOff = "Naka-off",
                autoWait = "Naghihintay ng event o regalong makukuha",
                autoCounters = "Nakuha: %d | Nailagay: %d | Nabuksan: %d",
                autoLoading = "Nilo-load ang Christmas Tree",
                autoWaitingTree = "Hinihintay ma-load ang iyong lote o ang Christmas Tree",
                autoApproaching = "Papunta sa Christmas Tree",
                autoChopping = "Pinuputol ang Christmas Tree: %s / %s",
                autoCollecting = "Kinukuha ang regalo ng event",
                autoReturning = "Iniuuwi ang regalo",
                autoSecured = "Naitago na ang regalo sa imbentaryo",
                autoPlacing = "Inilalagay ang regalo sa iyong pen",
                autoOpening = "Binubuksan ang iyong regalong handa na",
                autoCharacter = "Hinihintay maging handa ang iyong karakter",
                autoStopped = "Itinigil: %s",
                autoUnconfirmed = "Hindi makumpirma ang aksyon. Tingnan ang diagnostics.",
                errorCharacter = "Hindi pa handa ang iyong karakter.",
                errorRange = "Hindi abot ng palakol ang Christmas Tree.",
                errorAxe = "Walang nahanap na palakol.",
                errorPickup = "Hindi nakumpirma ang pagkuha ng regalo.",
                errorChanged = "Nagbago ang iyong karakter bago maitago ang regalo.",
                errorUnsecured = "Hindi pa naitatago ang regalo. Naka-block ang travel at reset.",
                errorPlot = "Hindi pa handa ang iyong lote.",
                errorFull = "Puno na ang pen ng mga regalo.",
                errorOwnership = "Hindi sa iyong imbentaryo ang regalo.",
                errorPlace = "Hindi nakumpirma ang paglalagay ng regalo.",
                errorGiftId = "Hindi wasto ang may-ari o ID ng regalo.",
                errorNotReady = "Hindi pa handang buksan ang regalo.",
                errorOpenRange = "Hindi abot ang regalo para buksan.",
                errorRemote = "Hindi available ang serbisyo ng mga regalo.",
                errorOpen = "Hindi nakumpirma ang pagbukas ng regalo.",
                errorMounted = "Bumaba muna sa mount bago simulan ang Awtomatikong Santa.",
                errorTutorial = "Tapusin muna ang tutorial bago simulan ang Awtomatikong Santa.",
            },
        }
        local function u(M, S)
            if type(M) == "number" and (M == M and (M > -math.huge and M < math.huge)) then
                return M
            end
            return S
        end
        local function F(M)
            return math.max(0, math.floor(u(M, 0)))
        end
        local C = {
            OFF = "autoWait",
            ["Memuat Christmas Tree"] = "autoLoading",
            ["Menunggu plot / Christmas Tree termuat"] = "autoWaitingTree",
            ["Menuju Christmas Tree"] = "autoApproaching",
            ["Mengambil Event Gift"] = "autoCollecting",
            ["Membawa gift ke titik pulang"] = "autoReturning",
            ["Gift secured di inventory"] = "autoSecured",
            ["Menaruh gift di pen sendiri"] = "autoPlacing",
            ["Membuka gift matang milik sendiri"] = "autoOpening",
            ["Menunggu karakter event"] = "autoCharacter",
        }
        local O = {
            ["Karakter event belum siap"] = "errorCharacter",
            ["Christmas Tree di luar jangkauan kapak"] = "errorRange",
            ["Kapak event tidak ditemukan"] = "errorAxe",
            ["Karakter berubah saat mengambil gift"] = "errorChanged",
            ["Pickup gift belum terkonfirmasi; event dihentikan"] = "errorPickup",
            ["Karakter carry gift belum siap"] = "errorCharacter",
            ["Karakter berubah saat return gift; bukan bukti secured"] = "errorChanged",
            ["Gift belum masuk inventory; teleport/reset ditahan"] = "errorUnsecured",
            ["Plot sendiri belum tersedia"] = "errorPlot",
            ["Pen gift sudah penuh"] = "errorFull",
            ["Gift bukan milik inventory sendiri"] = "errorOwnership",
            ["Penempatan gift belum terkonfirmasi; tidak mengulang aktivasi"] = "errorPlace",
            ["Owner / ID gift tidak valid"] = "errorGiftId",
            ["Gift belum matang"] = "errorNotReady",
            ["Gift di luar jangkauan buka"] = "errorOpenRange",
            ["Remote HolidayGifts tidak tersedia"] = "errorRemote",
            ["Open gift belum terkonfirmasi; event dihentikan"] = "errorOpen",
            ["Turun dari mount sebelum Auto Santa"] = "errorMounted",
            ["Selesaikan tutorial sebelum Auto Santa"] = "errorTutorial",
            ["Frame pen sendiri belum tersedia"] = "errorPlot",
        }
        function G.Text(M, S, ...)
            local G = p[S] or p.EN
            local u = G[M] or p.EN[M]
            assert(type(u) == "string", "Unknown Event text key: " .. tostring(M))
            if select("#", ...) > 0 then
                return string.format(u, ...)
            end
            return u
        end
        function G.FormatAuto(M, S)
            local G = p[S] or p.EN
            local u = M.Stage or "OFF"
            local r = C[u]
            local n, o = u:match("^Menebang Christmas Tree (%d+)/(%d+)$")
            local A = r and G[r] or n and string.format(G.autoChopping, n, o)
            local N
            if not A then
                for M, z in pairs(O) do
                    if u:find(M, 1, true) then
                        N = G[z]
                        break
                    end
                end
                N = N or G.autoUnconfirmed
            end
            if not M.Enabled then
                A = N and string.format(G.autoStopped, N) or G.autoOff
            elseif not M.Busy and not M.Wants then
                A = G.autoWait
            elseif N then
                A = string.format(G.autoStopped, N)
            end
            local V = G["autoTitle("] .. ("): " .. A)
            if M.Enabled then
                local S = M.Completed or {
                }
            end
            return V
        end
        function G.Clock(M)
            M = F(M)
            return string.format("%02d:%02d:%02d", math.floor(M / 3600), math.floor(M / 60) % 60, M % 60)
        end
        function G.Read()
            local I, G = S.Event(), S.Player()
            local p = u(S.Now(), 0)
            local C = {
                Known = type(I) == "table",
                Now = p,
                State = "waiting",
                Active = false,
                Spins = F(G.HolidaySpins),
                Keys = F(G.HolidayKeys),
                Carry = G.CarriedGift ~= nil,
            }
            if not C.Known then
                return C
            end
            local O = p + u(I.Offset, 0)
            C.Now = O
            local r, n = u(I.Starts), u(I.Ends)
            local o = r ~= nil and (n ~= nil and (r <= O and O < n))
            C.State = n and (O >= n and "ended") or r and (O < r and "upcoming") or "idle"
            C.Kind = I.Kind == "Big" and "Big" or I.Kind == "Medium" and "Medium" or nil
            local A = u(I.To, 0)
            C.Active = o and (I.Open == true and (C.Kind ~= nil and A > O))
            if C.Active then
                C.State, C.Remaining = "active", A - O
            end
            local N = u(I.Next)
            if o and (N and (N > O and (I.NextKind == "Big" or I.NextKind == "Medium"))) then
                C.NextKind, C.NextIn = I.NextKind, N - O
            end
            C.Need = F(I.GiantNeed)
            C.Chops = math.min(F(I.GiantChops), C.Need)
            C.World = S.Counts(p)
            return C
        end
        function G.Format(I, C)
            local r = p[C] or p.EN
            local n = S.Names or {
                Big = "Santa's Night",
                Medium = "Sleigh Visit",
            }
            local o = M.World.Gift
            local A = I.Active and n[I.Kind] or "Santa's Night"
            local N = {
                Status = string.format(r.status, A, r[I.State]),
                Remaining = I.Active and string.format(r.remaining, G.Clock(I.Remaining)) or "",
                Next = I.NextIn and string.format(r.next, n[I.NextKind], G.Clock(I.NextIn)) or r.noNext,
                Progress = I.Active and (I.Kind == "Big" and (I.Need > 0 and string.format(r.progress, I.Chops, I.Need))) or r.noProgress,
                Inventory = string.format(r.inventory, I.Spins, I.Keys, I.Carry and r.yes or r.no),
                Mechanics = string.format(r.mechanics, G.Clock(o.Santa.OpenSeconds), G.Clock(o.OpenSeconds), F(o.PenMax)),
            }
            local V = I.World or {
            }
            N.World = string.format(r.world, F(V.Ground), F(V.Pen), F(o.PenMax), F(V.Ready))
            local Y = {
            }
            for M, S in pairs(o.Santa.Odds) do
                if type(M) == "string" and (u(S) and (S >= 0 and S <= 100)) then
                    Y[#Y + 1] = {
                        Name = M,
                        Chance = S,
                    }
                end
            end
            table.sort(Y, function(M, S)
                return M.Chance == S.Chance and M.Name < S.Name or M.Chance > S.Chance
            end)
            local Z = {
            }
            for M, S in ipairs(Y) do
                Z[#Z + 1] = string.format("%s: %g%%", S.Name, S.Chance)
            end
            N.Odds = table.concat(Z, "\n")
            return N
        end
        return G
    end
end)()
local r = (function()
    return function(M, S)
        local G, p = S.Player, S.Navigation
        local u = game:GetService("CollectionService")
        local F = game:GetService("ReplicatedStorage")
        local C, O = M.World, M.World.Gift
        local r = {
            Busy = false,
            Stage = "OFF",
            Completed = {
                Picked = 0,
                Placed = 0,
                Opened = 0,
            },
        }
        local n, o = 0, 0
        local A = Vector3.new(66.777214050293, 3.0566403865814, -0.73816424608231)
        local function N()
            local S = G.Character
            local I = S and S:FindFirstChildOfClass("Humanoid")
            local p = S and S:FindFirstChild("HumanoidRootPart")
            if I and (p and I.Health > 0) then
                return S, I, p
            end
        end
        local function V()
            return S.Alive() and S.Enabled()
        end
        local function Y(M, S)
            return ((M - S) * Vector3.new(1, 0, 1)).Magnitude
        end
        local function Z(M)
            if M:IsA("BasePart") then
                return M.Position
            end
            if M:IsA("Model") then
                return (M:GetPivot()).Position
            end
        end
        local function m()
            local M = workspace:FindFirstChild("Plots")
            if M then
                for M, S in ipairs(M:GetChildren()) do
                    if S:GetAttribute("OwnerUserId") == G.UserId then
                        return S
                    end
                end
            end
        end
        local function K()
            local M = {
            }
            for S, I in pairs({
                G:FindFirstChildOfClass("Backpack"),
                G.Character,
            }) do
                for S, I in ipairs(I:GetChildren()) do
                    if I:IsA("Tool") and type(I:GetAttribute("HolidayGiftId")) == "string" then
                        M[#M + 1] = I
                    end
                end
            end
            return M
        end
        local function d()
            local M = {
            }
            for S, I in ipairs(u:GetTagged(O.PenTag)) do
                if I:IsDescendantOf(workspace) and (I:GetAttribute("OwnerUserId") == G.UserId and I:GetAttribute("OpenedAt") == nil) then
                    M[#M + 1] = I
                end
            end
            return M
        end
        local function g()
            local S = F:FindFirstChild("Holiday")
            if not S then
                return false
            end
            local I = workspace:GetServerTimeNow() + (tonumber(S:GetAttribute("Offset")) or 0)
            return S:GetAttribute("Open") == true and (S:GetAttribute("Kind") == "Big" and (I >= (tonumber(S:GetAttribute("Starts")) or math.huge) and (I < (tonumber(S:GetAttribute("Ends")) or 0) and I < (tonumber(S:GetAttribute("To")) or 0))))
        end
        function r.Decide(M, S)
            if not S or M.FruitCarry then
                return nil
            end
            if M.GiftCarry then
                return "Return"
            end
            if M.ReadyGift then
                return "Open"
            end
            if M.GiftTool and M.PenCount < M.PenMax then
                return "Place"
            end
            if M.GroundGift and M.PenCount < M.PenMax then
                return "Collect"
            end
            if M.BigOpen then
                return M.Tree and "Chop" or "Locate"
            end
            return nil
        end
        function r.Scene()
            if S.Scene then
                return S.Scene()
            end
            local I, p, C = N()
            local n = {
                FruitCarry = G:GetAttribute("CarriedFruit"),
                GiftCarry = G:GetAttribute("CarriedGift"),
                PenMax = O.PenMax,
                PenCount = 0,
                BigOpen = g(),
                Plot = m(),
            }
            local o = F:FindFirstChild("Holiday")
            local A = o and tonumber(o:GetAttribute("GiantNeed")) or 0
            if A > 0 and (tonumber(o:GetAttribute("GiantChops")) or 0) >= A then
                n.BigOpen = false
            end
            local V = d()
            n.PenCount = #V
            for M, S in ipairs(V) do
                local I = S:GetAttribute("ReadyAt")
                if type(I) == "number" and (I <= workspace:GetServerTimeNow() and (not n.ReadyGift or I < n.ReadyGift:GetAttribute("ReadyAt"))) then
                    n.ReadyGift = S
                end
            end
            n.GiftTool = (K())[1]
            local E = workspace:FindFirstChild("MyHolidayGifts")
            local k = math.huge
            if E and C then
                for M, S in ipairs(E:GetChildren()) do
                    local I = S:FindFirstChild("Carry", true)
                    local G = I and (I:IsA("ProximityPrompt") and Z(I.Parent))
                    if G and (I.Enabled and Y(G, C.Position) < k) then
                        k, n.GroundGift = Y(G, C.Position), I
                    end
                end
            end
            if n.BigOpen then
                for M, S in ipairs(u:GetTagged("HolidayTree")) do
                    if S:IsDescendantOf(workspace) and (S:GetAttribute("Kind") == "Giant" and (S:GetAttribute("FellAt") == nil and (tonumber(S:GetAttribute("Chops")) or 0) < (tonumber(S:GetAttribute("Need")) or 0))) then
                        n.Tree = S
                        r.TreeHint = Z(S)
                        break
                    end
                end
            end
            return n
        end
        function r.Wants()
            if not V() then
                return false
            end
            return r.Decide(r.Scene(), true) ~= nil
        end
        local function E(M)
            local I = workspace:FindFirstChild("Lobby")
            local G = I and I:FindFirstChild("TreeZones")
            if G then
                for S, I in ipairs(G:GetChildren()) do
                    local G = I:FindFirstChild("Ground")
                    if G and G:IsA("BasePart") then
                        local S = G.CFrame:PointToObjectSpace(M)
                        if math.abs(S.X) <= G.Size.X / 2 and math.abs(S.Z) <= G.Size.Z / 2 then
                            return true
                        end
                    end
                end
            end
            return false
        end
        local function k(M, S)
            local G, p, u = N()
            assert(u, "Karakter event belum siap")
            local F = (u.Position - M) * Vector3.new(1, 0, 1)
            if F.Magnitude < 0.01 then
                F = Vector3.new(0, 0, 1)
            end
            return M + F.Unit * S
        end
        local function t(M, S, I)
            if not I() then
                return false
            end
            if G:GetAttribute("CarriedGift") ~= nil or G:GetAttribute("CarriedFruit") ~= nil then
                local S, G, u = N()
                return p.Walk(M, I, u, "Event: jalan saat carry", 2)
            end
            if S == "Base" then
                if not p.TravelBase(M, I) then
                    return false
                end
            elseif p.InTreeZone() then

            elseif E(M) then
                pcall(function()
                    G:RequestStreamAroundAsync(M, 2)
                end)
                if not I() then
                    return false
                end
                if not p.Depart(M, I, "Event Gift") then
                    return false
                end
            else
                if not p.TravelBase(M, I) then
                    return false
                end
            end
            local F, C, O = N()
            if not O or not I() then
                return false
            end
            return p.Walk(M, I, O, "Event: mendekati tujuan", 2)
        end
        local function L(M, S, I)
            local p = os.clock() + M
            repeat
                if not S() then
                    return false
                end
                if I() then
                    return true
                end
                task.wait(0.1)
            until os.clock() >= p
            return I()
        end
        local s = {
        }
        function s.Locate(M, I)
            r.Stage = "Memuat Christmas Tree"
            local u = M.Plot
            local F = r.TreeHint or u and S.PenPoint(u)
            if not F then
                r.Stage = "Menunggu plot / Christmas Tree termuat"
                return 
            end
            if not t(F, "Base", I) then
                return 
            end
            pcall(function()
                G:RequestStreamAroundAsync(r.TreeHint or F, 2)
            end)
            o = os.clock() + 3
        end
        function s.Chop(M, I)
            local F = M.Tree
            local function O()
                return I() and (F:IsDescendantOf(workspace) and (F:GetAttribute("FellAt") == nil and g()))
            end
            r.Stage = "Menuju Christmas Tree"
            local n = k(Z(F), (tonumber(F:GetAttribute("Radius")) or 7) + 4)
            if not t(n, "Base", O) then
                return 
            end
            local A, V, m = N()
            if not A or not O() then
                return 
            end
            assert(Y(m.Position, Z(F)) - (tonumber(F:GetAttribute("Radius")) or 0) <= C.Reach, "Christmas Tree di luar jangkauan kapak")
            local K
            for M, S in pairs({
                A,
                G:FindFirstChildOfClass("Backpack"),
            }) do
                for M, S in ipairs(S:GetChildren()) do
                    if S:IsA("Tool") and u:HasTag(S, "EggGameAxe") then
                        K = S
                        break
                    end
                end
                if K then
                    break
                end
            end
            assert(K, "Kapak event tidak ditemukan")
            if K.Parent ~= A then
                V:EquipTool(K)
            end
            if G:GetAttribute("Training") == true then
                V.Jump = true
                task.wait(0.2)
            end
            if not O() then
                return 
            end
            K:Activate()
            r.Stage = "Menebang Christmas Tree " .. (tostring(F:GetAttribute("Chops") or 0) .. ("/" .. tostring(F:GetAttribute("Need") or 500)))
            o = os.clock() + math.max(S.HitCooldown or 0.35, 0.35)
        end
        function s.Collect(M, S)
            local u = M.GroundGift
            local function F()
                return S() and (u:IsDescendantOf(workspace) and u.Enabled)
            end
            r.Stage = "Mengambil Event Gift"
            if not t(k(Z(u.Parent), 4), "Gift", F) then
                return 
            end
            if not F() then
                return 
            end
            local C = N()
            local O = #K()
            p.HoldPrompt(u, function()
                return S() and u:IsDescendantOf(workspace)
            end)
            if not S() then
                return 
            end
            local n = L(4, S, function()
                return G:GetAttribute("CarriedGift") ~= nil or #K() > O
            end)
            assert(N() == C, "Karakter berubah saat mengambil gift")
            assert(n, "Pickup gift belum terkonfirmasi; event dihentikan")
            r.Completed.Picked = r.Completed.Picked + 1
        end
        function s.Return(M, S)
            r.Stage = "Membawa gift ke titik pulang"
            local u, F, C = N()
            assert(C, "Karakter carry gift belum siap")
            local O, n = M.GiftCarry, #K()
            local o
            if p.InTreeZone() then
                o = p.GiftReturnBase(A, S, C)
            else
                o = p.Walk(A, S, C, "Event: pulang membawa gift", 2)
            end
            if not o or not S() then
                return 
            end
            local function V()
                if G:GetAttribute("CarriedGift") ~= nil then
                    return false
                end
                for M, S in ipairs(K()) do
                    if S:GetAttribute("HolidayGiftId") == O then
                        return true
                    end
                end
                return #K() > n
            end
            local Y = L(6, S, V)
            assert(N() == u, "Karakter berubah saat return gift; bukan bukti secured")
            assert(Y, "Gift belum masuk inventory; teleport/reset ditahan")
            p.CompleteReturn(A)
            r.Stage = "Gift secured di inventory"
        end
        function s.Place(M, I)
            local u = M.GiftTool
            assert(M.Plot, "Plot sendiri belum tersedia")
            r.Stage = "Menaruh gift di pen sendiri"
            if not t(S.PenPoint(M.Plot), "Base", I) then
                return 
            end
            if not I() then
                return 
            end
            local F, C = N()
            assert(F and #d() < O.PenMax, "Pen gift sudah penuh")
            assert(u.Parent == F or u.Parent == G:FindFirstChildOfClass("Backpack"), "Gift bukan milik inventory sendiri")
            local n, o = u:GetAttribute("HolidayGiftId"), {
            }
            for M, z in ipairs(d()) do
                o[z] = true
            end
            C:EquipTool(u)
            u:Activate()
            local A = L(5, I, function()
                for M, S in ipairs(d()) do
                    if S:GetAttribute("GiftId") == n or not o[S] and (u.Parent ~= F and u.Parent ~= G:FindFirstChildOfClass("Backpack")) then
                        return true
                    end
                end
                return false
            end)
            if not I() then
                return 
            end
            assert(A, "Penempatan gift belum terkonfirmasi; tidak mengulang aktivasi")
            r.Completed.Placed = r.Completed.Placed + 1
        end
        function s.Open(M, S)
            local p = M.ReadyGift
            r.Stage = "Membuka gift matang milik sendiri"
            if not t(k(Z(p), 4), "Base", S) then
                return 
            end
            local u, C, n = N()
            if not S() or not p:IsDescendantOf(workspace) then
                return 
            end
            local o, A = p:GetAttribute("GiftId"), p:GetAttribute("ReadyAt")
            assert(p:GetAttribute("OwnerUserId") == G.UserId and type(o) == "string", "Owner / ID gift tidak valid")
            assert(type(A) == "number" and (A <= workspace:GetServerTimeNow() and p:GetAttribute("OpenedAt") == nil), "Gift belum matang")
            assert(n and (n.Position - Z(p)).Magnitude <= O.OpenDistance, "Gift di luar jangkauan buka")
            local V = F.EggGame.Remotes:FindFirstChild("HolidayGifts")
            assert(V and V:IsA("RemoteEvent"), "Remote HolidayGifts tidak tersedia")
            V:FireServer("Open", o)
            local Y = L(5, S, function()
                return not p:IsDescendantOf(workspace) or p:GetAttribute("OpenedAt") ~= nil
            end)
            if not S() then
                return 
            end
            assert(Y, "Open gift belum terkonfirmasi; event dihentikan")
            r.Completed.Opened = r.Completed.Opened + 1
        end
        function r.Step()
            if r.Busy or not V() or os.clock() < o then
                return false
            end
            local I = r.Scene()
            local u = r.Decide(I, true)
            if not u or S.Blocked() then
                return false
            end
            if not S.Scene and not N() then
                r.Stage = "Menunggu karakter event"
                o = os.clock() + 0.5
                return false
            end
            local F = n
            local function C()
                return V() and F == n
            end
            r.Busy = true
            local O, A = pcall(function()
                S.BeforeMove()
                if not C() then
                    return 
                end
                if not S.Scene then
                    local S, I = N()
                    assert(I and not I.SeatPart, "Turun dari mount sebelum Auto Santa")
                    assert(G:GetAttribute("TutorialStep") == nil, "Selesaikan tutorial sebelum Auto Santa")
                    if G:GetAttribute("Training") == true then
                        I.Jump = true
                        task.wait(0.2)
                    end
                end
                _G._lzy_fix = (S.Actions or s)[u](I, C)
            end)
            if not O then
                p.Stop()
                if not S.Scene then
                    pcall(function()
                        local S, I, G = N()
                        if I then
                            I:MoveTo(G.Position)
                        end
                    end)
                end
            end
            r.Busy = false
            if not O and C() then
                r.Stage = tostring(A)
                S.Report(A)
                S.Stop()
            end
            return true
        end
        function r.Cancel()
            n = n + 1
            if r.Busy then
                p.Stop()
            end
        end
        function r.Status()
            if S.FormatStatus then
                return S.FormatStatus({
                    Enabled = S.Enabled(),
                    Stage = r.Stage,
                    Busy = r.Busy,
                    Wants = r.Wants(),
                    Completed = r.Completed,
                })
            end
            if not S.Enabled() then
                return "Auto Santa: OFF" .. (r.Stage ~= "OFF" and " | " .. r.Stage or "")
            end
            return "Auto Santa: " .. ((r.Busy and r.Stage or r.Wants() and (r.Stage ~= "OFF" and r.Stage) or "Menunggu event / gift") .. string.format(" | Pick %d | Place %d | Open %d", r.Completed.Picked, r.Completed.Placed, r.Completed.Opened))
        end
        return r
    end
end)()
local n = (function()
    return function(M)
        local I = M.Input or game:GetService("UserInputService")
        local G = M.VirtualInput or game:GetService("VirtualInputManager")
        local p = M.VirtualUser or game:GetService("VirtualUser")
        local u, F = M.Clock or os.clock, M.Wait or task.wait
        local C = Enum.KeyCode.F15
        local O, r = {
        }, {
            VIM = false,
            VU = false,
        }
        local n, o, A = 0, 0, 0
        local N, V, Y, Z = 0, false, false, false
        local m = {
            Ready = false,
            Pulses = 0,
            Method = "",
            LastError = "",
            LastSuccess = nil,
        }
        local K = {
        }
        local function d(M, z)
            O[#O + 1] = M:Connect(z)
        end
        d(I.InputBegan, function(M)
            if M.KeyCode == C then
                n = n + 1
            end
        end)
        d(I.InputEnded, function(M)
            if M.KeyCode == C then
                o = o + 1
            end
        end)
        local function g(S)
            return not V and (M.Alive() and (M.Enabled() and S == A))
        end
        local function E(M)
            if not r[M] then
                return true
            end
            local I, u
            if M == "VIM" then
                I, u = pcall(G.SendKeyEvent, G, false, C, false, game)
            else
                I, u = pcall(p.SetKeyUp, p, "0x7E")
            end
            if I then
                r[M] = false
            else
                m.LastError = tostring(u)
            end
            return I
        end
        local function k(M, S, I)
            local A, N = n, o
            local V, Y = pcall(function()
                if not g(S) then
                    return 
                end
                if M == "VU" then
                    p:CaptureController()
                end
                r[M] = true
                if M == "VIM" then
                    G:SendKeyEvent(true, C, false, game)
                else
                    p:SetKeyDown("0x7E")
                end
                F(0.05)
            end)
            local Z = E(M)
            if not V then
                m.LastError = tostring(Y)
                return false
            end
            if not Z or not g(S) then
                return false
            end
            if not I then
                return true
            end
            local K = u() + 0.35
            repeat
                if n > A and o > N then
                    return true
                end
                if not g(S) then
                    return false
                end
                F(0.025)
            until u() >= K
            m.LastError = "UserInputService did not confirm a balanced F15 input"
            return false
        end
        function K.Pulse()
            local I = A
            if Y or not g(I) then
                return false
            end
            Y, Z = true, true
            local G, p = pcall(function()
                local S = k("VIM", I, true)
                local G = "VirtualInputManager"
                if S and g(I) then
                    k("VU", I, false)
                elseif g(I) then
                    S, G = k("VU", I, true), "VirtualUser"
                end
                if not g(I) then
                    return false
                end
                m.Ready = S
                if S then
                    m.Pulses, m.LastSuccess, m.Method = m.Pulses + 1, u(), G
                    m.LastError = ""
                    N = u() + 45
                else
                    N = u() + 10
                end
                return S
            end)
            E("VIM")
            E("VU")
            Y = false
            if not G then
                m.Ready = false
                m.LastError = tostring(p)
                N = u() + 10
            end
            if not V and M.Updated then
                M.Updated(K.Status())
            end
            return G and p or false
        end
        function K.Changed()
            A, N, m.Ready = A + 1, 0, false
            if not M.Enabled() then
                E("VIM")
                E("VU")
            end
            if M.Updated then
                M.Updated(K.Status())
            end
        end
        function K.Tick()
            if V then
                return 
            end
            if not Y then
                E("VIM")
                E("VU")
            end
            if not M.Alive() then
                K.Destroy()
                return 
            end
            local I = M.Enabled()
            if not I then
                Z = false
                return 
            end
            if not Z then
                N = 0
                Z = true
            end
            if u() >= N then
                K.Pulse()
            end
        end
        function K.Status()
            return {
                Enabled = not V and M.Enabled(),
                Ready = m.Ready,
                Pulses = m.Pulses,
                LastSuccess = m.LastSuccess,
                Method = m.Method,
                LastError = m.LastError,
                Busy = Y,
            }
        end
        function K.Destroy()
            if V then
                return 
            end
            V, A, m.Ready = true, A + 1, false
            E("VIM")
            E("VU")
            for M, z in ipairs(O) do
                z:Disconnect()
            end
            if M.Updated then
                M.Updated(K.Status())
            end
        end
        d(M.Player.Idled, function()
            if not V and M.Enabled() then
                N = 0
            end
        end)
        return K
    end
end)()
local o = G(I, p(I, F), F, C, O, r, n)
local A = (function()
    return function(M)
        local I = {
            {
                "Auto Santa's Night",
                "Auto Santa's Night",
                "Tự động hóa Santa's Night",
                "เล่น Santa's Night อัตโนมัติ",
                "Otomatisasi Santa's Night",
                "Awtomatikong Santa's Night",
            },
            {
                "Auto Santa: OFF",
                "Auto Santa: OFF",
                "Tự động Santa: TẮT",
                "Santa อัตโนมัติ: ปิด",
                "Auto Santa: OFF",
                "Awtomatikong Santa: OFF",
            },
            {
                "Event",
                "Event",
                "Sự kiện",
                "อีเวนต์",
                "Event",
                "Kaganapan",
            },
            {
                "Inventory Event",
                "Event Inventory",
                "Túi sự kiện",
                "คลังอีเวนต์",
                "Inventory Event",
                "Imbentaryo ng Event",
            },
            {
                "Mekanik",
                "How it works",
                "Cách hoạt động",
                "วิธีเล่น",
                "Mekanik",
                "Paano gumagana",
            },
            {
                "Peluang Santa's Gift",
                "Santa's Gift odds",
                "Tỷ lệ Quà Santa",
                "โอกาสของขวัญ Santa",
                "Peluang Santa's Gift",
                "Tsansa ng Santa's Gift",
            },
            {
                "Refresh status Event",
                "Refresh event status",
                "Cập nhật trạng thái sự kiện",
                "รีเฟรชสถานะอีเวนต์",
                "Perbarui status event",
                "I-refresh ang katayuan ng event",
            },
            {
                "Menunggu data event",
                "Waiting for event data",
                "Đang chờ dữ liệu sự kiện",
                "กำลังรอข้อมูลอีเวนต์",
                "Menunggu data event",
                "Naghihintay ng datos ng event",
            },
            {
                "Chop Tree",
                "Chop Tree",
                "Chặt cây",
                "ตัดต้นไม้",
                "Tebang Pohon",
                "Pumutol ng Puno",
            },
            {
                "Eggs & Pets",
                "Eggs & Pets",
                "Trứng & Thú cưng",
                "ไข่และสัตว์เลี้ยง",
                "Telur & Pet",
                "Mga Itlog at Pet",
            },
            {
                "Upgrade",
                "Upgrades",
                "Nâng cấp",
                "อัปเกรด",
                "Peningkatan",
                "Mga Upgrade",
            },
            {
                "Inventory",
                "Inventory",
                "Túi đồ",
                "กระเป๋า",
                "Inventaris",
                "Imbentaryo",
            },
            {
                "Shop and Rewards",
                "Shop and Rewards",
                "Cửa hàng & Phần thưởng",
                "ร้านค้าและรางวัล",
                "Toko dan Hadiah",
                "Tindahan at Gantimpala",
            },
            {
                "Visual / ESP",
                "Visual / ESP",
                "Hiển thị / ESP",
                "การแสดงผล / ESP",
                "Visual / ESP",
                "Biswal / ESP",
            },
            {
                "Performance",
                "Performance",
                "Hiệu suất",
                "ประสิทธิภาพ",
                "Performa",
                "Pagganap",
            },
            {
                "Settings",
                "Settings",
                "Cài đặt",
                "ตั้งค่า",
                "Pengaturan",
                "Mga Setting",
            },
            {
                "UI Setting",
                "UI Settings",
                "Giao diện",
                "ตั้งค่า UI",
                "Pengaturan UI",
                "Mga Setting ng UI",
            },
            {
                "Travel Method",
                "Travel Method",
                "Cách di chuyển",
                "วิธีเดินทาง",
                "Metode Perjalanan",
                "Paraan ng Paglalakbay",
            },
            {
                "Reset",
                "Reset",
                "Hồi sinh",
                "เกิดใหม่",
                "Reset",
                "Muling Mabuhay",
            },
            {
                "Instant",
                "Instant",
                "Tức thì",
                "ทันที",
                "Instan",
                "Agad",
            },
            {
                "Godmode",
                "Godmode",
                "Godmode",
                "Godmode",
                "Godmode",
                "Godmode",
            },
            {
                "Auto Chop",
                "Auto Chop",
                "Tự chặt cây",
                "ตัดต้นไม้อัตโนมัติ",
                "Tebang Otomatis",
                "Awtomatikong Pagputol",
            },
            {
                "Zona tujuan (multi-select)",
                "Target areas (multi-select)",
                "Khu vực đích (chọn nhiều)",
                "พื้นที่เป้าหมาย (เลือกได้หลายรายการ)",
                "Zona tujuan (multi-pilih)",
                "Mga target na lugar (maramihan)",
            },
            {
                "Auto",
                "Auto",
                "Tự động",
                "อัตโนมัติ",
                "Otomatis",
                "Awtomatiko",
            },
            {
                "Prioritas",
                "Priority",
                "Ưu tiên",
                "ลำดับความสำคัญ",
                "Prioritas",
                "Prayoridad",
            },
            {
                "Nearest",
                "Nearest",
                "Gần nhất",
                "ใกล้ที่สุด",
                "Terdekat",
                "Pinakamalapit",
            },
            {
                "Farthest",
                "Farthest",
                "Xa nhất",
                "ไกลที่สุด",
                "Terjauh",
                "Pinakamalayo",
            },
            {
                "Lowest Health",
                "Lowest Health",
                "Máu thấp nhất",
                "พลังชีวิตต่ำสุด",
                "HP Terendah",
                "Pinakamababang HP",
            },
            {
                "Highest Zone",
                "Highest Zone",
                "Khu cao nhất",
                "โซนสูงสุด",
                "Zona Tertinggi",
                "Pinakamataas na Zone",
            },
            {
                "Mutasi",
                "Mutation",
                "Đột biến",
                "การกลายพันธุ์",
                "Mutasi",
                "Mutasyon",
            },
            {
                "All",
                "All",
                "Tất cả",
                "ทั้งหมด",
                "Semua",
                "Lahat",
            },
            {
                "All (none)",
                "All areas",
                "Mọi khu vực",
                "ทุกพื้นที่",
                "Semua area",
                "Lahat ng lugar",
            },
            {
                "Normal",
                "Normal",
                "Thường",
                "ปกติ",
                "Normal",
                "Normal",
            },
            {
                "Mutated",
                "Mutated",
                "Đột biến",
                "กลายพันธุ์",
                "Bermutasi",
                "May Mutasyon",
            },
            {
                "Collect Fruit",
                "Collect Fruit",
                "Nhặt trái cây",
                "เก็บผลไม้",
                "Kumpulkan Buah",
                "Mangolekta ng Prutas",
            },
            {
                "Auto Collect Fruit (All Areas)",
                "Auto Collect Fruit (All Areas)",
                "Tự nhặt quả (mọi khu)",
                "เก็บผลไม้อัตโนมัติ (ทุกพื้นที่)",
                "Kumpulkan Buah Otomatis (Semua Area)",
                "Awtomatikong Prutas (Lahat ng Lugar)",
            },
            {
                "Prioritas Auto Collect Fruit",
                "Fruit collection priority",
                "Ưu tiên nhặt quả",
                "ลำดับการเก็บผลไม้",
                "Prioritas Pengumpulan Buah",
                "Prayoridad sa Prutas",
            },
            {
                "Area Auto Collect",
                "Collection areas",
                "Khu vực nhặt quả",
                "พื้นที่เก็บผลไม้",
                "Area Pengumpulan",
                "Mga Lugar ng Pagkolekta",
            },
            {
                "Minimum Giant Auto Chop (%)",
                "Auto Chop minimum Giant (%)",
                "Giant tối thiểu tự chặt (%)",
                "Giant ขั้นต่ำตัดอัตโนมัติ (%)",
                "Minimum Giant Auto Chop (%)",
                "Minimum Giant ng Auto Chop (%)",
            },
            {
                "Minimum Giant Auto Collect (%)",
                "Auto Collect minimum Giant (%)",
                "Giant tối thiểu tự nhặt (%)",
                "Giant ขั้นต่ำเก็บอัตโนมัติ (%)",
                "Minimum Giant Auto Collect (%)",
                "Minimum Giant ng Auto Collect (%)",
            },
            {
                "Market",
                "Market",
                "Chợ",
                "ตลาด",
                "Market",
                "Merkado",
            },
            {
                "Auto Buy Market (Poin)",
                "Auto Buy Market (Points)",
                "Tự mua ở chợ (Điểm)",
                "ซื้อในตลาดอัตโนมัติ (แต้ม)",
                "Auto Buy Market (Poin)",
                "Awtomatikong Bili sa Merkado (Puntos)",
            },
            {
                "Jenis item Market",
                "Market item type",
                "Loại vật phẩm ở chợ",
                "ประเภทไอเทมตลาด",
                "Jenis item Market",
                "Uri ng Item sa Merkado",
            },
            {
                "Kategori Market",
                "Market category",
                "Danh mục chợ",
                "หมวดหมู่ตลาด",
                "Kategori Market",
                "Kategorya sa Merkado",
            },
            {
                "Item Market",
                "Market item",
                "Vật phẩm ở chợ",
                "ไอเทมตลาด",
                "Item Market",
                "Item sa Merkado",
            },
            {
                "Pilih item Market",
                "Select Market item",
                "Chọn vật phẩm ở chợ",
                "เลือกไอเทมตลาด",
                "Pilih item Market",
                "Pumili ng Item sa Merkado",
            },
            {
                "Maksimum harga per item (Poin)",
                "Maximum price per item (Points)",
                "Giá tối đa mỗi vật phẩm (Điểm)",
                "ราคาสูงสุดต่อไอเทม (แต้ม)",
                "Maksimum harga per item (Poin)",
                "Pinakamataas na Presyo Bawat Item (Puntos)",
            },
            {
                "Batas belanja sesi (0 = tanpa batas)",
                "Session spending limit (0 = unlimited)",
                "Giới hạn chi tiêu phiên (0 = vô hạn)",
                "วงเงินต่อเซสชัน (0 = ไม่จำกัด)",
                "Batas belanja sesi (0 = tanpa batas)",
                "Limitasyon sa Gastos ng Session (0 = walang limitasyon)",
            },
            {
                "Refresh daftar item Market",
                "Refresh Market items",
                "Làm mới vật phẩm ở chợ",
                "รีเฟรชรายการตลาด",
                "Refresh daftar item Market",
                "I-refresh ang mga Item sa Merkado",
            },
            {
                "Tidak ada item dipilih",
                "No items selected",
                "Chưa chọn vật phẩm",
                "ยังไม่ได้เลือกไอเทม",
                "Tidak ada item dipilih",
                "Walang napiling item",
            },
            {
                "Market: pilih minimal satu item",
                "Market: select at least one item",
                "Chợ: chọn ít nhất một vật phẩm",
                "ตลาด: เลือกอย่างน้อยหนึ่งไอเทม",
                "Market: pilih minimal satu item",
                "Merkado: pumili ng kahit isang item",
            },
            {
                "Market: OFF",
                "Market: OFF",
                "Chợ: TẮT",
                "ตลาด: ปิด",
                "Market: OFF",
                "Merkado: OFF",
            },
            {
                "Market: memuat daftar item",
                "Market: loading items",
                "Chợ: đang tải vật phẩm",
                "ตลาด: กำลังโหลดรายการ",
                "Market: memuat daftar item",
                "Merkado: naglo-load ng mga item",
            },
            {
                "Market: gagal memuat daftar; mencoba lagi",
                "Market: item list unavailable; retrying",
                "Chợ: không tải được; đang thử lại",
                "ตลาด: โหลดรายการไม่ได้ กำลังลองใหม่",
                "Market: gagal memuat daftar; mencoba lagi",
                "Merkado: hindi ma-load; sinusubukan muli",
            },
            {
                "Market: isi maksimum harga Poin di atas 0",
                "Market: set maximum Points price above 0",
                "Chợ: đặt giá Điểm tối đa lớn hơn 0",
                "ตลาด: ตั้งราคาสูงสุดมากกว่า 0",
                "Market: isi maksimum harga Poin di atas 0",
                "Merkado: magtakda ng presyong mas mataas sa 0",
            },
            {
                "Market: pilih item sesuai jenis dan kategori",
                "Market: select an item in the current category",
                "Chợ: chọn vật phẩm trong danh mục hiện tại",
                "ตลาด: เลือกไอเทมในหมวดหมู่ปัจจุบัน",
                "Market: pilih item sesuai jenis dan kategori",
                "Merkado: pumili ng item sa kasalukuyang kategorya",
            },
            {
                "Market: batas belanja tidak valid",
                "Market: invalid spending limit",
                "Chợ: giới hạn chi tiêu không hợp lệ",
                "ตลาด: วงเงินไม่ถูกต้อง",
                "Market: batas belanja tidak valid",
                "Merkado: di-wastong limitasyon sa gastos",
            },
            {
                "Market: batas belanja sesi tercapai",
                "Market: session spending limit reached",
                "Chợ: đã đạt giới hạn chi tiêu",
                "ตลาด: ถึงวงเงินต่อเซสชันแล้ว",
                "Market: batas belanja sesi tercapai",
                "Merkado: naabot ang limitasyon sa gastos",
            },
            {
                "Market: menunggu listing sesuai batas harga",
                "Market: waiting for listings within the price limit",
                "Chợ: đang chờ giá phù hợp giới hạn",
                "ตลาด: กำลังรอรายการที่อยู่ในวงเงิน",
                "Market: menunggu listing sesuai batas harga",
                "Merkado: naghihintay ng presyong pasok sa limitasyon",
            },
            {
                "Market: hasil beli belum jelas; periksa transaksi game",
                "Market: purchase unresolved; check game transactions",
                "Chợ: giao dịch chưa rõ; kiểm tra trong game",
                "ตลาด: ยังไม่ทราบผลซื้อ ตรวจสอบธุรกรรมในเกม",
                "Market: hasil beli belum jelas; periksa transaksi game",
                "Merkado: hindi pa tiyak ang bili; tingnan ang transaksyon",
            },
            {
                "Market: hasil beli belum jelas; Auto Buy dihentikan",
                "Market: purchase unresolved; Auto Buy stopped",
                "Chợ: giao dịch chưa rõ; đã dừng tự mua",
                "ตลาด: ยังไม่ทราบผลซื้อ หยุดซื้ออัตโนมัติแล้ว",
                "Market: hasil beli belum jelas; Auto Buy dihentikan",
                "Merkado: hindi pa tiyak ang bili; itinigil ang Auto Buy",
            },
            {
                "Minimum EXP Fruit",
                "Minimum fruit EXP",
                "EXP quả tối thiểu",
                "EXP ผลไม้ขั้นต่ำ",
                "EXP Buah Minimum",
                "Pinakamababang EXP ng Prutas",
            },
            {
                "Auto Train",
                "Auto Train",
                "Tự luyện tập",
                "ฝึกอัตโนมัติ",
                "Latihan Otomatis",
                "Awtomatikong Pagsasanay",
            },
            {
                "Auto Train + Bubble",
                "Auto Train + Bubbles",
                "Tự luyện tập + Bóng",
                "ฝึกอัตโนมัติ + ฟอง",
                "Latihan Otomatis + Bubble",
                "Awtomatikong Pagsasanay + Bubble",
            },
            {
                "Train When Idle",
                "Train When Idle",
                "Luyện tập khi rảnh",
                "ฝึกเมื่อว่าง",
                "Latihan Saat Senggang",
                "Magsanay Kapag Walang Gawain",
            },
            {
                "Auto Feed",
                "Auto Feed",
                "Tự cho ăn",
                "ให้อาหารอัตโนมัติ",
                "Beri Makan Otomatis",
                "Awtomatikong Pagpapakain",
            },
            {
                "Feed At (jumlah buah secured)",
                "Feed at (secured fruit count)",
                "Cho ăn khi đủ (quả an toàn)",
                "ให้อาหารเมื่อมีผลไม้ปลอดภัยครบ",
                "Beri Makan Saat (Jumlah Buah Aman)",
                "Pakainin Kapag (Bilang ng Ligtas na Prutas)",
            },
            {
                "Auto Take Egg (sudah mencapai target)",
                "Auto Take Egg (target reached)",
                "Tự lấy trứng đạt mục tiêu",
                "รับไข่อัตโนมัติเมื่อถึงเป้าหมาย",
                "Ambil Telur Otomatis (Target Tercapai)",
                "Awtomatikong Kunin ang Itlog (Naabot ang Target)",
            },
            {
                "Auto Place Eggs (maks. 4)",
                "Auto Place Eggs (max. 4)",
                "Tự đặt trứng (tối đa 4)",
                "วางไข่อัตโนมัติ (สูงสุด 4)",
                "Taruh Telur Otomatis (Maks. 4)",
                "Awtomatikong Maglagay ng Itlog (Hanggang 4)",
            },
            {
                "Auto Hatch egg siap",
                "Auto Hatch Ready Eggs",
                "Tự nở trứng sẵn sàng",
                "ฟักไข่ที่พร้อมอัตโนมัติ",
                "Tetaskan Telur Siap Otomatis",
                "Awtomatikong Pisain ang Handang Itlog",
            },
            {
                "Auto Equip Best (setiap 1 menit)",
                "Auto Equip Best (every minute)",
                "Tự trang bị tốt nhất (mỗi phút)",
                "สวมใส่ดีที่สุดอัตโนมัติ (ทุกนาที)",
                "Pakai Pet Terbaik Otomatis (Tiap Menit)",
                "Awtomatikong Gamitin ang Pinakamahusay (Bawat Minuto)",
            },
            {
                "Auto Take pet dari pen ke inventory",
                "Auto Move Pets from Pen to Inventory",
                "Tự lấy thú từ chuồng vào túi",
                "ย้ายสัตว์จากคอกเข้ากระเป๋าอัตโนมัติ",
                "Pindah Pet dari Pen ke Inventaris Otomatis",
                "Awtomatikong Ilipat ang Pet sa Imbentaryo",
            },
            {
                "Auto Sell",
                "Auto Sell",
                "Tự bán",
                "ขายอัตโนมัติ",
                "Jual Otomatis",
                "Awtomatikong Pagbebenta",
            },
            {
                "Auto Sell Pets",
                "Auto Sell Pets",
                "Tự bán thú cưng",
                "ขายสัตว์เลี้ยงอัตโนมัติ",
                "Jual Pet Otomatis",
                "Awtomatikong Ibenta ang Pet",
            },
            {
                "Rarity pet dijual",
                "Pet rarities to sell",
                "Độ hiếm thú cần bán",
                "ความหายากของสัตว์ที่จะขาย",
                "Rarity Pet yang Dijual",
                "Rarity ng Pet na Ibebenta",
            },
            {
                "Maksimum value jual (Cash)",
                "Maximum sale value (Cash)",
                "Giá bán tối đa (Cash)",
                "มูลค่าขายสูงสุด (Cash)",
                "Nilai Jual Maksimum (Cash)",
                "Pinakamataas na Halaga (Cash)",
            },
            {
                "Maksimum Giant (%)",
                "Maximum Giant (%)",
                "Giant tối đa (%)",
                "Giant สูงสุด (%)",
                "Giant Maksimum (%)",
                "Pinakamataas na Giant (%)",
            },
            {
                "Auto Upgrade",
                "Auto Upgrade",
                "Tự nâng cấp",
                "อัปเกรดอัตโนมัติ",
                "Peningkatan Otomatis",
                "Awtomatikong Pag-upgrade",
            },
            {
                "Auto Upgrade Incubator",
                "Auto Upgrade Incubators",
                "Tự nâng cấp máy ấp",
                "อัปเกรดตู้ฟักอัตโนมัติ",
                "Tingkatkan Inkubator Otomatis",
                "Awtomatikong I-upgrade ang Incubator",
            },
            {
                "Auto Upgrade Pen",
                "Auto Upgrade Pen",
                "Tự nâng cấp chuồng",
                "อัปเกรดคอกอัตโนมัติ",
                "Tingkatkan Pen Otomatis",
                "Awtomatikong I-upgrade ang Pen",
            },
            {
                "Auto Upgrade Training",
                "Auto Upgrade Training",
                "Tự nâng cấp luyện tập",
                "อัปเกรดการฝึกอัตโนมัติ",
                "Tingkatkan Latihan Otomatis",
                "Awtomatikong I-upgrade ang Pagsasanay",
            },
            {
                "Auto Unlock Incubator",
                "Auto Unlock Incubators",
                "Tự mở khóa máy ấp",
                "ปลดล็อกตู้ฟักอัตโนมัติ",
                "Buka Inkubator Otomatis",
                "Awtomatikong I-unlock ang Incubator",
            },
            {
                "Rewards",
                "Rewards",
                "Phần thưởng",
                "รางวัล",
                "Hadiah",
                "Mga Gantimpala",
            },
            {
                "Auto Claim All Rewards",
                "Auto Claim All Rewards",
                "Tự nhận mọi phần thưởng",
                "รับรางวัลทั้งหมดอัตโนมัติ",
                "Klaim Semua Hadiah Otomatis",
                "Awtomatikong Kunin Lahat ng Gantimpala",
            },
            {
                "Shop",
                "Shop",
                "Cửa hàng",
                "ร้านค้า",
                "Toko",
                "Tindahan",
            },
            {
                "Auto Buy Mount",
                "Auto Buy Mount",
                "Tự mua thú cưỡi",
                "ซื้อสัตว์ขี่อัตโนมัติ",
                "Beli Mount Otomatis",
                "Awtomatikong Bumili ng Mount",
            },
            {
                "Mount (Cash)",
                "Mount (Cash)",
                "Thú cưỡi (Cash)",
                "สัตว์ขี่ (Cash)",
                "Mount (Cash)",
                "Mount (Cash)",
            },
            {
                "Pilih Mount",
                "Select Mount",
                "Chọn thú cưỡi",
                "เลือกสัตว์ขี่",
                "Pilih Mount",
                "Pumili ng Mount",
            },
            {
                "Auto Buy Trails",
                "Auto Buy Trails",
                "Tự mua vệt sáng",
                "ซื้อรอยทางอัตโนมัติ",
                "Beli Trail Otomatis",
                "Awtomatikong Bumili ng Trail",
            },
            {
                "Trail (Cash)",
                "Trail (Cash)",
                "Vệt sáng (Cash)",
                "รอยทาง (Cash)",
                "Trail (Cash)",
                "Trail (Cash)",
            },
            {
                "Pilih Trail",
                "Select Trail",
                "Chọn vệt sáng",
                "เลือกรอยทาง",
                "Pilih Trail",
                "Pumili ng Trail",
            },
            {
                "ESP objek termuat",
                "Loaded Object ESP",
                "ESP đối tượng đã tải",
                "ESP วัตถุที่โหลดแล้ว",
                "ESP Objek Termuat",
                "ESP ng mga Naka-load na Bagay",
            },
            {
                "Tree ESP (buah, area, HP, mutasi)",
                "Tree ESP (fruit, area, HP, mutation)",
                "ESP cây (quả, khu, HP, đột biến)",
                "ESP ต้นไม้ (ผลไม้ พื้นที่ HP กลายพันธุ์)",
                "ESP Pohon (Buah, Area, HP, Mutasi)",
                "Tree ESP (Prutas, Lugar, HP, Mutasyon)",
            },
            {
                "Ground Fruit ESP",
                "Ground Fruit ESP",
                "ESP quả trên đất",
                "ESP ผลไม้บนพื้น",
                "ESP Buah di Tanah",
                "ESP ng Prutas sa Lupa",
            },
            {
                "Egg ESP (pemilik & Ready)",
                "Egg ESP (owner & readiness)",
                "ESP trứng (chủ & sẵn sàng)",
                "ESP ไข่ (เจ้าของและสถานะ)",
                "ESP Telur (Pemilik & Kesiapan)",
                "Egg ESP (May-ari at Kahandaan)",
            },
            {
                "Player ESP",
                "Player ESP",
                "ESP người chơi",
                "ESP ผู้เล่น",
                "ESP Pemain",
                "ESP ng Manlalaro",
            },
            {
                "Health Bar",
                "Health Bar",
                "Thanh máu",
                "แถบพลังชีวิต",
                "Bar HP",
                "Bar ng HP",
            },
            {
                "ESP Minimum Giant (%)",
                "ESP Minimum Giant (%)",
                "ESP Giant tối thiểu (%)",
                "ESP Giant ขั้นต่ำ (%)",
                "ESP Giant Minimum (%)",
                "ESP Pinakamababang Giant (%)",
            },
            {
                "ESP Minimum Harga (Cash)",
                "ESP Minimum Price (Cash)",
                "ESP giá tối thiểu (Cash)",
                "ESP ราคาขั้นต่ำ (Cash)",
                "ESP Harga Minimum (Cash)",
                "ESP Pinakamababang Presyo (Cash)",
            },
            {
                "Stop on rollback",
                "Stop on rollback",
                "Dừng khi bị kéo lùi",
                "หยุดเมื่อถูกดึงกลับ",
                "Hentikan Saat Rollback",
                "Huminto Kapag Ibinalik",
            },
            {
                "Turns everything off if the server snaps you back",
                "Turns everything off if the server snaps you back",
                "Tắt tất cả nếu máy chủ kéo bạn trở lại",
                "ปิดทุกอย่างเมื่อเซิร์ฟเวอร์ดึงคุณกลับ",
                "Matikan semua jika server menarik posisi kembali",
                "Patayin lahat kapag ibinalik ka ng server",
            },
            {
                "Anti-AFK: aktivitas belum terkonfirmasi. Periksa diagnostik.",
                "Anti-AFK: activity could not be confirmed. Check diagnostics.",
                "Chống AFK: chưa xác nhận được hoạt động. Hãy xem chẩn đoán.",
                "ป้องกัน AFK: ยังยืนยันกิจกรรมไม่ได้ โปรดดูข้อมูลวินิจฉัย",
                "Anti-AFK: aktivitas belum terkonfirmasi. Periksa diagnostik.",
                "Anti-AFK: hindi makumpirma ang aktibidad. Tingnan ang diagnostics.",
            },
            {
                "Anti-AFK",
                "Anti-AFK",
                "Chống AFK",
                "ป้องกัน AFK",
                "Anti-AFK",
                "Anti-AFK",
            },
            {
                "Session",
                "Session",
                "Phiên",
                "เซสชัน",
                "Sesi",
                "Sesyon",
            },
            {
                "Stop semua otomatisasi",
                "Stop All Automation",
                "Dừng mọi tự động hóa",
                "หยุดระบบอัตโนมัติทั้งหมด",
                "Hentikan Semua Otomatisasi",
                "Ihinto Lahat ng Awtomasyon",
            },
            {
                "Unload hub",
                "Unload Hub",
                "Đóng hub",
                "ปิดฮับ",
                "Tutup Hub",
                "Isara ang Hub",
            },
            {
                "Diagnostik",
                "Diagnostics",
                "Chẩn đoán",
                "การวินิจฉัย",
                "Diagnostik",
                "Diyagnostiko",
            },
            {
                "Size & Font",
                "Size & Font",
                "Kích thước & Phông chữ",
                "ขนาดและแบบอักษร",
                "Ukuran & Font",
                "Laki at Font",
            },
            {
                "Font size adjustment",
                "Font size adjustment",
                "Điều chỉnh cỡ chữ",
                "ปรับขนาดตัวอักษร",
                "Penyesuaian Ukuran Font",
                "Ayusin ang Laki ng Font",
            },
            {
                "UI scale",
                "UI scale",
                "Tỉ lệ giao diện",
                "ขนาด UI",
                "Skala UI",
                "Sukat ng UI",
            },
            {
                "Full-size layout",
                "Full-size layout",
                "Bố cục đầy đủ",
                "เค้าโครงขนาดเต็ม",
                "Tata Letak Ukuran Penuh",
                "Buong-laking Layout",
            },
            {
                "Colors",
                "Colors",
                "Màu sắc",
                "สี",
                "Warna",
                "Mga Kulay",
            },
            {
                "Theme preset",
                "Theme preset",
                "Mẫu giao diện",
                "ธีมสำเร็จรูป",
                "Preset Tema",
                "Preset ng Tema",
            },
            {
                "Preferences",
                "Preferences",
                "Tùy chọn",
                "ค่ากำหนด",
                "Preferensi",
                "Mga Kagustuhan",
            },
            {
                "Save UI Settings",
                "Save UI Settings",
                "Lưu giao diện",
                "บันทึกการตั้งค่า UI",
                "Simpan Pengaturan UI",
                "I-save ang UI Settings",
            },
            {
                "Reset Default",
                "Reset Defaults",
                "Khôi phục mặc định",
                "คืนค่าเริ่มต้น",
                "Pulihkan Default",
                "Ibalik sa Default",
            },
            {
                "Search...",
                "Search...",
                "Tìm kiếm...",
                "ค้นหา...",
                "Cari...",
                "Maghanap...",
            },
            {
                "Background HEX",
                "Background HEX",
                "HEX nền",
                "HEX พื้นหลัง",
                "HEX Latar",
                "HEX ng Background",
            },
            {
                "Text HEX",
                "Text HEX",
                "HEX chữ",
                "HEX ข้อความ",
                "HEX Teks",
                "HEX ng Teksto",
            },
            {
                "Accent HEX",
                "Accent HEX",
                "HEX điểm nhấn",
                "HEX สีเน้น",
                "HEX Aksen",
                "HEX ng Accent",
            },
        }
        local G = {
            EN = {
            },
            VI = {
            },
            TH = {
            },
            ID = {
            },
            PH = {
            },
        }
        local p = {
            "EN",
            "VI",
            "TH",
            "ID",
            "PH",
        }
        for M, z in ipairs(I) do
            for M, X in ipairs(p) do
                G[X][z[1]] = z[M + 1]
            end
        end
        local u = {
            "Fruit mutation filter",
            "Bộ lọc đột biến quả",
            "ตัวกรองการกลายพันธุ์ผลไม้",
            "Filter Mutasi Buah",
            "Filter ng Mutasyon ng Prutas",
        }
        for M, S in ipairs(p) do
            G[S]["Mutasi Auto Collect Fruit"] = u[M]
        end
        for M = 1, 4, 1 do
            local S = "Target Egg Incubator " .. M
            local I = {
                "Target Egg Incubator ",
                "Trứng mục tiêu máy ấp ",
                "ไข่เป้าหมายตู้ฟัก ",
                "Target Telur Inkubator ",
                "Target na Itlog sa Incubator ",
            }
            for z, X in ipairs(p) do
                G[X][S] = I[z] .. M
            end
        end
        local F = M.getLanguage and M.getLanguage() or "EN"
        local C = setmetatable({
        }, {
            __mode = "k",
        })
        local O = setmetatable({
        }, {
            __mode = "k",
        })
        local r = setmetatable({
        }, {
            __mode = "k",
        })
        local n = {
        }
        local function o(M)
            return (G[F] or G.EN)[M] or M
        end
        local function A(M, S)
            local G = C[M]
            if not G then
                return 
            end
            local p = o(G[S])
            if M[S] ~= p then
                r[M] = r[M] or {
                }
                r[M][S] = p
                O[M] = true
                M[S] = p
                O[M] = nil
            end
        end
        local function N(M)
            if C[M] or M:GetAttribute("CTGE_LocalizedText") == true then
                return 
            end
            if not (M:IsA("TextLabel") or M:IsA("TextButton") or M:IsA("TextBox")) then
                return 
            end
            C[M] = {
            }
            local I = M:IsA("TextBox") and {
                "PlaceholderText",
            } or {
                "Text",
            }
            for z, X in ipairs(I) do
                C[M][X] = M[X]
                n[#n + 1] = (M:GetPropertyChangedSignal(X)):Connect(function()
                    if O[M] or r[M] and r[M][X] == M[X] then
                        return 
                    end
                    if r[M] then
                        r[M][X] = nil
                    end
                    C[M][X] = M[X]
                    A(M, X)
                end)
                A(M, X)
            end
        end
        local V = "ctge_language.txt"
        if type(readfile) == "function" then
            local I, p = pcall(readfile, V)
            if I and G[p] then
                F = p
                if M.setLanguage then
                    M.setLanguage(p, true)
                end
            end
        end
        for M, z in ipairs(M.ScreenGui:GetDescendants()) do
            N(z)
        end
        n[#n + 1] = M.ScreenGui.DescendantAdded:Connect(function(S)
            task.defer(function()
                if S:IsDescendantOf(M.ScreenGui) then
                    N(S)
                end
            end)
        end)
        n[#n + 1] = M.LanguageChanged:Connect(function(M)
            if not G[M] then
                return 
            end
            F = M
            for M, S in pairs(C) do
                if M.Parent then
                    for z in pairs(S) do
                        A(M, z)
                    end
                end
            end
            if type(writefile) == "function" then
                pcall(writefile, V, M)
            end
        end)
        M.ScreenGui.Destroying:Connect(function()
            for M, z in ipairs(n) do
                z:Disconnect()
            end
        end)
    end
end)()
A(I)
return o