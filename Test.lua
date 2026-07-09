-- Jailbreak Cheat (ESP + Highlight, без скелета) - ИСПРАВЛЕННАЯ ВЕРСИЯ
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

local aimbotEnabled = false
local targetPart = "Head"
local fovRadius = 300
local smoothness = 0.2
local menuOpen = true
local silentAim = false
local espEnabled = true
local autoArrestEnabled = false
local autoStealEnabled = false
local showFOV = true
local vehicleSpeedHack = false
local vehicleSpeedMultiplier = 2
local espBoxSize = 40
local espColor = Color3.fromRGB(255, 0, 0)
local espTeamColor = Color3.fromRGB(0, 255, 0)
local espBox = true
local infiniteJump = false
local autoFarm = false
local menuColor = Color3.fromRGB(30, 30, 45)

local fovCircle = nil
local espObjects = {}

local function CreateFOVCircle()
    if fovCircle then fovCircle:Destroy() end
    local circle = Drawing.new("Circle")
    circle.Visible = false
    circle.Radius = fovRadius
    circle.Thickness = 2
    circle.Color = Color3.fromRGB(255, 255, 255)
    circle.Filled = false
    circle.Position = UserInputService:GetMouseLocation()
    circle.Visible = showFOV and aimbotEnabled
    fovCircle = circle
    return circle
end

local function UpdateFOVCircle()
    if not fovCircle then return end
    fovCircle.Position = UserInputService:GetMouseLocation()
    fovCircle.Radius = fovRadius
    fovCircle.Visible = showFOV and aimbotEnabled
end

