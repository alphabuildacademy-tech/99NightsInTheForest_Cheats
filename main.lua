-- 99 Nights in the Forest Cheat by Kurby Hub
-- Made By - Z..../Zoro


-- ==================== UI LIBRARY ====================
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- ==================== LOAD UI LIBRARY ====================
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/customui/KurbyLib/main/Library.lua"))()

-- ==================== CHEAT CONFIGURATION ====================
local Cheat = {
    -- Combat
    Godmode = false,
    KillAura = false,
    KillAuraRange = 30,
    KillAuraDelay = 0.2,
    ExpandHitboxes = false,
    HitboxSize = 10,
    FastFireRate = false,
    FireRateMultiplier = 0.1,
    InstantProjectiles = false,
    ProjectileSpeed = 1000,
    AntiSnareTrap = false,
    AntiPitfallTrap = false,
    
    -- Resources
    InfSaplings = false,
    AutoFillHunger = false,
    AutoCookMeat = false,
    AutoFeedFire = false,
    AutoFarmWood = false,
    AutoCollectDiamonds = false,
    CollectAllFlowers = false,
    
    -- Teleport
    TeleportToIceTemple = false,
    TeleportToToolWorkshop = false,
    TeleportToKingsPalace = false,
    TeleportToFairyHouse = false,
    TeleportToStronghold = false,
    TeleportToAlienMothership = false,
    TeleportToCampfire = false,
    
    -- ESP
    ESPEnabled = false,
    ESPAnimals = false,
    ESPChests = false,
    ESPGuns = false,
    ESPLostChild = false,
    
    -- Movement
    WalkSpeed = 16,
    JumpPower = 50,
    RemoveFog = false,
    WoodToFire = false,
}

-- ==================== VARIABLES ====================
local Connections = {}
local killAuraConnection = nil
local autoFarmConnection = nil
local autoFillConnection = nil
local lastAttackTime = 0

-- Find NPCs/Enemies
local function GetAllNPCs()
    local npcs = {}
    local characters = Workspace:FindFirstChild("Characters")
    if characters then
        for _, child in pairs(characters:GetChildren()) do
            if child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") then
                if child:GetAttribute("Tamed") == nil then
                    table.insert(npcs, child)
                end
            end
        end
    end
    return npcs
end

-- Find Chests
local function GetAllChests()
    local chests = {}
    local map = Workspace:FindFirstChild("Map")
    if map then
        for _, child in pairs(map:GetDescendants()) do
            if child:GetAttribute("Interaction") == "ItemChest" and child.PrimaryPart then
                table.insert(chests, child)
            end
        end
    end
    return chests
end

-- Find Animals
local function GetAllAnimals()
    local animals = {}
    local characters = Workspace:FindFirstChild("Characters")
    if characters then
        for _, child in pairs(characters:GetChildren()) do
            if child:FindFirstChild("Humanoid") and child:GetAttribute("CanBeTamed") then
                table.insert(animals, child)
            end
        end
    end
    return animals
end

-- Find Guns on ground
local function GetAllGuns()
    local guns = {}
    local items = Workspace:FindFirstChild("Items")
    if items then
        for _, child in pairs(items:GetChildren()) do
            if child:GetAttribute("ToolName") == "Firearm" then
                table.insert(guns, child)
            end
        end
    end
    return guns
end

-- Find Lost Children
local function GetAllLostChildren()
    local children = {}
    local characters = Workspace:FindFirstChild("Characters")
    if characters then
        for _, child in pairs(characters:GetChildren()) do
            if child:GetAttribute("Interaction") == "MissingChild" then
                table.insert(children, child)
            end
        end
    end
    return children
end

