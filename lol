local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

local Options = Library.Options
local Toggles = Library.Toggles

Library.ForceCheckbox = false
Library.ShowToggleFrameInKeybinds = true

local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")

local Window = Library:CreateWindow({
	Title = "Fishy Hub",
	Footer = "San Diego Border Roleplay",
	NotifySide = "Right",
	ShowCustomCursor = false,
})

local Tabs = {
	Farm = Window:AddTab("Farm"),
    Teleports = Window:AddTab("Teleports"),
    Combat = Window:AddTab("Combat"),
    Tactical = Window:AddTab("Tactical"),
	Settings = Window:AddTab("Settings"),
}

local FarmMainGroup = Tabs.Farm:AddLeftGroupbox("Auto Farm")
local FarmTrackerGroup = Tabs.Farm:AddRightGroupbox("Tracker")

local TruckFarmGroup = Tabs.Farm:AddLeftGroupbox("Truck Autofarm")
local BoatFarmGroup = Tabs.Farm:AddRightGroupbox("Boat Autofarm")

local JobsFarmGroup = Tabs.Farm:AddLeftGroupbox("Jobs & Environment")
local PrintersGroup = Tabs.Farm:AddRightGroupbox("Money Printers")
local HighValueGroup = Tabs.Farm:AddLeftGroupbox("High-Value Goods")

local TeleportsGroup = Tabs.Teleports:AddLeftGroupbox("Quick Navigation")
local TeleportsPlayerGroup = Tabs.Teleports:AddRightGroupbox("Player Teleport")

local CombatAimbotGroup = Tabs.Combat:AddLeftGroupbox("Aimbot")
local CombatESPGroup = Tabs.Combat:AddRightGroupbox("ESP")

local TacticalFiltersGroup = Tabs.Tactical:AddLeftGroupbox("Filters")
local TacticalActionsGroup = Tabs.Tactical:AddRightGroupbox("Actions")
local TacticalRobberyGroup = Tabs.Tactical:AddLeftGroupbox("Auto Robbery")
local TacticalVehicleGroup = Tabs.Tactical:AddRightGroupbox("Vehicles")

local PlayerFeaturesGroup = Tabs.Settings:AddLeftGroupbox("Player Features")
local TrollGroup = Tabs.Settings:AddRightGroupbox("Troll Features")

local SettingsSecurityGroup = Tabs.Settings:AddLeftGroupbox("Security")
local SettingsMenuGroup = Tabs.Settings:AddRightGroupbox("Menu")

local pls = game:GetService("Players")
local rs = game:GetService("ReplicatedStorage")
local ws = game:GetService("Workspace")

local lp = pls.LocalPlayer

local iol = {
    "1. Avacados ($150)",
    "2. Wagyu ($350)",
    "3. Brew ($500)",
    "4. Sneakers ($700)",
    "5. Diamond Ring ($1000)",
    "6. Mona Lisa ($3750)",
    "7. El Diablo Box ($2500)"
}

local io = {
    ["1. Avacados ($150)"] = { ItemName = "Crate Of Avacados", Price = 150, SearchName = "Crate Of Avacados" },
    ["2. Wagyu ($350)"] = { ItemName = "Wagyu Beef", Price = 350, SearchName = "Wagyu Beef" },
    ["3. Brew ($500)"] = { ItemName = "Witches Brew", Price = 500, SearchName = "Witches Brew" },
    ["4. Sneakers ($700)"] = { ItemName = "Fake Designer Sneakers", Price = 700, SearchName = "Fake Designer Sneakers" },
    ["5. Diamond Ring ($1000)"] = { ItemName = "Fake Diamond Ring", Price = 1000, SearchName = "Fake Diamond Ring" },
    ["6. Mona Lisa ($3750)"] = { ItemName = "Mona Lisa", Price = 3750, SearchName = "Mona Lisa Painting" },
    ["7. El Diablo Box ($2500)"] = { ItemName = "El Diablo Box", Price = 2500, SearchName = "El Diablo Box" }
}

local function findBuyableItem(searchName)
    local wbi = ws:FindFirstChild("WorldBuyableItems")
    if not wbi then return nil end
    for _, folder in ipairs(wbi:GetChildren()) do
        local item = folder:FindFirstChild(searchName)
        if item then return item end
    end
    return wbi:FindFirstChild(searchName)
end

local function getBuyablePosition(searchName)
    local item = findBuyableItem(searchName)
    if item then
        local part = item:FindFirstChildWhichIsA("BasePart", true)
        if part then return part.Position end
    end
    return nil
end

local pr = rs:WaitForChild("__remotes"):WaitForChild("WorldBuyableItemService"):WaitForChild("PurchaseWorldBuyableItem")
local sr = rs:WaitForChild("__remotes"):WaitForChild("SmuggleService"):WaitForChild("SellSmuggledGoods")
local lr = rs:WaitForChild("__remotes"):WaitForChild("SmuggleService"):WaitForChild("LaunderBriefcase")

local sellerOptions = { "Seller 1", "Seller 2 (Most Money)", "Seller 3", "Seller 4" }

local tpLocations = {
    ["Avacados Spawn"] = Vector3.new(6820.00, 17.53, 26.84),
    ["El Diablo Compound"] = Vector3.new(6647.79, 65.76, -433.98),
    ["Seller 1 (Standard)"] = Vector3.new(133.96, 17.34, 90.43),
    ["Seller 2 (Most Money)"] = Vector3.new(-81.70, 49.37, 431.71),
    ["Seller 3 (Mexico)"] = Vector3.new(-201.13, 17.30, 1243.99),
    ["Seller 4 (Launder)"] = Vector3.new(208.70, 17.36, -46.10),
    ["Bank"] = Vector3.new(-277.8, -0.97, -297.4),
    ["Jewellery Store"] = Vector3.new(-58.9, 21.37, 923.2),
    ["Black Market"] = Vector3.new(6813.4, 27.9, 13.6),
    ["Jail"] = Vector3.new(-1480.0, -44.6, -4504.9),
    ["Border Tunnel"] = Vector3.new(3134.1, 18.4, -1258.8),
    ["El Capo HQ"] = Vector3.new(6599.2, 61.4, -390.7),
    ["Apartments"] = Vector3.new(1089.9, -62.7, -6005.1),
    ["Free Gun"] = Vector3.new(6833.7, 16.5, -27.1),
    ["Civilian Spawn"] = Vector3.new(6893.3, 14.5, -34.8),
    ["Trucker NPC"] = Vector3.new(7129.8, 20.1, 236.7),
    ["Petrol Station"] = Vector3.new(-84.1, 16.2, -35.7),
    ["Supermarket"] = Vector3.new(-237.9, 16.2, -3.7),
    ["Gym"] = Vector3.new(104.7, 16.2, 270.3),
    ["Taco Hell"] = Vector3.new(13.2, 16.2, 277.5),
    ["Autoshop"] = Vector3.new(-163.7, 16.2, 453.9),
    ["Scrapyard"] = Vector3.new(-1300.1, 16.2, 604.9),
    ["Lumber Yard"] = Vector3.new(-40.1, 16.2, -682.9),
}
local tpKeys = {}
for k, _ in pairs(tpLocations) do table.insert(tpKeys, k) end
table.sort(tpKeys)

TeleportsGroup:AddDropdown("SelectedTeleport", {
    Values = tpKeys,
    Default = 1,
    Multi = false,
    Text = "Select Location",
})

TeleportsGroup:AddSlider("TweenSpeed", {
    Text = "Global Tween Speed",
    Default = 58,
    Min = 10,
    Max = 300,
    Rounding = 0,
})

TeleportsGroup:AddButton({
    Text = "Teleport",
    Func = function()
        local loc = Options.SelectedTeleport.Value
        if loc and tpLocations[loc] then
            task.spawn(function()
                pathfindTo(tpLocations[loc], "tp_location")
                Library:Notify({ Title = "Teleport", Content = "Arrived at " .. loc, Duration = 2 })
            end)
        end
    end,
})

-- Player Teleport
local function getPlayerNames()
    local names = {}
    for _, p in ipairs(pls:GetPlayers()) do
        if p ~= lp then table.insert(names, p.Name) end
    end
    return names
end

TeleportsPlayerGroup:AddDropdown("SelectedPlayer", {
    Values = getPlayerNames(),
    Default = 1,
    Multi = false,
    Text = "Select Player",
})

TeleportsPlayerGroup:AddButton({
    Text = "Refresh Player List",
    Func = function()
        Options.SelectedPlayer:SetValues(getPlayerNames())
        Library:Notify({ Title = "Players", Content = "Refreshed!", Duration = 2 })
    end,
})

TeleportsPlayerGroup:AddButton({
    Text = "Teleport to Player",
    Func = function()
        local targetName = Options.SelectedPlayer.Value
        if targetName then
            local target = pls:FindFirstChild(targetName)
            if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                local targetPos = target.Character.HumanoidRootPart.Position + Vector3.new(0, 0, 3)
                task.spawn(function()
                    pathfindTo(targetPos, "tp_player")
                    Library:Notify({ Title = "Teleport", Content = "Arrived at " .. targetName, Duration = 2 })
                end)
            end
        end
    end,
})

TeleportsPlayerGroup:AddButton({
    Text = "Teleport All to Me",
    Func = function()
        Library:Notify({ Title = "Info", Content = "This only works server-side. Use Bring in troll features instead.", Duration = 3 })
    end,
})

FarmMainGroup:AddDropdown("SelectedSeller", {
    Values = sellerOptions,
    Default = 1,
    Multi = false,
    Text = "Select Seller",
})

FarmMainGroup:AddDropdown("SelectedItemOption", {
    Values = iol,
    Default = 1,
    Multi = false,
    Text = "Select Item Option",
})

FarmMainGroup:AddSlider("MovementSpeed", {
    Text = "Movement Speed",
    Default = 300,
    Min = 0,
    Max = 600,
    Rounding = 0,
})

FarmMainGroup:AddToggle("ElChapoToggle", {
    Text = "El Chapo Owner (8 Items)",
    Default = false,
})

local function getSelectedSellerName()
    local v = Options.SelectedSeller.Value
    if not v then return "Seller 1" end
    if v:match("Seller 2") then return "Seller 2" end
    return v
end

local function getSellerInstance()
    local npc = ws:FindFirstChild("NPC")
    if not npc then return nil end
    local name = getSelectedSellerName()
    if name == "Seller 2" then return npc:FindFirstChild("Seller2")
    elseif name == "Seller 3" then return npc:FindFirstChild("Seller3")
    elseif name == "Seller 1" then return npc:FindFirstChild("Seller")
    else return npc:FindFirstChild("Seller4") end
end

local function getLaunderTrigger()
    local prompts = ws:FindFirstChild("LaunderPrompts")
    local trigger = prompts and prompts:FindFirstChild("LaunderTrigger")
    return trigger and trigger:FindFirstChild("PromptPart")
end

local function simE(duration)
    local fired = false
    pcall(function()
        local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local parts = workspace:GetPartBoundsInRadius(hrp.Position, 15)
            for _, part in ipairs(parts) do
                local prompt = part:FindFirstChildWhichIsA("ProximityPrompt")
                if prompt and prompt.Enabled then
                    if fireproximityprompt then
                        fireproximityprompt(prompt, 1, true)
                        fired = true
                    end
                end
                if part.Parent then
                    local p2 = part.Parent:FindFirstChildWhichIsA("ProximityPrompt")
                    if p2 and p2.Enabled then
                        if fireproximityprompt then
                            fireproximityprompt(p2, 1, true)
                            fired = true
                        end
                    end
                end
            end
        end
    end)
    if fired then
        task.wait(duration or 2)
        return
    end
    local vim = game:GetService("VirtualInputManager")
    vim:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    task.wait(duration or 2)
    vim:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end

