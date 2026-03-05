-- ========================================================
-- L HUB | SPEAR FISHING [NEW BOSS & ESP] v2.1
-- ========================================================

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local rs = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local FireRE = rs:WaitForChild("Remotes"):WaitForChild("FireRE")
local FishRE = rs:WaitForChild("Remotes"):WaitForChild("FishRE")

-- Ambil data Fish dengan aman
local success, ResFish = pcall(function()
    return require(rs:WaitForChild("Config"):WaitForChild("ResFish"))
end)
if not success then ResFish = {} end

local function loadLHubMain()
    -- Anti AFK
    LocalPlayer.Idled:Connect(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)

    local uiParent = (gethui and gethui()) or CoreGui:FindFirstChild("RobloxGui") or LocalPlayer:WaitForChild("PlayerGui")
    if uiParent:FindFirstChild("LHubUI") then uiParent.LHubUI:Destroy() end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "LHubUI"
    ScreenGui.Parent = uiParent

    local currentWidth = 540
    local currentSize = UDim2.new(0, currentWidth, 0, 340)

    local MainFrame = Instance.new("Frame")
    MainFrame.Size = currentSize
    MainFrame.Position = UDim2.new(0.5, -270, 0.5, -170)
    MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)
    local MainStroke = Instance.new("UIStroke", MainFrame)
    MainStroke.Color = Color3.fromRGB(0, 150, 255)
    MainStroke.Thickness = 1.5

    local ResizeHandle = Instance.new("TextButton")
    ResizeHandle.Size = UDim2.new(0, 20, 0, 20)
    ResizeHandle.Position = UDim2.new(1, -20, 1, -20)
    ResizeHandle.BackgroundTransparency = 1
    ResizeHandle.Text = "⤡"
    ResizeHandle.TextColor3 = Color3.fromRGB(100, 100, 100)
    ResizeHandle.TextSize = 18
    ResizeHandle.ZIndex = 50
    ResizeHandle.Parent = MainFrame

    local isResizing = false
    local dragStart, startSize

    ResizeHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isResizing = true
            dragStart = input.Position
            startSize = MainFrame.AbsoluteSize
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    isResizing = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if isResizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            currentWidth = math.clamp(startSize.X + delta.X, 450, 800)
            local newHeight = math.clamp(startSize.Y + delta.Y, 280, 600)
            currentSize = UDim2.new(0, currentWidth, 0, newHeight)
            MainFrame.Size = currentSize
        end
    end)

    local TopBar = Instance.new("Frame")
    TopBar.Size = UDim2.new(1, 0, 0, 35)
    TopBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    TopBar.Parent = MainFrame
    Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 8)
    
    local TopGradient = Instance.new("UIGradient", TopBar)
    TopGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 25, 35)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 15, 20))
    }

    local TopBarFix = Instance.new("Frame")
    TopBarFix.Size = UDim2.new(1, 0, 0, 5)
    TopBarFix.Position = UDim2.new(0, 0, 1, -5)
    TopBarFix.BackgroundColor3 = Color3.fromRGB(10, 15, 20)
    TopBarFix.BorderSizePixel = 0
    TopBarFix.Parent = TopBar

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(0, 300, 1, 0)
    Title.Position = UDim2.new(0, 15, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = "L Hub | SPEAR FISHING [NEW BOSS]"
    Title.TextColor3 = Color3.fromRGB(0, 220, 255)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 15
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = TopBar

    local HideBtn = Instance.new("TextButton")
    HideBtn.Size = UDim2.new(0, 35, 0, 35)
    HideBtn.Position = UDim2.new(1, -70, 0, 0)
    HideBtn.BackgroundTransparency = 1
    HideBtn.Text = "−"
    HideBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    HideBtn.Font = Enum.Font.GothamBold
    HideBtn.TextSize = 20
    HideBtn.Parent = TopBar

    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Size = UDim2.new(0, 35, 0, 35)
    CloseBtn.Position = UDim2.new(1, -35, 0, 0)
    CloseBtn.BackgroundTransparency = 1
    CloseBtn.Text = "✕"
    CloseBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.TextSize = 16
    CloseBtn.Parent = TopBar

    local Sidebar = Instance.new("Frame")
    Sidebar.Size = UDim2.new(0, 140, 1, -35)
    Sidebar.Position = UDim2.new(0, 0, 0, 35)
    Sidebar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = MainFrame

    local TabContainer = Instance.new("Frame")
    TabContainer.Size = UDim2.new(1, -140, 1, -35)
    TabContainer.Position = UDim2.new(0, 140, 0, 35)
    TabContainer.BackgroundTransparency = 1
    TabContainer.Parent = MainFrame

    local isHidden = false
    HideBtn.MouseButton1Click:Connect(function()
        isHidden = not isHidden
        Sidebar.Visible = not isHidden
        TabContainer.Visible = not isHidden
        ResizeHandle.Visible = not isHidden
        if isHidden then
            MainFrame:TweenSize(UDim2.new(0, currentWidth, 0, 35), "Out", "Quad", 0.3, true)
            HideBtn.Text = "+"
        else
            MainFrame:TweenSize(currentSize, "Out", "Quad", 0.3, true)
            HideBtn.Text = "−"
        end
    end)

    local tabs = {}
    local function createTab(name, yPos)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -10, 0, 35)
        btn.Position = UDim2.new(0, 5, 0, yPos + 5)
        btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        btn.Text = "  " .. name
        btn.TextColor3 = Color3.fromRGB(150, 150, 150)
        btn.Font = Enum.Font.GothamSemibold
        btn.TextSize = 13
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.Parent = Sidebar
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, -30, 1, -30)
        frame.Position = UDim2.new(0, 15, 0, 15)
        frame.BackgroundTransparency = 1
        frame.Visible = false
        frame.Parent = TabContainer

        table.insert(tabs, {Btn = btn, Frame = frame})

        btn.MouseButton1Click:Connect(function()
            for _, t in ipairs(tabs) do
                t.Btn.TextColor3 = Color3.fromRGB(150, 150, 150)
                t.Btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
                t.Frame.Visible = false
            end
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.BackgroundColor3 = Color3.fromRGB(0, 120, 210)
            frame.Visible = true
        end)
        return frame
    end

    local function createModernInput(parent, ph, yPos)
        local box = Instance.new("TextBox")
        box.Size = UDim2.new(1, 0, 0, 40)
        box.Position = UDim2.new(0, 0, 0, yPos)
        box.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        box.TextColor3 = Color3.fromRGB(255, 255, 255)
        box.PlaceholderText = ph
        box.Text = ""
        box.Font = Enum.Font.GothamMedium
        box.TextSize = 14
        box.Parent = parent
        Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
        local stroke = Instance.new("UIStroke", box)
        stroke.Color = Color3.fromRGB(50, 50, 60)
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        return box
    end

    -- TAB 1: INFO
    local InfoTab = createTab("Information", 0)
    local InfoText = Instance.new("TextLabel")
    InfoText.Size = UDim2.new(1, 0, 1, 0)
    InfoText.BackgroundTransparency = 1
    InfoText.RichText = true
    InfoText.Text = "✨ <b>FITUR L HUB v2.1:</b>\n\n" ..
                    "✔️ Auto Farm\n" ..
                    "✔️ Auto Sell\n" ..
                    "✔️ Fish ESP (ESP Bos Only)\n" ..
                    "✔️ Anti AFK\n\n" ..
                    "👤 Dibuat oleh: <b>L & Gemini AI</b>\n" ..
                    "🎵 TikTok: <b>@hahihe4</b>"
    InfoText.TextColor3 = Color3.fromRGB(220, 220, 220)
    InfoText.Font = Enum.Font.Gotham
    InfoText.TextSize = 14
    InfoText.TextXAlignment = Enum.TextXAlignment.Left
    InfoText.TextYAlignment = Enum.TextYAlignment.Top
    InfoText.Parent = InfoTab

    -- TAB 2: AUTO FARM
    local FarmTab = createTab("Auto Farm", 40)
    local RangeInp = createModernInput(FarmTab, "Aura Range (Default: 80)", 0)

    local TargetRow = Instance.new("Frame")
    TargetRow.Size = UDim2.new(1, 0, 0, 40)
    TargetRow.Position = UDim2.new(0, 0, 0, 50)
    TargetRow.BackgroundTransparency = 1
    TargetRow.Parent = FarmTab

    local rarityMap = {
        {"Random (All)", 0}, {"Common (1)", 1}, {"Uncommon (2)", 2}, 
        {"Rare (3)", 3}, {"Epic (4)", 4}, {"Legendary (5)", 5}, 
        {"Mythic (6)", 6}, {"Secret (7)", 7}, {"Divine/Boss (8)", 8}
    }
    local selectedRarityNumber = 0
    local useBestRarity = false

    local DropdownBtn = Instance.new("TextButton")
    DropdownBtn.Size = UDim2.new(0.60, -5, 1, 0)
    DropdownBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    DropdownBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    DropdownBtn.Text = "Target: Random (All) ▼"
    DropdownBtn.Font = Enum.Font.GothamMedium
    DropdownBtn.TextSize = 12
    DropdownBtn.Parent = TargetRow
    Instance.new("UICorner", DropdownBtn).CornerRadius = UDim.new(0, 6)
    Instance.new("UIStroke", DropdownBtn).Color = Color3.fromRGB(50, 50, 60)

    local BestCheckBtn = Instance.new("TextButton")
    BestCheckBtn.Size = UDim2.new(0.40, 0, 1, 0)
    BestCheckBtn.Position = UDim2.new(0.60, 5, 0, 0)
    BestCheckBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    BestCheckBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    BestCheckBtn.Text = "⬜ Best Rarity"
    BestCheckBtn.Font = Enum.Font.GothamBold
    BestCheckBtn.TextSize = 12
    BestCheckBtn.Parent = TargetRow
    Instance.new("UICorner", BestCheckBtn).CornerRadius = UDim.new(0, 6)
    Instance.new("UIStroke", BestCheckBtn).Color = Color3.fromRGB(50, 50, 60)

    local DropdownScroll = Instance.new("ScrollingFrame")
    DropdownScroll.Size = UDim2.new(0.60, -5, 0, 110)
    DropdownScroll.Position = UDim2.new(0, 0, 0, 95) 
    DropdownScroll.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    DropdownScroll.ZIndex = 10
    DropdownScroll.Visible = false
    DropdownScroll.ScrollBarThickness = 4
    DropdownScroll.Parent = FarmTab
    Instance.new("UICorner", DropdownScroll).CornerRadius = UDim.new(0, 6)
    
    local UIListLayout = Instance.new("UIListLayout", DropdownScroll)
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

    for i, data in ipairs(rarityMap) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 28)
        btn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        btn.TextColor3 = Color3.fromRGB(220, 220, 220)
        btn.Text = "  " .. data[1]
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 12
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.ZIndex = 11
        btn.LayoutOrder = i
        btn.Parent = DropdownScroll

        btn.MouseButton1Click:Connect(function()
            selectedRarityNumber = data[2]
            DropdownBtn.Text = "Target: " .. data[1] .. " ▼"
            DropdownScroll.Visible = false
            useBestRarity = false
            BestCheckBtn.Text = "⬜ Best Rarity"
            BestCheckBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        end)
    end
    DropdownScroll.CanvasSize = UDim2.new(0, 0, 0, #rarityMap * 28)

    DropdownBtn.MouseButton1Click:Connect(function()
        DropdownScroll.Visible = not DropdownScroll.Visible
    end)

    BestCheckBtn.MouseButton1Click:Connect(function()
        useBestRarity = not useBestRarity
        if useBestRarity then
            BestCheckBtn.Text = "✅ Best Rarity"
            BestCheckBtn.TextColor3 = Color3.fromRGB(0, 255, 120)
            DropdownScroll.Visible = false
        else
            BestCheckBtn.Text = "⬜ Best Rarity"
            BestCheckBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
    end)

    local StartBtn = Instance.new("TextButton")
    StartBtn.Size = UDim2.new(0.5, -5, 0, 45)
    StartBtn.Position = UDim2.new(0, 0, 0, 110)
    StartBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 210)
    StartBtn.Text = "START AURA"
    StartBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    StartBtn.Font = Enum.Font.GothamBold
    StartBtn.TextSize = 13
    StartBtn.Parent = FarmTab
    Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 6)

    local SellBtn = Instance.new("TextButton")
    SellBtn.Size = UDim2.new(0.5, -5, 0, 45)
    SellBtn.Position = UDim2.new(0.5, 5, 0, 110)
    SellBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
    SellBtn.Text = "AUTO SELL OFF"
    SellBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    SellBtn.Font = Enum.Font.GothamBold
    SellBtn.TextSize = 13
    SellBtn.Parent = FarmTab
    Instance.new("UICorner", SellBtn).CornerRadius = UDim.new(0, 6)

    -- TAB 3: VISUALS (ESP)
    local EspTab = createTab("Visuals", 80)
    
    local EspCheckBtn = Instance.new("TextButton")
    EspCheckBtn.Size = UDim2.new(1, 0, 0, 45)
    EspCheckBtn.Position = UDim2.new(0, 0, 0, 0)
    EspCheckBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    EspCheckBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    EspCheckBtn.Text = "⬜ ESP Fish (Rarity 5+)"
    EspCheckBtn.Font = Enum.Font.GothamBold
    EspCheckBtn.TextSize = 14
    EspCheckBtn.Parent = EspTab
    Instance.new("UICorner", EspCheckBtn).CornerRadius = UDim.new(0, 6)
    Instance.new("UIStroke", EspCheckBtn).Color = Color3.fromRGB(50, 50, 60)

    -- ========================================================
    -- LOGIKA CORE: FISH ESP
    -- ========================================================
    local isEspOn = false
    local espFolder = Instance.new("Folder", CoreGui)
    espFolder.Name = "LHubESP"

    local function clearESP()
        for _, child in pairs(espFolder:GetChildren()) do
            child:Destroy()
        end
    end

    local function updateESP()
        clearESP()
        if not isEspOn then return end

        local searchArea = workspace:FindFirstChild("WorldSea") or workspace

        for _, obj in pairs(searchArea:GetDescendants()) do
            if obj:IsA("Model") and obj:GetAttribute("isFish") == true then
                local adorneePart = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                if adorneePart then
                    local curHP = obj:GetAttribute("CurHP")
                    if curHP and curHP > 0 then
                        local fishID = obj:GetAttribute("FishID") or obj.Name
                        local fishRarity = 0
                        local fishName = "Unknown"
                        
                        if ResFish[fishID] then
                            fishRarity = tonumber(ResFish[fishID].Rarity) or 0
                            fishName = ResFish[fishID].Name or obj.Name
                        end
                        
                        if fishRarity >= 5 then
                            local billboard = Instance.new("BillboardGui")
                            billboard.Name = fishID
                            billboard.Adornee = adorneePart
                            billboard.Size = UDim2.new(0, 200, 0, 50)
                            billboard.StudsOffset = Vector3.new(0, 2, 0)
                            billboard.AlwaysOnTop = true
                            
                            local textLabel = Instance.new("TextLabel", billboard)
                            textLabel.Size = UDim2.new(1, 0, 1, 0)
                            textLabel.BackgroundTransparency = 1
                            
                            if fishRarity == 8 then
                                textLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                                textLabel.Text = "[BOSS] " .. fishName .. "\nHP: " .. math.floor(curHP)
                            elseif fishRarity == 7 then
                                textLabel.TextColor3 = Color3.fromRGB(255, 0, 255)
                                textLabel.Text = "[SEC] " .. fishName .. "\nHP: " .. math.floor(curHP)
                            else
                                textLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
                                textLabel.Text = "[R" .. fishRarity .. "] " .. fishName
                            end
                            
                            textLabel.Font = Enum.Font.GothamBold
                            textLabel.TextSize = 12
                            textLabel.TextStrokeTransparency = 0.2
                            
                            billboard.Parent = espFolder
                        end
                    end
                end
            end
        end
    end

    task.spawn(function()
        while task.wait(1) do
            if isEspOn then updateESP() end
        end
    end)

    EspCheckBtn.MouseButton1Click:Connect(function()
        isEspOn = not isEspOn
        if isEspOn then
            EspCheckBtn.Text = "✅ ESP Fish (Rarity 5+)"
            EspCheckBtn.TextColor3 = Color3.fromRGB(0, 255, 120)
            updateESP()
        else
            EspCheckBtn.Text = "⬜ ESP Fish (Rarity 5+)"
            EspCheckBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
            clearESP()
        end
    end)

    -- ========================================================
    -- LOGIKA CORE: AUTO FARM & SELL (SUPER ROBUST)
    -- ========================================================
    local isFarming = false
    local isAutoSelling = false
    local farmConnection = nil
    local BURST_AMOUNT = 5
    local ATTACK_DELAY = 0.25
    local lastAttack = 0
    
    local stuckBlacklist = {}
    local currentTarget = nil
    local targetHitCount = 0

    local auraVisual = Instance.new("Part")
    auraVisual.Shape = Enum.PartType.Cylinder
    auraVisual.Material = Enum.Material.ForceField
    auraVisual.Color = Color3.new(1, 0, 0)
    auraVisual.Transparency = 0.8
    auraVisual.Anchored = true
    auraVisual.CanCollide = false
    auraVisual.CastShadow = false
    auraVisual.Parent = workspace
    auraVisual.CFrame = CFrame.new(0, -9999, 0)
    
    local function updateVisual()
        if isFarming and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            local range = tonumber(RangeInp.Text) or 80
            auraVisual.Size = Vector3.new(0.5, range * 2, range * 2) 
            auraVisual.CFrame = hrp.CFrame * CFrame.new(0, -2.5, 0) * CFrame.Angles(0, 0, math.rad(90))
        else
            auraVisual.CFrame = CFrame.new(0, -9999, 0)
        end
    end

    local function doAutoFarm()
        local character = LocalPlayer.Character
        if not character or not character:FindFirstChild("HumanoidRootPart") then return end

        local rootPart = character.HumanoidRootPart
        local tool = character:FindFirstChildOfClass("Tool")
        local range = tonumber(RangeInp.Text) or 80

        -- BUG FIX UTAMA: Tidak ada lagi cek nama "Harpoon" atau cek "Handle" ketat.
        -- Asal lagi pegang Tool (senjata manapun), langsung sikat!
        if tool then
            if tick() - lastAttack >= ATTACK_DELAY then
                local bestFish = nil
                local highestRarity = -1
                local closestDistance = math.huge
                local bestFishPos = nil
                
                -- Area pencarian fleksibel
                local searchArea = workspace:FindFirstChild("WorldSea") or workspace
                
                for _, obj in pairs(searchArea:GetDescendants()) do
                    if (obj:IsA("Model") or obj:IsA("BasePart")) and obj.Parent ~= nil then
                        
                        local isFishAttr = obj:GetAttribute("isFish")
                        local fishID = obj:GetAttribute("FishID") or obj.Name
                        
                        -- Validasi ganda: Pastikan itu entitas ikan (lewat attribute atau database ResFish)
                        if isFishAttr == true or ResFish[fishID] then
                            local curHP = obj:GetAttribute("CurHP")
                            
                            -- Cek Darah: Abaikan ikan mati, tapi kalau atributnya ga ada anggap aja masih hidup
                            if curHP == nil or curHP > 0 then
                                if not stuckBlacklist[obj] or tick() > stuckBlacklist[obj] then
                                    
                                    local fishPos = obj:GetPivot().Position
                                    local distance = (fishPos - rootPart.Position).Magnitude
                                    
                                    if distance <= range then
                                        local fishRarity = 0
                                        if ResFish[fishID] then
                                            fishRarity = tonumber(ResFish[fishID].Rarity) or 0
                                        end
                                        
                                        if useBestRarity then
                                            if fishRarity > highestRarity then
                                                highestRarity = fishRarity
                                                closestDistance = distance
                                                bestFish = obj
                                                bestFishPos = fishPos
                                            elseif fishRarity == highestRarity then
                                                if distance < closestDistance then
                                                    closestDistance = distance
                                                    bestFish = obj
                                                    bestFishPos = fishPos
                                                end
                                            end
                                        else
                                            if selectedRarityNumber == 0 or fishRarity == selectedRarityNumber then
                                                if distance < closestDistance then
                                                    closestDistance = distance
                                                    bestFish = obj
                                                    bestFishPos = fishPos
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                
                if bestFish and bestFishPos then
                    lastAttack = tick()
                    
                    if currentTarget == bestFish then
                        targetHitCount = targetHitCount + 1
                        if targetHitCount >= 15 then -- Toleransi anti-stuck dilebarin jadi sekitar 3.5 detik
                            stuckBlacklist[bestFish] = tick() + 5 
                            targetHitCount = 0
                            currentTarget = nil
                            return 
                        end
                    else
                        currentTarget = bestFish
                        targetHitCount = 1
                    end

                    for i = 1, BURST_AMOUNT do
                        -- Fire Remote
                        FireRE:FireServer(unpack({
                            "Fire",
                            {
                                cameraOrigin = workspace.CurrentCamera.CFrame.Position,
                                player = LocalPlayer,
                                toolInstance = tool,
                                destination = bestFishPos,
                                isCharge = false
                            }
                        }))
                        
                        -- Hit Remote (Dengan Micro-delay supaya gak nge-jam)
                        task.spawn(function()
                            task.wait(0.05)
                            FireRE:FireServer(unpack({
                                "Hit",
                                {
                                    fishInstance = bestFish,
                                    HitPos = bestFishPos,
                                    toolInstance = tool
                                }
                            }))
                        end)
                    end
                else
                    currentTarget = nil
                    targetHitCount = 0
                end
            end
        end
    end

    local function doAutoSell()
        if not isAutoSelling then return end
        
        local foundUIDs = {}
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
        
        for _, obj in pairs(PlayerGui:GetDescendants()) do
            local uid = obj:GetAttribute("UID")
            if uid and type(uid) == "string" and #uid > 10 then
                local isLocked = false
                local btn = obj:FindFirstChild("BTN") or obj
                local lockIcon = btn:FindFirstChild("Lock")
                if lockIcon and lockIcon.Visible == true then
                    isLocked = true
                end
                
                if not isLocked then
                    if not table.find(foundUIDs, uid) then
                        table.insert(foundUIDs, uid)
                    end
                end
            end
        end

        if #foundUIDs > 0 then
            FishRE:FireServer("SellAll", {UIDs = foundUIDs})
        end
    end

    StartBtn.MouseButton1Click:Connect(function()
        isFarming = not isFarming
        DropdownScroll.Visible = false 
        if isFarming then
            StartBtn.Text = "STOP AURA"
            StartBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
            targetHitCount = 0 
            farmConnection = RunService.RenderStepped:Connect(function()
                updateVisual()
                doAutoFarm()
            end)
        else
            StartBtn.Text = "START AURA"
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 210)
            if farmConnection then
                farmConnection:Disconnect()
                farmConnection = nil
            end
            updateVisual()
        end
    end)

    task.spawn(function()
        while task.wait(12) do
            if isAutoSelling then
                doAutoSell()
            end
        end
    end)

    SellBtn.MouseButton1Click:Connect(function()
        isAutoSelling = not isAutoSelling
        if isAutoSelling then
            SellBtn.Text = "AUTO SELL ON"
            SellBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
            doAutoSell()
        else
            SellBtn.Text = "AUTO SELL OFF"
            SellBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
        end
    end)

    -- Inisialisasi Awal UI
    tabs[1].Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    tabs[1].Btn.BackgroundColor3 = Color3.fromRGB(0, 120, 210)
    tabs[1].Frame.Visible = true
    
    CloseBtn.MouseButton1Click:Connect(function() 
        if farmConnection then farmConnection:Disconnect() end
        if auraVisual then auraVisual:Destroy() end
        isAutoSelling = false
        clearESP()
        ScreenGui:Destroy() 
    end)
end

loadLHubMain()