local function CreateMenu()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Parent = LocalPlayer.PlayerGui

    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 450, 0, 650)
    mainFrame.Position = UDim2.new(0.5, -225, 0.5, -325)
    mainFrame.BackgroundColor3 = menuColor
    mainFrame.BackgroundTransparency = 0.1
    mainFrame.BorderSizePixel = 0
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = mainFrame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 50)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = menuColor
    title.BackgroundTransparency = 0.3
    title.BorderSizePixel = 0
    title.Text = "JAILBREAK CHEAT"
    title.TextColor3 = Color3.fromRGB(255, 200, 50)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = mainFrame

    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, 12)
    titleCorner.Parent = title

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 40, 0, 40)
    closeBtn.Position = UDim2.new(1, -45, 0, 5)
    closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    closeBtn.BackgroundTransparency = 0.7
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "✕"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = mainFrame

    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(1, 0)
    closeCorner.Parent = closeBtn

    local colorBtn = Instance.new("TextButton")
    colorBtn.Size = UDim2.new(0, 40, 0, 40)
    colorBtn.Position = UDim2.new(1, -90, 0, 5)
    colorBtn.BackgroundColor3 = menuColor
    colorBtn.BackgroundTransparency = 0.7
    colorBtn.BorderSizePixel = 0
    colorBtn.Text = "🎨"
    colorBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    colorBtn.TextScaled = true
    colorBtn.Font = Enum.Font.GothamBold
    colorBtn.Parent = mainFrame

    local colorCorner = Instance.new("UICorner")
    colorCorner.CornerRadius = UDim.new(1, 0)
    colorCorner.Parent = colorBtn

    colorBtn.MouseButton1Click:Connect(function()
        local colors = {
            Color3.fromRGB(30, 30, 45),
            Color3.fromRGB(45, 30, 30),
            Color3.fromRGB(30, 45, 30),
            Color3.fromRGB(30, 30, 30),
            Color3.fromRGB(60, 30, 60)
        }
        local currentIndex = 1
        for i, c in pairs(colors) do
            if c == menuColor then
                currentIndex = i % #colors + 1
                break
            end
        end
        menuColor = colors[currentIndex]
        mainFrame.BackgroundColor3 = menuColor
        title.BackgroundColor3 = menuColor
        colorBtn.BackgroundColor3 = menuColor
    end)

    local toggleContainer = Instance.new("ScrollingFrame")
    toggleContainer.Size = UDim2.new(1, -20, 0, 550)
    toggleContainer.Position = UDim2.new(0, 10, 0, 60)
    toggleContainer.BackgroundTransparency = 1
    toggleContainer.BorderSizePixel = 0
    toggleContainer.CanvasSize = UDim2.new(0, 0, 0, 700)
    toggleContainer.ScrollBarThickness = 6
    toggleContainer.Parent = mainFrame

    local function createToggle(yPos, labelText, getValue, setValue)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, 0, 0, 35)
        frame.Position = UDim2.new(0, 0, 0, yPos)
        frame.BackgroundTransparency = 1
        frame.Parent = toggleContainer

        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0, 200, 1, 0)
        label.Position = UDim2.new(0, 0, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = labelText
        label.TextColor3 = Color3.fromRGB(200, 200, 220)
        label.TextSize = 16
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Font = Enum.Font.Gotham
        label.Parent = frame

        local toggleBtn = Instance.new("TextButton")
        toggleBtn.Size = UDim2.new(0, 50, 0, 25)
        toggleBtn.Position = UDim2.new(1, -55, 0.5, -12.5)
        toggleBtn.BackgroundColor3 = getValue() and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(80, 80, 80)
        toggleBtn.BorderSizePixel = 0
        toggleBtn.Text = ""
        toggleBtn.Parent = frame

        local toggleCorner = Instance.new("UICorner")
        toggleCorner.CornerRadius = UDim.new(1, 0)
        toggleCorner.Parent = toggleBtn

        local indicator = Instance.new("Frame")
        indicator.Size = UDim2.new(0, 20, 0, 20)
        indicator.Position = getValue() and UDim2.new(1, -24, 0.5, -10) or UDim2.new(0, 4, 0.5, -10)
        indicator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        indicator.BackgroundTransparency = 0.3
        indicator.BorderSizePixel = 0
        indicator.Parent = toggleBtn

        local indCorner = Instance.new("UICorner")
        indCorner.CornerRadius = UDim.new(1, 0)
        indCorner.Parent = indicator

        toggleBtn.MouseButton1Click:Connect(function()
            setValue(not getValue())
            toggleBtn.BackgroundColor3 = getValue() and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(80, 80, 80)
            local targetPos = getValue() and UDim2.new(1, -24, 0.5, -10) or UDim2.new(0, 4, 0.5, -10)
            TweenService:Create(indicator, TweenInfo.new(0.2), {Position = targetPos}):Play()
        end)

        return toggleBtn
    end

    local function createSlider(yPos, labelText, minVal, maxVal, getValue, setValue)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, 0, 0, 35)
        frame.Position = UDim2.new(0, 0, 0, yPos)
        frame.BackgroundTransparency = 1
        frame.Parent = toggleContainer

        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0, 120, 1, 0)
        label.Position = UDim2.new(0, 0, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = labelText
        label.TextColor3 = Color3.fromRGB(200, 200, 220)
        label.TextSize = 14
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Font = Enum.Font.Gotham
        label.Parent = frame

        local valueLabel = Instance.new("TextLabel")
        valueLabel.Size = UDim2.new(0, 40, 1, 0)
        valueLabel.Position = UDim2.new(0, 125, 0, 0)
        valueLabel.BackgroundTransparency = 1
        valueLabel.Text = tostring(getValue())
        valueLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
        valueLabel.TextSize = 14
        valueLabel.Font = Enum.Font.GothamBold
        valueLabel.Parent = frame

        local slider = Instance.new("Frame")
        slider.Size = UDim2.new(0, 150, 0, 5)
        slider.Position = UDim2.new(1, -160, 0.5, -2.5)
        slider.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        slider.BorderSizePixel = 0
        slider.Parent = frame

        local sliderCorner = Instance.new("UICorner")
        sliderCorner.CornerRadius = UDim.new(1, 0)
        sliderCorner.Parent = slider

        local fill = Instance.new("Frame")
        fill.Size = UDim2.new((getValue() - minVal) / (maxVal - minVal), 0, 1, 0)
        fill.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        fill.BorderSizePixel = 0
        fill.Parent = slider

        local fillCorner = Instance.new("UICorner")
        fillCorner.CornerRadius = UDim.new(1, 0)
        fillCorner.Parent = fill

        local dragBtn = Instance.new("TextButton")
        dragBtn.Size = UDim2.new(0, 16, 0, 16)
        dragBtn.Position = UDim2.new((getValue() - minVal) / (maxVal - minVal), -8, 0.5, -8)
        dragBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        dragBtn.BackgroundTransparency = 0.2
        dragBtn.BorderSizePixel = 0
        dragBtn.Text = ""
        dragBtn.Parent = slider

        local dragCorner = Instance.new("UICorner")
        dragCorner.CornerRadius = UDim.new(1, 0)
        dragCorner.Parent = dragBtn

        local dragging = false

        dragBtn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
            end
        end)

        dragBtn.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)

        UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local mousePos = UserInputService:GetMouseLocation()
                local sliderPos = slider.AbsolutePosition
                local sliderSize = slider.AbsoluteSize.X

                local percent = math.clamp((mousePos.X - sliderPos.X) / sliderSize, 0, 1)
                local value = math.round(minVal + (maxVal - minVal) * percent)

                setValue(value)
                valueLabel.Text = tostring(value)
                fill.Size = UDim2.new(percent, 0, 1, 0)
                dragBtn.Position = UDim2.new(percent, -8, 0.5, -8)
            end
        end)

        return dragBtn
    end

    local aimLabel = Instance.new("TextLabel")
    aimLabel.Size = UDim2.new(1, 0, 0, 25)
    aimLabel.Position = UDim2.new(0, 0, 0, 0)
    aimLabel.BackgroundTransparency = 1
    aimLabel.Text = "=== AIM ==="
    aimLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
    aimLabel.TextSize = 18
    aimLabel.Font = Enum.Font.GothamBold
    aimLabel.Parent = toggleContainer

    local aimToggle = createToggle(30, "Aimbot", function() return aimbotEnabled end, function(v) 
        aimbotEnabled = v
        if fovCircle then
            fovCircle.Visible = showFOV and aimbotEnabled
        end
    end)
    local silentToggle = createToggle(70, "Silent Aim", function() return silentAim end, function(v) silentAim = v end)
    local fovToggle = createToggle(110, "Show FOV", function() return showFOV end, function(v) 
        showFOV = v
        if fovCircle then
            fovCircle.Visible = showFOV and aimbotEnabled
        end
    end)
    local fovSlider = createSlider(150, "FOV", 50, 500, function() return fovRadius end, function(v) 
        fovRadius = v
        UpdateFOVCircle()
    end)
    local smoothSlider = createSlider(190, "Smooth", 1, 10, function() return smoothness * 10 end, function(v) smoothness = v / 10 end)

    local espLabel = Instance.new("TextLabel")
    espLabel.Size = UDim2.new(1, 0, 0, 25)
    espLabel.Position = UDim2.new(0, 0, 0, 230)
    espLabel.BackgroundTransparency = 1
    espLabel.Text = "=== ESP ==="
    espLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
    espLabel.TextSize = 18
    espLabel.Font = Enum.Font.GothamBold
    espLabel.Parent = toggleContainer

    local espToggle = createToggle(260, "ESP", function() return espEnabled end, function(v) espEnabled = v end)
    local boxToggle = createToggle(300, "ESP Box", function() return espBox end, function(v) espBox = v end)
    local espSizeSlider = createSlider(340, "Box Size", 20, 80, function() return espBoxSize end, function(v) 
        espBoxSize = v
    end)

    local miscLabel = Instance.new("TextLabel")
    miscLabel.Size = UDim2.new(1, 0, 0, 25)
    miscLabel.Position = UDim2.new(0, 0, 0, 420)
    miscLabel.BackgroundTransparency = 1
    miscLabel.Text = "=== MISC ==="
    miscLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
    miscLabel.TextSize = 18
    miscLabel.Font = Enum.Font.GothamBold
    miscLabel.Parent = toggleContainer

    local jumpToggle = createToggle(450, "Infinite Jump", function() return infiniteJump end, function(v) 
        infiniteJump = v
    end)
    local speedToggle = createToggle(490, "Vehicle Speed Hack", function() return vehicleSpeedHack end, function(v) vehicleSpeedHack = v end)
    local speedSlider = createSlider(530, "Speed Multiplier", 1, 10, function() return vehicleSpeedMultiplier end, function(v) 
        vehicleSpeedMultiplier = v
    end)
    local arrestToggle = createToggle(570, "Auto Arrest", function() return autoArrestEnabled end, function(v) autoArrestEnabled = v end)
    local stealToggle = createToggle(610, "Auto Steal", function() return autoStealEnabled end, function(v) autoStealEnabled = v end)
    local farmToggle = createToggle(650, "Auto Farm", function() return autoFarm end, function(v) autoFarm = v end)

    closeBtn.MouseButton1Click:Connect(function()
        menuOpen = not menuOpen
        mainFrame.Visible = menuOpen
    end)

    local toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0, 60, 0, 60)
    toggleButton.Position = UDim2.new(0, 10, 1, -70)
    toggleButton.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
    toggleButton.BackgroundTransparency = 0.2
    toggleButton.BorderSizePixel = 0
    toggleButton.Text = "☰"
    toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleButton.TextScaled = true
    toggleButton.Font = Enum.Font.GothamBold
    toggleButton.Parent = screenGui

    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(1, 0)
    toggleCorner.Parent = toggleButton

    toggleButton.MouseButton1Click:Connect(function()
        menuOpen = not menuOpen
        mainFrame.Visible = menuOpen
    end)

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == Enum.KeyCode.RightShift then
            menuOpen = not menuOpen
            mainFrame.Visible = menuOpen
        end
        if input.KeyCode == Enum.KeyCode.F then
            aimbotEnabled = not aimbotEnabled
            local children = toggleContainer:GetChildren()
            for i, child in pairs(children) do
                if child:IsA("Frame") and child:FindFirstChild("TextLabel") and child.TextLabel.Text == "Aimbot" then
                    local btn = child:FindFirstChild("TextButton")
                    if btn then
                        btn.BackgroundColor3 = aimbotEnabled and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(80, 80, 80)
                        local indicator = btn:FindFirstChildWhichIsA("Frame")
                        if indicator then
                            local targetPos = aimbotEnabled and UDim2.new(1, -24, 0.5, -10) or UDim2.new(0, 4, 0.5, -10)
                            TweenService:Create(indicator, TweenInfo.new(0.2), {Position = targetPos}):Play()
                        end
                    end
                end
            end
            if fovCircle then
                fovCircle.Visible = showFOV and aimbotEnabled
            end
        end
    end)

    return screenGui
