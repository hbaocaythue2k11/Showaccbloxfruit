local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "BaoVN_ShowAcc_Final_Update"

-- THÔNG BÁO KHI BẬT SCRIPT
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "HBAOCAYTHUE",
    Text = "by: hbaocaythue",
    Duration = 5;
})

-- 1. NÚT ĐÓNG/MỞ
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Parent = ScreenGui
ToggleBtn.Size = UDim2.new(0, 45, 0, 45)
ToggleBtn.Position = UDim2.new(0.02, 0, 0.45, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 180)
ToggleBtn.Text = "ẨN"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.SourceSansBold
ToggleBtn.TextSize = 14
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)

-- 2. KHUNG CHÍNH (Tăng chiều cao lên 450 để chứa thêm Name)
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.Size = UDim2.new(0, 600, 0, 450)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.BackgroundTransparency = 0.1
Instance.new("UICorner", MainFrame)

local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 35)
Title.Text = "SHOW ACC INVENTORY - BLOX FRUIT"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18
Title.BackgroundTransparency = 1

-- 3. PHẦN THÔNG TIN TÀI KHOẢN (CHECK NAME)
local StatsFrame = Instance.new("Frame")
StatsFrame.Parent = MainFrame
StatsFrame.Size = UDim2.new(1, -20, 0, 115) -- Tăng độ rộng khung info
StatsFrame.Position = UDim2.new(0, 10, 0, 40)
StatsFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Instance.new("UICorner", StatsFrame)

local NameLabel = Instance.new("TextLabel") -- Dòng hiển thị tên
NameLabel.Parent = StatsFrame
NameLabel.Size = UDim2.new(1, 0, 0, 30)
NameLabel.BackgroundTransparency = 1
NameLabel.TextColor3 = Color3.fromRGB(255, 200, 0) -- Màu vàng nổi bật
NameLabel.Font = Enum.Font.SourceSansBold
NameLabel.TextSize = 16

local RaceLabel = Instance.new("TextLabel")
RaceLabel.Parent = StatsFrame
RaceLabel.Size = UDim2.new(1, 0, 0, 30)
RaceLabel.Position = UDim2.new(0, 0, 0, 25)
RaceLabel.BackgroundTransparency = 1
RaceLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
RaceLabel.Font = Enum.Font.SourceSansBold
RaceLabel.TextSize = 17

local InfoLabel = Instance.new("TextLabel")
InfoLabel.Parent = StatsFrame
InfoLabel.Size = UDim2.new(1, 0, 0, 50)
InfoLabel.Position = UDim2.new(0, 0, 0, 55)
InfoLabel.BackgroundTransparency = 1
InfoLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
InfoLabel.Font = Enum.Font.SourceSansBold
InfoLabel.TextSize = 15

local function UpdateStats()
    local p = game.Players.LocalPlayer
    
    -- Chức năng Check Name
    NameLabel.Text = "NAME: " .. p.DisplayName .. " (@" .. p.Name .. ")"

    local lv = p.Data.Level.Value
    local beli = p.Data.Beli.Value
    local frag = p.Data.Fragments.Value
    local bounty = p.leaderstats["Bounty/Honor"].Value
    local function format(val) return tostring(val):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", "") end

    InfoLabel.Text = string.format("Level: %s | Bounty: %s\nBeli: %s | Frags: %s", 
        format(lv), format(bounty), format(beli), format(frag))

    local raceName = p.Data.Race.Value
    local verText = "V1/V2"

    if p.Character:FindFirstChild("Awakening") or p.Backpack:FindFirstChild("Awakening") then 
        verText = "V4" 
    else
        local kynangV3 = {
            "Agility", "Last Resort", "Water Body", "Heavenly Blood", 
            "Energy Core", "Heightened Senses", "Dragon Blood", "Dragon's Roar"
        }
        for _, skill in pairs(kynangV3) do
            if p.Backpack:FindFirstChild(skill) or p.Character:FindFirstChild(skill) then
                verText = "V3"
                break
            end
        end
    end

    local displayRace = tostring(raceName):upper()
    if displayRace == "MINK" then displayRace = "THỎ"
    elseif displayRace == "HUMAN" then displayRace = "NGƯỜI"
    elseif displayRace == "FISH" then displayRace = "NGƯỜI CÁ"
    elseif displayRace == "SKY" then displayRace = "THIÊN THẦN"
    elseif displayRace == "CYBORG" then displayRace = "NGƯỜI MÁY"
    elseif displayRace == "GHOUL" then displayRace = "QUỶ"
    elseif displayRace == "DRACO" then displayRace = "DRACO"
    end

    RaceLabel.Text = "TỘC: " .. displayRace .. " (" .. verText .. ")"
