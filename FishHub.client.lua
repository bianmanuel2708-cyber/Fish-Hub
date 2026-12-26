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
        heading.Text = "Farm guiado · XP y dinero"
        clearRows()

        local intro = Instance.new("TextLabel")
        intro.Size = UDim2.new(1, -8, 0, 58)
        intro.BackgroundTransparency = 1
        intro.TextWrapped = true
        intro.TextXAlignment = Enum.TextXAlignment.Left
        intro.TextYAlignment = Enum.TextYAlignment.Top
        intro.Text = "Prepara una ruta de pesca en barco. FISH HUB te guía; la compra del barco, navegación y pesca las realizas tú dentro de Fisch."
        intro.TextColor3 = Color3.fromRGB(205, 207, 222)
        intro.Font = Enum.Font.Gotham
        intro.TextSize = 13
        intro.Parent = page

        local zoneLabel = Instance.new("TextLabel")
        zoneLabel.Size = UDim2.new(1, -8, 0, 25)
        zoneLabel.BackgroundTransparency = 1
        zoneLabel.Text = "ZONA OBJETIVO"
        zoneLabel.TextColor3 = Color3.fromRGB(190, 172, 235)
        zoneLabel.Font = Enum.Font.GothamBold
        zoneLabel.TextSize = 11
        zoneLabel.TextXAlignment = Enum.TextXAlignment.Left
        zoneLabel.Parent = page

        local zoneChoice = Instance.new("TextButton")
        zoneChoice.Size = UDim2.new(1, -8, 0, 38)
        zoneChoice.BackgroundColor3 = Color3.fromRGB(39, 35, 58)
        zoneChoice.Text = "Roslit Bay  ▾"
        zoneChoice.TextColor3 = Color3.fromRGB(240, 235, 255)
        zoneChoice.Font = Enum.Font.GothamMedium
        zoneChoice.TextSize = 13
        zoneChoice.Parent = page
        Instance.new("UICorner", zoneChoice).CornerRadius = UDim.new(0, 7)

        local choices = {"Roslit Bay", "Ancient Isle", "Northern Expedition", "Moosewood"}
        local selected = 1
        zoneChoice.MouseButton1Click:Connect(function()
            selected = selected % #choices + 1
            zoneChoice.Text = choices[selected] .. "  ▾"
        end)

        local objective = Instance.new("TextLabel")
        objective.Size = UDim2.new(1, -8, 0, 42)
        objective.BackgroundTransparency = 1
        objective.TextWrapped = true
        objective.TextXAlignment = Enum.TextXAlignment.Left
        objective.Text = "Objetivo: ganar XP y dinero pescando. La rentabilidad depende de tu nivel, equipo y condiciones del juego."
        objective.TextColor3 = Color3.fromRGB(170, 174, 194)
        objective.Font = Enum.Font.Gotham
        objective.TextSize = 12
        objective.Parent = page

        local start = Instance.new("TextButton")
        start.Size = UDim2.new(1, -8, 0, 42)
        start.BackgroundColor3 = Color3.fromRGB(105, 72, 185)
        start.Text = "Preparar ruta"
        start.TextColor3 = Color3.fromRGB(255, 255, 255)
        start.Font = Enum.Font.GothamBold
        start.TextSize = 14
        start.Parent = page
        Instance.new("UICorner", start).CornerRadius = UDim.new(0, 8)

        local result = Instance.new("TextLabel")
        result.Size = UDim2.new(1, -8, 0, 108)
        result.BackgroundColor3 = Color3.fromRGB(29, 31, 46)
        result.TextColor3 = Color3.fromRGB(220, 222, 238)
        result.TextWrapped = true
        result.TextXAlignment = Enum.TextXAlignment.Left
        result.TextYAlignment = Enum.TextYAlignment.Top
        result.Font = Enum.Font.Gotham
        result.TextSize = 12
        result.Text = "Tu ruta aparecerá aquí después de confirmar."
        result.Parent = page
        Instance.new("UICorner", result).CornerRadius = UDim.new(0, 7)

        local confirm = Instance.new("TextButton")
        confirm.Size = UDim2.new(1, -8, 0, 38)
        confirm.BackgroundColor3 = Color3.fromRGB(53, 105, 83)
        confirm.Text = "Confirmar ruta"
        confirm.TextColor3 = Color3.fromRGB(240, 255, 246)
        confirm.Font = Enum.Font.GothamBold
        confirm.TextSize = 13
        confirm.Visible = false
        confirm.Parent = page
        Instance.new("UICorner", confirm).CornerRadius = UDim.new(0, 8)

        start.MouseButton1Click:Connect(function()
            result.Text = "¿Preparar una guía hacia " .. choices[selected] .. "? No se moverá tu personaje ni se comprará un barco automáticamente."
            confirm.Visible = true
        end)

        confirm.MouseButton1Click:Connect(function()
            local destination = choices[selected]
            result.Text = "RUTA PREPARADA · " .. destination .. "\\n1. Ve al vendedor de barcos y compra uno si aún no tienes.\\n2. Navega hasta " .. destination .. ".\\n3. Pesca allí y vende tus capturas cuando te convenga.\\n4. Revisa tu XP y dinero para medir el progreso.\\n\\nFISH HUB no controla el barco ni automatiza la pesca en servidores públicos."
            confirm.Visible = false
            status.Text = "Guía preparada: " .. destination
        end)
    end,
    ["AUTO PESCA"] = function()
        heading.Text = "AUTO PESCA"
        clearRows()

        local intro = Instance.new("TextLabel")
        intro.Size = UDim2.new(1, -8, 0, 58)
        intro.BackgroundTransparency = 1
        intro.TextWrapped = true
        intro.TextXAlignment = Enum.TextXAlignment.Left
        intro.Text = "Panel principal de pesca. En Fisch público, estos controles son informativos y no accionan la caña ni automatizan el minijuego."
        intro.TextColor3 = Color3.fromRGB(205, 207, 222)
        intro.Font = Enum.Font.Gotham
        intro.TextSize = 13
        intro.Parent = page

        local state = Instance.new("TextLabel")
        state.Size = UDim2.new(1, -8, 0, 38)
        state.BackgroundColor3 = Color3.fromRGB(29, 31, 46)
        state.Text = "ESTADO: EN ESPERA"
        state.TextColor3 = Color3.fromRGB(220, 207, 255)
        state.Font = Enum.Font.GothamBold
        state.TextSize = 13
        state.Parent = page
        Instance.new("UICorner", state).CornerRadius = UDim.new(0, 7)

        local guide = Instance.new("TextLabel")
        guide.Size = UDim2.new(1, -8, 0, 105)
        guide.BackgroundTransparency = 1
        guide.TextWrapped = true
        guide.TextXAlignment = Enum.TextXAlignment.Left
        guide.TextYAlignment = Enum.TextYAlignment.Top
        guide.Text = "GUÍA DE PESCA\\n1. Equipa tu caña.\\n2. Lanza manualmente.\\n3. Durante el minijuego, sigue el movimiento del pez con los controles del juego.\\n4. Al terminar, revisa las recompensas."
        guide.TextColor3 = Color3.fromRGB(205, 207, 222)
        guide.Font = Enum.Font.Gotham
        guide.TextSize = 13
        guide.Parent = page

        local cast = Instance.new("TextButton")
        cast.Size = UDim2.new(1, -8, 0, 40)
        cast.BackgroundColor3 = Color3.fromRGB(81, 59, 137)
        cast.Text = "Registrar lanzamiento manual"
        cast.TextColor3 = Color3.fromRGB(255, 255, 255)
        cast.Font = Enum.Font.GothamBold
        cast.TextSize = 13
        cast.Parent = page
        Instance.new("UICorner", cast).CornerRadius = UDim.new(0, 8)
        cast.MouseButton1Click:Connect(function()
            state.Text = "ESTADO: LANZAMIENTO REGISTRADO"
        end)

        local mini = Instance.new("TextButton")
        mini.Size = UDim2.new(1, -8, 0, 40)
        mini.BackgroundColor3 = Color3.fromRGB(53, 105, 83)
        mini.Text = "Minijuego iniciado (guía)"
        mini.TextColor3 = Color3.fromRGB(240, 255, 246)
        mini.Font = Enum.Font.GothamBold
        mini.TextSize = 13
        mini.Parent = page
        Instance.new("UICorner", mini).CornerRadius = UDim.new(0, 8)
        mini.MouseButton1Click:Connect(function()
            state.Text = "ESTADO: SIGUE EL PEZ MANUALMENTE"
        end)

        local stop = Instance.new("TextButton")
        stop.Size = UDim2.new(1, -8, 0, 36)
        stop.BackgroundColor3 = Color3.fromRGB(105, 48, 62)
        stop.Text = "Detener / reiniciar panel"
        stop.TextColor3 = Color3.fromRGB(255, 238, 240)
        stop.Font = Enum.Font.GothamBold
        stop.TextSize = 12
        stop.Parent = page
        Instance.new("UICorner", stop).CornerRadius = UDim.new(0, 8)
        stop.MouseButton1Click:Connect(function()
            state.Text = "ESTADO: EN ESPERA"
        end)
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
local tabOrder = {"AUTO PESCA", "Zonas", "Viaje", "Dinero", "XP", "Ajustes"}
for _, tabName in ipairs(tabOrder) do
    local render = pages[tabName]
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

