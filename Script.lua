local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local oldGui = playerGui:FindFirstChild("PibblePopoGUI")
if oldGui then oldGui:Destroy() end

local POPO_ARGS   = { buffer.fromstring("\000\000\000\000") }
local DONUT_ARGS  = { buffer.fromstring("\f\v\fGlazed Donut\000") }
local BANANA_ARGS = { buffer.fromstring("\f\v\006Banana\000") }

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PibblePopoGUI"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 999
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 320, 0, 510)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -255)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(80, 80, 90)
stroke.Thickness = 1.5
stroke.Parent = mainFrame

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 35)
titleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 10)

local titleBarFix = Instance.new("Frame")
titleBarFix.Size = UDim2.new(1, 0, 0, 15)
titleBarFix.Position = UDim2.new(0, 0, 1, -15)
titleBarFix.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
titleBarFix.BorderSizePixel = 0
titleBarFix.Parent = titleBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -70, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Made by pibble1867"
titleLabel.TextColor3 = Color3.fromRGB(230, 230, 240)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 14
titleLabel.Parent = titleBar

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 28, 0, 28)
minBtn.Position = UDim2.new(1, -64, 0, 3)
minBtn.BackgroundColor3 = Color3.fromRGB(80, 120, 200)
minBtn.BorderSizePixel = 0
minBtn.Text = "_"
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.Parent = titleBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -32, 0, 3)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = titleBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

local popoLabel = Instance.new("TextLabel")
popoLabel.Size = UDim2.new(1, -30, 0, 20)
popoLabel.Position = UDim2.new(0, 15, 0, 48)
popoLabel.BackgroundTransparency = 1
popoLabel.Text = "💩 Veces para Popo:"
popoLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
popoLabel.TextXAlignment = Enum.TextXAlignment.Left
popoLabel.Font = Enum.Font.Gotham
popoLabel.TextSize = 13
popoLabel.Parent = mainFrame

local popoBox = Instance.new("TextBox")
popoBox.Size = UDim2.new(1, -30, 0, 35)
popoBox.Position = UDim2.new(0, 15, 0, 72)
popoBox.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
popoBox.BorderSizePixel = 0
popoBox.Text = "5"
popoBox.TextColor3 = Color3.new(1, 1, 1)
popoBox.Font = Enum.Font.Gotham
popoBox.TextSize = 14
popoBox.ClearTextOnFocus = false
popoBox.Parent = mainFrame
Instance.new("UICorner", popoBox).CornerRadius = UDim.new(0, 6)

local popoBtn = Instance.new("TextButton")
popoBtn.Size = UDim2.new(1, -30, 0, 40)
popoBtn.Position = UDim2.new(0, 15, 0, 112)
popoBtn.BackgroundColor3 = Color3.fromRGB(120, 70, 40)
popoBtn.BorderSizePixel = 0
popoBtn.Text = "💩 ¡Ejecutar Popo!"
popoBtn.TextColor3 = Color3.new(1, 1, 1)
popoBtn.Font = Enum.Font.GothamBold
popoBtn.TextSize = 15
popoBtn.Parent = mainFrame
Instance.new("UICorner", popoBtn).CornerRadius = UDim.new(0, 8)

local donutLabel = Instance.new("TextLabel")
donutLabel.Size = UDim2.new(1, -30, 0, 20)
donutLabel.Position = UDim2.new(0, 15, 0, 165)
donutLabel.BackgroundTransparency = 1
donutLabel.Text = "🍩 Veces para Donut:"
donutLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
donutLabel.TextXAlignment = Enum.TextXAlignment.Left
donutLabel.Font = Enum.Font.Gotham
donutLabel.TextSize = 13
donutLabel.Parent = mainFrame

local donutBox = Instance.new("TextBox")
donutBox.Size = UDim2.new(1, -30, 0, 35)
donutBox.Position = UDim2.new(0, 15, 0, 189)
donutBox.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
donutBox.BorderSizePixel = 0
donutBox.Text = "1"
donutBox.TextColor3 = Color3.new(1, 1, 1)
donutBox.Font = Enum.Font.Gotham
donutBox.TextSize = 14
donutBox.ClearTextOnFocus = false
donutBox.Parent = mainFrame
Instance.new("UICorner", donutBox).CornerRadius = UDim.new(0, 6)

