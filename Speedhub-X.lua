-- Main GUI Holder
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 600, 0, 400)
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 35)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TitleBar.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.3, 0, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🌱 GROW A GARDEN"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

-- Credit (center)
local Credit = Instance.new("TextLabel")
Credit.Size = UDim2.new(0.3, 0, 1, 0)
Credit.Position = UDim2.new(0.35, 0, 0, 0)
Credit.BackgroundTransparency = 1
Credit.Text = "Made by Gurlysyut"
Credit.TextColor3 = Color3.fromRGB(180, 180, 180)
Credit.Font = Enum.Font.GothamSemibold
Credit.TextSize = 14
Credit.TextXAlignment = Enum.TextXAlignment.Center
Credit.Parent = TitleBar

-- Exit Button
local ExitBtn = Instance.new("TextButton")
ExitBtn.Size = UDim2.new(0, 30, 0, 30)
ExitBtn.Position = UDim2.new(1, -35, 0.5, -15)
ExitBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ExitBtn.Text = "X"
ExitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExitBtn.Font = Enum.Font.GothamBold
ExitBtn.TextSize = 14
ExitBtn.Parent = TitleBar

local ExitCorner = Instance.new("UICorner")
ExitCorner.CornerRadius = UDim.new(0, 6)
ExitCorner.Parent = ExitBtn

-- Floating Button (appears when closed)
local FloatingBtn = Instance.new("TextButton")
FloatingBtn.Size = UDim2.new(0, 40, 0, 40)
FloatingBtn.Position = UDim2.new(0, 20, 0.5, -20)
FloatingBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
FloatingBtn.BackgroundTransparency = 0.2
FloatingBtn.Text = "🌱"
FloatingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FloatingBtn.Font = Enum.Font.GothamBold
FloatingBtn.TextSize = 18
FloatingBtn.Visible = false
FloatingBtn.Parent = ScreenGui

local FloatCorner = Instance.new("UICorner")
FloatCorner.CornerRadius = UDim.new(1, 0)
FloatCorner.Parent = FloatingBtn

-- Page System
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 120, 1, -35)
Sidebar.Position = UDim2.new(0, 0, 0, 35)
Sidebar.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
Sidebar.Parent = MainFrame

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -120, 1, -35)
Content.Position = UDim2.new(0, 120, 0, 35)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

-- Create Pages
local SettingsPage = Instance.new("ScrollingFrame", Content)
SettingsPage.Size = UDim2.new(1, 0, 1, 0)
SettingsPage.ScrollBarThickness = 6
SettingsPage.Visible = false

local SpawnerPage = Instance.new("ScrollingFrame", Content)
SpawnerPage.Size = UDim2.new(1, 0, 1, 0)
SpawnerPage.ScrollBarThickness = 6
SpawnerPage.Visible = false

local SpecialPage = Instance.new("ScrollingFrame", Content)
SpecialPage.Size = UDim2.new(1, 0, 1, 0)
SpecialPage.ScrollBarThickness = 6
SpecialPage.Visible = false

-- Switch Pages
local function ShowPage(page)
    SettingsPage.Visible = false
    SpawnerPage.Visible = false
    SpecialPage.Visible = false
    page.Visible = true
end

