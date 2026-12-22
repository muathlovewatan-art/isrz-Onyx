
-- ISRZ ONYX | FREE UI
-- Credits: isrz4Life
-- UI DEMO ONLY

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "ISRZ_ONYX"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local purple = Color3.fromRGB(145, 65, 255)
local dark = Color3.fromRGB(13, 11, 20)
local panel = Color3.fromRGB(23, 19, 32)
local white = Color3.fromRGB(240, 235, 255)

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 370, 0, 420)
main.Position = UDim2.new(0.5, -185, 0.5, -210)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = purple
stroke.Thickness = 1.5
stroke.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 55)
header.BackgroundColor3 = panel
header.BorderSizePixel = 0
header.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -65, 0, 28)
title.Position = UDim2.new(0, 14, 0, 5)
title.BackgroundTransparency = 1
title.Text = "ISRZ ONYX"
title.TextColor3 = white
title.Font = Enum.Font.GothamBold
title.TextSize = 21
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1, -65, 0, 18)
credit.Position = UDim2.new(0, 15, 0, 32)
credit.BackgroundTransparency = 1
credit.Text = "FREE VERSION  |  isrz4Life"
credit.TextColor3 = purple
credit.Font = Enum.Font.Gotham
credit.TextSize = 10
credit.TextXAlignment = Enum.TextXAlignment.Left
credit.Parent = header

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 38, 0, 34)
minimize.Position = UDim2.new(1, -47, 0, 10)
minimize.BackgroundColor3 = purple
minimize.Text = "−"
minimize.TextColor3 = white
minimize.TextSize = 24
minimize.Font = Enum.Font.GothamBold
minimize.Parent = header
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 8)

local sidebar = Instance.new("ScrollingFrame")
sidebar.Size = UDim2.new(0, 112, 1, -68)
sidebar.Position = UDim2.new(0, 8, 0, 62)
sidebar.BackgroundColor3 = panel
sidebar.BorderSizePixel = 0
sidebar.ScrollBarThickness = 3
sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
sidebar.Parent = main
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 8)

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 6)
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -136, 1, -68)
content.Position = UDim2.new(0, 128, 0, 62)
content.BackgroundColor3 = panel
content.BorderSizePixel = 0
content.ScrollBarThickness = 3
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.Parent = main
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 8)

local contentLayout = Instance.new("UIListLayout")
contentLayout.Padding = UDim.new(0, 7)
contentLayout.Parent = content

local sections = {
    Home = {
        "Main Farm", "Farm Settings", "Auto Try Luck",
        "Auto Katakuri", "Auto Dough King",
        "Select Material", "Chest Farm", "Anti Afk",
        "Select Skills", "Skill Delay"
    },
    ["Sub Farm"] = {
        "Second Sea Quest", "Third Sea Quest",
        "Saber", "Bartilo", "Rainbow Haki",
        "Tushita", "Rengoku", "Sword Mastery",
        "Death Step", "Observation", "Dummy Training"
    },
    ["Sea Event"] = {
        "Find Mirage", "Find Kitsune",
        "Collect Azure Embers", "Sea Farm",
        "Fishing", "Leviathan Hunt"
    },
    Player = {
        "Player Stats", "ESP Menu", "PVP Menu",
        "Server Menu", "Fruit Stock"
    },
    ["Dragon Update"] = {
        "Collect Berries", "White Belt",
        "Purple Belt", "Prehistoric Event",
        "Craft Items", "Draco Race"
    },
    Dungeon = {
        "Raid Menu", "Dungeon Options",
        "Select Cards", "Fuse Trinkets",
        "Reforge Trinket", "Scrap Trinkets"
    },
    Trials = {
        "Trial Options", "Auto Choose Gear",
        "Train Method", "Race V2", "Race V3",
        "Ghoul", "Cyborg"
    },
    Travel = {
        "Teleport World 1", "Teleport World 2",
        "Teleport World 3", "Island Travel",
        "NPC Travel", "Quantum Joiner"
    },
    ["Tiktok Shop"] = {
        "Select Melee", "Select Abilities",
        "Select Gun", "Accessories",
        "Fruit Dealer", "Race Shop", "Fragment Shop"
    }
}

local function clearContent()
    for _, child in ipairs(content:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("TextLabel") then
            child:Destroy()
        end
    end
end

local function showSection(sectionName)
    clearContent()

    local heading = Instance.new("TextLabel")
    heading.Size = UDim2.new(1, -12, 0, 35)
    heading.BackgroundTransparency = 1
    heading.Text = "  " .. sectionName
    heading.TextColor3 = purple
    heading.TextSize = 17
    heading.Font = Enum.Font.GothamBold
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Parent = content

    for _, optionName in ipairs(sections[sectionName]) do
        local option = Instance.new("TextButton")
        option.Size = UDim2.new(1, -12, 0, 38)
        option.BackgroundColor3 = dark
        option.Text = "  " .. optionName .. "     ›"
        option.TextColor3 = white
        option.TextSize = 12
        option.Font = Enum.Font.Gotham
        option.TextXAlignment = Enum.TextXAlignment.Left
        option.Parent = content
        Instance.new("UICorner", option).CornerRadius = UDim.new(0, 7)

        local line = Instance.new("UIStroke")
        line.Color = Color3.fromRGB(65, 43, 95)
        line.Thickness = 1
        line.Parent = option

        option.MouseButton1Click:Connect(function()
            option.BackgroundColor3 = purple
            task.delay(0.15, function()
                if option.Parent then
                    option.BackgroundColor3 = dark
                end
            end)
        end)
    end

    task.wait()
    content.CanvasSize = UDim2.new(0, 0, 0, contentLayout.AbsoluteContentSize.Y + 10)
end

for sectionName in pairs(sections) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -8, 0, 34)
    button.BackgroundColor3 = dark
    button.Text = sectionName
    button.TextColor3 = white
    button.TextSize = 11
    button.Font = Enum.Font.GothamBold
    button.Parent = sidebar
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)

    button.MouseButton1Click:Connect(function()
        showSection(sectionName)
    end)
end

task.wait()
sidebar.CanvasSize = UDim2.new(0, 0, 0, sideLayout.AbsoluteContentSize.Y + 8)
showSection("Home")

local watermark = Instance.new("TextButton")
watermark.Size = UDim2.new(0, 125, 0, 36)
watermark.Position = UDim2.new(0, 15, 0.5, 0)
watermark.BackgroundColor3 = dark
watermark.Text = "ISRZ ONYX"
watermark.TextColor3 = purple
watermark.TextSize = 13
watermark.Font = Enum.Font.GothamBold
watermark.Visible = false
watermark.Active = true
watermark.Draggable = true
watermark.Parent = gui
Instance.new("UICorner", watermark).CornerRadius = UDim.new(0, 9)

local wmStroke = Instance.new("UIStroke")
wmStroke.Color = purple
wmStroke.Parent = watermark

minimize.MouseButton1Click:Connect(function()
    main.Visible = false
    watermark.Visible = true
end)

watermark.MouseButton1Click:Connect(function()
    main.Visible = true
    watermark.Visible = false
end)

print("ISRZ ONYX UI loaded")