-- ==================== GODMODE ====================
local function UpdateGodmode()
    local char = LocalPlayer.Character
    if char and Cheat.Godmode then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.MaxHealth = math.huge
            humanoid.Health = math.huge
            humanoid.BreakJointsOnDeath = false
        end
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.Material = Enum.Material.Neon
                part.Color = Color3.fromRGB(0, 255, 255)
            end
        end
    elseif char and not Cheat.Godmode then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.MaxHealth = 100
            if humanoid.Health > 100 then
                humanoid.Health = 100
            end
        end
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.Material == Enum.Material.Neon then
                part.Material = Enum.Material.Plastic
                part.Color = Color3.fromRGB(255, 255, 255)
            end
        end
    end
end

-- ==================== KILL AURA ====================
local function KillAura()
    if not Cheat.KillAura then return end
    
    local currentTime = tick()
    if currentTime - lastAttackTime < Cheat.KillAuraDelay then return end
    
    local char = LocalPlayer.Character
    if not char or not char.PrimaryPart then return end
    
    local rootPart = char.PrimaryPart
    local npcs = GetAllNPCs()
    
    for _, npc in pairs(npcs) do
        local npcRoot = npc:FindFirstChild("HumanoidRootPart")
        local humanoid = npc:FindFirstChildOfClass("Humanoid")
        if npcRoot and humanoid and humanoid.Health > 0 then
            local distance = (rootPart.Position - npcRoot.Position).Magnitude
            if distance <= Cheat.KillAuraRange then
                -- Damage the NPC
                humanoid.Health = 0
                lastAttackTime = currentTime
                
                -- Visual effect
                local highlight = Instance.new("Highlight")
                highlight.FillColor = Color3.fromRGB(255, 0, 0)
                highlight.FillTransparency = 0.5
                highlight.Parent = npc
                task.delay(0.3, function()
                    if highlight then highlight:Destroy() end
                end)
                break
            end
        end
    end
end