end

CreateMenu()
CreateFOVCircle()

local function getClosestPlayer()
    local closest = nil
    local shortestDist = fovRadius

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild(targetPart) then
            local targetPos, onScreen = Camera:WorldToScreenPoint(player.Character[targetPart].Position)
            if onScreen then
                local mousePos = UserInputService:GetMouseLocation()
                local dist = (Vector2.new(targetPos.X, targetPos.Y) - mousePos).Magnitude
                if dist < shortestDist then
                    shortestDist = dist
                    closest = player
                end
            end
        end
    end
    return closest
end

local function aimAt(player)
    if not player or not player.Character or not player.Character:FindFirstChild(targetPart) then return end

    local targetPos = player.Character[targetPart].Position
    local currentCamPos = Camera.CFrame.Position
    local lookVector = (targetPos - currentCamPos).Unit

    local newCFrame = CFrame.new(currentCamPos, currentCamPos + lookVector)

    if silentAim then
        Camera.CFrame = newCFrame
    else
        Camera.CFrame = Camera.CFrame:Lerp(newCFrame, smoothness)
    end
end

local function isPlayerValid(player)
    if not player or not player.Character then return false end
    local humanoid = player.Character:FindFirstChild("Humanoid")
    if not humanoid then return false end
    if humanoid.Health <= 0 then return false end
    return true
