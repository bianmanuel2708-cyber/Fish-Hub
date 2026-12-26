-- FISH HUB — UI starter for Roblox Studio
-- This is a visual interface prototype only. It does not control or modify Fisch
-- or any third-party experience. Use movement/gameplay features only in your own
-- Roblox experience with server-side authorization.

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("FishHubUI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "FishHubUI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(680, 430)
main.Position = UDim2.new(0.5, -340, 0.5, -215)
main.BackgroundColor3 = Color3.fromRGB(15, 17, 25)
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(104, 72, 190)
stroke.Thickness = 1.5
stroke.Parent = main

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 158, 1, 0)
sidebar.BackgroundColor3 = Color3.fromRGB(22, 23, 35)
sidebar.BorderSizePixel = 0
sidebar.Parent = main
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 55)
title.Position = UDim2.fromOffset(12, 8)
title.BackgroundTransparency = 1
title.Text = "FISH HUB"
title.TextColor3 = Color3.fromRGB(205, 184, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = sidebar

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(178, 18)
content.Size = UDim2.new(1, -196, 1, -36)
content.BackgroundTransparency = 1
content.Parent = main

local heading = Instance.new("TextLabel")
heading.Size = UDim2.new(1, 0, 0, 38)
heading.BackgroundTransparency = 1
heading.Text = "Zonas"
heading.TextColor3 = Color3.fromRGB(245, 245, 255)
heading.Font = Enum.Font.GothamBold
heading.TextSize = 20
heading.TextXAlignment = Enum.TextXAlignment.Left
heading.Parent = content

local status = Instance.new("TextLabel")
status.Position = UDim2.new(0, 0, 1, -28)
status.Size = UDim2.new(1, 0, 0, 22)
status.BackgroundTransparency = 1
status.Text = "Interfaz de demostración · sin acciones de movimiento"
status.TextColor3 = Color3.fromRGB(145, 148, 165)
status.Font = Enum.Font.Gotham
status.TextSize = 11
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = content

local page = Instance.new("ScrollingFrame")
page.Position = UDim2.fromOffset(0, 48)
page.Size = UDim2.new(1, 0, 1, -86)
page.BackgroundColor3 = Color3.fromRGB(21, 23, 34)
page.BorderSizePixel = 0
page.ScrollBarThickness = 4
page.CanvasSize = UDim2.fromOffset(0, 0)
page.Parent = content
Instance.new("UICorner", page).CornerRadius = UDim.new(0, 8)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = page

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 10)
padding.PaddingLeft = UDim.new(0, 10)
padding.PaddingRight = UDim.new(0, 10)
padding.PaddingBottom = UDim.new(0, 10)
padding.Parent = page

local zones = {
    {name="Moosewood", tag="INICIO"},
    {name="Mushgrove Swamp", tag="EXPLORACIÓN"},
    {name="Roslit Bay", tag="DINERO"},
    {name="Sunstone Island", tag="EXPLORACIÓN"},
    {name="Terrapin Island", tag="PESCA"},
    {name="Snowcap Island", tag="PESCA"},
    {name="Forsaken Shores", tag="EXPLORACIÓN"},
    {name="Statue of Sovereignty", tag="EXPLORACIÓN"},
    {name="The Depths", tag="SECRETA"},
    {name="Desolate Deep", tag="SECRETA"},
    {name="Ancient Isle", tag="EXPLORACIÓN"},
    {name="Northern Expedition", tag="EVENTO / EXPEDICIÓN"},
    {name="Vertigo", tag="SECRETA"},
    {name="Atlantis", tag="SECRETA"},
    {name="Keeper's Altar", tag="SECRETA"},
}