-- Minimize button and movable floating logo
local minimize = Instance.new("TextButton")
minimize.Name = "MinimizeButton"
minimize.AnchorPoint = Vector2.new(1, 0)
minimize.Position = UDim2.new(1, -9, 0, 8)
minimize.Size = UDim2.fromOffset(30, 30)
minimize.BackgroundColor3 = Color3.fromRGB(73, 53, 119)
minimize.Text = "—"
minimize.TextColor3 = Color3.fromRGB(255, 255, 255)
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 18
minimize.ZIndex = 5
minimize.Parent = main
Instance.new("UICorner", minimize).CornerRadius = UDim.new(1, 0)

local bubble = Instance.new("TextButton")
bubble.Name = "FishHubFloatingLogo"
bubble.Size = UDim2.fromOffset(54, 54)
bubble.Position = UDim2.new(1, -76, 0.58, 0)
bubble.BackgroundColor3 = Color3.fromRGB(75, 48, 130)
bubble.Text = "FH"
bubble.TextColor3 = Color3.fromRGB(255, 255, 255)
bubble.Font = Enum.Font.GothamBlack
bubble.TextSize = 17
bubble.Visible = false
bubble.ZIndex = 20
bubble.Parent = gui
Instance.new("UICorner", bubble).CornerRadius = UDim.new(1, 0)
local bubbleStroke = Instance.new("UIStroke")
bubbleStroke.Color = Color3.fromRGB(185, 145, 255)
bubbleStroke.Thickness = 2
bubbleStroke.Parent = bubble