local function equipItem(itemName)
    local ch = lp.Character
    local bp = lp:FindFirstChild("Backpack")
    if not ch then return end
    -- Check if already equipped
    for _, child in ipairs(ch:GetChildren()) do
        if child:IsA("Tool") and child.Name == itemName then return end
    end
    -- Find in backpack and equip
    if bp then
        for _, tool in ipairs(bp:GetChildren()) do
            if tool:IsA("Tool") and tool.Name == itemName then
                local hum = ch:FindFirstChild("Humanoid")
                if hum then hum:EquipTool(tool) end
                task.wait(0.3)
                return
            end
        end
    end
    -- Fallback: equip any smuggled item tool
    if bp then
        for _, tool in ipairs(bp:GetChildren()) do
            if tool:IsA("Tool") then
                local hum = ch:FindFirstChild("Humanoid")
                if hum then hum:EquipTool(tool) end
                task.wait(0.3)
                return
            end
        end
    end
end

local run = false
local fth = nil
local trackStartTime = nil
local startMoney = nil
local currentMoney = 0
local elapsedTime = 0

local function getMaxCapacity() return Toggles.ElChapoToggle.Value and 8 or 5 end

local function gs()
    if not Options.MovementSpeed then return 300 end
    return tonumber(Options.MovementSpeed.Value) or 300
end

local function gm()
    local stats = lp:FindFirstChild("ReplicatedStats")
    if stats then
        local mo = stats:FindFirstChild("Money") or stats:FindFirstChild("Cash")
        if mo then
            local rv = mo:GetAttribute("RawValue") or mo:GetAttribute("Value")
            if rv and type(rv) == "number" then return rv
            elseif mo:IsA("ValueBase") then return mo.Value end
        end
    end
    local ls = lp:FindFirstChild("leaderstats")
    if ls then
        local mo = ls:FindFirstChild("Money") or ls:FindFirstChild("Cash")
        if mo and mo:IsA("ValueBase") then return mo.Value end
    end
    local am = lp:GetAttribute("Money") or lp:GetAttribute("Cash")
    if am and type(am) == "number" then return am end
    return 0
end

local function ci(inm)
    local c = 0
    local ch = lp.Character
    local bp = lp:FindFirstChild("Backpack")
    local function cc(cnt)
        if not cnt then return end
        for _, itm in ipairs(cnt:GetChildren()) do
            local name = itm.Name
            if name == inm then
                c = c + 1
            elseif inm:gsub(" ", ""):lower():find(name:gsub(" ", ""):lower()) or 
                   name:gsub(" ", ""):lower():find(inm:gsub(" ", ""):lower()) then
                c = c + 1
            end
        end
    end
    cc(bp)
    cc(ch)
    return c
end

local function getTotalItems()
    local total = 0
    for _, info in pairs(io) do total = total + ci(info.ItemName) end
    return total
end

local function gso()
    local v = Options.SelectedItemOption.Value
    if not v or not io[v] then v = iol[1] end
    return v, io[v]
end

local function mv(tp)
    local ch = lp.Character or lp.CharacterAdded:Wait()
    local hrp = ch:WaitForChild("HumanoidRootPart", 5)
    if not hrp then return end
    local tc = CFrame.new(tp.X, tp.Y, tp.Z)
    while run do
        local csp = gs()
        if csp > 0 then
            local cp = hrp.Position
            local dst = (cp - tp).Magnitude
            if dst < 1.5 then 
                hrp.CFrame = tc 
                break 
            end
            local dt = task.wait()
            if not run then return end
            dt = tonumber(dt) or 0.016
            csp = gs()
            if csp > 0 then
                local stp = csp * dt
                if stp >= dst then 
                    hrp.CFrame = tc 
                    break
                else
                    -- Move part by part by bit
                    local dir = (tp - cp).Unit
                    hrp.CFrame = CFrame.new(cp + (dir * stp))
                end
            end
        else
            task.wait(0.1)
        end
    end
end

-- Standalone gradual walk that does NOT depend on the autofarm `run` flag
-- Used by teleports, truck/boat farm, robbery, troll features, etc.
local _walkActive = {}

local function firePromptsNear(pos)
    if not fireproximityprompt then return end
    pcall(function()
        local parts = workspace:GetPartBoundsInRadius(pos, 15)
        for _, part in ipairs(parts) do
            local prompt = part:FindFirstChildWhichIsA("ProximityPrompt")
            if prompt and prompt.Enabled then
                fireproximityprompt(prompt, 1, true)
            end
            if part.Parent then
                local p2 = part.Parent:FindFirstChildWhichIsA("ProximityPrompt")
                if p2 and p2.Enabled then
                    fireproximityprompt(p2, 1, true)
                end
            end
        end
    end)
end

local function walkTo(tp, id, spamE, keepActive, customSpeed)
    id = id or "default"
    _walkActive[id] = true
    local ch = lp.Character or lp.CharacterAdded:Wait()
    local hrp = ch:WaitForChild("HumanoidRootPart", 5)
    if not hrp then _walkActive[id] = nil return end
    
    local seat = ch:FindFirstChild("Humanoid") and ch.Humanoid.SeatPart
    local targetPart = hrp
    local isVehicle = false
    if seat and seat.Parent then
        targetPart = seat.Parent:IsA("Model") and seat.Parent.PrimaryPart or seat
        if not targetPart then targetPart = hrp else isVehicle = true end
    end
    
    local speed = 150
    if customSpeed then 
        speed = customSpeed 
    elseif Options.TweenSpeed then 
        speed = Options.TweenSpeed.Value 
    end
    
    local tc = CFrame.new(tp.X, tp.Y, tp.Z)
    while _walkActive[id] do
        if customSpeed then 
            speed = customSpeed 
        elseif Options.TweenSpeed then 
            speed = Options.TweenSpeed.Value 
        end
        if speed > 0 then
            local cp = targetPart.Position
            local dst = (cp - tp).Magnitude
            if dst < 1.5 then 
                if isVehicle then targetPart.Parent:PivotTo(tc) else hrp.CFrame = tc end
                break 
            end
            local dt = task.wait()
            dt = tonumber(dt) or 0.016
            local stp = speed * dt
            if stp >= dst then 
                if isVehicle then targetPart.Parent:PivotTo(tc) else hrp.CFrame = tc end
                if spamE then firePromptsNear(hrp.Position) end
                break
            else
                local dir = (tp - cp).Unit
                local nc = CFrame.new(cp + (dir * stp))
                if isVehicle then targetPart.Parent:PivotTo(nc) else hrp.CFrame = nc end
                if spamE then firePromptsNear(hrp.Position) end
            end
        else
            task.wait(0.1)
        end
    end
    
    local finished = _walkActive[id] == true
    if finished and not keepActive then _walkActive[id] = nil end
    return finished
end

local function stopWalk(id)
    id = id or "default"
    _walkActive[id] = nil
end

local PathfindingService = game:GetService("PathfindingService")
local function pathfindTo(targetPos, id, spamE, customSpeed)
    id = id or "default"
    _walkActive[id] = true
    local ch = lp.Character or lp.CharacterAdded:Wait()
    local hrp = ch:WaitForChild("HumanoidRootPart", 5)
    if not hrp then _walkActive[id] = nil return end
    
    local path = PathfindingService:CreatePath({
        AgentRadius = 2,
        AgentHeight = 5,
        AgentCanJump = true,
        AgentCanClimb = true,
        WaypointSpacing = 4,
        Costs = {
            Water = 100
        }
    })
    
    local success, err = pcall(function()
        path:ComputeAsync(hrp.Position, targetPos)
    end)
    
    if success and path.Status == Enum.PathStatus.Success then
        local waypoints = path:GetWaypoints()
        for i, waypoint in ipairs(waypoints) do
            if not _walkActive[id] then break end -- Check if cancelled
            local finished = walkTo(waypoint.Position, id, spamE, true, customSpeed)
            if not finished then break end
        end
    else
        -- Fallback to direct walk if pathfinding fails
        walkTo(targetPos, id, spamE, true, customSpeed)
    end
    
    local finished = _walkActive[id] == true
    if finished then _walkActive[id] = nil end
    return finished
end

-- =========================================================================
-- ANTICHEAT BYPASS
-- =========================================================================
task.spawn(function()
    local remotes = rs:WaitForChild("__remotes", 5)
    if remotes then
        local antiTp = remotes:FindFirstChild("AntiTp")
        if antiTp then
            antiTp:Destroy()
        end
        local antiFly = remotes:FindFirstChild("AntiFly")
        if antiFly then
            antiFly:Destroy()
        end
    end
end)

local noclipEnabled = false
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    if method == "Raycast" and noclipEnabled and not checkcaller() then
        -- Anti-noclip bypass: spoof raycast results to appear as if nothing was hit
        return nil
    end
    return oldNamecall(self, ...)
end)

local function hb()
    local ch = lp.Character
    local bp = lp:FindFirstChild("Backpack")
    if ch and ch:FindFirstChild("Briefcase") then return true end
    if bp and bp:FindFirstChild("Briefcase") then return true end
    return false
end

local function esp()
    local sellerName = getSelectedSellerName()
    local sp
    if sellerName == "Seller 2" then
        sp = {
            Vector3.new(6857.43, 17.34, 23.49), Vector3.new(6855.35, 17.34, 92.38),
            Vector3.new(5879.55, 17.34, 98.18), Vector3.new(4943.38, 17.34, 96.58),
            Vector3.new(4007.21, 17.34, 94.97), Vector3.new(3071.04, 17.34, 93.37),
            Vector3.new(2134.86, 17.34, 91.76), Vector3.new(1198.69, 17.34, 90.16),
            Vector3.new(262.51, 17.34, 88.56), Vector3.new(58.78, 17.34, 95.13),
            Vector3.new(59.62, 17.30, 401.90), Vector3.new(49.37, 52.60, 406.83),
            Vector3.new(52.36, 49.37, 430.99), Vector3.new(-81.70, 49.37, 431.71)
        }
    elseif sellerName == "Seller 1" then
        sp = {
            Vector3.new(6857.43, 17.34, 23.49), Vector3.new(6855.35, 17.34, 92.38),
            Vector3.new(5879.55, 17.34, 98.18), Vector3.new(4943.38, 17.34, 96.58),
            Vector3.new(4007.21, 17.34, 94.97), Vector3.new(3071.04, 17.34, 93.37),
            Vector3.new(2134.86, 17.34, 91.76), Vector3.new(1198.69, 17.34, 90.16),
            Vector3.new(262.51, 17.34, 88.56), Vector3.new(133.96, 17.34, 90.43),
            Vector3.new(132.42, 17.34, 223.90), Vector3.new(130.97, 17.36, 235.90),
            Vector3.new(131.01, 18.04, 261.44), Vector3.new(150.97, 17.81, 261.38)
        }
    elseif sellerName == "Seller 3" then
        sp = {
            Vector3.new(6857.43, 17.34, 23.49), Vector3.new(6855.35, 17.34, 92.38),
            Vector3.new(5879.55, 17.34, 98.18), Vector3.new(4943.38, 17.34, 96.58),
            Vector3.new(4007.21, 17.34, 94.97), Vector3.new(3071.04, 17.34, 93.37),
            Vector3.new(2134.86, 17.34, 91.76), Vector3.new(1198.69, 17.34, 90.16),
            Vector3.new(262.51, 17.34, 88.56), Vector3.new(-139.88, 17.34, 88.50),
            Vector3.new(-141.18, 17.30, 1151.30), Vector3.new(-208.29, 17.30, 1150.50),
            Vector3.new(-201.13, 17.30, 1243.99)
        }
    else
        sp = {
            Vector3.new(6857.43, 17.34, 23.49), Vector3.new(6855.35, 17.34, 92.38),
            Vector3.new(5879.55, 17.34, 98.18), Vector3.new(4943.38, 17.34, 96.58),
            Vector3.new(4007.21, 17.34, 94.97), Vector3.new(3071.04, 17.34, 93.37),
            Vector3.new(2134.86, 17.34, 91.76), Vector3.new(1198.69, 17.34, 90.16),
            Vector3.new(262.51, 17.34, 88.56), Vector3.new(260.52, 17.36, -44.73),
            Vector3.new(208.70, 17.36, -46.10)
        }
    end
    local ch = lp.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if not hrp then
        for _, pt in ipairs(sp) do
            if not run then return false end
            mv(pt)
        end
        return true
    end
    local cidx = 1
    local mdist = math.huge
    for i, pt in ipairs(sp) do
        local d = (hrp.Position - pt).Magnitude
        if d < mdist then mdist = d cidx = i end
    end
    for i = cidx, #sp do
        if not run then return false end
        mv(sp[i])
    end
    return true
