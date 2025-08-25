-- YiamHub V3 GUI - Full Script
local repo = "https://raw.githubusercontent.com/nuevofrezzer-max/TASAS/main/"
local configFile = "yiamhub_config.txt"
local executor = identifyexecutor and identifyexecutor() or "Desconocido"

-- 🧠 Configuración persistente
local config = {
    energia = true,
    hambre = true,
    humor = true,
    grabar = true,
    mejoras = true,
    color = Color3.fromRGB(30, 30, 30)
}

if isfile and readfile and isfile(configFile) then
    local data = readfile(configFile)
    local success, result = pcall(function() return game:GetService("HttpService"):JSONDecode(data) end)
    if success then config = result end
end

local function saveConfig()
    if writefile then
        local json = game:GetService("HttpService"):JSONEncode(config)
        writefile(configFile, json)
    end
end

-- 🧾 GUI principal
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "YiamHubV3"
gui.ResetOnSpawn = false

-- 🎬 Logo animado
local logo = Instance.new("ImageLabel", gui)
logo.Size = UDim2.new(0, 200, 0, 200)
logo.Position = UDim2.new(0.5, -100, 0.3, -100)
logo.BackgroundTransparency = 1
logo.Image = "rbxassetid://15657410382" -- Reemplaza con tu ID de Baki si subes uno propio
logo.ImageTransparency = 1

TweenService:Create(logo, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    ImageTransparency = 0,
    Position = UDim2.new(0.5, -100, 0.25, -100)
}):Play()

-- 🧾 Texto de bienvenida
local title = Instance.new("TextLabel", gui)
title.Size = UDim2.new(0, 300, 0, 50)
title.Position = UDim2.new(0.5, -150, 0.55, -25)
title.Text = "Bienvenido a YiamHub V3"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextScaled = true

-- 🧩 Frame principal
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 320, 0, 300)
frame.Position = UDim2.new(0.5, -160, 0.6, 0)
frame.BackgroundColor3 = config.color
frame.BorderSizePixel = 0
frame.AnchorPoint = Vector2.new(0.5, 0)
frame.Visible = false
frame.Active = true
frame.Draggable = true

-- 🔘 Botón iniciar
local startBtn = Instance.new("TextButton", gui)
startBtn.Size = UDim2.new(0, 200, 0, 40)
startBtn.Position = UDim2.new(0.5, -100, 0.75, 0)
startBtn.Text = "🔘 Iniciar YiamHub"
startBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
startBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
startBtn.MouseButton1Click:Connect(function()
    frame.Visible = true
    logo.Visible = false
    title.Visible = false
    startBtn.Visible = false
end)

-- 🔄 Botón actualizar
local updateBtn = Instance.new("TextButton", frame)
updateBtn.Size = UDim2.new(0, 280, 0, 40)
updateBtn.Position = UDim2.new(0, 20, 0, 20)
updateBtn.Text = "🔄 Actualizar script"
updateBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
updateBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
updateBtn.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet(repo .. "yiamhub_v3_gui.lua"))()
end)

-- ❌ Botón cerrar
local closeBtn = Instance.new("TextButton", frame)
closeBtn.Size = UDim2.new(0, 280, 0, 40)
closeBtn.Position = UDim2.new(0, 20, 0, 70)
closeBtn.Text = "❌ Cerrar GUI"
closeBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- 🔁 Botón resetear config
local resetBtn = Instance.new("TextButton", frame)
resetBtn.Size = UDim2.new(0, 280, 0, 40)
resetBtn.Position = UDim2.new(0, 20, 0, 120)
resetBtn.Text = "🔁 Resetear configuración"
resetBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetBtn.MouseButton1Click:Connect(function()
    if isfile and delfile then
        delfile(configFile)
    end
    gui:Destroy()
end)

-- 🔋 Botones funcionales (ejemplo: energía)
local energiaBtn = Instance.new("TextButton", frame)
energiaBtn.Size = UDim2.new(0, 280, 0, 40)
energiaBtn.Position = UDim2.new(0, 20, 0, 170)
energiaBtn.Text = "⚡ Energía"
energiaBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
energiaBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
energiaBtn.MouseButton1Click:Connect(function()
    print("⚡ Energía activada")
end)

-- 🧠 Guardar config al cerrar
game:BindToClose(saveConfig)

-- 🔔 Notificación de executor
game.StarterGui:SetCore("SendNotification", {
    Title = "YiamHub",
    Text = "✅ Executor detectado: " .. executor,
    Duration = 5
})