-- ==================== EXPAND HITBOXES ====================
local function UpdateHitboxes()
    if not Cheat.ExpandHitboxes then return end
    
    local npcs = GetAllNPCs()
    for _, npc in pairs(npcs) do
        local rootPart = npc:FindFirstChild("HumanoidRootPart")
        if rootPart then
            rootPart.Size = Vector3.new(Cheat.HitboxSize, Cheat.HitboxSize, Cheat.HitboxSize)
        end
        for _, part in pairs(npc:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.Size = part.Size * 2
            end
        end
    end
end

-- ==================== FAST FIRE RATE ====================
local function FastFireRate()
    if not Cheat.FastFireRate then return end
    
    -- Find and modify firearms
    local char = LocalPlayer.Character
    if char then
        local toolHandle = char:FindFirstChild("ToolHandle")
        if toolHandle then
            for _, firearm in pairs(toolHandle:GetDescendants()) do
                if firearm:IsA("NumberValue") and firearm.Name == "FireRate" then
                    firearm.Value = Cheat.FireRateMultiplier
                end
            end
        end
    end
end

-- ==================== INSTANT PROJECTILES ====================
local function InstantProjectiles()
    if not Cheat.InstantProjectiles then return end
    
    local char = LocalPlayer.Character
    if char then
        local toolHandle = char:FindFirstChild("ToolHandle")
        if toolHandle then
            for _, projectile in pairs(toolHandle:GetDescendants()) do
                if projectile:IsA("NumberValue") and projectile.Name == "ProjectileSpeed" then
                    projectile.Value = Cheat.ProjectileSpeed
                end
            end
        end
    end
end

-- ==================== INFINITE SAPLINGS ====================
local function InfSaplings()
    if not Cheat.InfSaplings then return end
    
    -- Find saplings in inventory and set quantity to 999
    local inventory = LocalPlayer:FindFirstChild("Inventory")
    if inventory then
        for _, item in pairs(inventory:GetChildren()) do
            if item:GetAttribute("ItemType") == "Sapling" or item.Name:find("Sapling") then
                item:SetAttribute("Quantity", 999)
            end
        end
    end
end

-- ==================== AUTO FILL HUNGER ====================
local function AutoFillHunger()
    if not Cheat.AutoFillHunger then return end
    
    local char = LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            -- Set hunger to max
            humanoid:SetAttribute("Hunger", 200)
        end
    end
end

-- ==================== AUTO FARM WOOD ====================
local function AutoFarmWood()
    if not Cheat.AutoFarmWood then return end
    
    local char = LocalPlayer.Character
    if not char or not char.PrimaryPart then return end
    
    -- Find trees
    local foliage = Workspace:FindFirstChild("Map"):FindFirstChild("Foliage")
    if foliage then
        for _, tree in pairs(foliage:GetChildren()) do
            if tree:GetAttribute("Resource") == "Wood" and tree.PrimaryPart then
                local distance = (char.PrimaryPart.Position - tree.PrimaryPart.Position).Magnitude
                if distance < 20 then
                    -- Walk to tree
                    char.Humanoid:MoveTo(tree.PrimaryPart.Position)
                    
                    -- Equip axe if available
                    local axe = LocalPlayer.Inventory:FindFirstChild("Old Axe") or 
                               LocalPlayer.Inventory:FindFirstChild("Good Axe") or
                               LocalPlayer.Inventory:FindFirstChild("Strong Axe")
                    if axe then
                        -- Use axe on tree
                        local remote = ReplicatedStorage.RemoteEvents:FindFirstChild("ToolDamageObject")
                        if remote then
                            remote:FireServer(tree, axe, 100, char.PrimaryPart.CFrame)
                        end
                    end
                    break
                end
            end
        end
    end
end

-- ==================== AUTO COLLECT DIAMONDS ====================
local function AutoCollectDiamonds()
    if not Cheat.AutoCollectDiamonds then return end
    
    local char = LocalPlayer.Character
    if not char or not char.PrimaryPart then return end
    
    local items = Workspace:FindFirstChild("Items")
    if items then
        for _, item in pairs(items:GetChildren()) do
            if item:GetAttribute("Diamonds") then
                local distance = (char.PrimaryPart.Position - item.PrimaryPart.Position).Magnitude
                if distance < 15 then
                    -- Teleport to diamond
                    char:PivotTo(CFrame.new(item.PrimaryPart.Position))
                    task.wait(0.1)
                    
                    -- Collect diamond
                    local remote = ReplicatedStorage.RemoteEvents:FindFirstChild("RequestTakeDiamonds")
                    if remote then
                        remote:FireServer(item)
                    end
                    break
                end
            end
        end
    end
end

-- ==================== COLLECT ALL FLOWERS ====================
local function CollectAllFlowers()
    if not Cheat.CollectAllFlowers then return end
    
    local items = Workspace:FindFirstChild("Items")
    if items then
        for _, item in pairs(items:GetChildren()) do
            if item:HasTag("Flower") then
                local remote = ReplicatedStorage.RemoteEvents:FindFirstChild("RequestPickFlower")
                if remote then
                    remote:InvokeServer(item)
                end
                task.wait(0.05)
            end
        end
    end
end

-- ==================== AUTO COOK MEAT ====================
local function AutoCookMeat()
    if not Cheat.AutoCookMeat then return end
    
    local inventory = LocalPlayer:FindFirstChild("Inventory")
    if inventory then
        for _, item in pairs(inventory:GetChildren()) do
            if item:GetAttribute("Cookable") and not item.Name:find("Cooked") then
                local remote = ReplicatedStorage.RemoteEvents:FindFirstChild("RequestCookItem")
                if remote then
                    remote:FireServer(Workspace.Map.Campground.MainFire, item)
                end
                task.wait(0.1)
            end
        end
    end
end

-- ==================== AUTO FEED FIRE ====================
local function AutoFeedFire()
    if not Cheat.AutoFeedFire then return end
    
    local mainFire = Workspace.Map.Campground.MainFire
    if mainFire then
        local inventory = LocalPlayer:FindFirstChild("Inventory")
        if inventory then
            for _, item in pairs(inventory:GetChildren()) do
                if item:GetAttribute("BurnFuel") then
                    local remote = ReplicatedStorage.RemoteEvents:FindFirstChild("RequestBurnItem")
                    if remote then
                        remote:FireServer(mainFire, item)
                    end
                    task.wait(0.1)
                end
            end
        end
    end
end

-- ==================== WOOD TO FIRE ====================
local function WoodToFire()
    if not Cheat.WoodToFire then return end
    
    local mainFire = Workspace.Map.Campground.MainFire
    if mainFire then
        local inventory = LocalPlayer:FindFirstChild("Inventory")
        if inventory then
            for _, item in pairs(inventory:GetChildren()) do
                if item.Name == "Log" or item:GetAttribute("Resource") == "Wood" then
                    local remote = ReplicatedStorage.RemoteEvents:FindFirstChild("RequestBurnItem")
                    if remote then
                        remote:FireServer(mainFire, item)
                    end
                    task.wait(0.05)
                end
            end
        end
    end
end

-- ==================== TELEPORT FUNCTIONS ====================
local TeleportLocations = {
    IceTemple = CFrame.new(-500, 50, 300),
    ToolWorkshop = CFrame.new(200, 50, 400),
    KingsPalace = CFrame.new(800, 100, -200),
    FairyHouse = CFrame.new(-300, 50, -400),
    Stronghold = CFrame.new(600, 80, 600),
    AlienMothership = CFrame.new(1000, 150, -800),
    Campfire = CFrame.new(0, 5, 0),
}

local function TeleportTo(location)
    if LocalPlayer.Character then
        local cf = TeleportLocations[location]
        if cf then
            LocalPlayer.Character:PivotTo(cf)
            -- Visual effect
            local effect = Instance.new("Part")
            effect.Shape = Enum.PartType.Ball
            effect.Size = Vector3.new(2, 2, 2)
            effect.Anchored = true
            effect.CanCollide = false
            effect.Material = Enum.Material.Neon
            effect.Color = Color3.fromRGB(0, 255, 255)
            effect.Position = cf.Position
            effect.Parent = Workspace
            task.delay(1, function()
                if effect then effect:Destroy() end
            end)
        end
    end
end

-- ==================== ESP FUNCTIONS ====================
local espObjects = {}

local function UpdateESP()
    if not Cheat.ESPEnabled then
        for _, obj in pairs(espObjects) do
            pcall(function() if obj then obj:Destroy() end end)
        end
        espObjects = {}
        return
    end
    
    -- Clear old ESP
    for _, obj in pairs(espObjects) do
        pcall(function() if obj then obj:Destroy() end end)
    end
    espObjects = {}
    
    local colors = {
        Animals = Color3.fromRGB(0, 255, 0),
        Chests = Color3.fromRGB(255, 215, 0),
        Guns = Color3.fromRGB(255, 0, 0),
        LostChild = Color3.fromRGB(0, 255, 255),
    }
    
    -- ESP Animals
    if Cheat.ESPAnimals then
        local animals = GetAllAnimals()
        for _, animal in pairs(animals) do
            local highlight = Instance.new("Highlight")
            highlight.FillColor = colors.Animals
            highlight.FillTransparency = 0.5
            highlight.OutlineColor = colors.Animals
            highlight.Parent = animal
            table.insert(espObjects, highlight)
        end
    end
    
    -- ESP Chests
    if Cheat.ESPChests then
        local chests = GetAllChests()
        for _, chest in pairs(chests) do
            local highlight = Instance.new("Highlight")
            highlight.FillColor = colors.Chests
            highlight.FillTransparency = 0.5
            highlight.OutlineColor = colors.Chests
            highlight.Parent = chest
            table.insert(espObjects, highlight)
        end
    end
    
    -- ESP Guns
    if Cheat.ESPGuns then
        local guns = GetAllGuns()
        for _, gun in pairs(guns) do
            local highlight = Instance.new("Highlight")
            highlight.FillColor = colors.Guns
            highlight.FillTransparency = 0.5
            highlight.OutlineColor = colors.Guns
            highlight.Parent = gun
            table.insert(espObjects, highlight)
        end
    end
    
    -- ESP Lost Children
    if Cheat.ESPLostChild then
        local children = GetAllLostChildren()
        for _, child in pairs(children) do
            local highlight = Instance.new("Highlight")
            highlight.FillColor = colors.LostChild
            highlight.FillTransparency = 0.5
            highlight.OutlineColor = colors.LostChild
            highlight.Parent = child
            table.insert(espObjects, highlight)
        end
    end
end

-- ==================== MOVEMENT & VISUALS ====================
local function UpdateMovement()
    local char = LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = Cheat.WalkSpeed
            humanoid.JumpPower = Cheat.JumpPower
        end
    end
end

local function UpdateFog()
    local lighting = game:GetService("Lighting")
    if Cheat.RemoveFog then
        lighting.FogEnd = 1000
        lighting.FogStart = 0
    else
        lighting.FogEnd = 500
        lighting.FogStart = 0
    end
end

-- ==================== ANTI TRAP FUNCTIONS ====================
local function AntiTraps()
    if not Cheat.AntiSnareTrap and not Cheat.AntiPitfallTrap then return end
    
    local char = LocalPlayer.Character
    if not char then return end
    
    local map = Workspace:FindFirstChild("Map")
    if map then
        for _, trap in pairs(map:GetDescendants()) do
            if trap:GetAttribute("TrapType") then
                if Cheat.AntiSnareTrap and trap:GetAttribute("TrapType") == "Snare" then
                    if trap:IsA("BasePart") then
                        trap.CanCollide = false
                        trap.Transparency = 1
                    end
                end
                if Cheat.AntiPitfallTrap and trap:GetAttribute("TrapType") == "Pitfall" then
                    if trap:IsA("BasePart") then
                        trap.CanCollide = true
                        trap.Transparency = 0.5
                        trap.Color = Color3.fromRGB(255, 0, 0)
                    end
                end
            end
        end
    end
end

-- ==================== RENDER LOOP ====================
local function OnRenderStep()
    if Cheat.Godmode then UpdateGodmode() end
    if Cheat.KillAura then KillAura() end
    if Cheat.ExpandHitboxes then UpdateHitboxes() end
    if Cheat.FastFireRate then FastFireRate() end
    if Cheat.InstantProjectiles then InstantProjectiles() end
    if Cheat.InfSaplings then InfSaplings() end
    if Cheat.AutoFillHunger then AutoFillHunger() end
    if Cheat.AutoFarmWood then AutoFarmWood() end
    if Cheat.AutoCollectDiamonds then AutoCollectDiamonds() end
    if Cheat.AutoCookMeat then AutoCookMeat() end
    if Cheat.AutoFeedFire then AutoFeedFire() end
    if Cheat.WoodToFire then WoodToFire() end
    if Cheat.ESPEnabled then UpdateESP() end
    UpdateMovement()
    UpdateFog()
    AntiTraps()
end

-- ==================== TELEPORT KEYBINDS ====================
local function SetupTeleportKeybinds()
    UIS.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        
        if input.KeyCode == Enum.KeyCode.F1 then
            TeleportTo("IceTemple")
        elseif input.KeyCode == Enum.KeyCode.F2 then
            TeleportTo("ToolWorkshop")
        elseif input.KeyCode == Enum.KeyCode.F3 then
            TeleportTo("KingsPalace")
        elseif input.KeyCode == Enum.KeyCode.F4 then
            TeleportTo("FairyHouse")
        elseif input.KeyCode == Enum.KeyCode.F5 then
            TeleportTo("Stronghold")
        elseif input.KeyCode == Enum.KeyCode.F6 then
            TeleportTo("AlienMothership")
        elseif input.KeyCode == Enum.KeyCode.F7 then
            TeleportTo("Campfire")
        elseif input.KeyCode == Enum.KeyCode.F8 then
            Cheat.CollectAllFlowers = true
            CollectAllFlowers()
            Cheat.CollectAllFlowers = false
        end
    end)