end

local function elp()
    local sellerName = getSelectedSellerName()
    local lpth
    if sellerName == "Seller 2" then
        lpth = {
            Vector3.new(-81.70, 49.37, 431.71), Vector3.new(52.36, 49.37, 430.99),
            Vector3.new(49.37, 52.60, 406.83), Vector3.new(59.62, 17.30, 401.90),
            Vector3.new(58.78, 17.34, 95.13), Vector3.new(262.51, 17.34, 88.56),
            Vector3.new(1198.69, 17.34, 90.16), Vector3.new(2134.86, 17.34, 91.76),
            Vector3.new(3071.04, 17.34, 93.37), Vector3.new(4007.21, 17.34, 94.97),
            Vector3.new(4943.38, 17.34, 96.58), Vector3.new(5879.55, 17.34, 98.18),
            Vector3.new(6855.35, 17.34, 92.38), Vector3.new(6857.43, 17.34, 23.49),
            Vector3.new(6851.19, 17.53, -40.88), Vector3.new(6816.40, 17.56, -40.54),
            Vector3.new(6807.85, 17.56, -30.63)
        }
    elseif sellerName == "Seller 1" then
        lpth = {
            Vector3.new(150.97, 17.81, 261.38), Vector3.new(131.01, 18.04, 261.44),
            Vector3.new(130.97, 17.36, 235.90), Vector3.new(132.42, 17.34, 223.90),
            Vector3.new(133.96, 17.34, 90.43), Vector3.new(262.51, 17.34, 88.56),
            Vector3.new(1198.69, 17.34, 90.16), Vector3.new(2134.86, 17.34, 91.76),
            Vector3.new(3071.04, 17.34, 93.37), Vector3.new(4007.21, 17.34, 94.97),
            Vector3.new(4943.38, 17.34, 96.58), Vector3.new(5879.55, 17.34, 98.18),
            Vector3.new(6855.35, 17.34, 92.38), Vector3.new(6857.43, 17.34, 23.49),
            Vector3.new(6851.19, 17.53, -40.88), Vector3.new(6816.40, 17.56, -40.54),
            Vector3.new(6807.85, 17.56, -30.63)
        }
    elseif sellerName == "Seller 3" then
        lpth = {
            Vector3.new(-201.13, 17.30, 1243.99), Vector3.new(-208.29, 17.30, 1150.50),
            Vector3.new(-141.18, 17.30, 1151.30), Vector3.new(-139.88, 17.34, 88.50),
            Vector3.new(262.51, 17.34, 88.56), Vector3.new(1198.69, 17.34, 90.16),
            Vector3.new(2134.86, 17.34, 91.76), Vector3.new(3071.04, 17.34, 93.37),
            Vector3.new(4007.21, 17.34, 94.97), Vector3.new(4943.38, 17.34, 96.58),
            Vector3.new(5879.55, 17.34, 98.18), Vector3.new(6855.35, 17.34, 92.38),
            Vector3.new(6857.43, 17.34, 23.49), Vector3.new(6851.19, 17.53, -40.88),
            Vector3.new(6816.40, 17.56, -40.54), Vector3.new(6807.85, 17.56, -30.63)
        }
    else
        lpth = {
            Vector3.new(208.70, 17.36, -46.10), Vector3.new(260.52, 17.36, -44.73),
            Vector3.new(262.51, 17.34, 88.56), Vector3.new(1198.69, 17.34, 90.16),
            Vector3.new(2134.86, 17.34, 91.76), Vector3.new(3071.04, 17.34, 93.37),
            Vector3.new(4007.21, 17.34, 94.97), Vector3.new(4943.38, 17.34, 96.58),
            Vector3.new(5879.55, 17.34, 98.18), Vector3.new(6855.35, 17.34, 92.38),
            Vector3.new(6857.43, 17.34, 23.49), Vector3.new(6851.19, 17.53, -40.88),
            Vector3.new(6816.40, 17.56, -40.54), Vector3.new(6807.85, 17.56, -30.63)
        }
    end
    local ch = lp.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if not hrp then
        for _, pt in ipairs(lpth) do
            if not run then return false end
            mv(pt)
        end
        return true
    end
    local cidx = 1
    local mdist = math.huge
    for i, pt in ipairs(lpth) do
        local d = (hrp.Position - pt).Magnitude
        if d < mdist then mdist = d cidx = i end
    end
    for i = cidx, #lpth do
        if not run then return false end
        mv(lpth[i])
    end
    return true
end

local function bmi(inm, iprc, db)
    db = db or 0.2
    local maxCap = getMaxCapacity()
    local ccnt = ci(inm)
    local ned = maxCap - ccnt
    if ned <= 0 then return false end
    local cmon = gm()
    local pam = math.floor(cmon / iprc)
    local atb = math.min(ned, pam)
    if atb > 0 then
        for i = 1, atb do
            if not run then break end
            simE(2)
            task.wait(db)
        end
        return true
    end
    return false
end

local function resetTracker()
    trackStartTime = os.clock()
    elapsedTime = 0
    local val = gm()
    startMoney = val or 0
    currentMoney = startMoney
end

local function sf()
    if run then return end
    run = true
    resetTracker()
    Library:Notify({ Title = "AutoFarm", Content = "Enabled!", Duration = 2 })
    fth = task.spawn(function()
        while run do
            while run and hb() do
                Library:Notify({ Title = "AutoFarm", Content = "Briefcase detected. Following path to sell...", Duration = 2 })
                if not elp() then break end
                task.wait(1)
                if not run then break end
                equipItem("Briefcase")
                simE(2)
                task.wait(2)
                mv(Vector3.new(6816.40, 17.56, -40.54))
                if not run then break end
                mv(Vector3.new(6851.19, 17.53, -40.88))
                if not run then break end
                mv(Vector3.new(6857.43, 17.34, 23.49))
                if not run then break end
            end
            if not run then break end
            local tk, td = gso()
            local selectedCount = ci(td.ItemName)
            local totalItems = getTotalItems()
            local maxCap = getMaxCapacity()
            local sellerName = getSelectedSellerName()
            if (totalItems > 0 and selectedCount < totalItems) or (totalItems >= maxCap) then
                Library:Notify({ Title = "AutoFarm", Content = "Inventory full. Selling at " .. sellerName .. "...", Duration = 2 })
                if not esp() then break end
                task.wait(1)
                if not run then break end
                equipItem(td.ItemName)
                simE(2)
                task.wait(3)
            elseif totalItems < maxCap and selectedCount < maxCap and gm() >= td.Price then
                Library:Notify({ Title = "AutoFarm", Content = "Buying " .. td.ItemName .. " ("..selectedCount.."/"..maxCap..")...", Duration = 2 })
                local searchName = td.SearchName or td.ItemName
                local itemPos = getBuyablePosition(searchName)
                if itemPos then
                    mv(itemPos)
                else
                    mv(Vector3.new(6857.43, 17.34, 23.49))
                end
                if not run then break end
                task.wait(2)
                bmi(td.ItemName, td.Price, 0.2)
                if not run then break end
                mv(Vector3.new(6857.43, 17.34, 23.49))
                if not run then break end
            elseif selectedCount > 0 then
                Library:Notify({ Title = "AutoFarm", Content = "Selling " .. td.ItemName .. " at " .. sellerName .. "...", Duration = 2 })
                if not esp() then break end
                task.wait(1)
                if not run then break end
                equipItem(td.ItemName)
                simE(2)
                task.wait(3)
            else
                task.wait(2)
            end
        end
    end)
end

local function spf()
    run = false
    if fth then task.cancel(fth) fth = nil end
    Library:Notify({ Title = "AutoFarm", Content = "Disabled!", Duration = 2 })
end

FarmMainGroup:AddToggle("AutoFarm", {
    Text = "Start Auto Farm",
    Default = false,
    Callback = function(Value)
        if Value then sf() else spf() end
    end,
}):AddKeyPicker("AutoFarmKeybind", {
    Default = "F",
    SyncToggleState = true,
    Mode = "Toggle",
    Text = "Auto Farm",
    NoUI = false
})

local TrackerLabel = FarmTrackerGroup:AddLabel("Status: Waiting for Auto Farm to start...", true)

FarmTrackerGroup:AddButton({
    Text = "Reset Counter ($/h)",
    Func = function()
        if run then
            resetTracker()
            Library:Notify({ Title = "Tracker", Content = "Counter reset!", Duration = 2 })
        else
            Library:Notify({ Title = "Tracker", Content = "Start Auto Farm first!", Duration = 2 })
        end
    end,
})

task.spawn(function()
    while true do
        if run then
            local liveMoney = gm()
            if liveMoney ~= nil then
                if startMoney == nil then startMoney = liveMoney trackStartTime = os.clock() end
                currentMoney = liveMoney
                local diff = currentMoney - startMoney
                elapsedTime = math.max(1, os.clock() - (trackStartTime or os.clock()))
                local moneyPerHour = math.floor((diff / elapsedTime) * 3600)
                local hrs = math.floor(elapsedTime / 3600)
                local mins = math.floor((elapsedTime % 3600) / 60)
                local secs = math.floor(elapsedTime % 60)
                local timeStr = string.format("%02dh %02dm %02ds", hrs, mins, secs)
                local sign = diff >= 0 and "+" or ""
                local contentText = string.format(
                    "Status: Active\nCurrent Money: $%s\nGained / Lost: %s$%s\nElapsed Time: %s\nMoney / Hour Rate: $%s / hour",
                    tostring(currentMoney), sign, tostring(diff), timeStr, tostring(moneyPerHour)
                )
                TrackerLabel:SetText(contentText)
            end
        else
            if startMoney ~= nil then
                local diff = currentMoney - startMoney
                local duration = math.max(1, elapsedTime)
                local moneyPerHour = math.floor((diff / duration) * 3600)
                local hrs = math.floor(duration / 3600)
                local mins = math.floor((duration % 3600) / 60)
                local secs = math.floor(duration % 60)
                local timeStr = string.format("%02dh %02dm %02ds", hrs, mins, secs)
                local sign = diff >= 0 and "+" or ""
                local contentText = string.format(
                    "Status: Stopped (Start farm to track)\nCurrent Money: $%s\nGained / Lost: %s$%s\nElapsed Time: %s\nMoney / Hour Rate: $%s / hour",
                    tostring(currentMoney), sign, tostring(diff), timeStr, tostring(moneyPerHour)
                )
                TrackerLabel:SetText(contentText)
            else
                TrackerLabel:SetText("Status: Waiting for Auto Farm to start...")
            end
        end
        task.wait(1)
    end
end)

