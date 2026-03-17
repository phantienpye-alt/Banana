repeat task.wait() until game:IsLoaded()

-- Load UI Library
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source"))()

-- Window chính
local Window = Library:CreateWindow({
   Name = "Banana Cat Hub - Blox Fruit",
   LoadingTitle = "Loading...",
   LoadingSubtitle = "by Nori",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "NoriHub",
      FileName = "Config"
   },
   Discord = {
      Enabled = false
   },
   KeySystem = false
})

-- TAB bên trái (giống ảnh)
local FarmingTab = Window:CreateTab("Farming", 4483362458)
local PlayerTab = Window:CreateTab("Local Player", 4483362458)
local SettingTab = Window:CreateTab("Setting", 4483362458)

-- ===== FARMING PANEL =====
local Section1 = FarmingTab:CreateSection("Start Farm")

FarmingTab:CreateButton({
   Name = "Start Farm",
   Callback = function()
      print("Farm Started")
   end,
})

FarmingTab:CreateToggle({
   Name = "Farm Mastery",
   CurrentValue = false,
   Callback = function(Value)
      print("Farm Mastery:", Value)
   end,
})

FarmingTab:CreateSlider({
   Name = "Health %",
   Range = {0, 100},
   Increment = 1,
   CurrentValue = 40,
   Callback = function(Value)
      print("Health:", Value)
   end,
})

-- ===== MATERIAL FARM =====
local Section2 = FarmingTab:CreateSection("Farming Material")

FarmingTab:CreateDropdown({
   Name = "Select Material",
   Options = {"Leather", "Bone", "Gunpowder"},
   CurrentOption = "Leather",
   Callback = function(Value)
      print(Value)
   end,
})

FarmingTab:CreateToggle({
   Name = "Farm Material",
   CurrentValue = false,
   Callback = function(Value)
      print("Material:", Value)
   end,
})

-- ===== PLAYER =====
PlayerTab:CreateSlider({
   Name = "WalkSpeed",
   Range = {16, 200},
   Increment = 1,
   CurrentValue = 16,
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

PlayerTab:CreateSlider({
   Name = "JumpPower",
   Range = {50, 200},
   Increment = 1,
   CurrentValue = 50,
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
   end,
})

-- ===== SETTING =====
SettingTab:CreateButton({
   Name = "Rejoin Server",
   Callback = function()
      game:GetService("TeleportService"):Teleport(game.PlaceId)
   end,
})
