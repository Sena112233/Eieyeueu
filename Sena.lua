-- [[ 👑 SENA HUB ULTIMATE - PERFECT SEQUENCED LOADING SYSTEM (2026) 👑 ]] --

local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

-- لادانی لۆدینگی پێشوو ئەگەر مابێت
if CoreGui:FindFirstChild("SenaLoadingGui") then
    CoreGui.SenaLoadingGui:Destroy()
end

-- ==================== 🌟 1. دروستکردنی شاشەی لۆدینگ ====================
local LoadingGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local TitleLabel = Instance.new("TextLabel")
local SubTitle = Instance.new("TextLabel")
local BarBackground = Instance.new("Frame")
local BarProgress = Instance.new("Frame")
local UICornerMain = Instance.new("UICorner")
local UICornerBg = Instance.new("UICorner")
local UICornerProg = Instance.new("UICorner")

LoadingGui.Name = "SenaLoadingGui"
LoadingGui.Parent = CoreGui
LoadingGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

MainFrame.Name = "MainFrame"
MainFrame.Parent = LoadingGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
MainFrame.Size = UDim2.new(0, 350, 0, 200)

UICornerMain.CornerRadius = UDim.new(0, 12)
UICornerMain.Parent = MainFrame

TitleLabel.Name = "TitleLabel"
TitleLabel.Parent = MainFrame
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 0, 0.2, 0)
TitleLabel.Size = UDim2.new(1, 0, 0, 40)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.Text = "👑 SENA HUB 👑"
TitleLabel.TextColor3 = Color3.fromRGB(255, 0, 50)
TitleLabel.TextSize = 32

SubTitle.Name = "SubTitle"
SubTitle.Parent = MainFrame
SubTitle.BackgroundTransparency = 1
SubTitle.Position = UDim2.new(0, 0, 0.45, 0)
SubTitle.Size = UDim2.new(1, 0, 0, 20)
SubTitle.Font = Enum.Font.SourceSansItalic
SubTitle.Text = "Loading systems, please wait..."
SubTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
SubTitle.TextSize = 14

BarBackground.Name = "BarBackground"
BarBackground.Parent = MainFrame
BarBackground.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
BarBackground.Position = UDim2.new(0.1, 0, 0.7, 0)
BarBackground.Size = UDim2.new(0.8, 0, 0, 10)

UICornerBg.CornerRadius = UDim.new(0, 5)
UICornerBg.Parent = BarBackground

BarProgress.Name = "BarProgress"
BarProgress.Parent = BarBackground
BarProgress.BackgroundColor3 = Color3.fromRGB(255, 0, 50)
BarProgress.Size = UDim2.new(0, 0, 1, 0)

UICornerProg.CornerRadius = UDim.new(0, 5)
UICornerProg.Parent = BarProgress

-- دەستپێکردنی ئەنیمەیشنی لۆدینگ بۆ ماوەی ٥ چرکە
local BarTween = TweenService:Create(BarProgress, TweenInfo.new(5, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 1, 0)})
BarTween:Play()

-- ڕاگرتنی ڕەوتی کۆدەکە تا ٥ چرکەکە تەواو دەبێت
task.wait(5)