local truckMissions = {"CarParts", "FoodSupplies", "GymEquipment", "Cement", "Petrol", "LumberSupplies", "SupermarketGoods"}
local truckDestinations = {
    ["CarParts"] = Vector3.new(-163.7, 16.1, 453.9),
    ["FoodSupplies"] = Vector3.new(13.1, 16.1, 277.4),
    ["GymEquipment"] = Vector3.new(104.7, 16.1, 270.3),
    ["Cement"] = Vector3.new(-1300.1, 16.2, 604.8),
    ["Petrol"] = Vector3.new(-84.0, 16.1, -35.7),
    ["LumberSupplies"] = Vector3.new(-40.1, 16.2, -682.9),
    ["SupermarketGoods"] = Vector3.new(-237.8, 16.1, -3.7),
}
local truckMissionTimers = {
    ["CarParts"] = 120,
    ["FoodSupplies"] = 120,
    ["GymEquipment"] = 120,
    ["Cement"] = 120,
    ["Petrol"] = 120,
    ["LumberSupplies"] = 200,
    ["SupermarketGoods"] = 200,
}
local truckContrabandPoints = {
    Vector3.new(534.1, 16.2, -563.3), Vector3.new(549.5, 16.2, -563.3),
    Vector3.new(588.2, 16.2, -563.3), Vector3.new(605.3, 16.2, -563.3),
    Vector3.new(644.0, 16.2, -563.3), Vector3.new(659.5, 16.2, -563.3)
}

local boatMissions = {"DinghyRun", "FishingBoatRun", "GoFastRun"}
local boatDeliveryPoints = {
    Vector3.new(-886.3, 10.1, 1418.8), Vector3.new(-886.3, 10.1, 1470.5),
    Vector3.new(-920.4, 10.1, 1418.8), Vector3.new(-920.4, 10.1, 1470.5)
}
local boatMissionTimers = {
    ["DinghyRun"] = 300,
    ["FishingBoatRun"] = 260,
    ["GoFastRun"] = 200,
}

TruckFarmGroup:AddDropdown("SelectedTruckMission", {
    Values = truckMissions,
    Default = 1,
    Multi = false,
    Text = "Select Mission",
})

TruckFarmGroup:AddSlider("TruckContraband", {
    Text = "Contraband %",
    Default = 0,
    Min = 0,
    Max = 100,
    Rounding = 0,
})

local runTruck = false
local function startTruckFarm()
    if runTruck then return end
    runTruck = true
    Library:Notify({ Title = "Truck Farm", Content = "Enabled!", Duration = 2 })
    task.spawn(function()
        local ts = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("TruckService")
        if not ts then return end
        while runTruck do
            local missionId = Options.SelectedTruckMission.Value
            local contraband = Options.TruckContraband.Value or 0
            
            local tNpc = ws:FindFirstChild("NPC") and ws.NPC:FindFirstChild("TruckerNPC")
            local tSpeed = Options.TruckFarmSpeed and Options.TruckFarmSpeed.Value or 58
            if tNpc then
                local tPart = tNpc:FindFirstChildWhichIsA("BasePart", true)
                if tPart then 
                    pathfindTo(tPart.Position, "truck", true, tSpeed) 
                    task.wait(0.5)
                    simE(2)
                end
            else
                pathfindTo(Vector3.new(353, 17, 308), "truck", true, tSpeed)
                task.wait(0.5)
                simE(2)
            end
            
            if not runTruck then break end
            
            local missionStartTime = tick()
            local startRemote = ts:FindFirstChild("StartMission")
            if startRemote then pcall(function() startRemote:InvokeServer(missionId, contraband) end) end
            task.wait(3)
            if not runTruck then break end
            
            local requiredTime = truckMissionTimers[missionId] or 120
            
            -- Wait at the NPC (safe ground spot) until time expires
            while runTruck and (tick() - missionStartTime < requiredTime) do
                task.wait(1)
            end
            if not runTruck then break end
            if not runTruck then break end
            
            local tdp = ws:FindFirstChild("TruckDeliveryPoints")
            if tdp and #tdp:GetChildren() > 0 then
                for _, delPoint in ipairs(tdp:GetChildren()) do
                    if not runTruck then break end
                    local region = delPoint:FindFirstChild("Region")
                    if region then
                        pathfindTo(region.Position, "truck", true, tSpeed)
                        task.wait(0.5)
                        simE(2)
                    end
                end
            else
                local dest = truckDestinations[missionId]
                if dest then
                    pathfindTo(dest, "truck", true, tSpeed)
                    task.wait(0.5)
                    simE(2)
                end
            end
            
            if not runTruck then break end
            if contraband > 0 then
                task.wait(2)
                local tdp2 = ws:FindFirstChild("TruckDeliveryPoints")
                if tdp2 and #tdp2:GetChildren() > 0 then
                    for _, cPoint in ipairs(tdp2:GetChildren()) do
                        if not runTruck then break end
                        local cRegion = cPoint:FindFirstChild("Region")
                        if cRegion then
                            pathfindTo(cRegion.Position, "truck_contra", true, tSpeed)
                            task.wait(0.5)
                            simE(2)
                        end
                    end
                else
                    for _, dest in ipairs(truckContrabandPoints) do
                        if not runTruck then break end
                        pathfindTo(dest, "truck_contra", true, tSpeed)
                        task.wait(0.5)
                        simE(2)
                    end
                end
            end
            task.wait(3)
        end
    end)
end

TruckFarmGroup:AddToggle("TruckAutoFarm", {
    Text = "Start Truck Farm",
    Default = false,
    Callback = function(Value)
        if Value then startTruckFarm() else runTruck = false; Library:Notify({ Title = "Truck Farm", Content = "Disabled!", Duration = 2 }) end
    end,
})

TruckFarmGroup:AddSlider("TruckFarmSpeed", {
    Text = "Truck Farm Speed",
    Default = 58,
    Min = 10,
    Max = 300,
    Rounding = 0,
})

BoatFarmGroup:AddDropdown("SelectedBoatMission", {
    Values = boatMissions,
    Default = 1,
    Multi = false,
    Text = "Select Mission",
})

local runBoat = false
local function startBoatFarm()
    if runBoat then return end
    runBoat = true
    Library:Notify({ Title = "Boat Farm", Content = "Enabled!", Duration = 2 })
    task.spawn(function()
        local bs = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("BoatMissionService")
        if not bs then return end
        while runBoat do
            local missionId = Options.SelectedBoatMission.Value
            
            local bNpc = ws:FindFirstChild("NPC") and ws.NPC:FindFirstChild("BoatNPC")
            local bSpeed = Options.BoatFarmSpeed and Options.BoatFarmSpeed.Value or 58
            if bNpc then
                local bPart = bNpc:FindFirstChildWhichIsA("BasePart", true)
                if bPart then 
                    pathfindTo(bPart.Position, "boat", true, bSpeed)
                    task.wait(0.5)
                    simE(2)
                end
            end
            
            local missionStartTime = tick()
            local startRemote = bs:FindFirstChild("StartMission")
            if startRemote then pcall(function() startRemote:InvokeServer(missionId) end) end
            task.wait(3)
            if not runBoat then break end
            
            local requiredTime = boatMissionTimers[missionId] or 300
            
            -- Wait at the NPC (safe ground spot) until time expires
            while runBoat and (tick() - missionStartTime < requiredTime) do
                task.wait(1)
            end
            if not runBoat then break end
            
            local bdp = ws:FindFirstChild("BoatDeliveryPoints")
            if bdp and #bdp:GetChildren() > 0 then
                for _, delPoint in ipairs(bdp:GetChildren()) do
                    if not runBoat then break end
                    local region = delPoint:FindFirstChild("Region")
                    if region then
                        pathfindTo(region.Position, "boat", true, bSpeed)
                        task.wait(0.5)
                        simE(2)
                    end
                end
            else
                for _, dest in ipairs(boatDeliveryPoints) do
                    if not runBoat then break end
                    pathfindTo(dest, "boat", true, bSpeed)
                    task.wait(0.5)
                    simE(2)
                end
            end
            task.wait(3)
        end
    end)
end

BoatFarmGroup:AddToggle("BoatAutoFarm", {
    Text = "Start Boat Farm",
    Default = false,
    Callback = function(Value)
        if Value then startBoatFarm() else runBoat = false; Library:Notify({ Title = "Boat Farm", Content = "Disabled!", Duration = 2 }) end
    end,
})

BoatFarmGroup:AddSlider("BoatFarmSpeed", {
    Text = "Boat Farm Speed",
    Default = 58,
    Min = 10,
    Max = 300,
    Rounding = 0,
})

-- Jobs & Environment Logic
local runBoxJob = false
JobsFarmGroup:AddToggle("AutoBoxJob", {
    Text = "Auto Box Job",
    Default = false,
    Callback = function(Value)
        runBoxJob = Value
        if Value then
            task.spawn(function()
                local bs = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("BoxJobService")
                if not bs then return end
                while runBoxJob do
                    local jSpeed = Options.BoxJobSpeed and Options.BoxJobSpeed.Value or 58
                    local fetchPromptPart = ws:FindFirstChild("BoxJob", true)
                    if fetchPromptPart and fetchPromptPart:FindFirstChild("FetchPromptPart", true) then
                        local fetchPart = fetchPromptPart:FindFirstChild("FetchPromptPart", true)
                        pathfindTo(fetchPart.Position, "box", true, jSpeed)
                        task.wait(0.5)
                        simE(2)
                        pcall(function() bs:FindFirstChild("FetchBox"):FireServer(fetchPart) end)
                    end
                    task.wait(1)
                    if not runBoxJob then break end
                    
                    local deliverPromptPart = ws:FindFirstChild("BoxJob", true)
                    if deliverPromptPart and deliverPromptPart:FindFirstChild("DeliverPromptPart", true) then
                        local deliverPart = deliverPromptPart:FindFirstChild("DeliverPromptPart", true)
                        pathfindTo(deliverPart.Position, "box", true, jSpeed)
                        task.wait(0.5)
                        simE(2)
                        pcall(function() bs:FindFirstChild("DeliverBox"):FireServer(deliverPart) end)
                    end
                    task.wait(2)
                end
            end)
        end
    end,
})

JobsFarmGroup:AddSlider("BoxJobSpeed", {
    Text = "Box Job Speed",
    Default = 58,
    Min = 10,
    Max = 300,
    Rounding = 0,
})

local runTacoClean = false
JobsFarmGroup:AddToggle("AutoTacoClean", {
    Text = "Auto Taco Clean",
    Default = false,
    Callback = function(Value)
        runTacoClean = Value
        if Value then
            task.spawn(function()
                local ts = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("TacoHellService")
                if not ts then return end
                while runTacoClean do
                    local tSpeed = Options.TacoCleanSpeed and Options.TacoCleanSpeed.Value or 58
                    local puddles = ws:FindFirstChild("TacoHellPuddles")
                    if puddles then
                        for _, puddle in ipairs(puddles:GetChildren()) do
                            if not runTacoClean then break end
                            local pPart = puddle:FindFirstChildWhichIsA("BasePart", true) or puddle
                            if pPart and pPart:IsA("BasePart") then
                                pathfindTo(pPart.Position, "taco", true, tSpeed)
                                task.wait(0.5)
                                simE(2)
                                pcall(function() ts:FindFirstChild("StartCleanPuddle"):FireServer(puddle) end)
                            end
                            task.wait(1)
                        end
                    end
                    task.wait(2)
                end
            end)
        end
    end,
})

JobsFarmGroup:AddSlider("TacoCleanSpeed", {
    Text = "Taco Clean Speed",
    Default = 58,
    Min = 10,
    Max = 300,
    Rounding = 0,
})