end

-- ==================== UI CREATION ====================
local Window = Library:CreateWindow("99 Nights Cheat")

-- Combat Tab
local CombatTab = Window:CreateTab("Combat", "swords")
local CombatSubTab = CombatTab:CreateSubTab("Combat", "target")
local CombatSection = CombatSubTab:CreateSection("Combat Settings")

CombatSection:CreateToggle("Godmode", false, function(val)
    Cheat.Godmode = val
    UpdateGodmode()
end)

CombatSection:CreateToggle("Kill Aura", false, function(val)
    Cheat.KillAura = val
end)

CombatSection:CreateSlider("Kill Aura Range", 10, 100, 30, function(val)
    Cheat.KillAuraRange = val
end)

CombatSection:CreateSlider("Kill Aura Delay (s)", 0.05, 1, 0.2, function(val)
    Cheat.KillAuraDelay = val
end)

CombatSection:CreateToggle("Expand Hitboxes", false, function(val)
    Cheat.ExpandHitboxes = val
    UpdateHitboxes()
end)

CombatSection:CreateSlider("Hitbox Size", 5, 30, 10, function(val)
    Cheat.HitboxSize = val
    UpdateHitboxes()
end)

CombatSection:CreateToggle("Fast Fire Rate", false, function(val)
    Cheat.FastFireRate = val
end)