-- Load Settings
local function LoadSettings()
    local options = {
        {"🛡️ Anti Scam", "AntiScam"},
        {"💸 Disable Robux", "DisableRobux"},
        {"📌 Verify Teleports", "VerifyTeleports"},
        {"🎁 Allow Gift Pets", "GiftPets"},
    }

    for _, opt in ipairs(options) do
        local Btn = Instance.new("TextButton", SettingsPage)
        Btn.Size = UDim2.new(1, -20, 0, 40)
        Btn.Position = UDim2.new(0, 10, 0, (#SettingsPage:GetChildren()-1) * 45)
        Btn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        Btn.Text = opt[1] .. ": OFF"
        Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        Btn.Font = Enum.Font.GothamBold
        Btn.TextSize = 14

        local Corner = Instance.new("UICorner", Btn)
        Corner.CornerRadius = UDim.new(0, 6)

        local state = false
        Btn.MouseButton1Click:Connect(function()
            state = not state
            Btn.Text = opt[1] .. (state and ": ON" or ": OFF")
            Btn.BackgroundColor3 = state and Color3.fromRGB(0, 170, 80) or Color3.fromRGB(80, 80, 80)
        end)
    end
end

-- Load Spawner
local function LoadSpawner()
    local SearchBox = Instance.new("TextBox", SpawnerPage)
    SearchBox.Size = UDim2.new(1, -20, 0, 40)
    SearchBox.Position = UDim2.new(0, 10, 0, 0)
    SearchBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    SearchBox.PlaceholderText = "🔍 Search Pet..."
    SearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    SearchBox.Font = Enum.Font.GothamBold
    SearchBox.TextSize = 16
    SearchBox.Text = ""

    local Corner = Instance.new("UICorner", SearchBox)
    Corner.CornerRadius = UDim.new(0, 8)

    local Pets = {
        {"🦝 Raccoon"}, {"🦅 Griffin"}, {"🦊 Red Kitsune"}, {"🦊 Red Fox"},
        {"🪰 Dragonfly"}, {"🪿 Golden Goose"}, {"🦞 Lobster Thermidor"},
        {"🦖 Spinosaurus"}, {"🐝 Queen Bee"}, {"🎶🐝 Disco Bee"},
        {"🐉 Cockatrice"}, {"🦋 Butterfly"}, {"🐙 Mimic Octopus"},
        {"🐹 Capybara"}, {"🦜 Scarlet Macaw"}, {"🦚 Peacock"},
        {"🐻🐝 Bearbee"}, {"🐛 Caterpillar"}, {"🕷️ Tarantula Hawk"},
        {"🦩 Flamingo"}, {"🐓 Rooster"},
    }

    local PetButtons = {}

    local Grid = Instance.new("UIGridLayout", SpawnerPage)
    Grid.CellSize = UDim2.new(0, 240, 0, 50)
    Grid.CellPadding = UDim2.new(0, 10, 0, 10)
    Grid.FillDirection = Enum.FillDirection.Horizontal
    Grid.SortOrder = Enum.SortOrder.LayoutOrder

    for _, pet in ipairs(Pets) do
        local Btn = Instance.new("TextButton", SpawnerPage)
        Btn.Size = UDim2.new(0, 200, 0, 45)
        Btn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        Btn.Text = "Spawn " .. pet[1]
        Btn.TextColor3 = Color3.fromRGB(255,255,255)
        Btn.Font = Enum.Font.GothamBold
        Btn.TextSize = 16

        local BtnCorner = Instance.new("UICorner", Btn)
        BtnCorner.CornerRadius = UDim.new(0, 8)

        Btn.MouseButton1Click:Connect(function()
            print("Spawned: " .. pet[1])
        end)

        table.insert(PetButtons, {Btn=Btn, Name=pet[1]:lower()})
    end

    SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        local query = SearchBox.Text:lower()
        for _, pet in ipairs(PetButtons) do
            pet.Btn.Visible = pet.Name:find(query) ~= nil
        end
    end)
end

-- Load Special
local function LoadSpecial()
    local Btn = Instance.new("TextButton", SpecialPage)
    Btn.Size = UDim2.new(1, -20, 0, 60)
    Btn.Position = UDim2.new(0, 10, 0, 10)
    Btn.BackgroundColor3 = Color3.fromRGB(114, 137, 218)
    Btn.Text = "Join to my Discord"
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 18

    local BtnCorner = Instance.new("UICorner", Btn)
    BtnCorner.CornerRadius = UDim.new(0, 10)

    Btn.MouseButton1Click:Connect(function()
        setclipboard("https://discord.gg/hDU2Eafn")
        print("Discord link copied!")
    end)
end

-- Sidebar Buttons
local function CreateSidebarBtn(name, page)
    local Btn = Instance.new("TextButton", Sidebar)
    Btn.Size = UDim2.new(1, -10, 0, 35)
    Btn.Position = UDim2.new(0, 5, 0, (#Sidebar:GetChildren()-1) * 40)
    Btn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    Btn.Text = name
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 14

    local Corner = Instance.new("UICorner", Btn)
    Corner.CornerRadius = UDim.new(0, 6)

    Btn.MouseButton1Click:Connect(function()
        ShowPage(page)
    end)
end

-- Sidebar Setup
CreateSidebarBtn("⚙️ Settings", SettingsPage)
CreateSidebarBtn("🐾 Spawner", SpawnerPage)
CreateSidebarBtn("⭐ Special", SpecialPage)

-- Auto Load
LoadSettings()
LoadSpawner()
LoadSpecial()
ShowPage(SettingsPage)

-- Exit & Floating button logic
ExitBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    FloatingBtn.Visible = true
end)

FloatingBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    FloatingBtn.Visible = false
end)

-- Draggable Floating Button
local UserInputService = game:GetService("UserInputService")
local function makeDraggable(gui)
    local dragging, dragInput, dragStart, startPos

    local function update(input)
        local delta = input.Position - dragStart
        gui.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end

    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = gui.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    gui.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            update(input)
        end
    end)
end

makeDraggable(TitleBar)
makeDraggable(FloatingBtn)
