
--[[
    ISRZ ONYX
    Rights: isrz4Life
    Free Version
    UI Preview
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ISRZ_ONYX"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 340, 0, 390)
Main.Position = UDim2.new(0.5, -170, 0.5, -195)
Main.BackgroundColor3 = Color3.fromRGB(13, 10, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner", Main)
Corner.CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(130, 65, 220)
Stroke.Thickness = 1.5

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, -65, 0, 48)
Header.Position = UDim2.new(0, 12, 0, 0)
Header.BackgroundTransparency = 1
Header.Text = "ISRZ  ONYX"
Header.TextColor3 = Color3.fromRGB(190, 130, 255)
Header.Font = Enum.Font.GothamBold
Header.TextSize = 21
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Parent = Main

local Rights = Instance.new("TextLabel")
Rights.Size = UDim2.new(1, -20, 0, 18)
Rights.Position = UDim2.new(0, 12, 0, 42)
Rights.BackgroundTransparency = 1
Rights.Text = "isrz4Life  •  FREE"
Rights.TextColor3 = Color3.fromRGB(150, 140, 165)
Rights.Font = Enum.Font.Gotham
Rights.TextSize = 10
Rights.TextXAlignment = Enum.TextXAlignment.Left
Rights.Parent = Main

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 34, 0, 30)
Minimize.Position = UDim2.new(1, -43, 0, 9)
Minimize.BackgroundColor3 = Color3.fromRGB(65, 35, 95)
Minimize.Text = "−"
Minimize.TextColor3 = Color3.new(1,1,1)
Minimize.TextSize = 22
Minimize.Font = Enum.Font.GothamBold
Minimize.Parent = Main
Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 7)

local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -20, 1, -80)
Content.Position = UDim2.new(0, 10, 0, 70)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.ScrollBarImageColor3 = Color3.fromRGB(145, 85, 220)
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.Parent = Main

local Layout = Instance.new("UIListLayout", Content)
Layout.Padding = UDim.new(0, 6)
Layout.SortOrder = Enum.SortOrder.LayoutOrder

local function AddSection(name)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -5, 0, 28)
    Label.BackgroundColor3 = Color3.fromRGB(48, 27, 68)
    Label.Text = "  " .. name
    Label.TextColor3 = Color3.fromRGB(210, 175, 255)
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Content
    Instance.new("UICorner", Label).CornerRadius = UDim.new(0, 6)
end

local function AddOption(name)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -5, 0, 34)
    Button.BackgroundColor3 = Color3.fromRGB(27, 22, 36)
    Button.Text = "  " .. name
    Button.TextColor3 = Color3.fromRGB(225, 220, 235)
    Button.Font = Enum.Font.Gotham
    Button.TextSize = 12
    Button.TextXAlignment = Enum.TextXAlignment.Left
    Button.Parent = Content
    Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 6)

    Button.MouseButton1Click:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(85, 45, 125)
        task.wait(0.15)
        Button.BackgroundColor3 = Color3.fromRGB(27, 22, 36)
    end)
end

local function UpdateCanvas()
    Content.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 10)
end

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)

-- Sections and options will be added in the next part.