local runCollectOrbs = false
JobsFarmGroup:AddToggle("AutoCollectOrbs", {
    Text = "Auto Collect Cash Orbs",
    Default = false,
    Callback = function(Value)
        runCollectOrbs = Value
        if Value then
            task.spawn(function()
                local cs = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("CollectiblesService")
                if not cs then return end
                while runCollectOrbs do
                    local oSpeed = Options.CollectOrbsSpeed and Options.CollectOrbsSpeed.Value or 58
                    local colFolder = ws:FindFirstChild("Collectibles")
                    if colFolder then
                        for _, orb in ipairs(colFolder:GetChildren()) do
                            if not runCollectOrbs then break end
                            local orbPart = orb:FindFirstChildWhichIsA("BasePart", true) or orb
                            if orbPart and orbPart:IsA("BasePart") then
                                pathfindTo(orbPart.Position, "orbs", true, oSpeed)
                                task.wait(0.5)
                                simE(2)
                                pcall(function() cs:FindFirstChild("Collect"):FireServer(orb) end)
                            end
                        end
                    end
                    task.wait(2)
                end
            end)
        end
    end,
})

JobsFarmGroup:AddSlider("CollectOrbsSpeed", {
    Text = "Collect Orbs Speed",
    Default = 58,
    Min = 10,
    Max = 300,
    Rounding = 0,
})

-- Money Printers Logic
local runPrinterCash = false
PrintersGroup:AddToggle("AutoPrinterCash", {
    Text = "Auto Printer Cash (Nearby)",
    Default = false,
    Callback = function(Value)
        runPrinterCash = Value
        if Value then
            task.spawn(function()
                local ms = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("MoneyPrinterService")
                if not ms then return end
                local cs = game:GetService("CollectionService")
                while runPrinterCash do
                    local printers = cs:GetTagged("MoneyPrinter")
                    local myPos = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") and lp.Character.HumanoidRootPart.Position
                    if myPos then
                        for _, printer in ipairs(printers) do
                            if not runPrinterCash then break end
                            local pPart = printer:FindFirstChildWhichIsA("BasePart", true) or printer
                            if pPart and pPart:IsA("BasePart") then
                                local dist = (pPart.Position - myPos).Magnitude
                                if dist < 500 then
                                    local pcSpeed = Options.PrinterCashSpeed and Options.PrinterCashSpeed.Value or 58
                                    pathfindTo(pPart.Position, "printer_cash", true, pcSpeed)
                                    task.wait(0.5)
                                    simE(2)
                                    pcall(function() ms:FindFirstChild("PickupMoneyPrinter"):InvokeServer(printer) end)
                                end
                            end
                        end
                    end
                    task.wait(2)
                end
            end)
        end
    end,
})

PrintersGroup:AddSlider("PrinterCashSpeed", {
    Text = "Printer Cash Speed",
    Default = 58,
    Min = 10,
    Max = 300,
    Rounding = 0,
})

local runBuyPrinters = false
PrintersGroup:AddToggle("AutoBuyPrinters", {
    Text = "Auto Buy Money Printer Farm",
    Default = false,
    Callback = function(Value)
        runBuyPrinters = Value
        if Value then
            task.spawn(function()
                local wbis = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("WorldBuyableItemService")
                if not wbis then return end
                while runBuyPrinters do
                    local printerItem = ws:FindFirstChild("WorldBuyableItems") and ws.WorldBuyableItems:FindFirstChild("Money Printer")
                    if printerItem then
                        local iPart = printerItem:FindFirstChildWhichIsA("BasePart", true) or printerItem
                        if iPart then
                            local bpSpeed = Options.BuyPrintersSpeed and Options.BuyPrintersSpeed.Value or 58
                            pathfindTo(iPart.Position, "buy_printer", true, bpSpeed)
                            task.wait(0.5)
                            simE(2)
                        end
                    end
                    pcall(function() wbis:FindFirstChild("PurchaseWorldBuyableItem"):FireServer("Money Printer") end)
                    task.wait(5)
                end
            end)
        end
    end,
})

PrintersGroup:AddSlider("BuyPrintersSpeed", {
    Text = "Buy Printers Speed",
    Default = 58,
    Min = 10,
    Max = 300,
    Rounding = 0,
})

-- High-Value Goods Logic
local function createDedicatedSmuggleFarm(toggleName, itemName, price, maxCap)
    local runToggle = false
    HighValueGroup:AddToggle(toggleName, {
        Text = toggleName,
        Default = false,
        Callback = function(Value)
            runToggle = Value
            if Value then
                task.spawn(function()
                    while runToggle do
                        local sSpeed = Options[toggleName .. "Speed"] and Options[toggleName .. "Speed"].Value or 58
                        local selectedCount = ci(itemName)
                        if selectedCount < maxCap and gm() >= price then
                            local itemInst = ws:FindFirstChild("WorldBuyableItems") and ws.WorldBuyableItems:FindFirstChild(itemName)
                            if itemInst then
                                local iPart = itemInst:FindFirstChildWhichIsA("BasePart", true) or itemInst
                                pathfindTo(iPart.Position, "smuggle", true, sSpeed)
                                task.wait(0.5)
                                bmi(itemName, price, 0.2)
                            else
                                task.wait(2)
                            end
                        elseif selectedCount > 0 then
                            local tNpc = ws:FindFirstChild("NPC") and ws.NPC:FindFirstChild("Seller2")
                            if tNpc then
                                local tPart = tNpc:FindFirstChildWhichIsA("BasePart", true)
                                if tPart then 
                                    pathfindTo(tPart.Position, "smuggle_sell", true, sSpeed) 
                                    task.wait(0.5)
                                    simE(2)
                                    task.wait(3)
                                end
                            end
                        else
                            task.wait(2)
                        end
                    end
                end)
            end
        end,
    })
    
    HighValueGroup:AddSlider(toggleName .. "Speed", {
        Text = toggleName .. " Speed",
        Default = 58,
        Min = 10,
        Max = 300,
        Rounding = 0,
    })
end

createDedicatedSmuggleFarm("Rings Farm", "Fake Diamond Ring", 1000, 5)
createDedicatedSmuggleFarm("Auto Monalis", "Mona Lisa", 3750, 5)
createDedicatedSmuggleFarm("El Diablo Box", "El Diablo Box", 2500, 5)

-- ============================================
-- AUTO ROBBERY FEATURES
-- ============================================
local runBankRob = false
TacticalRobberyGroup:AddToggle("AutoRobBank", {
    Text = "Auto Rob Bank",
    Default = false,
    Callback = function(Value)
        runBankRob = Value
        if Value then
            task.spawn(function()
                local bankRemotes = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("BankRobbery")
                if not bankRemotes then Library:Notify({ Title = "Bank", Content = "Remotes not found!", Duration = 3 }) return end
                Library:Notify({ Title = "Bank Rob", Content = "Starting...", Duration = 2 })
                local bSpeed = Options.AutoRobBankSpeed and Options.AutoRobBankSpeed.Value or 58
                while runBankRob do
                    pathfindTo(Vector3.new(-277.8, -0.97, -297.4), "bank_rob", true, bSpeed)
                    task.wait(1)
                    if not runBankRob then break end
                    
                    local trolleys = {}
                    local bankFolder = ws:FindFirstChild("Bank")
                    if bankFolder then
                        for _, desc in ipairs(bankFolder:GetDescendants()) do
                            if desc.Name:lower():find("trolley") and desc:IsA("Model") then
                                table.insert(trolleys, desc)
                            end
                        end
                    end
                    
                    for _, trolley in ipairs(trolleys) do
                        if not runBankRob then break end
                        local tPart = trolley:FindFirstChildWhichIsA("BasePart", true)
                        if tPart then
                            pathfindTo(tPart.Position, "bank_rob", true, bSpeed)
                            task.wait(0.5)
                            simE(2)
                            pcall(function() bankRemotes:FindFirstChild("StartRobTrolley"):InvokeServer(trolley) end)
                            task.wait(1)
                            pcall(function() bankRemotes:FindFirstChild("BeginRobTrolley"):InvokeServer(trolley) end)
                            task.wait(3)
                            pcall(function() bankRemotes:FindFirstChild("GrabTrolleyCash"):InvokeServer(trolley) end)
                        end
                        task.wait(2)
                    end
                    task.wait(5)
                end
            end)
        end
    end,
})

TacticalRobberyGroup:AddSlider("AutoRobBankSpeed", {
    Text = "Auto Rob Bank Speed",
    Default = 58,
    Min = 10,
    Max = 300,
    Rounding = 0,
})

local runJewelRob = false
TacticalRobberyGroup:AddToggle("AutoRobJewellery", {
    Text = "Auto Rob Jewellery",
    Default = false,
    Callback = function(Value)
        runJewelRob = Value
        if Value then
            task.spawn(function()
                local jewRemotes = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("JewelleryStoreService")
                if not jewRemotes then Library:Notify({ Title = "Jewellery", Content = "Remotes not found!", Duration = 3 }) return end
                Library:Notify({ Title = "Jewellery Rob", Content = "Starting...", Duration = 2 })
                local jSpeed = Options.AutoRobJewelSpeed and Options.AutoRobJewelSpeed.Value or 58
                while runJewelRob do
                    pathfindTo(Vector3.new(-58.9, 21.37, 923.2), "jewel_rob", true, jSpeed)
                    task.wait(1)
                    if not runJewelRob then break end
                    
                    local cabinets = {}
                    local jewStore = ws:FindFirstChild("JewelleryStore")
                    if jewStore then
                        for _, desc in ipairs(jewStore:GetDescendants()) do
                            if desc.Name:lower():find("cabinet") and desc:IsA("Model") then
                                table.insert(cabinets, desc)
                            end
                        end
                    end
                    
                    for _, cabinet in ipairs(cabinets) do
                        if not runJewelRob then break end
                        local cPart = cabinet:FindFirstChildWhichIsA("BasePart", true)
                        if cPart then
                            pathfindTo(cPart.Position, "jewel_rob", true, jSpeed)
                            task.wait(0.5)
                            simE(2)
                            pcall(function() jewRemotes:FindFirstChild("ReserveCabinet"):InvokeServer(cabinet) end)
                            task.wait(0.5)
                            pcall(function() jewRemotes:FindFirstChild("BeginCabinet"):InvokeServer(cabinet) end)
                            for i = 1, 10 do
                                pcall(function() jewRemotes:FindFirstChild("HitCabinet"):InvokeServer(cabinet) end)
                                task.wait(0.3)
                            end
                            pcall(function() jewRemotes:FindFirstChild("GrabItem"):InvokeServer(cabinet) end)
                        end
                        task.wait(1)
                    end
                    task.wait(5)
                end
            end)
        end
    end,
})

TacticalRobberyGroup:AddSlider("AutoRobJewelSpeed", {
    Text = "Auto Rob Jewel Speed",
    Default = 58,
    Min = 10,
    Max = 300,
    Rounding = 0,
})

TacticalRobberyGroup:AddButton({
    Text = "Rob Bank (Once)",
    Func = function()
        local bankRemotes = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("BankRobbery")
        if not bankRemotes then return end
        pathfindTo(Vector3.new(-277.8, -0.97, -297.4), "bank_rob_once", true)
        task.wait(1)
        simE(2)
        Library:Notify({ Title = "Bank", Content = "Attempting single rob...", Duration = 2 })
    end,
})

-- ============================================
-- VEHICLE FEATURES
-- ============================================
TacticalVehicleGroup:AddButton({
    Text = "Spawn Vehicle (Nearest)",
    Func = function()
        local vsService = rs:FindFirstChild("__remotes") and rs.__remotes:FindFirstChild("VehicleSpawnerService")
        if not vsService then return end
        local spawners = ws:FindFirstChild("VehicleSpawners")
        if spawners then
            local closest = nil
            local closestDist = math.huge
            local myPos = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") and lp.Character.HumanoidRootPart.Position
            if myPos then
                for _, spawner in ipairs(spawners:GetChildren()) do
                    if spawner.Name == "VehicleSpawner" then
                        local sPart = spawner:FindFirstChildWhichIsA("BasePart", true)
                        if sPart then
                            local dist = (sPart.Position - myPos).Magnitude
                            if dist < closestDist then
                                closestDist = dist
                                closest = spawner
                            end
                        end
                    end
                end
                if closest then
                    local sPart = closest:FindFirstChildWhichIsA("BasePart", true)
                    if sPart then
                        pathfindTo(sPart.Position, "vehicle")
                        task.wait(0.5)
                        simE(2)
                    end
                    Library:Notify({ Title = "Vehicle", Content = "Moving to nearest spawner!", Duration = 2 })
                end
            end
        end
    end,
})