-- ئەنیمەیشنی ونبوونی نەرم (Fade Out)
local FadeTween = TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {BackgroundTransparency = 1})
TweenService:Create(TitleLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {TextTransparency = 1}):Play()
TweenService:Create(SubTitle, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {TextTransparency = 1}):Play()
TweenService:Create(BarBackground, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
TweenService:Create(BarProgress, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
FadeTween:Play()

FadeTween.Completed:Connect(function()
    LoadingGui:Destroy()
end)

task.wait(0.5) -- چاوەڕوانییەکی کەم بۆ دڵنیابوونەوە لە نەمانی لۆدینگەکە

-- ==================== 👑 2. دەستپێکردن و لۆدکردنی مێنیوی سەرەکی ====================
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

local Window = Fluent:CreateWindow({
    Title = "👑 Sena Hub | Ultimate",
    SubTitle = "وەشانی تەواو و زەخم",
    TabWidth = 140,
    Size = UDim2.fromOffset(490, 370), 
    Acrylic = false, 
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightControl
})

-- [[ ٣. پیشاندەری FPS لە سەرەوە لای چەپ تەنیشت چات ]]
local FpsGui = Instance.new("ScreenGui")
local FpsLabel = Instance.new("TextLabel")
FpsGui.Name = "SenaFpsGui"
FpsGui.Parent = game.CoreGui
FpsLabel.Name = "FpsLabel"
FpsLabel.Parent = FpsGui
FpsLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
FpsLabel.BackgroundTransparency = 0.6
FpsLabel.Position = UDim2.new(0, 15, 0, 45)
FpsLabel.Size = UDim2.new(0, 80, 0, 25)
FpsLabel.Font = Enum.Font.SourceSansBold
FpsLabel.Text = "FPS: ..."
FpsLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
FpsLabel.TextSize = 14
local FpsCorner = Instance.new("UICorner")
FpsCorner.CornerRadius = UDim.new(0, 6)
FpsCorner.Parent = FpsLabel

local TimeTable = {}
game:GetService("RunService").RenderStepped:Connect(function()
    local CurrentTime = os.clock()
    table.insert(TimeTable, CurrentTime)
    while TimeTable[1] and TimeTable[1] < CurrentTime - 1 do table.remove(TimeTable, 1) end
    FpsLabel.Text = "FPS: " .. #TimeTable
end)

-- [[ ٤. دوگمەی سەر شاشەی خڕ (Floating Button) بۆ مۆبایل ]]
local ToggleButton = Instance.new("ScreenGui")
local MainButton = Instance.new("TextButton")
ToggleButton.Name = "SenaMobileToggle"
ToggleButton.Parent = game.CoreGui
MainButton.Name = "MainButton"
MainButton.Parent = ToggleButton
MainButton.BackgroundColor3 = Color3.fromRGB(255, 0, 50)
MainButton.Position = UDim2.new(0.05, 0, 0.20, 0)
MainButton.Size = UDim2.new(0, 55, 0, 55)
MainButton.Font = Enum.Font.SourceSansBold
MainButton.Text = "Sena"
MainButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MainButton.TextSize = 16
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 50)
UICorner.Parent = MainButton
MainButton.MouseButton1Click:Connect(function() Fluent:Toggle() end)

---------------- بەشە جیاوازەکان (Tabs) ----------------
local Tabs = {
    Combat = Window:AddTab({ Title = "Super PvP Mods", Icon = "crosshair" }),
    Visuals = Window:AddTab({ Title = "Visuals (ESP)", Icon = "eye" }),
    Farming = Window:AddTab({ Title = "Auto Farming", Icon = "coins" }),
    Shops = Window:AddTab({ Title = "Fruit Shops", Icon = "shopping-cart" }),
    Performance = Window:AddTab({ Title = "Fix Lag System", Icon = "zap" })
}

-- ================= TAB 1: SUPER PVP MODS =================
local SilentTrack = false
local HitboxEnabled = false
local SmartCombo = false
local TargetPlayer = nil

Tabs.Combat:AddToggle("SilentTrackToggle", { Title = "Silent Bullet Track", Default = false, Callback = function(v) SilentTrack = v end })
Tabs.Combat:AddToggle("HitboxToggle", {
    Title = "Hitbox Expander (گەورەکردنی هێتبۆکس)",
    Default = false,
    Callback = function(Value)
        HitboxEnabled = Value
        spawn(function()
            while HitboxEnabled do
                task.wait(1)
                pcall(function()
                    for _, p in pairs(game.Players:GetChildren()) do
                        if p ~= game.Players.LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                            p.Character.HumanoidRootPart.Size = Vector3.new(25, 25, 25)
                            p.Character.HumanoidRootPart.Transparency = 0.6
                            p.Character.HumanoidRootPart.BrickColor = BrickColor.new("Really red")
                            p.Character.HumanoidRootPart.CanCollide = false
                        end
                    end
                    for _, npc in pairs(workspace.Enemies:GetChildren()) do
                        if npc:FindFirstChild("HumanoidRootPart") then
                            npc.HumanoidRootPart.Size = Vector3.new(25, 25, 25)
                            npc.HumanoidRootPart.Transparency = 0.6
                            npc.HumanoidRootPart.CanCollide = false
                        end
                    end
                end)
            end
        end)
    end
})

Tabs.Combat:AddToggle("ComboToggle", {
    Title = "Smart PvP Combo Macro (کۆمبۆی بە سەبر)",
    Default = false,
    Callback = function(Value)
        SmartCombo = Value
        spawn(function()
            local vim = game:GetService("VirtualInputManager")
            while SmartCombo do
                if TargetPlayer then
                    pcall(function()
                        vim:SendKeyEvent(true, Enum.KeyCode.Z, false, game)
                        task.wait(0.6)
                        vim:SendKeyEvent(true, Enum.KeyCode.X, false, game)
                        task.wait(0.7)
                        vim:SendKeyEvent(true, Enum.KeyCode.C, false, game)
                        task.wait(1.2)
                    end)
                else
                    task.wait(0.5)
                end
            end
        end)
    end
})

-- ================= TAB 2: VISUALS (ESP PLAYER & ISLAND) =================
local PlayerESP = false
local IslandESP = false

Tabs.Visuals:AddToggle("PlayerESPToggle", {
    Title = "Player ESP (بینینی یاریزانان)",
    Default = false,
    Callback = function(Value)
        PlayerESP = Value
        while PlayerESP do
            task.wait(2)
            pcall(function()
                for _, p in pairs(game.Players:GetChildren()) do
                    if p ~= game.Players.LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        if not p.Character.HumanoidRootPart:FindFirstChild("SenaHighlight") then
                            local hl = Instance.new("Highlight", p.Character.HumanoidRootPart)
                            hl.Name = "SenaHighlight"
                            hl.FillColor = Color3.fromRGB(255, 0, 0)
                            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                        end
                    end
                end
            end)
        end
    end
})

Tabs.Visuals:AddToggle("IslandESPToggle", {
    Title = "Island ESP (بینینی ناوی دوورگەکان)",
    Default = false,
    Callback = function(Value)
        IslandESP = Value
        pcall(function()
            local locations = workspace:FindFirstChild("Locations") or workspace:FindFirstChild("Islands")
            if locations then
                for _, island in pairs(locations:GetChildren()) do
                    if IslandESP then
                        if not island:FindFirstChild("IslandESP") then
                            local bbg = Instance.new("BillboardGui", island)
                            bbg.Name = "IslandESP"
                            bbg.AlwaysOnTop = true
                            bbg.Size = UDim2.new(0, 100, 0, 30)
                            local lbl = Instance.new("TextLabel", bbg)
                            lbl.Size = UDim2.new(1, 0, 1, 0)
                            lbl.Text = island.Name
                            lbl.TextColor3 = Color3.fromRGB(255, 255, 0)
                            lbl.BackgroundTransparency = 1
                        end
                    else
                        if island:FindFirstChild("IslandESP") then island.IslandESP:Destroy() end
                    end
                end
            end
        end)
    end
})

-- ================= TAB 3: AUTO FARMING & LOCK CHEST & MIRAGE =================
local AutoFarmLevel = false
local AutoOpenChests = false

Tabs.Farming:AddToggle("FarmLevelToggle", {
    Title = "Auto Farm Level (بەرزکردنەوەی لێڤڵ)",
    Default = false,
    Callback = function(Value)
        AutoFarmLevel = Value
        spawn(function()
            while AutoFarmLevel do
                task.wait(0.1)
                pcall(function()
                    for _, enemy in pairs(workspace.Enemies:GetChildren()) do
                        if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                            local lp = game.Players.LocalPlayer
                            if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
                                lp.Character.HumanoidRootPart.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0, 0, 5)
                                local vu = game:GetService("VirtualUser")
                                vu:CaptureController()
                                vu:ClickButton1(Vector2.new(850, 520))
                            end
                        end
                    end
                end)
            end
        end)
    end
})