CombatSection:CreateSlider("Fire Rate Multiplier", 0.01, 1, 0.1, function(val)
    Cheat.FireRateMultiplier = val
end)

CombatSection:CreateToggle("Instant Projectiles", false, function(val)
    Cheat.InstantProjectiles = val
end)

CombatSection:CreateSlider("Projectile Speed", 500, 5000, 1000, function(val)
    Cheat.ProjectileSpeed = val
end)

CombatSection:CreateToggle("Anti Snare Trap", false, function(val)
    Cheat.AntiSnareTrap = val
end)

CombatSection:CreateToggle("Anti Pitfall Trap", false, function(val)
    Cheat.AntiPitfallTrap = val
end)

-- Resources Tab
local ResourcesTab = Window:CreateTab("Resources", "flame")
local ResourcesSubTab = ResourcesTab:CreateSubTab("Farming", "zap")
local ResourcesSection = ResourcesSubTab:CreateSection("Resource Farming")

ResourcesSection:CreateToggle("Infinite Saplings", false, function(val)
    Cheat.InfSaplings = val
end)

ResourcesSection:CreateToggle("Auto Fill Hunger", false, function(val)
    Cheat.AutoFillHunger = val
end)

ResourcesSection:CreateToggle("Auto Cook Meat", false, function(val)
    Cheat.AutoCookMeat = val
end)

