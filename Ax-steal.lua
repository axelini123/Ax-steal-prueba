-- Steal a Brainrot Enhanced Script for Roblox Delta Executor Mobile
-- Features: Invisibility on steal, teleport to part, anti hit, infinite jump
-- UI: movable, minimize, close buttons; toggle functions
-- Script designed for mobile compatibility with Delta executor

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Remote event for stealing (example name)
local stealEvent = ReplicatedStorage:WaitForChild("steal")

-- Variables
local isInvisible = false
local isAntiHit = false
local infiniteJumpEnabled = false
local teleportPart = nil

-- UI Elements
local ScreenGui = Instance.new("ScreenGui", player.PlayerGui)
ScreenGui.Name = "StealBrainrotUI"
ScreenGui.ResetOnSpawn = false

-- Main container
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 250, 0, 300)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -150)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Name = "MainFrame"

-- Title bar
local TitleBar = Instance.new("Frame", MainFrame)
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)

local TitleLabel = Instance.new("TextLabel", TitleBar)
TitleLabel.Size = UDim2.new(1, -60, 1, 0)
TitleLabel.Position = UDim2.new(0, 10, 0, 0)
TitleLabel.Text = "Steal a Brainrot Script"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.TextSize = 18

-- Close Button
local CloseButton = Instance.new("TextButton", TitleBar)
CloseButton.Size = UDim2.new(0, 30, 1, 0)
CloseButton.Position = UDim2.new(1, -30, 0, 0)
CloseButton.Text = "X"
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
CloseButton.BorderSizePixel = 0

-- Minimize Button
local MinimizeButton = Instance.new("TextButton", TitleBar)
MinimizeButton.Size = UDim2.new(0, 30, 1, 0)
MinimizeButton.Position = UDim2.new(1, -60, 0, 0)
MinimizeButton.Text = "_"
MinimizeButton.Font = Enum.Font.SourceSansBold
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MinimizeButton.BorderSizePixel = 0

-- Content Frame
local ContentFrame = Instance.new("Frame", MainFrame)
ContentFrame.Size = UDim2.new(1, 0, 1, -30)
ContentFrame.Position = UDim2.new(0, 0, 0, 30)
ContentFrame.BackgroundTransparency = 1

-- Button creation helper
local function createButton(text, parent, positionY)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(1, -20, 0, 40)
    btn.Position = UDim2.new(0, 10, 0, positionY)
    btn.Text = text
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 16
    btn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = true
    return btn
end

-- Buttons
local btnInvisibility = createButton("Toggle Invisibility on Steal", ContentFrame, 10)
local btnSetTeleport = createButton("Set Teleport Point Here", ContentFrame, 60)
local btnTeleport = createButton("Teleport to Point", ContentFrame, 110)
local btnAntiHit = createButton("Toggle Anti Hit", ContentFrame, 160)
local btnInfiniteJump = createButton("Toggle Infinite Jump", ContentFrame, 210)

-- Minimize functionality
local minimized = false
MinimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        ContentFrame.Visible = false
        MainFrame.Size = UDim2.new(0, 250, 0, 30)
    else
        ContentFrame.Visible = true
        MainFrame.Size = UDim2.new(0, 250, 0, 300)
    end
end)

-- Close functionality
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Function to set invisibility
local function setInvisibility(state)
    if not character then return end
    for _, part in pairs(character:GetDescendants()) do
        if part:IsA("BasePart") or part:IsA("Decal") then
            part.Transparency = state and 1 or 0
            if part:IsA("Decal") then
                part.Transparency = state and 1 or 0
            end
            if part.Name == "HumanoidRootPart" then
                part.Transparency = 0 -- Keep HumanoidRootPart visible for safe teleport etc.
            end
        end
    end
    isInvisible = state
end

-- Listen to the steal event to trigger invisibility
-- Assuming the stealEvent is RemoteEvent that fires when player steals
stealEvent.OnClientEvent:Connect(function()
    setInvisibility(true)
    wait(5) -- Keep invisible 5 seconds after steal, adjust as needed
    setInvisibility(false)
end)

-- Teleport set point
btnSetTeleport.MouseButton1Click:Connect(function()
    teleportPart = Instance.new("Part")
    teleportPart.Name = "TeleportPoint"
    teleportPart.Size = Vector3.new(1, 1, 1)
    teleportPart.Transparency = 0.5
    teleportPart.Anchored = true
    teleportPart.CanCollide = false
    teleportPart.Material = Enum.Material.Neon
    teleportPart.BrickColor = BrickColor.new("Bright blue")
    teleportPart.CFrame = character.HumanoidRootPart.CFrame
    teleportPart.Parent = workspace
    btnSetTeleport.Text = "Teleport Point Set"
end)

-- Teleport to point
btnTeleport.MouseButton1Click:Connect(function()
    if teleportPart then
        character.HumanoidRootPart.CFrame = teleportPart.CFrame + Vector3.new(0,3,0)
    end
end)

-- Anti hit toggle
btnAntiHit.MouseButton1Click:Connect(function()
    isAntiHit = not isAntiHit
    if isAntiHit then
        btnAntiHit.Text = "Anti Hit: ON"
        humanoid.MaxHealth = math.huge
        humanoid.Health = humanoid.MaxHealth
    else
        btnAntiHit.Text = "Anti Hit: OFF"
        humanoid.MaxHealth = 100
        humanoid.Health = 100
    end
end)

-- Infinite jump logic
local function onJumpRequest()
    if infiniteJumpEnabled then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end

btnInfiniteJump.MouseButton1Click:Connect(function()
    infiniteJumpEnabled = not infiniteJumpEnabled
    if infiniteJumpEnabled then
        btnInfiniteJump.Text = "Infinite Jump: ON"
        UserInputService.JumpRequest:Connect(onJumpRequest)
    else
        btnInfiniteJump.Text = "Infinite Jump: OFF"
    end
end)

-- Ensuring UI is visible and functional on mobile
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 10

-- End of script
