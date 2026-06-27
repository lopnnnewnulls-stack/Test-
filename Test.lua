-- Создание ScreenGui
local FoxnameGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UICorner_Main = Instance.new("UICorner")
local UIStroke_Main = Instance.new("UIStroke")

-- Заголовки и тексты
local Title = Instance.new("TextLabel")
local StatsContainer = Instance.new("Frame")
local DiamondBox = Instance.new("Frame")
local UICorner_Dia = Instance.new("UICorner")
local UIStroke_Dia = Instance.new("UIStroke")
local DiamondText = Instance.new("TextLabel")

local TimeBox = Instance.new("Frame")
local UICorner_Time = Instance.new("UICorner")
local UIStroke_Time = Instance.new("UIStroke")
local TimeText = Instance.new("TextLabel")

-- Центральный блок Stronghold
local StrongholdBox = Instance.new("Frame")
local UICorner_Strong = Instance.new("UICorner")
local UIStroke_Strong = Instance.new("UIStroke")
local StrongholdText = Instance.new("TextLabel")
local CooldownStatus = Instance.new("TextLabel")
local DiscordHint = Instance.new("TextLabel")

-- Кнопки нижнего ряда
local DiscordBtn = Instance.new("TextButton")
local UICorner_Disc = Instance.new("UICorner")
local DonateBtn = Instance.new("TextButton")
local UICorner_Don = Instance.new("UICorner")

-- Настройки GUI
FoxnameGui.Name = "FoxnameHubGui"
FoxnameGui.Parent = game:GetService("CoreGui") -- Защита от удаления обычной очисткой
FoxnameGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Главная панель (Слева, как на скриншоте)
MainFrame.Name = "MainFrame"
MainFrame.Parent = FoxnameGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
MainFrame.Position = UDim2.new(0, 10, 0.15, 0)
MainFrame.Size = UDim2.new(0, 340, 0, 420)

UICorner_Main.CornerRadius = UDim.new(0, 16)
UICorner_Main.Parent = MainFrame

UIStroke_Main.Parent = MainFrame
UIStroke_Main.Thickness = 2
UIStroke_Main.Color = Color3.fromRGB(120, 180, 170) -- Тот самый бирюзово-зеленый градиентный контур

-- Главный заголовок
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 15, 0, 15)
Title.Size = UDim2.new(0, 310, 0, 60)
Title.Font = Enum.Font.GothamBold
Title.Text = "Foxname's Hubby +\nDiamond 99Nights"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 22
Title.TextXAlignment = Enum.TextXAlignment.Left

-- 1. Плашка Diamond
DiamondBox.Name = "DiamondBox"
DiamondBox.Parent = MainFrame
DiamondBox.BackgroundColor3 = Color3.fromRGB(40, 40, 42)
DiamondBox.Position = UDim2.new(0, 15, 0, 95)
DiamondBox.Size = UDim2.new(0, 145, 0, 45)

UICorner_Dia.CornerRadius = UDim.new(0, 10)
UICorner_Dia.Parent = DiamondBox
UIStroke_Dia.Parent = DiamondBox
UIStroke_Dia.Color = Color3.fromRGB(70, 70, 72)

DiamondText.Parent = DiamondBox
DiamondText.Size = UDim2.new(1, 0, 1, 0)
DiamondText.BackgroundTransparency = 1
DiamondText.Font = Enum.Font.GothamBold
DiamondText.Text = "💎 Diamond: 35"
DiamondText.TextColor3 = Color3.fromRGB(65, 175, 225)
DiamondText.TextSize = 15

-- 2. Плашка Time
TimeBox.Name = "TimeBox"
TimeBox.Parent = MainFrame
TimeBox.BackgroundColor3 = Color3.fromRGB(40, 40, 42)
TimeBox.Position = UDim2.new(0, 175, 0, 95)
TimeBox.Size = UDim2.new(0, 150, 0, 45)

UICorner_Time.CornerRadius = UDim.new(0, 10)
UICorner_Time.Parent = TimeBox
UIStroke_Time.Parent = TimeBox
UIStroke_Time.Color = Color3.fromRGB(70, 70, 72)

TimeText.Parent = TimeBox
TimeText.Size = UDim2.new(1, 0, 1, 0)
TimeText.BackgroundTransparency = 1
TimeText.Font = Enum.Font.GothamBold
TimeText.Text = "⏱️ Time: 00:00:00"
TimeText.TextColor3 = Color3.fromRGB(45, 220, 85)
TimeText.TextSize = 15