ResourcesSection:CreateToggle("Auto Feed Fire", false, function(val)
    Cheat.AutoFeedFire = val
end)

ResourcesSection:CreateToggle("Auto Farm Wood (Nearby)", false, function(val)
    Cheat.AutoFarmWood = val
end)

ResourcesSection:CreateToggle("Auto Collect Diamonds", false, function(val)
    Cheat.AutoCollectDiamonds = val
end)

ResourcesSection:CreateButton("Collect All Flowers (One Time)", function()
    CollectAllFlowers()
end)

ResourcesSection:CreateButton("Wood To Fire (One Time)", function()
    Cheat.WoodToFire = true
    task.wait(0.5)
    Cheat.WoodToFire = false
end)

-- Teleport Tab
local TeleportTab = Window:CreateTab("Teleport", "map-pin")
local TeleportSubTab = TeleportTab:CreateSubTab("Locations", "globe")
local TeleportSection = TeleportSubTab:CreateSection("Quick Teleport")

TeleportSection:CreateButton("Teleport to Ice Temple", function()
    TeleportTo("IceTemple")
end)

TeleportSection:CreateButton("Teleport to Tool Workshop", function()
    TeleportTo("ToolWorkshop")
end)

TeleportSection:CreateButton("Teleport to King's Palace", function()
    TeleportTo("KingsPalace")
end)

TeleportSection:CreateButton("Teleport to Fairy House", function()
    TeleportTo("FairyHouse")
end)