local donutBtn = Instance.new("TextButton")
donutBtn.Size = UDim2.new(1, -30, 0, 40)
donutBtn.Position = UDim2.new(0, 15, 0, 229)
donutBtn.BackgroundColor3 = Color3.fromRGB(180, 100, 150)
donutBtn.BorderSizePixel = 0
donutBtn.Text = "🍩 ¡Recibir Donut!"
donutBtn.TextColor3 = Color3.new(1, 1, 1)
donutBtn.Font = Enum.Font.GothamBold
donutBtn.TextSize = 15
donutBtn.Parent = mainFrame
Instance.new("UICorner", donutBtn).CornerRadius = UDim.new(0, 8)

local bananaLabel = Instance.new("TextLabel")
bananaLabel.Size = UDim2.new(1, -30, 0, 20)
bananaLabel.Position = UDim2.new(0, 15, 0, 282)
bananaLabel.BackgroundTransparency = 1
bananaLabel.Text = "🍌 Veces para Banana:"
bananaLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
bananaLabel.TextXAlignment = Enum.TextXAlignment.Left
bananaLabel.Font = Enum.Font.Gotham
bananaLabel.TextSize = 13
bananaLabel.Parent = mainFrame

local bananaBox = Instance.new("TextBox")
bananaBox.Size = UDim2.new(1, -30, 0, 35)
bananaBox.Position = UDim2.new(0, 15, 0, 306)
bananaBox.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
bananaBox.BorderSizePixel = 0
bananaBox.Text = "1"
bananaBox.TextColor3 = Color3.new(1, 1, 1)
bananaBox.Font = Enum.Font.Gotham
bananaBox.TextSize = 14
bananaBox.ClearTextOnFocus = false
bananaBox.Parent = mainFrame
Instance.new("UICorner", bananaBox).CornerRadius = UDim.new(0, 6)

local bananaBtn = Instance.new("TextButton")
bananaBtn.Size = UDim2.new(1, -30, 0, 40)
bananaBtn.Position = UDim2.new(0, 15, 0, 346)
bananaBtn.BackgroundColor3 = Color3.fromRGB(200, 180, 40)
bananaBtn.BorderSizePixel = 0
bananaBtn.Text = "🍌 ¡Recibir Banana!"
bananaBtn.TextColor3 = Color3.new(1, 1, 1)
bananaBtn.Font = Enum.Font.GothamBold
bananaBtn.TextSize = 15
bananaBtn.Parent = mainFrame
Instance.new("UICorner", bananaBtn).CornerRadius = UDim.new(0, 8)

local intervaloLabel = Instance.new("TextLabel")
intervaloLabel.Size = UDim2.new(1, -30, 0, 20)
intervaloLabel.Position = UDim2.new(0, 15, 0, 395)
intervaloLabel.BackgroundTransparency = 1
intervaloLabel.Text = "⏱️ Segundos entre cada envío:"
intervaloLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
intervaloLabel.TextXAlignment = Enum.TextXAlignment.Left
intervaloLabel.Font = Enum.Font.Gotham
intervaloLabel.TextSize = 13
intervaloLabel.Parent = mainFrame

local intervaloBox = Instance.new("TextBox")
intervaloBox.Size = UDim2.new(0.45, 0, 0, 30)
intervaloBox.Position = UDim2.new(0, 15, 0, 418)
intervaloBox.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
intervaloBox.BorderSizePixel = 0
intervaloBox.Text = "1.5"
intervaloBox.TextColor3 = Color3.new(1, 1, 1)
intervaloBox.Font = Enum.Font.Gotham
intervaloBox.TextSize = 14
intervaloBox.ClearTextOnFocus = false
intervaloBox.Parent = mainFrame
Instance.new("UICorner", intervaloBox).CornerRadius = UDim.new(0, 6)

local intervaloHint = Instance.new("TextLabel")
intervaloHint.Size = UDim2.new(0.5, -60, 0, 30)
intervaloHint.Position = UDim2.new(0.45, 30, 0, 418)
intervaloHint.BackgroundTransparency = 1
intervaloHint.Text = "(mín. 0.1s)"
intervaloHint.TextColor3 = Color3.fromRGB(140, 140, 150)
intervaloHint.TextXAlignment = Enum.TextXAlignment.Left
intervaloHint.Font = Enum.Font.Gotham
intervaloHint.TextSize = 11
intervaloHint.Parent = mainFrame

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -30, 0, 40)
statusLabel.Position = UDim2.new(0, 15, 0, 455)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Listo."
statusLabel.TextColor3 = Color3.fromRGB(150, 220, 150)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 12
statusLabel.TextWrapped = true
statusLabel.Parent = mainFrame

