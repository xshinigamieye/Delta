--// Compact draggable Roblox GUI with 3 sliders
--// Each slider runs its own remote Lua script when you release the slider.
--// Replace the example URLs with direct URLs to scripts you own/control.
--
--// NOTE: loadstring(game:HttpGet(...)) is executor-specific.
--// It does not work in an ordinary Roblox Studio LocalScript.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--// Screen GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CompactSliderGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

--// Main window
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 250, 0, 175)
Main.Position = UDim2.new(0.5, -125, 0.5, -87)
Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Main.BorderColor3 = Color3.fromRGB(255, 255, 255)
Main.BorderSizePixel = 1
Main.Parent = ScreenGui

--// Title
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, 0, 0, 34)
Title.BackgroundTransparency = 1
Title.Text = "MY GUI"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

--// Creates a labelled slider.
--// onChanged is called while dragging; onReleased runs once when released.
local function CreateSlider(name, labelText, yPosition, minValue, maxValue, initialValue, onReleased)
    local Container = Instance.new("Frame")
    Container.Name = name
    Container.Size = UDim2.new(1, -24, 0, 35)
    Container.Position = UDim2.new(0, 12, 0, yPosition)
    Container.BackgroundTransparency = 1
    Container.Parent = Main

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.55, 0, 0, 16)
    Label.BackgroundTransparency = 1
    Label.Text = labelText
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Font = Enum.Font.Gotham
    Label.Parent = Container

    local ValueLabel = Instance.new("TextLabel")
    ValueLabel.Size = UDim2.new(0.45, 0, 0, 16)
    ValueLabel.Position = UDim2.new(0.55, 0, 0, 0)
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    ValueLabel.TextSize = 12
    ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
    ValueLabel.Font = Enum.Font.Gotham
    ValueLabel.Parent = Container

    local Track = Instance.new("Frame")
    Track.Size = UDim2.new(1, 0, 0, 6)
    Track.Position = UDim2.new(0, 0, 0, 23)
    Track.BackgroundColor3 = Color3.fromRGB(65, 65, 65)
    Track.BorderSizePixel = 0
    Track.Parent = Container

    local Fill = Instance.new("Frame")
    Fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Fill.BorderSizePixel = 0
    Fill.Parent = Track

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 12, 0, 12)
    Knob.AnchorPoint = Vector2.new(0.5, 0.5)
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Knob.BorderSizePixel = 1
    Knob.Parent = Track

    local draggingSlider = false
    local currentValue = math.clamp(initialValue, minValue, maxValue)

    local function updateFromX(xPosition)
        local width = Track.AbsoluteSize.X
        if width <= 0 then return end

        local alpha = math.clamp(
            (xPosition - Track.AbsolutePosition.X) / width,
            0,
            1
        )

        currentValue = math.floor(minValue + (maxValue - minValue) * alpha + 0.5)
        Fill.Size = UDim2.new(alpha, 0, 1, 0)
        Knob.Position = UDim2.new(alpha, 0, 0.5, 0)
        ValueLabel.Text = tostring(currentValue)
    end

    local function finishDrag()
        if not draggingSlider then return end
        draggingSlider = false
        if onReleased then
            onReleased(currentValue)
        end
    end

    local function beginDrag(input)
        draggingSlider = true
        updateFromX(input.Position.X)
    end

    Track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            beginDrag(input)
        end
    end)

    Knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            beginDrag(input)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if draggingSlider and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            updateFromX(input.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            finishDrag()
        end
    end)

    -- Set the initial visual position after the UI has been laid out.
    task.defer(function()
        updateFromX(Track.AbsolutePosition.X
            + Track.AbsoluteSize.X * ((currentValue - minValue) / (maxValue - minValue)))
    end)

    return function()
        return currentValue
    end
end

--// SLIDER 1
local getSlider1Value = CreateSlider(
    "Slider1", "Slider 1", 43, 0, 100, 25,
    function(value)
        -- LOADSTRING SCRIPT 1
        -- The loaded script receives the slider value as its first argument.
        loadstring(game:HttpGet("https://example.com/script1.lua"))(value)
    end
)

--// SLIDER 2
local getSlider2Value = CreateSlider(
    "Slider2", "Slider 2", 84, 0, 100, 50,
    function(value)
        -- LOADSTRING SCRIPT 2
        loadstring(game:HttpGet("https://example.com/script2.lua"))(value)
    end
)

--// SLIDER 3
local getSlider3Value = CreateSlider(
    "Slider3", "Slider 3", 125, 0, 100, 75,
    function(value)
        -- LOADSTRING SCRIPT 3
        loadstring(game:HttpGet("https://example.com/script3.lua"))(value)
    end
)

--// DRAGGABLE WINDOW: drag the title bar
local draggingWindow = false
local dragStart
local startPosition

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        draggingWindow = true
        dragStart = input.Position
        startPosition = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                draggingWindow = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if draggingWindow and (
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