end

-- 4. TỪ ĐIỂN VÀ VẬT PHẨM
local TuDien = {
    ["Cursed Dual Katana"] = "Song Kiếm CDK", ["True Triple Katana"] = "Tam Kiếm TTK",
    ["Hallow Scythe"] = "Lưỡi Hái Bóng Tối", ["Leviathan Heart"] = "Tim Leviathan",
    ["Dragon-Dragon"] = "Trái Rồng", ["Kitsune-Kitsune"] = "Trái Kitsune",
    ["Dough-Dough"] = "Trái Bột (Dough)", ["Leopard-Leopard"] = "Trái Báo (Leopard)",
    ["Venom-Venom"] = "Trái Độc (Venom)", ["Spirit-Spirit"] = "Trái Spirit",
    ["Control-Control"] = "Trái Control", ["T-Rex-T-Rex"] = "Trái T-Rex",
    ["Mammoth-Mammoth"] = "Trái Mammoth", ["Gravity-Gravity"] = "Trái Gravity",
    ["Shadow-Shadow"] = "Trái Shadow", ["Gas-Gas"] = "Trái Gas"
}

local DoRed = {
    ["Cursed Dual Katana"] = true, ["True Triple Katana"] = true, ["Hallow Scythe"] = true,
    ["Leviathan Heart"] = true, ["Shark Anchor"] = true,
    ["Dragon-Dragon"] = true, ["Kitsune-Kitsune"] = true, ["Control-Control"] = true,
    ["Leopard-Leopard"] = true, ["Mammoth-Mammoth"] = true, ["Spirit-Spirit"] = true,
    ["Gas-Gas"] = true, ["Venom-Venom"] = true, ["Shadow-Shadow"] = true,
    ["Dough-Dough"] = true, ["T-Rex-T-Rex"] = true, ["Gravity-Gravity"] = true
}

-- 5. KHUNG VẬT PHẨM (Hạ vị trí xuống để không đè lên Stats)
local Scroll = Instance.new("ScrollingFrame")
Scroll.Parent = MainFrame
Scroll.Size = UDim2.new(1, -20, 1, -175)
Scroll.Position = UDim2.new(0, 10, 0, 165)
Scroll.BackgroundTransparency = 1
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.ScrollBarThickness = 2

local UIGrid = Instance.new("UIGridLayout")
UIGrid.Parent = Scroll
UIGrid.CellSize = UDim2.new(0, 110, 0, 22)
UIGrid.CellPadding = UDim2.new(0, 5, 0, 5)
UIGrid.SortOrder = Enum.SortOrder.LayoutOrder

local function ThemVatPham(tenGoc)
    local Lab = Instance.new("TextLabel")
    Lab.Parent = Scroll
    Lab.Text = " " .. (TuDien[tenGoc] or tenGoc)
    Lab.BackgroundColor3 = DoRed[tenGoc] and Color3.fromRGB(200, 0, 0) or Color3.fromRGB(150, 0, 255)
    Lab.LayoutOrder = DoRed[tenGoc] and 1 or 10
    Lab.TextColor3 = Color3.fromRGB(255, 255, 255)
    Lab.Font = Enum.Font.SourceSansBold
    Lab.TextSize = 10
    Lab.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", Lab).CornerRadius = UDim.new(0, 4)
    Scroll.CanvasSize = UDim2.new(0, 0, 0, UIGrid.AbsoluteContentSize.Y)
end

task.spawn(UpdateStats)
local p = game.Players.LocalPlayer
local s, kho = pcall(function() return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("getInventory") end)
if s and type(kho) == "table" then
    for _, i in pairs(kho) do
        if i.Type == "Fruit" or i.Rarity >= 3 or TuDien[i.Name] then ThemVatPham(i.Name) end
    end
end

-- 6. HÀM ẨN UI
local function SetUltraCleanUI(visible)
    local StarterGui = game:GetService("StarterGui")
    local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, visible) end)
    local UIsToHide = {"Main", "Mobs", "Radar", "Compass", "SkillBar", "LeftHud", "Hotbar", "TouchGui", "Chat"}
    for _, name in pairs(UIsToHide) do
        local gui = PlayerGui:FindFirstChild(name)
        if gui then gui.Enabled = visible end
    end
end

ToggleBtn.MouseButton1Click:Connect(function() 
    MainFrame.Visible = not MainFrame.Visible
    ToggleBtn.Text = MainFrame.Visible and "ẨN" or "HIỆN" 
    SetUltraCleanUI(not MainFrame.Visible) 
end)
