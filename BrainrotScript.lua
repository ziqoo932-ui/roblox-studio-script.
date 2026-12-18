
-- SXE QUICK
-- Safe Roblox Studio LocalScript
-- Place in StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("SXEQuick")
if old then
    old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "SXEQuick"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local PURPLE = Color3.fromRGB(120, 55, 210)
local DARK = Color3.fromRGB(28, 28, 28)

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(165, 180)
panel.Position = UDim2.fromOffset(15, 140)
panel.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 9)
corner.Parent = panel

local stroke = Instance.new("UIStroke")
stroke.Color = PURPLE
stroke.Thickness = 2
stroke.Parent = panel

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 7)
padding.PaddingLeft = UDim.new(0, 7)
padding.PaddingRight = UDim.new(0, 7)
padding.Parent = panel

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 25)
title.BackgroundTransparency = 1
title.Text = "SXE QUICK"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.Parent = panel

local function createButton(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 28)
    button.BackgroundColor3 = DARK
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 11
    button.Text = name
    button.Parent = panel

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 5)
    c.Parent = button

    button.MouseButton1Click:Connect(callback)
    return button
end

local locked = false

local lockButton
lockButton = createButton("LOCK OFF", function()
    locked = not locked
    lockButton.Text = locked and "LOCK ON" or "LOCK OFF"
    lockButton.BackgroundColor3 = locked and PURPLE or DARK
end)

createButton("RESET", function()
    local character = player.Character
    local humanoid = character
        and character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.Health = 0
    end
end)

createButton("CLOSE MENU", function()
    gui:Destroy()
end)

-- Drag menu with touch or mouse
local dragging = false
local dragStart
local startPosition

title.InputBegan:Connect(function(input)
    if locked then return end

    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = panel.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if not dragging then return end

    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart

        panel.Position = UDim2.new(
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

print("SXE QUICK loaded!")