local function clearRows()
    for _, child in ipairs(page:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
end

local function addZoneRow(zone)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 48)
    row.BackgroundColor3 = Color3.fromRGB(31, 33, 48)
    row.BorderSizePixel = 0
    row.Parent = page
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)

    local name = Instance.new("TextLabel")
    name.Position = UDim2.fromOffset(12, 0)
    name.Size = UDim2.new(0.65, -12, 1, 0)
    name.BackgroundTransparency = 1
    name.Text = zone.name
    name.TextColor3 = Color3.fromRGB(238, 238, 248)
    name.Font = Enum.Font.GothamMedium
    name.TextSize = 13
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.Parent = row

    local tag = Instance.new("TextLabel")
    tag.AnchorPoint = Vector2.new(1, 0.5)
    tag.Position = UDim2.new(1, -10, 0.5, 0)
    tag.Size = UDim2.fromOffset(130, 25)
    tag.BackgroundColor3 = Color3.fromRGB(67, 49, 112)
    tag.Text = zone.tag
    tag.TextColor3 = Color3.fromRGB(220, 207, 255)
    tag.Font = Enum.Font.GothamBold
    tag.TextSize = 10
    tag.Parent = row
    Instance.new("UICorner", tag).CornerRadius = UDim.new(0, 6)
end

local pages = {
    ["Zonas"] = function()
        heading.Text = "Zonas"
        clearRows()
        for _, zone in ipairs(zones) do addZoneRow(zone) end
    end,
    ["Viaje"] = function()
        heading.Text = "Viaje"
        clearRows()
        local note = Instance.new("TextLabel")
        note.Size = UDim2.new(1, -4, 0, 100)
        note.BackgroundTransparency = 1
        note.TextWrapped = true
        note.Text = "Los controles de vuelo y desplazamiento se implementan únicamente en una experiencia propia, con validación del servidor. Esta pestaña queda preparada para esa integración."
        note.TextColor3 = Color3.fromRGB(205, 207, 222)
        note.Font = Enum.Font.Gotham
        note.TextSize = 14
        note.Parent = page
    end,
    ["Dinero"] = function()
        heading.Text = "Dinero"
        clearRows()
        local note = Instance.new("TextLabel")
        note.Size = UDim2.new(1, -4, 0, 80)
        note.BackgroundTransparency = 1
        note.TextWrapped = true
        note.Text = "Panel informativo para organizar rutas y objetivos de pesca. No automatiza acciones dentro de juegos de terceros."
        note.TextColor3 = Color3.fromRGB(205, 207, 222)
        note.Font = Enum.Font.Gotham
        note.TextSize = 14
        note.Parent = page
    end,
    ["XP"] = function()
        heading.Text = "XP"
        clearRows()
        local note = Instance.new("TextLabel")
        note.Size = UDim2.new(1, -4, 0, 80)
        note.BackgroundTransparency = 1
        note.TextWrapped = true
        note.Text = "Panel informativo para registrar objetivos de progreso y zonas de exploración."
        note.TextColor3 = Color3.fromRGB(205, 207, 222)
        note.Font = Enum.Font.Gotham
        note.TextSize = 14
        note.Parent = page
    end,
    ["Ajustes"] = function()
        heading.Text = "Ajustes"
        clearRows()
        local note = Instance.new("TextLabel")
        note.Size = UDim2.new(1, -4, 0, 80)
        note.BackgroundTransparency = 1
        note.TextWrapped = true
        note.Text = "FISH HUB · prototipo de interfaz. Arrastra la ventana desde la barra superior."
        note.TextColor3 = Color3.fromRGB(205, 207, 222)
        note.Font = Enum.Font.Gotham
        note.TextSize = 14
        note.Parent = page
    end,
}

local y = 72
for tabName, render in pairs(pages) do
    local button = Instance.new("TextButton")
    button.Position = UDim2.fromOffset(10, y)
    button.Size = UDim2.new(1, -20, 0, 38)
    button.BackgroundColor3 = Color3.fromRGB(35, 35, 53)
    button.Text = tabName
    button.TextColor3 = Color3.fromRGB(230, 229, 244)
    button.Font = Enum.Font.GothamMedium
    button.TextSize = 13
    button.Parent = sidebar
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
    button.MouseButton1Click:Connect(render)
    y = y + 45
end

-- Drag support
local dragging, dragInput, dragStart, startPos
local top = Instance.new("TextButton")
top.Size = UDim2.new(1, -158, 0, 18)
top.Position = UDim2.fromOffset(158, 0)
top.BackgroundTransparency = 1
top.Text = ""
top.Parent = main

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

top.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

pages["Zonas"]()
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    page.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 20)
end)
