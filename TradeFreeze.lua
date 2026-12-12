--// Compact Draggable Roblox GUI with Three ON/OFF Toggles
--// Intended for a Roblox Studio LocalScript in StarterPlayerScripts.
--// Each toggle calls its own callback when switched ON or OFF.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--// Screen GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BlackToggleGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

--// Main window
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(240, 160)
Main.Position = UDim2.new(0.5, -120, 0.5, -80)
Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Main.BorderColor3 = Color3.fromRGB(255, 255, 255)
Main.BorderSizePixel = 1
Main.Parent = ScreenGui

--// Title (change the text below)
local Title = Instance.new("TextLabel")
Title.Name = "Shinigami Scripts"
Title.Size = UDim2.new(1, 0, 0, 34)
Title.BackgroundTransparency = 1
Title.Text = "Shinigami Scripts"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

--// Creates one ON/OFF toggle row
local function CreateToggle(name, labelText, yPosition, callback)
    local row = Instance.new("Frame")
    row.Name = name .. "Row"
    row.Size = UDim2.new(1, -24, 0, 30)
    row.Position = UDim2.fromOffset(12, yPosition)
    row.BackgroundTransparency = 1
    row.Parent = Main

    local label = Instance.new("TextLabel")
    label.Name = "Label"
    label.Size = UDim2.new(1, -65, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.Parent = row

    local toggle = Instance.new("TextButton")
    toggle.Name = "Switch"
    toggle.Size = UDim2.fromOffset(48, 24)
    toggle.Position = UDim2.new(1, -48, 0.5, -12)
    toggle.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    toggle.BorderColor3 = Color3.fromRGB(255, 255, 255)
    toggle.BorderSizePixel = 1
    toggle.Text = "OFF"
    toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggle.TextSize = 11
    toggle.Font = Enum.Font.GothamBold
    toggle.AutoButtonColor = true
    toggle.Parent = row

    local enabled = false

    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        toggle.Text = enabled and "ON" or "OFF"
        toggle.BackgroundColor3 = enabled
            and Color3.fromRGB(70, 70, 70)
            or Color3.fromRGB(45, 45, 45)

        callback(enabled) -- Runs the matching script when toggled ON or OFF.
    end)

    return toggle
end

--// TOGGLE 1
CreateToggle("Toggle1", "Trade Freeze", 45, function(enabled)
    if enabled then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/xshinigamieye/Zyth/refs/heads/main/Tradee"))()
        print("Wait 10 minutes")
    else
        -- ADD YOUR FIRST SCRIPT'S OFF / CLEANUP CODE HERE
        print("Feature 1 OFF")
    end
end)

--// TOGGLE 2
CreateToggle("Toggle2", "Add Fruits", 85, function(enabled)
    if enabled then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/xshinigamieye/Zyth/refs/heads/main/Tradee"))()
        -- ADD YOUR SECOND SCRIPT'S ON CODE HERE
        print("Wait 10 minutes")
    else
        -- ADD YOUR SECOND SCRIPT'S OFF / CLEANUP CODE HERE
        print("Feature 2 OFF")
    end
end)

--// TOGGLE 3
CreateToggle("Toggle3", "Auto Accept", 125, function(enabled)
    if enabled then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/xshinigamieye/Zyth/refs/heads/main/Tradee"))()
        -- ADD YOUR THIRD SCRIPT'S ON CODE HERE
        print("Wait 10 minutes")
    else
        -- ADD YOUR THIRD SCRIPT'S OFF / CLEANUP CODE HERE
        print("Feature 3 OFF")
    end
end)

--// DRAG WINDOW USING TITLE BAR
local dragging = false
local dragStart
local startPosition

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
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