end

local function isSameTeam(player)
    local localTeam = LocalPlayer.Team
    local playerTeam = player.Team
    if not localTeam or not playerTeam then return false end
    return localTeam == playerTeam
end

local function createESP(player)
    if espObjects[player] then return end

    local character = player.Character
    if not character then return end

    local humanoid = character:FindFirstChild("Humanoid")
    if not humanoid then return end

    -- Подсветка тела (Highlight)
    local highlight = Instance.new("Highlight")
    highlight.FillColor = isSameTeam(player) and espTeamColor or espColor
    highlight.FillTransparency = 0.5
    highlight.OutlineColor = isSameTeam(player) and espTeamColor or espColor
    highlight.OutlineTransparency = 0.2
    highlight.Parent = character
    highlight.Enabled = espEnabled

    -- ESP (ник, здоровье, рамка)
    local esp = Instance.new("BillboardGui")
    esp.Adornee = character
    esp.Size = UDim2.new(0, 200, 0, 100)
    esp.StudsOffset = Vector3.new(0, 3, 0)
    esp.AlwaysOnTop = true
    esp.Parent = character
    esp.Enabled = espEnabled

    local box = Instance.new("Frame")
    box.Size = UDim2.new(0, espBoxSize, 0, espBoxSize)
    box.Position = UDim2.new(0.5, -espBoxSize/2, 0.5, -espBoxSize/2)
    box.BackgroundTransparency = 1
    box.BorderSizePixel = 2
    box.BorderColor3 = isSameTeam(player) and espTeamColor or espColor
    box.Parent = esp
    box.Visible = espBox

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(0, 80, 0, 14)
    nameLabel.Position = UDim2.new(0.5, -40, 0, -45)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextSize = 11
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.TextStrokeColor = Color3.fromRGB(0, 0, 0)
    nameLabel.TextStrokeTransparency = 0.3
    nameLabel.Parent = esp

    local healthBar = Instance.new("Frame")
    healthBar.Size = UDim2.new(0, espBoxSize, 0, 4)
    healthBar.Position = UDim2.new(0.5, -espBoxSize/2, 0, -30)
    healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    healthBar.BorderSizePixel = 0
    healthBar.Parent = esp

    local healthBg = Instance.new("Frame")
    healthBg.Size = UDim2.new(0, espBoxSize, 0, 4)
    healthBg.Position = UDim2.new(0.5, -espBoxSize/2, 0, -30)
    healthBg.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    healthBg.BackgroundTransparency = 0.5
    healthBg.BorderSizePixel = 0
    healthBg.Parent = esp
    healthBg.ZIndex = 0

    espObjects[player] = {
        esp = esp,
        box = box,
        nameLabel = nameLabel,
        healthBar = healthBar,
        healthBg = healthBg,
        highlight = highlight
    }