TacticalVehicleGroup:AddButton({
    Text = "Spawn Boat (Nearest)",
    Func = function()
        local spawners = ws:FindFirstChild("VehicleSpawners")
        if spawners then
            local myPos = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") and lp.Character.HumanoidRootPart.Position
            if myPos then
                for _, spawner in ipairs(spawners:GetChildren()) do
                    if spawner.Name == "BoatSpawner" then
                        local sPart = spawner:FindFirstChildWhichIsA("BasePart", true)
                        if sPart then
                            pathfindTo(sPart.Position, "vehicle")
                            task.wait(0.5)
                            simE(2)
                            Library:Notify({ Title = "Boat", Content = "Moving to boat spawner!", Duration = 2 })
                        end
                        break
                    end
                end
            end
        end
    end,
})

TacticalVehicleGroup:AddButton({
    Text = "Delete All Vehicles",
    Func = function()
        local vehicles = ws:FindFirstChild("Vehicles")
        if vehicles then
            for _, v in ipairs(vehicles:GetChildren()) do
                pcall(function() v:Destroy() end)
            end
            Library:Notify({ Title = "Vehicles", Content = "Cleared all vehicles!", Duration = 2 })
        end
    end,
})

TacticalVehicleGroup:AddButton({
    Text = "TP to My Vehicle",
    Func = function()
        local vehicles = ws:FindFirstChild("Vehicles")
        if vehicles then
            for _, v in ipairs(vehicles:GetChildren()) do
                if v:FindFirstChild("OwnerUserId") and v.OwnerUserId.Value == lp.UserId then
                    local seat = v:FindFirstChildWhichIsA("VehicleSeat", true) or v:FindFirstChildWhichIsA("Seat", true)
                    local vPart = seat or v:FindFirstChildWhichIsA("BasePart", true)
                    if vPart then
                        walkTo(vPart.Position)
                        Library:Notify({ Title = "Vehicle", Content = "Teleported to your vehicle!", Duration = 2 })
                    end
                    break
                end
            end
        end
    end,
})

-- ============================================
-- PLAYER FEATURES
-- ============================================
PlayerFeaturesGroup:AddSlider("WalkSpeedSlider", {
    Text = "WalkSpeed",
    Default = 16,
    Min = 0,
    Max = 200,
    Rounding = 0,
    Callback = function(Value)
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.WalkSpeed = Value
        end
    end,
})

-- AntiWalkSpeed bypass
local MovementController
pcall(function()
    MovementController = require(rs.ClientModules:FindFirstChild("MovementController"))
end)

local oldIndex
oldIndex = hookmetamethod(game, "__index", function(self, key)
    if not checkcaller() and self:IsA("Humanoid") and key == "WalkSpeed" then
        if MovementController and MovementController.GetWalkSpeed then
            return MovementController:GetWalkSpeed()
        end
        return 16
    end
    return oldIndex(self, key)
end)

PlayerFeaturesGroup:AddSlider("JumpPowerSlider", {
    Text = "JumpPower",
    Default = 50,
    Min = 0,
    Max = 500,
    Rounding = 0,
    Callback = function(Value)
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.JumpPower = Value
        end
    end,
})

-- noclipEnabled is declared at the top for AntiCheat bypass
PlayerFeaturesGroup:AddToggle("NoclipToggle", {
    Text = "Noclip",
    Default = false,
    Callback = function(Value)
        noclipEnabled = Value
        if Value then
            task.spawn(function()
                while noclipEnabled do
                    if lp.Character then
                        for _, part in ipairs(lp.Character:GetDescendants()) do
                            if part:IsA("BasePart") then
                                part.CanCollide = false
                            end
                        end
                    end
                    task.wait(0.1)
                end
            end)
        end
    end,
})

local infJumpEnabled = false
PlayerFeaturesGroup:AddToggle("InfiniteJump", {
    Text = "Infinite Jump",
    Default = false,
    Callback = function(Value)
        infJumpEnabled = Value
    end,
})

game:GetService("UserInputService").JumpRequest:Connect(function()
    if infJumpEnabled and lp.Character and lp.Character:FindFirstChild("Humanoid") then
        lp.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

local flyEnabled = false
local flySpeed = 50
PlayerFeaturesGroup:AddToggle("FlyToggle", {
    Text = "Fly",
    Default = false,
    Callback = function(Value)
        flyEnabled = Value
        if Value then
            task.spawn(function()
                local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local bp = Instance.new("BodyVelocity")
                bp.Name = "FishyFly"
                bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bp.Velocity = Vector3.new(0, 0, 0)
                bp.Parent = hrp
                local bg = Instance.new("BodyGyro")
                bg.Name = "FishyFlyGyro"
                bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                bg.P = 9e4
                bg.Parent = hrp
                local cam = ws.CurrentCamera
                while flyEnabled do
                    hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                    if not hrp then break end
                    bp = hrp:FindFirstChild("FishyFly")
                    bg = hrp:FindFirstChild("FishyFlyGyro")
                    if not bp or not bg then break end
                    local dir = Vector3.new(0, 0, 0)
                    local uis = game:GetService("UserInputService")
                    if uis:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
                    if uis:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
                    if uis:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
                    if uis:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
                    if uis:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
                    if uis:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0, 1, 0) end
                    bp.Velocity = dir.Magnitude > 0 and dir.Unit * flySpeed or Vector3.new(0, 0, 0)
                    bg.CFrame = cam.CFrame
                    game:GetService("RunService").RenderStepped:Wait()
                end
                -- Cleanup
                if hrp then
                    local oldBp = hrp:FindFirstChild("FishyFly")
                    local oldBg = hrp:FindFirstChild("FishyFlyGyro")
                    if oldBp then oldBp:Destroy() end
                    if oldBg then oldBg:Destroy() end
                end
            end)
        else
            local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local oldBp = hrp:FindFirstChild("FishyFly")
                local oldBg = hrp:FindFirstChild("FishyFlyGyro")
                if oldBp then oldBp:Destroy() end
                if oldBg then oldBg:Destroy() end
            end
        end
    end,
})

PlayerFeaturesGroup:AddSlider("FlySpeedSlider", {
    Text = "Fly Speed",
    Default = 50,
    Min = 10,
    Max = 500,
    Rounding = 0,
    Callback = function(Value)
        flySpeed = Value
    end,
})

PlayerFeaturesGroup:AddButton({
    Text = "Reset Character",
    Func = function()
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.Health = 0
        end
    end,
})

PlayerFeaturesGroup:AddButton({
    Text = "Rejoin Server",
    Func = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, lp)
    end,
})

-- ============================================
-- TROLL FEATURES
-- ============================================
TrollGroup:AddDropdown("TrollTarget", {
    Values = getPlayerNames(),
    Default = 1,
    Multi = false,
    Text = "Troll Target",
})

TrollGroup:AddButton({
    Text = "Refresh Targets",
    Func = function()
        Options.TrollTarget:SetValues(getPlayerNames())
        Library:Notify({ Title = "Troll", Content = "Targets refreshed!", Duration = 2 })
    end,
})

local flingEnabled = false
TrollGroup:AddToggle("FlingPlayer", {
    Text = "Fling Target",
    Default = false,
    Callback = function(Value)
        flingEnabled = Value
        if Value then
            task.spawn(function()
                while flingEnabled do
                    local targetName = Options.TrollTarget.Value
                    if targetName then
                        local target = pls:FindFirstChild(targetName)
                        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                            local myHrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                            if myHrp then
                                myHrp.CFrame = target.Character.HumanoidRootPart.CFrame
                                myHrp.Velocity = Vector3.new(math.random(-500, 500), 500, math.random(-500, 500))
                                myHrp.RotVelocity = Vector3.new(math.random(-100, 100), math.random(-100, 100), math.random(-100, 100))
                            end
                        end
                    end
                    task.wait(0.1)
                end
            end)
        end
    end,
})

local orbitEnabled = false
TrollGroup:AddToggle("OrbitPlayer", {
    Text = "Orbit Target",
    Default = false,
    Callback = function(Value)
        orbitEnabled = Value
        if Value then
            task.spawn(function()
                local angle = 0
                while orbitEnabled do
                    local targetName = Options.TrollTarget.Value
                    if targetName then
                        local target = pls:FindFirstChild(targetName)
                        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                            local myHrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                            if myHrp then
                                local targetPos = target.Character.HumanoidRootPart.Position
                                angle = angle + 5
                                local offset = Vector3.new(math.cos(math.rad(angle)) * 10, 0, math.sin(math.rad(angle)) * 10)
                                myHrp.CFrame = CFrame.new(targetPos + offset, targetPos)
                            end
                        end
                    end
                    task.wait(0.03)
                end
            end)
        end
    end,
})

local attachEnabled = false
TrollGroup:AddToggle("AttachToPlayer", {
    Text = "Attach to Target",
    Default = false,
    Callback = function(Value)
        attachEnabled = Value
        if Value then
            task.spawn(function()
                while attachEnabled do
                    local targetName = Options.TrollTarget.Value
                    if targetName then
                        local target = pls:FindFirstChild(targetName)
                        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                            local myHrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                            if myHrp then
                                myHrp.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 3, 0)
                            end
                        end
                    end
                    task.wait(0.05)
                end
            end)
        end
    end,
})

TrollGroup:AddButton({
    Text = "TP Behind Target",
    Func = function()
        local targetName = Options.TrollTarget.Value
        if targetName then
            local target = pls:FindFirstChild(targetName)
            if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                local myHrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                if myHrp then
                    myHrp.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -5)
                    Library:Notify({ Title = "Troll", Content = "Teleported behind " .. targetName, Duration = 2 })
                end
            end
        end
    end,
})

TrollGroup:AddButton({
    Text = "Spectate Target",
    Func = function()
        local targetName = Options.TrollTarget.Value
        if targetName then
            local target = pls:FindFirstChild(targetName)
            if target and target.Character and target.Character:FindFirstChild("Humanoid") then
                ws.CurrentCamera.CameraSubject = target.Character.Humanoid
                Library:Notify({ Title = "Spectate", Content = "Now spectating " .. targetName, Duration = 2 })
            end
        end
    end,
})

TrollGroup:AddButton({
    Text = "Unspectate",
    Func = function()
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            ws.CurrentCamera.CameraSubject = lp.Character.Humanoid
            Library:Notify({ Title = "Spectate", Content = "Back to you!", Duration = 2 })
        end
    end,
})

TrollGroup:AddButton({
    Text = "Copy Target Position",
    Func = function()
        local targetName = Options.TrollTarget.Value
        if targetName then
            local target = pls:FindFirstChild(targetName)
            if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                local pos = target.Character.HumanoidRootPart.Position
                local str = string.format("%.1f, %.1f, %.1f", pos.X, pos.Y, pos.Z)
                if setclipboard then setclipboard(str) end
                Library:Notify({ Title = "Copied", Content = str, Duration = 3 })
            end
        end
    end,
})
CombatAimbotGroup:AddToggle("AimbotEnabled", { Text = "Enable Aimbot", Default = false })
CombatAimbotGroup:AddDropdown("AimbotHitbox", {
    Values = {"Head", "Torso", "HumanoidRootPart"},
    Default = 1,
    Multi = false,
    Text = "Aimbot Hitbox",
})
CombatAimbotGroup:AddSlider("AimbotFOV", { Text = "Aimbot FOV", Default = 90, Min = 10, Max = 360, Rounding = 0 })
CombatAimbotGroup:AddSlider("AimbotSmoothing", { Text = "Aimbot Smoothing", Default = 0.3, Min = 0.01, Max = 1, Rounding = 2 })
CombatAimbotGroup:AddToggle("AimbotVisibilityCheck", { Text = "Visibility Check", Default = true })
CombatAimbotGroup:AddToggle("ShowFOVCircle", { Text = "Show FOV Circle", Default = true })
local TargetLabel = CombatAimbotGroup:AddLabel("Target: None", true)

