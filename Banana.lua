repeat task.wait() until game:IsLoaded()

-- ===== KEY =====
local CorrectKey = "NORI-PTHOB-CLHB-C1FW-EEN47"

local Player = game.Players.LocalPlayer
local Gui = Instance.new("ScreenGui", game.CoreGui)
Gui.Name = "NoriHubPro"

-- ===== DRAG FUNCTION =====
local function dragify(Frame)
    local dragging, dragInput, dragStart, startPos

    Frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Frame.Position
        end
    end)

    Frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            Frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- ===== KEY UI =====
local KeyFrame = Instance.new("Frame", Gui)
KeyFrame.Size = UDim2.new(0,300,0,150)
KeyFrame.Position = UDim2.new(0.5,-150,0.5,-75)
KeyFrame.BackgroundColor3 = Color3.fromRGB(10,20,40)
dragify(KeyFrame)

local KeyBox = Instance.new("TextBox", KeyFrame)
KeyBox.Size = UDim2.new(0,260,0,40)
KeyBox.Position = UDim2.new(0,20,0,30)
KeyBox.PlaceholderText = "Enter Key..."

local Submit = Instance.new("TextButton", KeyFrame)
Submit.Size = UDim2.new(0,260,0,40)
Submit.Position = UDim2.new(0,20,0,80)
Submit.Text = "Submit"

-- ===== MAIN =====
local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0,650,0,380)
Main.Position = UDim2.new(0.5,-325,0.5,-190)
Main.BackgroundColor3 = Color3.fromRGB(15,25,45)
Main.Visible = false
dragify(Main)

-- ===== SIDEBAR =====
local Sidebar = Instance.new("Frame", Main)
Sidebar.Size = UDim2.new(0,150,1,0)
Sidebar.BackgroundColor3 = Color3.fromRGB(10,15,30)

local Search = Instance.new("TextBox", Sidebar)
Search.Size = UDim2.new(0,130,0,30)
Search.Position = UDim2.new(0,10,0,10)
Search.PlaceholderText = "Search..."

-- Tabs
local Tabs = {"Farming","Boss","Player","Setting"}
local Buttons = {}
local Pages = {}

-- Content holder
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1,-160,1,-20)
Content.Position = UDim2.new(0,160,0,10)
Content.BackgroundColor3 = Color3.fromRGB(20,30,50)

-- Create pages
for _,name in pairs(Tabs) do
    local Page = Instance.new("Frame", Content)
    Page.Size = UDim2.new(1,0,1,0)
    Page.Visible = false
    Pages[name] = Page

    local Btn = Instance.new("TextButton", Sidebar)
    Btn.Size = UDim2.new(0,130,0,30)
    Btn.Position = UDim2.new(0,10,0,50 + (_*35))
    Btn.Text = name
    Btn.BackgroundColor3 = Color3.fromRGB(20,30,60)

    Btn.MouseButton1Click:Connect(function()
        for i,v in pairs(Pages) do v.Visible = false end
        Page.Visible = true
    end)

    Buttons[name] = Btn
end

Pages["Farming"].Visible = true

-- ===== AUTO FARM =====
local AutoFarm = false
local FarmBtn = Instance.new("TextButton", Pages["Farming"])
FarmBtn.Size = UDim2.new(0,200,0,40)
FarmBtn.Position = UDim2.new(0,20,0,20)
FarmBtn.Text = "Auto Farm OFF"

FarmBtn.MouseButton1Click:Connect(function()
    AutoFarm = not AutoFarm
    FarmBtn.Text = AutoFarm and "Auto Farm ON" or "Auto Farm OFF"
end)

task.spawn(function()
    while task.wait(1) do
        if AutoFarm then
            print("Farming...")
        end
    end
end)

-- ===== AUTO BOSS =====
local AutoBoss = false
local BossBtn = Instance.new("TextButton", Pages["Boss"])
BossBtn.Size = UDim2.new(0,200,0,40)
BossBtn.Position = UDim2.new(0,20,0,20)
BossBtn.Text = "Auto Boss OFF"

BossBtn.MouseButton1Click:Connect(function()
    AutoBoss = not AutoBoss
    BossBtn.Text = AutoBoss and "Auto Boss ON" or "Auto Boss OFF"
end)

-- ===== PLAYER =====
local SpeedBtn = Instance.new("TextButton", Pages["Player"])
SpeedBtn.Size = UDim2.new(0,200,0,40)
SpeedBtn.Position = UDim2.new(0,20,0,20)
SpeedBtn.Text = "Speed 100"

SpeedBtn.MouseButton1Click:Connect(function()
    Player.Character.Humanoid.WalkSpeed = 100
end)

-- ===== SAVE / LOAD =====
local fileName = "nori_setting.txt"

local SaveBtn = Instance.new("TextButton", Pages["Setting"])
SaveBtn.Size = UDim2.new(0,200,0,40)
SaveBtn.Position = UDim2.new(0,20,0,20)
SaveBtn.Text = "Save Setting"

local LoadBtn = Instance.new("TextButton", Pages["Setting"])
LoadBtn.Size = UDim2.new(0,200,0,40)
LoadBtn.Position = UDim2.new(0,20,0,70)
LoadBtn.Text = "Load Setting"

SaveBtn.MouseButton1Click:Connect(function()
    if writefile then
        writefile(fileName, tostring(AutoFarm))
    end
end)

LoadBtn.MouseButton1Click:Connect(function()
    if readfile then
        local data = readfile(fileName)
        if data == "true" then
            AutoFarm = true
            FarmBtn.Text = "Auto Farm ON"
        end
    end
end)

-- ===== SEARCH =====
Search:GetPropertyChangedSignal("Text"):Connect(function()
    local txt = string.lower(Search.Text)
    for name,btn in pairs(Buttons) do
        btn.Visible = string.find(string.lower(name), txt)
    end
end)

-- ===== KEY =====
Submit.MouseButton1Click:Connect(function()
    if KeyBox.Text == CorrectKey then
        KeyFrame.Visible = false
        Main.Visible = true
    else
        Player:Kick("Wrong Key")
    end
end)
