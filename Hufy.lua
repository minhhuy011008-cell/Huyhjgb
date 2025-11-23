-- SERVICES
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

-- COLORS
local Colors = {
    Background = Color3.fromRGB(18, 18, 22),
    Surface = Color3.fromRGB(25, 25, 30),
    Primary = Color3.fromRGB(45, 45, 50),
    Border = Color3.fromRGB(40, 40, 45),
    TextPrimary = Color3.fromRGB(220, 220, 225),
    TextSecondary = Color3.fromRGB(140, 140, 150),
    NeonWhite = Color3.fromRGB(255, 255, 255),
    ToggleActive = Color3.fromRGB(0, 170, 255),
    Hover = Color3.fromRGB(55,55,60)
}

-- CREATE GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PulsarXMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = CoreGui

-- Backdrop
local backdrop = Instance.new("Frame")
backdrop.Size = UDim2.new(1,0,1,0)
backdrop.BackgroundColor3 = Color3.fromRGB(0,0,0)
backdrop.BackgroundTransparency = 0.6
backdrop.Parent = screenGui

-- Container
local container = Instance.new("Frame")
container.Size = UDim2.new(0, 450, 0, 500)
container.Position = UDim2.new(0.5,0,0.5,0)
container.AnchorPoint = Vector2.new(0.5,0.5)
container.BackgroundColor3 = Colors.Background
container.Parent = backdrop

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,12)
corner.Parent = container

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1,0,0,100)
header.BackgroundTransparency = 1
header.Parent = container

-- ICON WITH GLOW
local iconContainer = Instance.new("Frame")
iconContainer.Size = UDim2.new(0,60,0,60)
iconContainer.Position = UDim2.new(0.5,-30,0,20)
iconContainer.BackgroundColor3 = Colors.Primary
iconContainer.Parent = header

local iconCorner = Instance.new("UICorner")
iconCorner.CornerRadius = UDim.new(0,15)
iconCorner.Parent = iconContainer

local glow = Instance.new("UIStroke")
glow.Color = Colors.NeonWhite
glow.Thickness = 4
glow.Transparency = 0.3
glow.Parent = iconContainer

-- ICON IMAGE
local iconImage = Instance.new("ImageLabel")
iconImage.Size = UDim2.new(1,0,1,0)
iconImage.BackgroundTransparency = 1
iconImage.Image = "rbxassetid://125855589466752"
iconImage.Parent = iconContainer

-- CLOSE BUTTON
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0,40,0,40)
closeButton.Position = UDim2.new(1,-50,0,30)
closeButton.Text = "X"
closeButton.TextColor3 = Colors.NeonWhite
closeButton.BackgroundTransparency = 1
closeButton.Parent = header
closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- TITLE & SUBTITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,32)
title.Position = UDim2.new(0,0,0,120)
title.Text = "Pulsar X Menu"
title.TextColor3 = Colors.TextPrimary
title.TextScaled = true
title.BackgroundTransparency = 1
title.Parent = container

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1,0,0,24)
subtitle.Position = UDim2.new(0,0,0,160)
subtitle.Text = "Custom menu demo"
subtitle.TextColor3 = Colors.TextSecondary
subtitle.TextScaled = true
subtitle.BackgroundTransparency = 1
subtitle.Parent = container

-- UTILITY: Animate gradient continuously
local function AnimateGradient(gradient, speed)
    task.spawn(function()
        local rotation = 0
        while gradient.Parent do
            gradient.Rotation = rotation
            rotation = (rotation + speed) % 360
            task.wait(0.01)
        end
    end)
end