end

local function updateESP()
    for player, data in pairs(espObjects) do
        if not player or not player.Character or not player.Character:FindFirstChild("Humanoid") then
            if data.esp then data.esp:Destroy() end
            if data.highlight then data.highlight:Destroy() end
            espObjects[player] = nil
        else
            local humanoid = player.Character:FindFirstChild("Humanoid")
            if humanoid then
                local health = humanoid.Health / humanoid.MaxHealth
                local healthPercent = math.clamp(health, 0, 1)

                data.healthBar.Size = UDim2.new(healthPercent * 0.8, 0, 0, 4)
                data.healthBar.Position = UDim2.new(0.5, -espBoxSize/2 + espBoxSize * 0.1, 0, -30)
                data.healthBg.Size = UDim2.new(0, espBoxSize * 0.8, 0, 4)
                data.healthBg.Position = UDim2.new(0.5, -espBoxSize/2 + espBoxSize * 0.1, 0, -30)
                data.box.Size = UDim2.new(0, espBoxSize, 0, espBoxSize)
                data.box.Position = UDim2.new(0.5, -espBoxSize/2, 0.5, -espBoxSize/2)
                data.box.Visible = espBox and espEnabled

                if healthPercent > 0.5 then
                    data.healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                elseif healthPercent > 0.25 then
                    data.healthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
                else
                    data.healthBar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                end

                data.box.BorderColor3 = isSameTeam(player) and espTeamColor or espColor

                if data.highlight then
                    data.highlight.FillColor = isSameTeam(player) and espTeamColor or espColor
                    data.highlight.OutlineColor = isSameTeam(player) and espTeamColor or espColor
                    data.highlight.Enabled = espEnabled
                end
                
                if data.esp then
                    data.esp.Enabled = espEnabled
                end
            end
        end
    end

    if espEnabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") then
                if not espObjects[player] then
                    createESP(player)
                end
            end
        end
    else
        for player, data in pairs(espObjects) do
            if data.esp then data.esp:Destroy() end
            if data.highlight then data.highlight:Destroy() end
            espObjects[player] = nil
        end
    end
end

local function autoArrest()
    if not autoArrestEnabled then return end

    local character = LocalPlayer.Character
    if not character then return end

    local tool = character:FindFirstChildWhichIsA("Tool")
    if not tool or tool.Name ~= "Handcuffs" then return end

    local closest = getClosestPlayer()
    if not closest or not closest.Character then return end

    local targetHumanoid = closest.Character:FindFirstChild("Humanoid")
    if not targetHumanoid or targetHumanoid.Health <= 0 then return end

    local distance = (character.HumanoidRootPart.Position - closest.Character.HumanoidRootPart.Position).Magnitude
    if distance > 15 then return end

    local arrestRemote = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
    if arrestRemote then
        local arrest = arrestRemote:FindFirstChild("Arrest")
        if arrest then
            arrest:FireServer(closest)
        end
    end

    local remoteEvents = game:GetService("ReplicatedStorage"):GetDescendants()
    for _, remote in pairs(remoteEvents) do
        if remote:IsA("RemoteEvent") and remote.Name:lower():find("arrest") then
            remote:FireServer(closest)
        end
    end
end

