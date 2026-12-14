-- ESP
local function ESP(teamCheck, espColor, fov)
    local players = game:GetService("Players")
    local RunService = game:GetService("RunService")

    for _, player in pairs(players:GetPlayers()) do
        if player ~= players.LocalPlayer then
            local character = player.Character
            if character then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.BrickColor = BrickColor.new(espColor)
                        part.Transparency = 0.5
                    end
                end
            end
        end
    end

    RunService.RenderStepped:Connect(function()
        for _, player in pairs(players:GetPlayers()) do
            if player ~= players.LocalPlayer then
                local character = player.Character
                if character then
                    for _, part in pairs(character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.BrickColor = BrickColor.new(espColor)
                            part.Transparency = 0.5
                        end
                    end
                end
            end
        end
    end)

    game.Workspace.CurrentCamera.FieldOfView = fov
end

-- Aimbot
local function Aimbot(aimType, aimSmoothness)
    local players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")

    local aimbotEnabled = false

    local function aimAtCharacter(character)
        if character then
            local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
            if humanoidRootPart then
                local camera = game.Workspace.CurrentCamera
                local direction = (humanoidRootPart.Position - camera.CFrame.Position).Unit
                camera.CFrame = CFrame.new(camera.CFrame.Position, humanoidRootPart.Position)
            end
        end
    end

    RunService.RenderStepped:Connect(function()
        if aimbotEnabled then
            local targetPlayer = nil
            local closestDistance = math.huge

            for _, player in pairs(players:GetPlayers()) do
                if player ~= players.LocalPlayer then
                    local character = player.Character
                    if character then
                        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                        if humanoidRootPart then
                            local distance = (humanoidRootPart.Position - game.Workspace.CurrentCamera.CFrame.Position).Magnitude
                            if distance < closestDistance then
                                closestDistance = distance
                                targetPlayer = player
                            end
                        end
                    end
                end
            end

            if targetPlayer then
                aimAtCharacter(targetPlayer.Character)
            end
        end
    end)

    UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.E then
            aimbotEnabled = not aimbotEnabled
        end
    end)
end

-- Giao diện
local Fusion = loadstring(game:HttpGet(('https://raw.githubusercontent.com/roblox-community/Fusion/main/Source')))()
local New = Fusion.New
local Children = Fusion.Children
local OnEvent = Fusion.OnEvent

local gui = New("ScreenGui", {
    Name = "Hack Client",
    Parent = game.StarterGui
})

local frame = New("Frame", {
    Size = UDim2.new(0.5, 0, 0.5, 0),
    Position = UDim2.new(0.25, 0, 0.25, 0),
    BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
}, Children {
    New("TextLabel", {
        Text = "Hack Client",
        Size = UDim2.new(1, 0, 0.1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    }),
    New("TextButton", {
        Text = "ESP",
        Size = UDim2.new(0.25, 0, 0.1, 0),
        Position = UDim2.new(0.1, 0, 0.2, 0),
        BackgroundColor3 = Color3.new(0, 1, 0)
    }),
    New("TextButton", {
        Text = "Aimbot",
        Size = UDim2.new(0.25, 0, 0.1, 0),
        Position = UDim2.new(0.4, 0, 0.2, 0),
        BackgroundColor3 = Color3.new(0, 0, 1)
    }),
    New("Slider", {
        Min = 10,
        Max = 100,
        Value = 50,
        Size = UDim2.new(0.5, 0, 0.05, 0),
        Position = UDim2.new(0.1, 0, 0.4, 0)
    }),
    New("TextLabel", {
        Text = "FOV: 50",
        Size = UDim2.new(0.1, 0, 0.05, 0),
        Position = UDim2.new(0.65, 0, 0.4, 0)
    }),
    New("Dropdown", {
        Text = "Aim Type",
        Size = UDim2.new(0.25, 0, 0.05, 0),
        Position = UDim2.new(0.1, 0, 0.5, 0),
        Options = {"Aim Head", "Aim Body"}
    }),
    New("Slider", {
        Min = 0,
        Max = 100,
        Value = 50,
        Size = UDim2.new(0.25, 0, 0.05, 0),
        Position = UDim2.new(0.4, 0, 0.5, 0)
    }),
    New("TextLabel", {
        Text = "Aim Smoothness: 50",
        Size = UDim2.new(0.1, 0, 0.05, 0),
        Position = UDim2.new(0.65, 0, 0.5, 0)
    }),
    New("CheckBox", {
        Text = "Team Check",
        Size = UDim2.new(0.1, 0, 0.05, 0),
        Position = UDim2.new(0.1, 0, 0.6, 0)
    }),
    New("ColorPicker", {
        Text = "ESP Color",
        Size = UDim2.new(0.1, 0, 0.05, 0),
        Position = UDim2.new(0.3, 0, 0.6, 0)
    })
})

local espButton = frame:FindFirstChild("TextButton", true).Value
local aimbotButton = frame:FindFirstChild("TextButton", true).Value
local fovSlider = frame:FindFirstChild("Slider", true).Value
local fovLabel = frame:FindFirstChild("TextLabel", true).Value
local aimTypeDropdown = frame:FindFirstChild("Dropdown", true).Value
local aimSmoothnessSlider = frame:FindFirstChild("Slider", true).Value
local aimSmoothnessLabel = frame:FindFirstChild("TextLabel", true).Value
local teamCheckBox = frame:FindFirstChild("CheckBox", true).Value
local espColorPicker = frame:FindFirstChild("ColorPicker", true).Value

espButton.OnMouseButton1Click:Connect(function()
    -- ESP code
end)

aimbotButton.OnMouseButton1Click:Connect(function()
    -- Aimbot code
end)

fovSlider.OnValueChanged:Connect(function(value)
    fovLabel.Text = "FOV: " .. tostring(math.floor(value))
end)

aimSmoothnessSlider.OnValueChanged:Connect(function(value)
    aimSmoothnessLabel.Text = "Aim Smoothness: " .. tostring(math.floor(value))
end)

teamCheckBox.OnValueChanged:Connect(function(value)
    -- Team check code
end)

espColorPicker.OnValueChanged:Connect(function(color)
    -- ESP color code
end)