local miniBtn = Instance.new("TextButton")
miniBtn.Name = "MiniBtn"
miniBtn.Size = UDim2.new(0, 74, 0, 64)
miniBtn.Position = UDim2.new(0, 40, 0, 100)
miniBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
miniBtn.BorderSizePixel = 0
miniBtn.Text = "💩🍩🍌"
miniBtn.TextColor3 = Color3.new(1, 1, 1)
miniBtn.Font = Enum.Font.GothamBold
miniBtn.TextSize = 22
miniBtn.Visible = false
miniBtn.Parent = screenGui
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 16)

local miniStroke = Instance.new("UIStroke")
miniStroke.Color = Color3.fromRGB(120, 70, 40)
miniStroke.Thickness = 2
miniStroke.Parent = miniBtn

local function hacerArrastrable(handle, target)
    local dragging, dragStart, startPos = false, nil, nil

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = target.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            target.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

hacerArrastrable(titleBar, mainFrame)
hacerArrastrable(miniBtn, miniBtn)

local minimizado = false

local function setMinimizado(estado)
    minimizado = estado
    mainFrame.Visible = not estado
    miniBtn.Visible = estado
end

minBtn.MouseButton1Click:Connect(function() setMinimizado(true) end)
miniBtn.MouseButton1Click:Connect(function() setMinimizado(false) end)

local remote = ReplicatedStorage:WaitForChild("Packets"):WaitForChild("Packet"):WaitForChild("RemoteEvent")
local ejecutando = false

local function validarIntervalo()
    local num = tonumber(intervaloBox.Text)
    if not num or num < 0.1 then return 1.5 end
    return num
end

local function disparar(args, cantidad, nombre, btn, colorOriginal)
    if ejecutando then return end
    ejecutando = true
    popoBtn.AutoButtonColor = false
    donutBtn.AutoButtonColor = false
    bananaBtn.AutoButtonColor = false
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)

    local intervalo = validarIntervalo()

    for i = 1, cantidad do
        statusLabel.Text = nombre .. " Ronda " .. i .. " / " .. cantidad
        statusLabel.TextColor3 = Color3.fromRGB(255, 200, 100)

        if minimizado then
            miniBtn.Text = nombre .. "\n" .. i .. "/" .. cantidad
        end

        local exito, err = pcall(function()
            remote:FireServer(unpack(args))
        end)

        if not exito then
            warn("Error en ronda " .. i .. ":", err)
            statusLabel.Text = "Error en ronda " .. i
            statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        end

        if i < cantidad then task.wait(intervalo) end
    end

    statusLabel.Text = "✅ Terminado (" .. cantidad .. " veces)"
    statusLabel.TextColor3 = Color3.fromRGB(150, 220, 150)
    btn.BackgroundColor3 = colorOriginal
    popoBtn.AutoButtonColor = true
    donutBtn.AutoButtonColor = true
    bananaBtn.AutoButtonColor = true
    ejecutando = false

    if minimizado then
        miniBtn.Text = "💩🍩🍌"
    end
end

local function validarCantidad(box)
    local num = tonumber(box.Text)
    if not num or num < 1 then
        statusLabel.Text = "⚠️ Pon un número válido (1 o más)"
        statusLabel.TextColor3 = Color3.fromRGB(255, 120, 120)
        return nil
    end
    num = math.floor(num)
    if num > 100 then
        num = 100
        box.Text = "100"
    end
    return num
end

popoBtn.MouseButton1Click:Connect(function()
    local num = validarCantidad(popoBox)
    if num then
        task.spawn(function()
            disparar(POPO_ARGS, num, "💩", popoBtn, Color3.fromRGB(120, 70, 40))
        end)
    end
end)

donutBtn.MouseButton1Click:Connect(function()
    local num = validarCantidad(donutBox)
    if num then
        task.spawn(function()
            disparar(DONUT_ARGS, num, "🍩", donutBtn, Color3.fromRGB(180, 100, 150))
        end)
    end
end)

bananaBtn.MouseButton1Click:Connect(function()
    local num = validarCantidad(bananaBox)
    if num then
        task.spawn(function()
            disparar(BANANA_ARGS, num, "🍌", bananaBtn, Color3.fromRGB(200, 180, 40))
        end)
    end
end)

print("GUI Popo + Donut + Banana de pibble1867 cargada.")