Tabs.Farming:AddToggle("ChestLockToggle", {
    Title = "Auto Open Chests (قفل بە قفل خێرا)",
    Default = false,
    Callback = function(Value)
        AutoOpenChests = Value
        spawn(function()
            while AutoOpenChests do
                task.wait(0.05)
                pcall(function()
                    local chests = {}
                    for _, v in pairs(workspace:GetChildren()) do
                        if string.find(v.Name, "Chest") and v:IsA("Part") then table.insert(chests, v) end
                    end
                    for i = 1, #chests do
                        if not AutoOpenChests then break end
                        local targetChest = chests[i]
                        if targetChest and targetChest.Parent then
                            local lp = game.Players.LocalPlayer
                            if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
                                lp.Character.HumanoidRootPart.CFrame = targetChest.CFrame
                                task.wait(0.15)
                            end
                        end
                    end
                end)
            end
        end)
    end
})

-- ئۆتۆ تێلەپۆرتی خێرا بۆ Mirage Island لە کاتی سپۆن بوون
spawn(function()
    while task.wait(1) do
        pcall(function()
            local Mirage = workspace:FindFirstChild("Mirage Island") or workspace:FindFirstChild("MirageIsland") or workspace.Map:FindFirstChild("Mirage Island")
            if Mirage then
                local lp = game.Players.LocalPlayer
                if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
                    lp.Character.HumanoidRootPart.CFrame = Mirage:GetModelCFrame() + Vector3.new(0, 30, 0)
                    Fluent:Notify({ Title = "Sena Hub", Content = "تێلەپۆرت بوویت بۆ Mirage Island بە خێرایی!", Duration = 4 })
                    task.wait(15)
                end
            end
        end)
    end
end)

