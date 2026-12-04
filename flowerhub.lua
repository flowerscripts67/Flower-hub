--[[
    🌸 FLOWER HUB V1.0
    Key: flower hub v1 67
    Roblox Studio LocalScript
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local KEY = "flower hub v1 67"

-- Remove old interface
local old = PlayerGui:FindFirstChild("FlowerHub")
if old then old:Destroy() end

local oldKey = PlayerGui:FindFirstChild("FlowerKeySystem")
if oldKey then oldKey:Destroy() end

-- KEY SYSTEM
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "FlowerKeySystem"
KeyGui.ResetOnSpawn = false
KeyGui.Parent = PlayerGui

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.fromOffset(320, 210)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -105)
KeyFrame.BackgroundColor3 = Color3.fromRGB(39, 24, 48)
KeyFrame.Parent = KeyGui

Instance.new("UICorner", KeyFrame).CornerRadius =
    UDim.new(0, 14)

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 55)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "🌸 FLOWER HUB"
KeyTitle.TextColor3 = Color3.fromRGB(255, 170, 220)
KeyTitle.TextSize = 23
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.Parent = KeyFrame

local Input = Instance.new("TextBox")
Input.Size = UDim2.new(1, -30, 0, 42)
Input.Position = UDim2.fromOffset(15, 70)
Input.PlaceholderText = "Enter Flower Hub key"
Input.Text = ""
Input.TextSize = 14
Input.Parent = KeyFrame

local Unlock = Instance.new("TextButton")
Unlock.Size = UDim2.new(1, -30, 0, 40)
Unlock.Position = UDim2.fromOffset(15, 125)
Unlock.Text = "UNLOCK FLOWER HUB"
Unlock.TextSize = 14
Unlock.Parent = KeyFrame

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 25)
Status.Position = UDim2.fromOffset(0, 170)
Status.BackgroundTransparency = 1
Status.TextColor3 = Color3.new(1, 1, 1)
Status.Parent = KeyFrame

-- MAIN GUI FUNCTION
local function StartFlowerHub()

    local Gui = Instance.new("ScreenGui")
    Gui.Name = "FlowerHub"
    Gui.ResetOnSpawn = false
    Gui.Parent = PlayerGui

    local Main = Instance.new("Frame")
    Main.Size = UDim2.fromOffset(370, 420)
    Main.Position = UDim2.new(0.5, -185, 0.5, -210)
    Main.BackgroundColor3 = Color3.fromRGB(35, 23, 43)
    Main.Parent = Gui

    Instance.new("UICorner", Main).CornerRadius =
        UDim.new(0, 14)

    local Outline = Instance.new("UIStroke")
    Outline.Color = Color3.fromRGB(255, 145, 205)
    Outline.Thickness = 2
    Outline.Parent = Main

    -- HEADER
    local Header = Instance.new("TextLabel")
    Header.Size = UDim2.new(1, 0, 0, 55)
    Header.BackgroundColor3 = Color3.fromRGB(91, 45, 91)
    Header.Text = "🌸 FLOWER HUB"
    Header.TextColor3 = Color3.fromRGB(255, 220, 240)
    Header.Font = Enum.Font.GothamBold
    Header.TextSize = 23
    Header.Parent = Main

    -- DRAGGING
    local dragging = false
    local dragStart, startPosition

    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = Main.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    -- TAB BAR
    local TabBar = Instance.new("Frame")
    TabBar.Position = UDim2.fromOffset(8, 65)
    TabBar.Size = UDim2.new(1, -16, 0, 38)
    TabBar.BackgroundTransparency = 1
    TabBar.Parent = Main

    local TabLayout = Instance.new("UIListLayout")
    TabLayout.FillDirection = Enum.FillDirection.Horizontal
    TabLayout.Padding = UDim.new(0, 5)
    TabLayout.Parent = TabBar

    -- CONTENT
    local Content = Instance.new("ScrollingFrame")
    Content.Position = UDim2.fromOffset(10, 112)
    Content.Size = UDim2.new(1, -20, 1, -122)
    Content.BackgroundColor3 = Color3.fromRGB(49, 34, 58)
    Content.BorderSizePixel = 0
    Content.ScrollBarThickness = 4
    Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Content.Parent = Main

    Instance.new("UICorner", Content).CornerRadius =
        UDim.new(0, 10)

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 9)
    Layout.Parent = Content

    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 10)
    Padding.PaddingLeft = UDim.new(0, 10)
    Padding.PaddingRight = UDim.new(0, 10)
    Padding.Parent = Content

    -- TOGGLE CREATOR
    local function CreateToggle(name, callback)
        local enabled = false

        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, -5, 0, 45)
        Button.BackgroundColor3 = Color3.fromRGB(83, 55, 96)
        Button.TextColor3 = Color3.fromRGB(255, 225, 245)
        Button.Text = name .. " : OFF"
        Button.Font = Enum.Font.GothamSemibold
        Button.TextSize = 14
        Button.Parent = Content

        Instance.new("UICorner", Button).CornerRadius =
            UDim.new(0, 8)

        Button.Activated:Connect(function()
            enabled = not enabled

            Button.Text = name ..
                (enabled and " : ON" or " : OFF")

            Button.BackgroundColor3 = enabled
                and Color3.fromRGB(174, 80, 145)
                or Color3.fromRGB(83, 55, 96)

            if callback then
                callback(enabled)
            end
        end)
    end

    -- TAB CONTENT
    local function ShowTab(name)
        for _, item in ipairs(Content:GetChildren()) do
            if item:IsA("GuiObject") then
                item:Destroy()
            end
        end

        if name == "Combat" then
            CreateToggle("Combat Settings")
            CreateToggle("Target Indicator")

        elseif name == "Mining" then
            CreateToggle("Mining Settings")
            CreateToggle("Mining Indicator")

        elseif name == "Protection" then
            CreateToggle("Protection Indicator")
            CreateToggle("Food Status")

        elseif name == "Movement" then
            CreateToggle("Fly Preview")

            CreateToggle("Speed Boost", function(enabled)
                local character = Player.Character
                local humanoid = character and
                    character:FindFirstChildOfClass("Humanoid")

                if humanoid then
                    humanoid.WalkSpeed = enabled and 24 or 16
                end
            end)

        elseif name == "Settings" then
            CreateToggle("Pink Theme")
            CreateToggle("GUI Effects")
        end
    end

    -- CREATE TABS
    local tabs = {
        "Combat", "Mining", "Protection",
        "Movement", "Settings"
    }

    for _, tabName in ipairs(tabs) do
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.fromOffset(65, 34)
        Button.BackgroundColor3 = Color3.fromRGB(105, 62, 112)
        Button.TextColor3 = Color3.new(1, 1, 1)
        Button.Text = tabName
        Button.TextSize = 10
        Button.Font = Enum.Font.GothamBold
        Button.Parent = TabBar

        Instance.new("UICorner", Button).CornerRadius =
            UDim.new(0, 7)

        Button.Activated:Connect(function()
            ShowTab(tabName)
        end)
    end

    ShowTab("Combat")
    print("🌸 FLOWER HUB V1.0 LOADED!")
end

-- VERIFY KEY
Unlock.Activated:Connect(function()
    if Input.Text == KEY then
        Status.Text = "🌸 Correct key!"
        KeyGui:Destroy()
        StartFlowerHub()
    else
        Status.Text = "Incorrect key!"
    end
end)

print("🌸 Flower Hub key system loaded!")