CombatAimbotGroup:AddLabel("Switch Target Bind"):AddKeyPicker("TargetSwitchKey", { Default = "Tab", NoUI = true, Text = "Switch Target" })

CombatESPGroup:AddToggle("ESPEnabled", { Text = "Enable Name & HP ESP", Default = false })
CombatESPGroup:AddToggle("BoxESPEnabled", { Text = "Enable Box ESP", Default = false })

-- TACTICAL TAB START --
TacticalFiltersGroup:AddToggle("Tactical_CiviliansOnly", { Text = "Target Civilians Only", Default = true })
TacticalFiltersGroup:AddToggle("Tactical_BoatSmugglers", { Text = "Filter: Boat Smugglers", Default = false })
TacticalFiltersGroup:AddToggle("Tactical_AptSuspects", { Text = "Filter: Apartment Suspects", Default = false })

TacticalActionsGroup:AddDropdown("Tactical_SuspectDropdown", {
    Values = {"None"},
    Default = 1,
    Multi = false,
    Text = "Select Suspect",
})

TacticalActionsGroup:AddButton({
    Text = "Copy Selected Name",
    Func = function()
        if Options.Tactical_SuspectDropdown.Value and Options.Tactical_SuspectDropdown.Value ~= "None" then
            local selected = Options.Tactical_SuspectDropdown.Value
            if setclipboard then
                setclipboard(selected)
                Library:Notify({ Title = "Tactical", Content = "Copied '" .. selected .. "'", Duration = 3 })
            else
                Library:Notify({ Title = "Tactical", Content = "Your executor does not support setclipboard!", Duration = 3 })
            end
        else
            Library:Notify({ Title = "Tactical", Content = "No suspect selected!", Duration = 3 })
        end
    end,
})

TacticalActionsGroup:AddButton({
    Text = "Unstuck Vehicle",
    Func = function()
        task.spawn(function()
            local rem = rs:FindFirstChild("__remotes")
            if rem and rem:FindFirstChild("VehicleService") and rem.VehicleService:FindFirstChild("UnstuckVehicle") then
                rem.VehicleService.UnstuckVehicle:FireServer()
                Library:Notify({ Title = "Vehicle", Content = "Unstuck request sent!", Duration = 2 })
            end
        end)
    end,
})

local BOAT_PROX_SQ = 20 * 20
local _boatsFolder = nil
local function getBoatsFolder()
    if _boatsFolder and _boatsFolder.Parent then return _boatsFolder end
    _boatsFolder = workspace:FindFirstChild("Boats")
    return _boatsFolder
end

local function isNearBoat(rootPart)
    if not rootPart then return false end
    local plrPos = rootPart.Position
    local folder = getBoatsFolder()
    if folder then
        for _, boat in ipairs(folder:GetChildren()) do
            local boatRoot = boat:FindFirstChild("Root") or boat.PrimaryPart or boat:FindFirstChildWhichIsA("BasePart")
            if boatRoot then
                local diff = boatRoot.Position - plrPos
                local distSq = diff.X * diff.X + diff.Y * diff.Y + diff.Z * diff.Z
                if distSq <= BOAT_PROX_SQ then return true end
            end
        end
    end
    local char = rootPart.Parent
    if char and char.Parent and char.Parent ~= workspace then
        local pName = char.Parent.Name:lower()
        if pName:find("boat") or pName:find("dinghy") then
            return true
        end
    end
    return false
end

local function isCivilian(plr)
    local team = plr.Team
    if not team then return false end
    local n = team.Name:lower()
    return n == "civilian" or n == "civilians" or n:find("civilian") ~= nil
end

local function isLawEnforcement(plr)
    local team = plr.Team
    if not team then return false end
    local n = team.Name:lower()
    return n:find("police") ~= nil or n:find("bortac") ~= nil or n:find("patrol") ~= nil or n:find("border") ~= nil or n:find("fbi") ~= nil or n:find("swat") ~= nil or n:find("sheriff") ~= nil or n:find("coast guard") ~= nil or n:find("coastguard") ~= nil or n:find("coast") ~= nil or n:find("guard") ~= nil or n:find("army") ~= nil or n:find("military") ~= nil or n:find("national") ~= nil or n:find("us army") ~= nil or n:find("srt") ~= nil or n:find("fire") ~= nil or n:find("ems") ~= nil or n:find("paramedic") ~= nil or n:find("dot") ~= nil or n:find("federal") ~= nil or n:find("ranger") ~= nil or n:find("marshal") ~= nil
end

local BORDER_X = 2500

task.spawn(function()
    while true do
        task.wait(2)
        local newSuspects = {}
        for _, plr in pairs(pls:GetPlayers()) do
            if plr == lp then continue end
            local isCiv = isCivilian(plr)
            local isCop = isLawEnforcement(plr)
            local rootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
            local isInUS = rootPart and (rootPart.Position.X < BORDER_X) or false
            if isCiv and not isCop and isInUS then
                table.insert(newSuspects, plr.Name)
            end
        end
        if #newSuspects == 0 then table.insert(newSuspects, "None") end
        Options.Tactical_SuspectDropdown:SetValues(newSuspects)
    end
end)
-- TACTICAL TAB END --

local fovCircleGui = Instance.new("ScreenGui")
fovCircleGui.Name = "FOVCircle"
fovCircleGui.Parent = CoreGui
fovCircleGui.ResetOnSpawn = false

local fovCircleOuter = Instance.new("Frame")
fovCircleOuter.Name = "CircleOuter"
fovCircleOuter.Parent = fovCircleGui
fovCircleOuter.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
fovCircleOuter.BackgroundTransparency = 0.7
fovCircleOuter.BorderSizePixel = 0
fovCircleOuter.Visible = false
Instance.new("UICorner", fovCircleOuter).CornerRadius = UDim.new(1, 0)

local fovCircleInner = Instance.new("Frame")
fovCircleInner.Name = "CircleInner"
fovCircleInner.Parent = fovCircleOuter
fovCircleInner.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
fovCircleInner.BackgroundTransparency = 1
fovCircleInner.Size = UDim2.new(1, -4, 1, -4)
fovCircleInner.Position = UDim2.new(0, 2, 0, 2)
fovCircleInner.BorderSizePixel = 0
Instance.new("UICorner", fovCircleInner).CornerRadius = UDim.new(1, 0)

local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(255, 255, 255)
fovStroke.Thickness = 2
fovStroke.Transparency = 0.3
fovStroke.Parent = fovCircleInner

local function updateFOVCircleGUI()
    local cam = workspace.CurrentCamera
    local screenSize = cam.ViewportSize
    local fovRad = math.rad(Options.AimbotFOV.Value / 2)
    local screenDiagonal = math.sqrt(screenSize.X^2 + screenSize.Y^2)
    local radius = (screenDiagonal / 2) * math.tan(fovRad)
    fovCircleOuter.Size = UDim2.new(0, radius*2, 0, radius*2)
    fovCircleOuter.Position = UDim2.new(0.5, -radius, 0.5, -radius)
    fovCircleOuter.Visible = Toggles.ShowFOVCircle.Value and Toggles.AimbotEnabled.Value
end

local currentTarget = nil

local function isVisible(targetHead)
    local cam = workspace.CurrentCamera
    local rayOrigin = cam.CFrame.Position
    local rayDir = (targetHead.Position - rayOrigin).Unit * 200
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Blacklist
    rayParams.FilterDescendantsInstances = {lp.Character}
    local result = workspace:Raycast(rayOrigin, rayDir, rayParams)
    if result and result.Instance:IsDescendantOf(targetHead.Parent) then
        return true
    end
    return false
end

local function getPlayersInFOV()
    local cam = workspace.CurrentCamera
    local myPos = cam.CFrame.Position
    local myDir = cam.CFrame.LookVector
    local list = {}
    for _, plr in pairs(pls:GetPlayers()) do
        if plr == lp then continue end
        local char = plr.Character
        if not char then continue end
        
        local targetPartName = Options.AimbotHitbox and Options.AimbotHitbox.Value or "Head"
        if targetPartName == "Torso" then targetPartName = "HumanoidRootPart" end
        local head = char:FindFirstChild(targetPartName) or char:FindFirstChild("Head")
        
        local hum = char:FindFirstChild("Humanoid")
        if not head or not hum or hum.Health <= 0 then continue end
        local dirToHead = (head.Position - myPos).Unit
        local angle = math.acos(math.clamp(myDir:Dot(dirToHead), -1, 1))
        if angle <= math.rad(Options.AimbotFOV.Value / 2) then
            if Toggles.AimbotVisibilityCheck.Value and not isVisible(head) then continue end
            table.insert(list, {plr = plr, head = head, angle = angle})
        end
    end
    table.sort(list, function(a, b) return a.angle < b.angle end)
    return list
end

local function switchTarget(direction)
    local targets = getPlayersInFOV()
    if #targets == 0 then
        currentTarget = nil
        TargetLabel:SetText("Target: None")
        return
    end
    if not currentTarget then
        currentTarget = targets[1].plr
    else
        local idx = nil
        for i, t in ipairs(targets) do
            if t.plr == currentTarget then idx = i; break end
        end
        if idx then
            idx = idx + direction
            if idx > #targets then idx = 1 elseif idx < 1 then idx = #targets end
            currentTarget = targets[idx].plr
        else
            currentTarget = targets[1].plr
        end
    end
    TargetLabel:SetText("Target: " .. currentTarget.Name)
end

local function aimAt(targetHead)
    local cam = workspace.CurrentCamera
    local desiredDir = (targetHead.Position - cam.CFrame.Position).Unit
    local currentDir = cam.CFrame.LookVector
    local smoothedDir = currentDir:Lerp(desiredDir, Options.AimbotSmoothing.Value)
    cam.CFrame = CFrame.new(cam.CFrame.Position, cam.CFrame.Position + smoothedDir)
end

Options.TargetSwitchKey:OnClick(function()
    switchTarget(1)
end)

local playerESPs = {}
local boxESPs = {}

local function createESPForPlayer(plr)
    local char = plr.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end
    
    local bill = Instance.new("BillboardGui")
    bill.Name = "ESP_HP"
    bill.Adornee = head
    bill.Size = UDim2.new(0, 100, 0, 44)
    bill.StudsOffset = Vector3.new(0, 2, 0)
    bill.AlwaysOnTop = true
    bill.Parent = CoreGui

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 14)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = plr.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextSize = 12
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.Parent = bill

    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(1, 0, 0, 6)
    barBg.Position = UDim2.new(0, 0, 0, 16)
    barBg.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    barBg.BorderSizePixel = 0
    barBg.Parent = bill

    local barFill = Instance.new("Frame")
    barFill.Size = UDim2.new(1, 0, 1, 0)
    barFill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    barFill.BorderSizePixel = 0
    barFill.Parent = barBg

    local infoLabel = Instance.new("TextLabel")
    infoLabel.Size = UDim2.new(1, 0, 0, 24)
    infoLabel.Position = UDim2.new(0, 0, 0, 22)
    infoLabel.BackgroundTransparency = 1
    infoLabel.Text = "100 HP"
    infoLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    infoLabel.TextSize = 11
    infoLabel.Font = Enum.Font.Gotham
    infoLabel.Parent = bill

    playerESPs[plr] = {bill = bill, barFill = barFill, infoLabel = infoLabel, char = char, tagColor = Color3.fromRGB(255, 255, 255)}
    
    local box = Drawing.new("Square")
    box.Visible = false
    box.Color = Color3.fromRGB(255, 0, 0)
    box.Thickness = 1
    box.Filled = false
    box.Transparency = 1
    
    boxESPs[plr] = {box = box, char = char}