TeleportSection:CreateButton("Teleport to Stronghold", function()
    TeleportTo("Stronghold")
end)

TeleportSection:CreateButton("Teleport to Alien Mothership", function()
    TeleportTo("AlienMothership")
end)

TeleportSection:CreateButton("Teleport to Campfire", function()
    TeleportTo("Campfire")
end)

TeleportSection:CreateLabel("")
TeleportSection:CreateLabel("Keybinds:")
TeleportSection:CreateLabel("F1 - Ice Temple")
TeleportSection:CreateLabel("F2 - Tool Workshop")
TeleportSection:CreateLabel("F3 - King's Palace")
TeleportSection:CreateLabel("F4 - Fairy House")
TeleportSection:CreateLabel("F5 - Stronghold")
TeleportSection:CreateLabel("F6 - Alien Mothership")
TeleportSection:CreateLabel("F7 - Campfire")
TeleportSection:CreateLabel("F8 - Collect All Flowers")

-- ESP Tab
local ESPTab = Window:CreateTab("ESP", "eye")
local ESPSubTab = ESPTab:CreateSubTab("Visuals", "eye")
local ESPection = ESPSubTab:CreateSection("ESP Settings")

ESPection:CreateToggle("ESP Enabled", false, function(val)
    Cheat.ESPEnabled = val
    UpdateESP()
end)

ESPection:CreateToggle("Show Animals", false, function(val)
    Cheat.ESPAnimals = val
    UpdateESP()
end)

ESPection:CreateToggle("Show Chests", false, function(val)
    Cheat.ESPChests = val
    UpdateESP()
end)

ESPection:CreateToggle("Show Guns", false, function(val)
    Cheat.ESPGuns = val
    UpdateESP()
end)

ESPection:CreateToggle("Show Lost Children", false, function(val)
    Cheat.ESPLostChild = val
    UpdateESP()
end)

-- Movement Tab
local MovementTab = Window:CreateTab("Movement", "zap")
local MovementSubTab = MovementTab:CreateSubTab("Stats", "bar-chart-2")
local MovementSection = MovementSubTab:CreateSection("Movement Settings")

MovementSection:CreateSlider("Walk Speed", 16, 200, 16, function(val)
    Cheat.WalkSpeed = val
    UpdateMovement()
end)

MovementSection:CreateSlider("Jump Power", 50, 200, 50, function(val)
    Cheat.JumpPower = val
    UpdateMovement()
end)

MovementSection:CreateToggle("Remove Fog", false, function(val)
    Cheat.RemoveFog = val
    UpdateFog()
end)

-- Settings Tab
local SettingsTab = Window:CreateTab("Settings", "settings")
local SettingsSubTab = SettingsTab:CreateSubTab("Info", "account")
local SettingsSection = SettingsSubTab:CreateSection("Information")

SettingsSection:CreateLabel("99 Nights in the Forest Cheat")
SettingsSection:CreateLabel("")
SettingsSection:CreateLabel("Features:")
SettingsSection:CreateLabel("• Godmode - Become invincible")
SettingsSection:CreateLabel("• Kill Aura - Auto kill nearby enemies")
SettingsSection:CreateLabel("• ESP - See animals, chests, guns")
SettingsSection:CreateLabel("• Auto Farm - Collect resources automatically")
SettingsSection:CreateLabel("• Teleport - Quick travel to locations")
SettingsSection:CreateLabel("• Movement - Modify walk speed and jump")

SettingsSection:CreateButton("Refresh ESP", function()
    UpdateESP()
end)

-- ==================== INITIALIZATION ====================
local function SetupConnections()
    Connections.RenderStepped = RunService.RenderStepped:Connect(OnRenderStep)
    Connections.CharacterAdded = LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(1)
        UpdateGodmode()
        UpdateMovement()
    end)
end

SetupConnections()
SetupTeleportKeybinds()

if LocalPlayer.Character then
    task.wait(1)
    UpdateGodmode()
    UpdateMovement()
end

print("Kurby's Hub 99 Nights in the Forest Cheat Loaded!")