local function autoSteal()
    if not autoStealEnabled then return end

    local character = LocalPlayer.Character
    if not character then return end

    local closest = getClosestPlayer()
    if not closest or not closest.Character then return end

    local distance = (character.HumanoidRootPart.Position - closest.Character.HumanoidRootPart.Position).Magnitude
    if distance > 12 then return end

    local targetHumanoid = closest.Character:FindFirstChild("Humanoid")
    if not targetHumanoid or targetHumanoid.Health <= 0 then return end

    local items = {"Gun", "Pistol", "Keycard", "JailKey", "Key", "Card"}

    for _, itemName in pairs(items) do
        local item = closest.Character:FindFirstChild(itemName)
        if item and item:IsA("Tool") then
            local backpack = LocalPlayer:FindFirstChild("Backpack")
            if backpack then
                local clone = item:Clone()
                clone.Parent = backpack
                item:Destroy()
            end
        end
    end

    local allTools = closest.Character:GetChildren()
    for _, tool in pairs(allTools) do
        if tool:IsA("Tool") then
            local backpack = LocalPlayer:FindFirstChild("Backpack")
            if backpack then
                local clone = tool:Clone()
                clone.Parent = backpack
                tool:Destroy()
            end
        end
    end
end

local function vehicleSpeedHackFunction()
    if not vehicleSpeedHack then return end

    local character = LocalPlayer.Character
    if not character then return end

    local vehicle = character:FindFirstChild("VehicleSeat")
    if not vehicle then return end

    local rootPart = vehicle:FindFirstChild("RootPart") or vehicle:FindFirstChild("Handle") or vehicle
    if not rootPart then return end

    local bodyVelocity = rootPart:FindFirstChild("SpeedHackVelocity")
    if not bodyVelocity then
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        bodyVelocity.P = 1e5
        bodyVelocity.Name = "SpeedHackVelocity"
        bodyVelocity.Parent = rootPart
    end

    local velocity = rootPart.Velocity
    if velocity.Magnitude < 1 then
        local forward = rootPart.CFrame.LookVector * vehicleSpeedMultiplier * 200
        bodyVelocity.Velocity = forward
    else
        local newSpeed = math.min(velocity.Magnitude * vehicleSpeedMultiplier, 600)
        bodyVelocity.Velocity = velocity.Unit * newSpeed
    end
end

local function infiniteJumpFunction()
    if not infiniteJump then return end

    local character = LocalPlayer.Character
    if not character then return end

    local humanoid = character:FindFirstChild("Humanoid")
    if not humanoid then return end

    humanoid:GetPropertyChangedSignal("Jump"):Connect(function()
        if humanoid.Jump then
            humanoid.Jump = true
        end
    end)
end

local function autoFarmFunction()
    if not autoFarm then return end

    local character = LocalPlayer.Character
    if not character then return end

    local vehicle = character:FindFirstChild("VehicleSeat")
    if not vehicle then return end

    local closest = getClosestPlayer()
    if not closest or not closest.Character then return end

    local targetHumanoid = closest.Character:FindFirstChild("Humanoid")
    if not targetHumanoid or targetHumanoid.Health <= 0 then return end

    local distance = (character.HumanoidRootPart.Position - closest.Character.HumanoidRootPart.Position).Magnitude
    if distance > 20 then return end

    local rootPart = vehicle:FindFirstChild("RootPart") or vehicle:FindFirstChild("Handle") or vehicle
    if not rootPart then return end

    local bodyVelocity = rootPart:FindFirstChild("FarmVelocity")
    if not bodyVelocity then
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        bodyVelocity.P = 1e5
        bodyVelocity.Name = "FarmVelocity"
        bodyVelocity.Parent = rootPart
    end

    local targetPos = closest.Character.HumanoidRootPart.Position
    local direction = (targetPos - rootPart.Position).Unit
    bodyVelocity.Velocity = direction * 50

    if distance < 15 then
        local tool = character:FindFirstChildWhichIsA("Tool")
        if tool and tool.Name == "Handcuffs" then
            local arrestRemote = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
            if arrestRemote then
                local arrest = arrestRemote:FindFirstChild("Arrest")
                if arrest then
                    arrest:FireServer(closest)
                end
            end
        end
    end
end

RunService.RenderStepped:Connect(function()
    if aimbotEnabled then
        local target = getClosestPlayer()
        if target and isPlayerValid(target) then
            aimAt(target)
        end
    end

    updateESP()
    autoArrest()
    autoSteal()
    vehicleSpeedHackFunction()
    autoFarmFunction()
    UpdateFOVCircle()
end)

infiniteJumpFunction()

print("Jailbreak Cheat loaded! Press F to toggle aimbot, RightShift for menu.")