end

local function cleanESP(plr)
    if playerESPs[plr] then
        playerESPs[plr].bill:Destroy()
        playerESPs[plr] = nil
    end
    if boxESPs[plr] then
        boxESPs[plr].box:Remove()
        boxESPs[plr] = nil
    end
end

pls.PlayerRemoving:Connect(cleanESP)

RunService.RenderStepped:Connect(function()
    updateFOVCircleGUI()
    if Toggles.AimbotEnabled.Value then
        local targets = getPlayersInFOV()
        if #targets == 0 then
            currentTarget = nil
            TargetLabel:SetText("Target: None")
        else
            local useTarget = nil
            if currentTarget then
                for _, t in ipairs(targets) do
                    if t.plr == currentTarget then useTarget = t; break end
                end
            end
            if not useTarget then
                useTarget = targets[1]
                currentTarget = useTarget.plr
                TargetLabel:SetText("Target: " .. currentTarget.Name)
            end
            aimAt(useTarget.head)
        end
    else
        fovCircleOuter.Visible = false
        currentTarget = nil
        TargetLabel:SetText("Target: None")
    end

    for _, plr in pairs(pls:GetPlayers()) do
        if plr ~= lp then
            if not playerESPs[plr] or playerESPs[plr].char ~= plr.Character then
                cleanESP(plr)
                if plr.Character then
                    createESPForPlayer(plr)
                end
            end
        end
    end

    local cam = workspace.CurrentCamera
    for plr, espData in pairs(playerESPs) do
        local enabled = Toggles.ESPEnabled.Value
        
        local isCiv = isCivilian(plr)
        local isCop = isLawEnforcement(plr)
        local wantedLevel = plr:GetAttribute("WantedLevel") or 0
        local stars = math.clamp(math.ceil(wantedLevel / 200), 0, 5)
        local fromMexico = plr:GetAttribute("FromMexico") == true
        local legallyCrossed = plr:GetAttribute("LegallyCrossedBorder") == true
        local granted = plr:GetAttribute("Granted") == true
        local isIllegal = fromMexico and not legallyCrossed and not granted
        local ownsApt = plr:GetAttribute("OwnedApartmentId") ~= nil
        local rootPart = espData.char and espData.char:FindFirstChild("HumanoidRootPart")
        local isInUS = rootPart and (rootPart.Position.X < BORDER_X) or false
        local isBoatSmuggler = isCiv and rootPart and isNearBoat(rootPart) or false
        
        local showESP = enabled
        
        if enabled and Toggles.Tactical_CiviliansOnly.Value and isCop then
            showESP = false
        end
        if enabled and Toggles.Tactical_BoatSmugglers.Value and not isBoatSmuggler then
            showESP = false
        end
        if enabled and Toggles.Tactical_AptSuspects.Value and not (ownsApt and (wantedLevel > 0 or isIllegal)) then
            showESP = false
        end

        espData.bill.Enabled = showESP
        
        if showESP and espData.char and espData.char:FindFirstChild("Humanoid") then
            local hum = espData.char.Humanoid
            local hp = hum.Health / hum.MaxHealth
            if hp > 0 then
                espData.barFill.Size = UDim2.new(hp, 0, 1, 0)
                espData.barFill.BackgroundColor3 = Color3.fromRGB(255 * (1 - hp), 255 * hp, 0)
                local weapon = ""
                for _, v in pairs(espData.char:GetChildren()) do
                    if v:IsA("Tool") then weapon = v.Name; break end
                end
                
                local tagColor = Color3.fromRGB(200, 200, 200)
                local aptTag = ownsApt and " [APT]" or ""
                local tagText = ""
                
                if not isCiv then
                    tagColor = Color3.fromRGB(80, 160, 255)
                    tagText = ("[%s] %s - %d HP"):format(plr.Team and plr.Team.Name or "Cop", plr.Name, math.floor(hum.Health))
                elseif isBoatSmuggler then
                    tagColor = Color3.fromRGB(0, 210, 255)
                    if wantedLevel > 0 then
                        tagText = ("[BOAT-SMUG] [*%d] %s%s"):format(stars, plr.Name, aptTag)
                    else
                        tagText = ("[BOAT-SMUG] %s%s"):format(plr.Name, aptTag)
                    end
                elseif wantedLevel > 0 then
                    tagColor = Color3.fromRGB(255, 55, 55)
                    tagText = ("[CIV] [*%d] %s%s"):format(stars, plr.Name, aptTag)
                elseif isIllegal and isInUS then
                    tagColor = Color3.fromRGB(255, 160, 0)
                    tagText = ("[CIV] [SEARCH] %s%s"):format(plr.Name, aptTag)
                elseif ownsApt and Toggles.Tactical_AptSuspects.Value then
                    tagColor = Color3.fromRGB(170, 90, 255)
                    tagText = ("[CIV] [APT] [SEARCH] %s"):format(plr.Name)
                else
                    tagColor = Color3.fromRGB(220, 220, 220)
                    tagText = ("[CIV] %s%s"):format(plr.Name, aptTag)
                end
                
                if weapon ~= "" then tagText = tagText .. " | " .. weapon end
                
                espData.infoLabel.Text = tagText
                espData.infoLabel.TextColor3 = tagColor
                espData.tagColor = tagColor
                espData.bill.Adornee = espData.char:FindFirstChild("Head")
            else
                espData.bill.Enabled = false
            end
        end
    end
    
    for plr, boxData in pairs(boxESPs) do
        local enabled = Toggles.BoxESPEnabled.Value
        local char = boxData.char
        
        boxData.box.Visible = false
        
        if enabled and char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") and char.Humanoid.Health > 0 then
            local showBox = true
            local isCiv = isCivilian(plr)
            local isCop = isLawEnforcement(plr)
            local ownsApt = plr:GetAttribute("OwnedApartmentId") ~= nil
            local fromMexico = plr:GetAttribute("FromMexico") == true
            local legallyCrossed = plr:GetAttribute("LegallyCrossedBorder") == true
            local granted = plr:GetAttribute("Granted") == true
            local isIllegal = fromMexico and not legallyCrossed and not granted
            local wantedLevel = plr:GetAttribute("WantedLevel") or 0
            
            local hrp = char.HumanoidRootPart
            local head = char:FindFirstChild("Head")
            local isBoatSmuggler = isCiv and hrp and isNearBoat(hrp) or false
            
            if Toggles.Tactical_CiviliansOnly.Value and isCop then showBox = false end
            if Toggles.Tactical_BoatSmugglers.Value and not isBoatSmuggler then showBox = false end
            if Toggles.Tactical_AptSuspects.Value and not (ownsApt and (wantedLevel > 0 or isIllegal)) then showBox = false end
            
            if showBox and hrp and head then
                local rootPos, onScreen = cam:WorldToViewportPoint(hrp.Position)
                local headPos = cam:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
                local legPos = cam:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                
                if onScreen then
                    local height = math.abs(headPos.Y - legPos.Y)
                    local width = height / 2
                    
                    boxData.box.Size = Vector2.new(width, height)
                    boxData.box.Position = Vector2.new(rootPos.X - width / 2, headPos.Y)
                    if playerESPs[plr] then
                        boxData.box.Color = playerESPs[plr].tagColor
                    end
                    boxData.box.Visible = true
                end
            end
        end
    end
end)

local targetUserIds = {
    [700913853] = true,
    [395178354] = true,
    [248521802] = true,
    [293652396] = true,
    [245781938] = true,
    [4647053869] = true,
    [241853519] = true,
    [7516459321] = true,
    [2568763019] = true,
    [347840260] = true,
    [1690777311] = true,
    [583547011] = true,
    [13741143] = true,
    [8158000] = true,
    [2636062189] = true,
    [70407408] = true,
    [25661233] = true,
    [2800814811] = true,
    [6100317] = true,
    [1464931650] = true,
    [45567938] = true,
    [20022879] = true,
}

local function triggerModSequence()
    spf()
    Library:Notify({ Title = "Sentinel Alert", Content = "Staff member detected! Server hopping...", Duration = 5 })
    task.wait(0.5)

    local placeId = game.PlaceId
    local currentJob = game.JobId
    local hopped = false

    local ts = game:GetService("TeleportService")
    local hs = game:GetService("HttpService")

    if Toggles.AutoHop.Value then
        pcall(function()
            local url = string.format("https://games.roblox.com/v1/games/%s/servers/Public?sortOrder=Desc&limit=50", tostring(placeId))
            local body = game:HttpGet(url)
            local data = hs:JSONDecode(body)
            if data and data.data then
                for _, srv in ipairs(data.data) do
                    if srv.id ~= currentJob and srv.playing and srv.maxPlayers and srv.playing < srv.maxPlayers - 2 and srv.playing > 5 then
                        hopped = true
                        ts:TeleportToPlaceInstance(placeId, srv.id, lp)
                        break
                    end
                end
            end
        end)
    end

    if not hopped then
        pcall(function()
            keypress(0x1B)
            task.wait(0.05)
            keyrelease(0x1B)
        end)
        task.wait(0.1)
        pcall(function()
            keypress(0x4C)
            task.wait(0.05)
            keyrelease(0x4C)
        end)
        task.wait(0.1)
        pcall(function()
            keypress(0x0D)
            task.wait(0.05)
            keyrelease(0x0D)
        end)
    end
end

SettingsSecurityGroup:AddToggle("ModDetection", {
    Text = "Mod Detection",
    Default = false,
})

SettingsSecurityGroup:AddToggle("AutoHop", {
    Text = "Auto-Hop On Detection",
    Default = true,
})

task.spawn(function()
    while true do
        task.wait(1)
        if Toggles.ModDetection.Value then
            for _, player in ipairs(pls:GetPlayers()) do
                if targetUserIds[player.UserId] then
                    triggerModSequence()
                    task.wait(5)
                    break
                end
            end
        end
    end
end)

SettingsMenuGroup:AddToggle("KeybindMenuOpen", {
    Default = Library.KeybindFrame.Visible,
    Text = "Open Keybind Menu",
    Callback = function(value)
        Library.KeybindFrame.Visible = value
    end,
})
SettingsMenuGroup:AddToggle("ShowCustomCursor", {
    Text = "Custom Cursor",
    Default = Library.ShowCustomCursor,
    Callback = function(Value)
        Library.ShowCustomCursor = Value
    end,
})
SettingsMenuGroup:AddToggle("AlwaysOnTop", {
    Text = "Always On Top",
    Default = Window.AlwaysOnTop,
    Callback = function(Value)
        Window:SetAlwaysOnTop(Value)
    end,
})
SettingsMenuGroup:AddDivider()
SettingsMenuGroup:AddButton("Unload", function()
    Library:Unload()
end)
SettingsMenuGroup:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "Menu keybind" })
Library.ToggleKeybind = Options.MenuKeybind

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
ThemeManager:SetFolder("FishyHub")
SaveManager:SetFolder("FishyHub/EmergencyHamburg")
SaveManager:BuildConfigSection(Tabs.Settings)
ThemeManager:BuildThemeSection(Tabs.Settings)

Library:SetWatermarkVisibility(true)
Library:SetWatermark("Fishy Hub | SDBRP")
Library.KeybindFrame.Visible = true

Library:OnUnload(function()
    Library.Unloaded = true
    Library.KeybindFrame.Visible = false
    Library:SetWatermarkVisibility(false)
end)

SaveManager:LoadAutoloadConfig()