-- 3. Большая плашка Stronghold
StrongholdBox.Name = "StrongholdBox"
StrongholdBox.Parent = MainFrame
StrongholdBox.BackgroundColor3 = Color3.fromRGB(40, 40, 42)
StrongholdBox.Position = UDim2.new(0, 15, 0, 165)
StrongholdBox.Size = UDim2.new(0, 310, 0, 60)

UICorner_Strong.CornerRadius = UDim.new(0, 12)
UICorner_Strong.Parent = StrongholdBox
UIStroke_Strong.Parent = StrongholdBox
UIStroke_Strong.Color = Color3.fromRGB(215, 120, 30) -- Оранжевая рамка
UIStroke_Strong.Thickness = 2

StrongholdText.Parent = StrongholdBox
StrongholdText.Size = UDim2.new(1, 0, 1, 0)
StrongholdText.BackgroundTransparency = 1
StrongholdText.Font = Enum.Font.GothamBold
StrongholdText.Text = "Stronghold: 15m 56s"
StrongholdText.TextColor3 = Color3.fromRGB(235, 110, 110) -- Розовато-красный цвет
StrongholdText.TextSize = 20

-- Статус под Stronghold
CooldownStatus.Parent = MainFrame
CooldownStatus.BackgroundTransparency = 1
CooldownStatus.Position = UDim2.new(0, 20, 0, 235)
CooldownStatus.Size = UDim2.new(0, 300, 0, 25)
CooldownStatus.Font = Enum.Font.Gotham
CooldownStatus.Text = "Stronghold cooldown..."
CooldownStatus.TextColor3 = Color3.fromRGB(240, 190, 70) -- Желтоватый оттенок
CooldownStatus.TextSize = 16
CooldownStatus.TextXAlignment = Enum.TextXAlignment.Left

-- Подсказка про Discord
DiscordHint.Parent = MainFrame
DiscordHint.BackgroundTransparency = 1
DiscordHint.Position = UDim2.new(0, 20, 0, 275)
DiscordHint.Size = UDim2.new(0, 300, 0, 40)
DiscordHint.Font = Enum.Font.Gotham
DiscordHint.Text = "Join the discord server to report the bug"
DiscordHint.TextColor3 = Color3.fromRGB(150, 150, 152)
DiscordHint.TextSize = 14
DiscordHint.TextWrapped = true
DiscordHint.TextXAlignment = Enum.TextXAlignment.Left

-- Кнопка Discord (Синяя)
DiscordBtn.Name = "DiscordBtn"
DiscordBtn.Parent = MainFrame
DiscordBtn.BackgroundColor3 = Color3.fromRGB(15, 115, 230)
DiscordBtn.Position = UDim2.new(0, 15, 0, 345)
DiscordBtn.Size = UDim2.new(0, 145, 0, 50)
DiscordBtn.Font = Enum.Font.GothamBold
DiscordBtn.Text = "Discord"
DiscordBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DiscordBtn.TextSize = 18

UICorner_Disc.CornerRadius = UDim.new(0, 12)
UICorner_Disc.Parent = DiscordBtn

-- Кнопка Donate (Оранжевая)
DonateBtn.Name = "DonateBtn"
DonateBtn.Parent = MainFrame
DonateBtn.BackgroundColor3 = Color3.fromRGB(245, 135, 15)
DonateBtn.Position = UDim2.new(0, 175, 0, 345)
DonateBtn.Size = UDim2.new(0, 150, 0, 50)
DonateBtn.Font = Enum.Font.GothamBold
DonateBtn.Text = "Donate"
DonateBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DonateBtn.TextSize = 18

UICorner_Don.CornerRadius = UDim.new(0, 12)
UICorner_Don.Parent = DonateBtn

--- ========================================================== ---
--- ЛОГИКА И ФУНКЦИОНАЛ С КНОПКАМИ ---
--- ========================================================== ---

-- 1. Скрипт перетаскивания панели мышкой/пальцем (DragGui)
local UserInputService = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- 2. Динамический таймер (Time)
local startTime = os.time()
task.spawn(function()
    while task.wait(1) do
        local diff = os.time() - startTime
        local hours = math.floor(diff / 3600)
        local minutes = math.floor((diff % 3600) / 60)
        local seconds = diff % 60
        TimeText.Text = string.format("⏱️ Time: %02d:%02d:%02d", hours, minutes, seconds)
    end
end)

-- 3. Функционал для кнопок (Замени ссылки на свои)
DiscordBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard("https://discord.gg/your-link") -- Ссылка скопируется в буфер обмена
        DiscordBtn.Text = "Copied!"
        task.wait(2)
        DiscordBtn.Text = "Discord"
    else
        print("Твой инжектор не поддерживает функцию setclipboard")
    end
end)

DonateBtn.MouseButton1Click:Connect(function()
    print("Нажата кнопка Donate!")
end)