local function setMinimized(value)
    main.Visible = not value
    bubble.Visible = value
end
minimize.MouseButton1Click:Connect(function()
    setMinimized(true)
end)

-- Drag support for the main window
local dragging, dragInput, dragStart, startPos
local top = Instance.new("TextButton")
top.Size = UDim2.new(1, -202, 0, 18)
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

-- The floating FH logo can be dragged with mouse or touch.
local UserInputService = game:GetService("UserInputService")
local bubbleDragInput, bubbleStart, bubbleStartPos
local bubbleMoved = false

bubble.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        bubbleDragInput = input
        bubbleStart = input.Position
        bubbleStartPos = bubble.Position
        bubbleMoved = false
    end
end)

bubble.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        bubbleDragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if bubbleStart and input == bubbleDragInput then
        local delta = input.Position - bubbleStart
        if math.abs(delta.X) + math.abs(delta.Y) > 6 then
            bubbleMoved = true
        end
        bubble.Position = UDim2.new(
            bubbleStartPos.X.Scale, bubbleStartPos.X.Offset + delta.X,
            bubbleStartPos.Y.Scale, bubbleStartPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if bubbleStart and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        if not bubbleMoved then
            setMinimized(false)
        end
        bubbleStart = nil
        bubbleDragInput = nil
    end
end)

pages["Zonas"]()
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    page.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 20)
end)
