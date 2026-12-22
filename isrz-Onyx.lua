
--[[
    ISRZ ONYX
    Rights: isrz4Life
    Free Version
    UI Preview
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Player = Players.LocalPlayer

local GUI = Instance.new("ScreenGui")
GUI.Name = "ISRZ_ONYX"
GUI.ResetOnSpawn = false
GUI.Parent = game:GetService("CoreGui")

local Purple = Color3.fromRGB(145, 75, 220)
local Dark = Color3.fromRGB(16, 12, 24)
local Panel = Color3.fromRGB(29, 22, 40)
local White = Color3.fromRGB(240, 235, 250)

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(340, 410)
Main.Position = UDim2.new(.5, -170, .5, -205)
Main.BackgroundColor3 = Dark
Main.Active = true
Main.Draggable = true
Main.Parent = GUI
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Border = Instance.new("UIStroke", Main)
Border.Color = Purple
Border.Thickness = 1.5

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, -65, 0, 42)
Header.Position = UDim2.fromOffset(12, 2)
Header.BackgroundTransparency = 1
Header.Text = "ISRZ ONYX"
Header.TextColor3 = Purple
Header.Font = Enum.Font.GothamBold
Header.TextSize = 22
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Parent = Main

local Rights = Instance.new("TextLabel")
Rights.Size = UDim2.new(1, -20, 0, 20)
Rights.Position = UDim2.fromOffset(12, 39)
Rights.BackgroundTransparency = 1
Rights.Text = "isrz4Life  •  FREE VERSION"
Rights.TextColor3 = Color3.fromRGB(160, 145, 175)
Rights.Font = Enum.Font.Gotham
Rights.TextSize = 10
Rights.TextXAlignment = Enum.TextXAlignment.Left
Rights.Parent = Main

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(34, 30)
Minimize.Position = UDim2.new(1, -43, 0, 8)
Minimize.Text = "−"
Minimize.TextSize = 22
Minimize.TextColor3 = White
Minimize.BackgroundColor3 = Panel
Minimize.Parent = Main
Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 7)

local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -16, 1, -72)
Content.Position = UDim2.fromOffset(8, 65)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.ScrollBarImageColor3 = Purple
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 5)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Content

local function AddSection(Name)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -5, 0, 29)
    Label.BackgroundColor3 = Color3.fromRGB(54, 31, 77)
    Label.Text = "   " .. Name
    Label.TextColor3 = White
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Content
    Instance.new("UICorner", Label).CornerRadius = UDim.new(0, 6)
end

local function AddOption(Name)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -5, 0, 34)
    Button.BackgroundColor3 = Panel
    Button.Text = "   " .. Name
    Button.TextColor3 = White
    Button.Font = Enum.Font.Gotham
    Button.TextSize = 12
    Button.TextXAlignment = Enum.TextXAlignment.Left
    Button.Parent = Content
    Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 6)

    Button.MouseButton1Click:Connect(function()
        Button.BackgroundColor3 = Purple
        task.wait(.15)
        Button.BackgroundColor3 = Panel
    end)
end

local Sections = {
    Home = {
        "Main Farm",
        "Farm Settings",
        "Auto Try Luck",
        "Auto Katakuri",
        "Ignore Katakuri",
        "Auto Dough King",
        "Select Material",
        "Auto Farm Material",
        "Chest Farm",
        "Attack Mobs",
        "Anti AFK",
        "Select Skills",
        "Skill Delay"
    },
    ["Sub Farm"] = {
        "Second Sea Quest",
        "Third Sea Quest",
        "Saber",
        "Bartilo",
        "Citizen",
        "Rainbow Haki",
        "Tushita",
        "Rengoku",
        "TTK",
        "Sword Mastery",
        "Death Step",
        "Observation",
        "Dummy Training"
    },
    ["Sea Event"] = {
        "Find Mirage Island",
        "Teleport to Mirage",
        "Find Kitsune Island",
        "Teleport to Shrine",
        "Collect Azure Embers",
        "Sea Farm",
        "Fishing",
        "Leviathan Hunt",
        "Bribe"
    },
    Player = {
        "Player Stats",
        "ESP Menu",
        "PVP Menu",
        "Server Menu",
        "Fruit Stock"
    },
    ["Dragon Update"] = {
        "Collect Berries",
        "White Belt",
        "Purple Belt",
        "Prehistoric Event",
        "Volcanic Magnet",
        "Dragonheart",
        "Dragonstorm",
        "Dino Hood",
        "T-Rex Skull",
        "Draco Race"
    },
    Dungeon = {
        "Raid Menu",
        "Auto Complete Dungeon",
        "Select Cards",
        "Fuse Trinkets",
        "Reforge Trinket",
        "Scrap Junk Trinkets"
    },
    Trials = {
        "Kill Players after Trial",
        "Auto Choose Gear",
        "Train Method",
        "Activate V3 / V4",
        "Race Evolve V2 / V3",
        "Ghoul Race",
        "Cyborg Race"
    },
    Travel = {
        "World 1",
        "World 2",
        "World 3",
        "Island Travel",
        "NPC Travel",
        "Quantum Joiner"
    },
    ["Tiktok Shop"] = {
        "Melee",
        "Abilities",
        "Gun",
        "Accessories",
        "Auto Buy Melee",
        "Normal Fruit Dealer",
        "Race Shop",
        "Fragment Shop"
    }
}

for Name, Options in pairs(Sections) do
    AddSection(Name)
    for _, Option in ipairs(Options) do
        AddOption(Option)
    end
end

local function UpdateCanvas()
    Content.CanvasSize = UDim2.new(
        0, 0, 0, Layout.AbsoluteContentSize.Y + 10
    )
end

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)
UpdateCanvas()

-- Floating watermark
local Watermark = Instance.new("TextButton")
Watermark.Size = UDim2.fromOffset(105, 35)
Watermark.Position = UDim2.new(0, 15, .45, 0)
Watermark.BackgroundColor3 = Dark
Watermark.Text = "ISRZ ONYX"
Watermark.TextColor3 = Purple
Watermark.Font = Enum.Font.GothamBold
Watermark.TextSize = 12
Watermark.Visible = false
Watermark.Active = true
Watermark.Draggable = true
Watermark.Parent = GUI
Instance.new("UICorner", Watermark).CornerRadius = UDim.new(0, 9)

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Watermark.Visible = true
end)

Watermark.MouseButton1Click:Connect(function()
    Main.Visible = true
    Watermark.Visible = false
end)

print("ISRZ ONYX UI loaded")