-- BUTTON WITH ANIMATED GRADIENT
local function CreateButton(parent, text, posY, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0,220,0,45)
    button.Position = UDim2.new(0.5,-110,0,posY)
    button.BackgroundColor3 = Colors.Surface
    button.Text = text
    button.TextColor3 = Colors.TextPrimary
    button.Font = Enum.Font.GothamBold
    button.TextScaled = true
    button.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0,8)
    corner.Parent = button

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new(Color3.fromRGB(88,101,242), Color3.fromRGB(114,137,218))
    gradient.Rotation = 0
    gradient.Parent = button

    AnimateGradient(gradient, 2)

    -- hover animation
    button.MouseEnter:Connect(function()
        TweenService:Create(button,TweenInfo.new(0.25),{BackgroundColor3 = Colors.Hover}):Play()
    end)
    button.MouseLeave:Connect(function()
        TweenService:Create(button,TweenInfo.new(0.25),{BackgroundColor3 = Colors.Surface}):Play()
    end)

    button.MouseButton1Click:Connect(callback)
end

-- TOGGLE WITH ANIMATION
local function CreateToggle(parent, text, posY, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0,220,0,45)
    frame.Position = UDim2.new(0.5,-110,0,posY)
    frame.BackgroundColor3 = Colors.Surface
    frame.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0,8)
    corner.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7,0,1,0)
    label.Position = UDim2.new(0,10,0,0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Colors.TextPrimary
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local toggleButton = Instance.new("Frame")
    toggleButton.Size = UDim2.new(0,50,0,25)
    toggleButton.Position = UDim2.new(0.75,0,0.5,-12)
    toggleButton.BackgroundColor3 = default and Colors.ToggleActive or Colors.Border
    toggleButton.Parent = frame
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(0,12)
    toggleCorner.Parent = toggleButton

    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            default = not default
            TweenService:Create(toggleButton, TweenInfo.new(0.2), {BackgroundColor3 = default and Colors.ToggleActive or Colors.Border}):Play()
            callback(default)
        end
    end)
end

-- SLIDER WITH ANIMATED FILL
local function CreateSlider(parent, text, posY, min, max, default, callback)
    local sliderFrame = Instance.new("Frame")
    sliderFrame.Size = UDim2.new(0,220,0,45)
    sliderFrame.Position = UDim2.new(0.5,-110,0,posY)
    sliderFrame.BackgroundColor3 = Colors.Surface
    sliderFrame.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0,8)
    corner.Parent = sliderFrame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,0,0.4,0)
    label.Position = UDim2.new(0,0,0,0)
    label.BackgroundTransparency = 1
    label.Text = text..": "..default
    label.TextColor3 = Colors.TextPrimary
    label.TextScaled = true
    label.Parent = sliderFrame

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1,0,0.6,0)
    bar.Position = UDim2.new(0,0,0.4,0)
    bar.BackgroundColor3 = Colors.Border
    bar.Parent = sliderFrame

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default-min)/(max-min),0,1,0)
    fill.BackgroundColor3 = Colors.ToggleActive
    fill.Parent = bar

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new(Color3.fromRGB(0,170,255), Color3.fromRGB(88,101,242))
    gradient.Rotation = 0
    gradient.Parent = fill

    AnimateGradient(gradient,2)

    local function updateSlider(input)
        local pos = math.clamp(input.Position.X - bar.AbsolutePosition.X,0,bar.AbsoluteSize.X)
        local value = min + (pos/bar.AbsoluteSize.X)*(max-min)
        fill.Size = UDim2.new((value-min)/(max-min),0,1,0)
        label.Text = text..": "..math.floor(value)
        callback(math.floor(value))
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            updateSlider(input)
            local conn
            conn = UserInputService.InputChanged:Connect(function(move)
                if move.UserInputType == Enum.UserInputType.MouseMovement then
                    updateSlider(move)
                end
            end)
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    conn:Disconnect()
                end
            end)
        end
    end)
end

-- EXAMPLES
CreateButton(container, "Click Me", 200, function() print("Button clicked!") end)
CreateToggle(container, "Enable Feature", 260, false, function(state) print("Toggle:", state) end)
CreateSlider(container, "Volume", 320, 0, 100, 50, function(value) print("Slider:", value) end)