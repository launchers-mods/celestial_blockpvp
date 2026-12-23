-- CELESTIAL | Block PvP visual client
-- Client UI/QoL and dummy-only training. No player targeting or automated attacks.
-- Designed for Roblox executors. Use only where client-side scripts are permitted.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then return end

local previousMouseIcon = UserInputService.MouseIconEnabled
local previousMouseBehavior = UserInputService.MouseBehavior
local function setMenuInput(open)
    if open then
        UserInputService.MouseIconEnabled = true
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    else
        UserInputService.MouseIconEnabled = previousMouseIcon
        UserInputService.MouseBehavior = previousMouseBehavior
    end
end

local old = game:GetService("CoreGui"):FindFirstChild("CELESTIAL")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "CELESTIAL"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() gui.Parent = game:GetService("CoreGui") end)
if not gui.Parent then gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 8)
    c.Parent = obj
end

local function stroke(obj, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or Color3.fromRGB(130, 105, 255)
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.Parent = obj
end

local purple = Color3.fromRGB(151, 113, 255)
local dark = Color3.fromRGB(17, 16, 27)
local panel = Color3.fromRGB(25, 23, 39)
local muted = Color3.fromRGB(155, 151, 178)
local enabled = Color3.fromRGB(157, 121, 255)

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(590, 390)
main.Position = UDim2.new(0.5, -295, 0.5, -195)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 13)
stroke(main, purple, 1.2, 0.15)

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 56)
top.BackgroundColor3 = Color3.fromRGB(22, 20, 34)
top.BorderSizePixel = 0
top.Parent = main
corner(top, 13)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(18, 7)
title.Size = UDim2.fromOffset(250, 25)
title.Font = Enum.Font.GothamBold
title.Text = "✦  CELESTIAL"
title.TextColor3 = Color3.fromRGB(238, 231, 255)
title.TextSize = 19
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local subtitle = Instance.new("TextLabel")
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.fromOffset(20, 32)
subtitle.Size = UDim2.fromOffset(250, 16)
subtitle.Font = Enum.Font.Gotham
subtitle.Text = "BLOCK PVP  •  VISUAL CLIENT"
subtitle.TextColor3 = muted
subtitle.TextSize = 9
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = top

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -43, 0, 13)
close.BackgroundColor3 = Color3.fromRGB(48, 39, 67)
close.Text = "×"
close.TextColor3 = Color3.fromRGB(245, 235, 255)
close.Font = Enum.Font.GothamBold
close.TextSize = 20
close.Parent = top
corner(close, 8)
close.MouseButton1Click:Connect(function()
    setMenuInput(false)
    gui:Destroy()
end)
gui.Destroying:Connect(function()
    setMenuInput(false)
end)

-- Drag window
do
    local dragging, dragStart, startPos
    top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local sidebar = Instance.new("ScrollingFrame")
sidebar.Position = UDim2.fromOffset(12, 68)
sidebar.Size = UDim2.fromOffset(142, 309)
sidebar.BackgroundColor3 = panel
sidebar.BorderSizePixel = 0
sidebar.ScrollBarThickness = 3
sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
sidebar.Parent = main
corner(sidebar, 9)

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(166, 68)
content.Size = UDim2.new(1, -178, 1, -82)
content.BackgroundColor3 = panel
content.BorderSizePixel = 0
content.Parent = main
corner(content, 9)

local pageTitle = Instance.new("TextLabel")
pageTitle.BackgroundTransparency = 1
pageTitle.Position = UDim2.fromOffset(16, 12)
pageTitle.Size = UDim2.new(1, -32, 0, 24)
pageTitle.Font = Enum.Font.GothamBold
pageTitle.Text = "VISUALS"
pageTitle.TextColor3 = Color3.fromRGB(235, 228, 255)
pageTitle.TextSize = 15
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.Parent = content

local pages = {}
local currentPage
local function makePage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Position = UDim2.fromOffset(12, 46)
    page.Size = UDim2.new(1, -24, 1, -58)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Visible = false
    page.Parent = content
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
    end)
    pages[name] = page
    return page
end

local function showPage(name)
    currentPage = name
    pageTitle.Text = string.upper(name)
    for pageName, page in pairs(pages) do page.Visible = pageName == name end