-- ================= TAB 4: FRUIT SHOPS =================
Tabs.Shops:AddButton({
    Title = "Main Fruit Stock (ستۆکی گشتی)",
    Callback = function()
        pcall(function() game.Players.LocalPlayer.PlayerGui.Main.FruitShop.Visible = not game.Players.LocalPlayer.PlayerGui.Main.FruitShop.Visible end)
    end
})

Tabs.Shops:AddButton({
    Title = "Mirage Advanced Shop (شۆپی میرج)",
    Callback = function()
        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits")
            game.Players.LocalPlayer.PlayerGui.Main.AdvancedFruitShop.Visible = true
        end)
    end
})

-- ================= TAB 5: FIX LAG SYSTEM =================
Tabs.Performance:AddButton({
    Title = "Fix Lag & Clear Textures (فێکس لاگ)",
    Callback = function()
        pcall(function()
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            for _, v in pairs(game:GetDescendants()) do
                if v:IsA("Part") or v:IsA("MeshPart") then
                    v.Material = Enum.Material.SmoothPlastic
                    v.Reflectance = 0
                elseif v:IsA("Decal") or v:IsA("Texture") then
                    v:Destroy()
                elseif v:IsA("ParticleEmitter") then
                    v.Enabled = false
                end
            end
            Fluent:Notify({ Title = "Sena Hub", Content = "سیستەمی فێکس لاگ بە سەرکەوتوویی جێبەجێ کرا!", Duration = 3 })
        end)
    end
})

-- [[ سیستەمی هۆکی پشتەوە بۆ بۆڵێت تڕاکی بێ جووڵانی ئەیم ]]
local gmt = getrawmetatable(game); setreadonly(gmt, false); local oldNamecall = gmt.__namecall
gmt.__namecall = newcclosure(function(self, ...)
    local args = {...}; local method = getnamecallmethod()
    if SilentTrack then
        local closestDist = math.huge
        for _, v in pairs(game.Players:GetChildren()) do
            if v ~= game.Players.LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") and v.Character.Humanoid.Health > 0 then
                local dist = (v.Character.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude
                if dist < closestDist and dist < 500 then
                    closestDist = dist
                    TargetPlayer = v.Character.HumanoidRootPart
                end
            end
        end
        if TargetPlayer and (method == "FireServer" or method == "InvokeServer") then
            for i, arg in pairs(args) do
                if typeof(arg) == "Vector3" then args[i] = TargetPlayer.Position
                elseif typeof(arg) == "CFrame" then args[i] = CFrame.new(TargetPlayer.Position) end
            end
        end
    end
    return oldNamecall(self, unpack(args))
end)
setreadonly(gmt, true)

-- لۆدبوونی کۆتایی مێنیو و نۆتیفیکەیشن دوای نەمانی تەواوەتی لۆدینگ
Fluent:Notify({
    Title = "Sena Hub Full Loaded!",
    Content = "هەموو سیستەمەکان بە سەرکەوتوویی جێگیر کران.",
    Duration = 5
})
Window:SelectTab(1)
Fluent:Init()