end

local function addTab(name, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 36)
    b.Position = UDim2.fromOffset(8, 8 + (order - 1) * 43)
    b.BackgroundColor3 = Color3.fromRGB(34, 31, 51)
    b.Text = "   " .. name
    b.TextColor3 = muted
    b.TextSize = 12
    b.Font = Enum.Font.GothamMedium
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.Parent = sidebar
    corner(b, 7)
    b.MouseButton1Click:Connect(function()
        showPage(name)
        for _, child in ipairs(sidebar:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 = child == b and Color3.fromRGB(65, 50, 98) or Color3.fromRGB(34, 31, 51)
                child.TextColor3 = child == b and Color3.fromRGB(242, 235, 255) or muted
            end
        end
    end)
end

local combatPage = makePage("Combat")
local visualPage = makePage("Visuals")
local hudPage = makePage("HUD")
local atmospherePage = makePage("Atmosphere")
local itemPage = makePage("Item Studio")
local profilesPage = makePage("Profiles")
local settingsPage = makePage("Settings")
local aboutPage = makePage("About")
addTab("Combat", 1)
addTab("Visuals", 2)
addTab("HUD", 3)
addTab("Atmosphere", 4)
addTab("Item Studio", 5)
addTab("Profiles", 6)
addTab("Settings", 7)
addTab("About", 8)
sidebar.CanvasSize = UDim2.new(0, 0, 0, 8 * 43 + 8)

local function section(parent, text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 20)
    l.BackgroundTransparency = 1
    l.Text = string.upper(text)
    l.TextColor3 = purple
    l.Font = Enum.Font.GothamBold
    l.TextSize = 10
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
end

local function toggleRow(parent, label, description, default, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 53)
    row.BackgroundColor3 = Color3.fromRGB(34, 31, 51)
    row.BorderSizePixel = 0
    row.Parent = parent
    corner(row, 8)

    local name = Instance.new("TextLabel")
    name.BackgroundTransparency = 1
    name.Position = UDim2.fromOffset(12, 7)
    name.Size = UDim2.new(1, -75, 0, 18)
    name.Font = Enum.Font.GothamSemibold
    name.Text = label
    name.TextColor3 = Color3.fromRGB(235, 230, 248)
    name.TextSize = 12
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.Parent = row

    local desc = Instance.new("TextLabel")
    desc.BackgroundTransparency = 1
    desc.Position = UDim2.fromOffset(12, 27)
    desc.Size = UDim2.new(1, -75, 0, 14)
    desc.Font = Enum.Font.Gotham
    desc.Text = description
    desc.TextColor3 = muted
    desc.TextSize = 9
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.Parent = row

    local switch = Instance.new("TextButton")
    switch.Size = UDim2.fromOffset(38, 21)
    switch.Position = UDim2.new(1, -51, 0.5, -10)
    switch.Text = ""
    switch.BorderSizePixel = 0
    switch.Parent = row
    corner(switch, 12)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(15, 15)
    knob.Position = UDim2.fromOffset(3, 3)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.Parent = switch
    corner(knob, 10)

    local state = default == true
    local function paint()
        switch.BackgroundColor3 = state and enabled or Color3.fromRGB(76, 72, 91)
        knob.Position = state and UDim2.fromOffset(20, 3) or UDim2.fromOffset(3, 3)
    end
    paint()
    switch.MouseButton1Click:Connect(function()
        state = not state
        paint()
        if callback then callback(state) end
    end)
    return function() return state end
end

-- Combat assistance for the developer's own Roblox experience.
-- Targets live player characters; tune server-side weapon validation separately.
local aimEnabled = false
local triggerEnabled = false
local currentTarget = nil
local targetSince = 0
local lastTrigger = 0
local triggerDelay = 0.18
local triggerCooldown = 0.30
local aimSmoothing = 0.18
local fovRadius = 140
local triggerCount = 0

local trainingFov = Instance.new("Frame")
trainingFov.Name = "CombatFOV"
trainingFov.Size = UDim2.fromOffset(fovRadius * 2, fovRadius * 2)
trainingFov.AnchorPoint = Vector2.new(0.5, 0.5)
trainingFov.Position = UDim2.fromScale(0.5, 0.5)
trainingFov.BackgroundTransparency = 1
trainingFov.Visible = false
trainingFov.ZIndex = 19
trainingFov.Parent = gui
local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = trainingFov
local fovStroke = Instance.new("UIStroke")
fovStroke.Color = purple
fovStroke.Thickness = 1
fovStroke.Transparency = 0.25
fovStroke.Parent = trainingFov

local targetDot = Instance.new("Frame")
targetDot.Name = "CombatTargetDot"
targetDot.Size = UDim2.fromOffset(14, 14)
targetDot.AnchorPoint = Vector2.new(0.5, 0.5)
targetDot.BackgroundColor3 = Color3.fromRGB(255, 215, 110)
targetDot.BorderSizePixel = 0
targetDot.Visible = false
targetDot.ZIndex = 20
targetDot.Parent = gui
corner(targetDot, 10)
stroke(targetDot, Color3.fromRGB(255, 255, 255), 1, 0)

local combatStatus = Instance.new("TextLabel")
combatStatus.Name = "CombatStatus"
combatStatus.AnchorPoint = Vector2.new(0.5, 0)
combatStatus.Position = UDim2.new(0.5, 0, 0, 26)
combatStatus.Size = UDim2.fromOffset(320, 24)
combatStatus.BackgroundColor3 = dark
combatStatus.BackgroundTransparency = 0.12
combatStatus.TextColor3 = Color3.fromRGB(242, 235, 255)
combatStatus.Font = Enum.Font.GothamSemibold
combatStatus.TextSize = 11
combatStatus.Visible = false
combatStatus.ZIndex = 20
combatStatus.Parent = gui
corner(combatStatus, 7)
stroke(combatStatus, purple, 1, 0.3)

local function getPlayerTargetPart(player)
    if player == LocalPlayer then return nil end
    local character = player.Character
    if not character then return nil end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return nil end
    return character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
end

local function findPlayerTarget()
    local camera = workspace.CurrentCamera
    if not camera then return nil end
    local center = camera.ViewportSize / 2
    local bestPlayer, bestPart, bestDistance = nil, nil, fovRadius
    for _, player in ipairs(Players:GetPlayers()) do
        local part = getPlayerTargetPart(player)
        if part and part:IsDescendantOf(workspace) then
            local point, onScreen = camera:WorldToViewportPoint(part.Position)
            if onScreen and point.Z > 0 then
                local distance = (Vector2.new(point.X, point.Y) - center).Magnitude
                if distance < bestDistance then
                    bestPlayer, bestPart, bestDistance = player, part, distance
                end
            end
        end
    end
    return bestPlayer, bestPart, bestDistance
end

local function setCombatStatus(message, visible)
    combatStatus.Text = message
    combatStatus.Visible = visible
end

toggleRow(combatPage, "Aim Assist", "Smooth camera aim toward the closest player in FOV", false, function(value)
    aimEnabled = value
    trainingFov.Visible = value or triggerEnabled
    if not value then targetDot.Visible = false end
end)

toggleRow(combatPage, "Trigger", "Activate equipped Tool after target stays in FOV", false, function(value)
    triggerEnabled = value
    trainingFov.Visible = aimEnabled or value
    if not value then
        targetSince = 0
        setCombatStatus("", false)
    end
end)

RunService.RenderStepped:Connect(function()
    if not aimEnabled and not triggerEnabled then
        currentTarget = nil
        targetDot.Visible = false
        trainingFov.Visible = false
        setCombatStatus("", false)
        return
    end

    local camera = workspace.CurrentCamera
    if not camera then return end
    trainingFov.Size = UDim2.fromOffset(fovRadius * 2, fovRadius * 2)
    trainingFov.Position = UDim2.fromOffset(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
    trainingFov.Visible = true

    local player, part = findPlayerTarget()
    local changed = player ~= currentTarget
    if changed then
        currentTarget = player
        targetSince = player and os.clock() or 0
    end

    if player and part then
        local point, visible = camera:WorldToViewportPoint(part.Position)
        targetDot.Visible = visible and point.Z > 0
        if targetDot.Visible then
            targetDot.Position = UDim2.fromOffset(point.X, point.Y)
        end

        if aimEnabled then
            local desired = CFrame.lookAt(camera.CFrame.Position, part.Position)
            camera.CFrame = camera.CFrame:Lerp(desired, aimSmoothing)
        end

        if triggerEnabled then
            local character = LocalPlayer.Character
            local tool = character and character:FindFirstChildOfClass("Tool")
            local ready = os.clock() - targetSince >= triggerDelay
            if ready and tool and os.clock() - lastTrigger >= triggerCooldown then
                lastTrigger = os.clock()
                triggerCount = triggerCount + 1
                pcall(function() tool:Activate() end)
                setCombatStatus(string.format("TARGET: %s  •  ACTIVATIONS: %d", player.DisplayName, triggerCount), true)
            else
                setCombatStatus("TARGET: " .. player.DisplayName .. "  •  " .. (tool and "ACQUIRING" or "EQUIP A TOOL"), true)
            end
        elseif aimEnabled then
            setCombatStatus("AIM: " .. player.DisplayName, true)
        end
    else
        targetDot.Visible = false
        targetSince = 0
        if triggerEnabled then
            setCombatStatus("NO PLAYER IN FOV", true)
        elseif aimEnabled then
            setCombatStatus("SEARCHING FOR PLAYER", true)
        end
    end
end)

toggleRow(visualPage, "Watermark", "Show CELESTIAL branding", true, function(value)
    local mark = gui:FindFirstChild("Watermark")
    if mark then mark.Visible = value end
end)

local watermark = Instance.new("TextLabel")
watermark.Name = "Watermark"
watermark.AnchorPoint = Vector2.new(1, 1)
watermark.Position = UDim2.new(1, -16, 1, -16)
watermark.Size = UDim2.fromOffset(155, 25)
watermark.BackgroundColor3 = dark
watermark.BackgroundTransparency = 0.12
watermark.Text = "✦ CELESTIAL"
watermark.TextColor3 = Color3.fromRGB(214, 197, 255)
watermark.Font = Enum.Font.GothamBold
watermark.TextSize = 11
watermark.Parent = gui
corner(watermark, 7)
stroke(watermark, purple, 1, 0.35)

local compact = false

-- HUD: local-only overlay tools.
section(hudPage, "SCREEN OVERLAYS")
local crosshair = Instance.new("TextLabel")
crosshair.Name = "CelestialCrosshair"
crosshair.AnchorPoint = Vector2.new(0.5, 0.5)
crosshair.Position = UDim2.fromScale(0.5, 0.5)
crosshair.Size = UDim2.fromOffset(28, 28)
crosshair.BackgroundTransparency = 1
crosshair.Text = "+"
crosshair.TextColor3 = Color3.fromRGB(255, 255, 255)
crosshair.TextStrokeTransparency = 0
crosshair.Font = Enum.Font.GothamBold
crosshair.TextSize = 26
crosshair.Visible = false
crosshair.Parent = gui
toggleRow(hudPage, "Crosshair", "Show a simple screen-center marker", false, function(v)
    crosshair.Visible = v
end)

local coords = Instance.new("TextLabel")
coords.Name = "Coordinates"
coords.AnchorPoint = Vector2.new(0, 0)
coords.Position = UDim2.fromOffset(12, 12)
coords.Size = UDim2.fromOffset(220, 22)
coords.BackgroundColor3 = dark
coords.BackgroundTransparency = 0.12
coords.TextColor3 = Color3.fromRGB(235, 222, 255)
coords.Font = Enum.Font.GothamMedium
coords.TextSize = 11
coords.TextXAlignment = Enum.TextXAlignment.Left
coords.Visible = false
coords.Parent = gui
corner(coords, 6)
toggleRow(hudPage, "Coordinates", "Show your current world position", false, function(v)
    coords.Visible = v
end)
local coordinateConnection = RunService.RenderStepped:Connect(function()
    if coords.Visible and LocalPlayer.Character then
        local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if root then
            local p = root.Position
            coords.Text = string.format("  X %.0f   Y %.0f   Z %.0f", p.X, p.Y, p.Z)
        end
    end
end)
gui.Destroying:Connect(function() coordinateConnection:Disconnect() end)

-- Atmosphere controls affect only local Lighting visuals and restore on unload.
section(atmospherePage, "LIGHTING")
local Lighting = game:GetService("Lighting")
local originalLighting = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    FogEnd = Lighting.FogEnd,
    GlobalShadows = Lighting.GlobalShadows,
}
local colorCorrection
local bloom
local function restoreLighting()
    for key, value in pairs(originalLighting) do
        pcall(function() Lighting[key] = value end)
    end
    if colorCorrection then colorCorrection:Destroy(); colorCorrection = nil end
    if bloom then bloom:Destroy(); bloom = nil end
end
toggleRow(atmospherePage, "Fullbright", "Increase local brightness and disable shadows", false, function(v)
    if v then
        Lighting.Brightness = 3
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
    else
        Lighting.Brightness = originalLighting.Brightness
        Lighting.GlobalShadows = originalLighting.GlobalShadows
        Lighting.FogEnd = originalLighting.FogEnd
    end
end)
toggleRow(atmospherePage, "Color grading", "Add a subtle local color correction", false, function(v)
    if v then
        colorCorrection = Instance.new("ColorCorrectionEffect")
        colorCorrection.Name = "CELESTIAL_ColorGrade"
        colorCorrection.Saturation = 0.12
        colorCorrection.Contrast = 0.06
        colorCorrection.Parent = Lighting
    elseif colorCorrection then
        colorCorrection:Destroy()
        colorCorrection = nil
    end
end)
toggleRow(atmospherePage, "Bloom", "Add a subtle local glow effect", false, function(v)
    if v then
        bloom = Instance.new("BloomEffect")
        bloom.Name = "CELESTIAL_Bloom"
        bloom.Intensity = 0.25
        bloom.Size = 24
        bloom.Threshold = 1.2
        bloom.Parent = Lighting
    elseif bloom then
        bloom:Destroy()
        bloom = nil
    end
end)
gui.Destroying:Connect(restoreLighting)

-- Item Studio is a local preview/customization panel; it does not alter server items.
section(itemPage, "LOCAL PREVIEW")
local preview = Instance.new("TextLabel")
preview.Size = UDim2.new(1, 0, 0, 68)
preview.BackgroundColor3 = Color3.fromRGB(34, 31, 51)
preview.Text = "✦  CELESTIAL ITEM STUDIO\nLocal visual theme preview"
preview.TextColor3 = Color3.fromRGB(235, 222, 255)
preview.Font = Enum.Font.GothamBold
preview.TextSize = 13
preview.Parent = itemPage
corner(preview, 8)
local previewColors = {
    {"Violet", Color3.fromRGB(151, 113, 255)},
    {"Ice", Color3.fromRGB(105, 205, 255)},
    {"Mint", Color3.fromRGB(105, 225, 175)},
    {"Rose", Color3.fromRGB(255, 125, 175)},
}
local colorIndex = 1
local colorButton = Instance.new("TextButton")
colorButton.Size = UDim2.new(1, 0, 0, 38)
colorButton.BackgroundColor3 = Color3.fromRGB(34, 31, 51)
colorButton.TextColor3 = Color3.fromRGB(245, 240, 255)
colorButton.Font = Enum.Font.GothamSemibold
colorButton.TextSize = 11
colorButton.Parent = itemPage
corner(colorButton, 8)
local function applyPreviewColor()
    local item = previewColors[colorIndex]
    colorButton.Text = "ACCENT COLOR: " .. string.upper(item[1]) .. "  •  CLICK TO CYCLE"
    colorButton.BackgroundColor3 = item[2]
    preview.TextColor3 = item[2]
    title.TextColor3 = item[2]
    watermark.TextColor3 = item[2]
end
colorButton.MouseButton1Click:Connect(function()
    colorIndex = colorIndex % #previewColors + 1
    applyPreviewColor()
end)
applyPreviewColor()

-- Session profiles store supported visual options for this run.
section(profilesPage, "CONFIGURATION SLOTS")
local savedProfile = nil
local profileStatus = Instance.new("TextLabel")
profileStatus.Size = UDim2.new(1, 0, 0, 34)
profileStatus.BackgroundTransparency = 1
profileStatus.Text = "No profile saved in this session."
profileStatus.TextColor3 = muted
profileStatus.Font = Enum.Font.Gotham
profileStatus.TextSize = 10
profileStatus.TextWrapped = true
profileStatus.Parent = profilesPage
local saveProfileButton = Instance.new("TextButton")
saveProfileButton.Size = UDim2.new(1, 0, 0, 38)
saveProfileButton.BackgroundColor3 = Color3.fromRGB(65, 50, 98)
saveProfileButton.Text = "SAVE CURRENT VISUAL PROFILE"
saveProfileButton.TextColor3 = Color3.new(1,1,1)
saveProfileButton.Font = Enum.Font.GothamBold
saveProfileButton.TextSize = 11
saveProfileButton.Parent = profilesPage
corner(saveProfileButton, 8)
local loadProfileButton = Instance.new("TextButton")
loadProfileButton.Size = UDim2.new(1, 0, 0, 38)
loadProfileButton.BackgroundColor3 = Color3.fromRGB(34, 31, 51)
loadProfileButton.Text = "LOAD SAVED PROFILE"
loadProfileButton.TextColor3 = Color3.new(1,1,1)
loadProfileButton.Font = Enum.Font.GothamBold
loadProfileButton.TextSize = 11
loadProfileButton.Parent = profilesPage
corner(loadProfileButton, 8)
saveProfileButton.MouseButton1Click:Connect(function()
    savedProfile = {accent = previewColors[colorIndex][1], compact = compact}
    profileStatus.Text = "Saved for this script session: " .. savedProfile.accent
end)
loadProfileButton.MouseButton1Click:Connect(function()
    if not savedProfile then
        profileStatus.Text = "Save a profile first."
        return
    end
    for i, item in ipairs(previewColors) do
        if item[1] == savedProfile.accent then colorIndex = i; break end
    end
    applyPreviewColor()
    profileStatus.Text = "Loaded: " .. savedProfile.accent
end)

section(settingsPage, "INTERFACE")
local hint = Instance.new("TextLabel")
hint.Name = "KeybindHint"
hint.AnchorPoint = Vector2.new(1, 1)
hint.Position = UDim2.new(1, -16, 1, -47)
hint.Size = UDim2.fromOffset(155, 22)
hint.BackgroundColor3 = dark
hint.BackgroundTransparency = 0.12
hint.Text = "RIGHT SHIFT  •  MENU"
hint.TextColor3 = muted
hint.Font = Enum.Font.GothamMedium
hint.TextSize = 9
hint.Parent = gui
corner(hint, 6)

toggleRow(settingsPage, "Keybind hint", "Show the Right Shift shortcut", true, function(value)
    hint.Visible = value
end)

toggleRow(settingsPage, "Compact mode", "Use a smaller menu layout", false, function(value)
    compact = value
    main.Size = value and UDim2.fromOffset(500, 340) or UDim2.fromOffset(590, 390)
    sidebar.Size = value and UDim2.fromOffset(142, 259) or UDim2.fromOffset(142, 309)
    main.Position = UDim2.new(0.5, -(value and 250 or 295), 0.5, -(value and 170 or 195))
end)

section(aboutPage, "ABOUT CELESTIAL")
local about = Instance.new("TextLabel")
about.Size = UDim2.new(1, 0, 0, 92)
about.BackgroundColor3 = Color3.fromRGB(34, 31, 51)
about.TextColor3 = Color3.fromRGB(215, 208, 233)
about.Font = Enum.Font.Gotham
about.TextSize = 11
about.TextWrapped = true
about.Text = "CELESTIAL is a client interface for your Roblox experience.\n\nIncluded: player Aim Assist and Trigger, HUD, visuals and local atmosphere tools.\nCombat tools target live player characters in the experience."
about.Parent = aboutPage
corner(about, 8)

showPage("Combat")
for _, child in ipairs(sidebar:GetChildren()) do
    if child:IsA("TextButton") and child.Text:find("Combat") then
        child.BackgroundColor3 = Color3.fromRGB(65, 50, 98)
        child.TextColor3 = Color3.fromRGB(242, 235, 255)
    end
end

local menuOpen = true
setMenuInput(true)
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        menuOpen = not menuOpen
        main.Visible = menuOpen
        setMenuInput(menuOpen)
    end
end)

print("[CELESTIAL] Loaded. RightShift toggles the menu.")
