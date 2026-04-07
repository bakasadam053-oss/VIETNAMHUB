loadstring(game:HttpGet("https://raw.githubusercontent.com/yofriendfromvn/VietnamHub/main/source.lua"))()

--[[
    🇻🇳 VIETNAM HUB - ULTIMATE HYBRID (BANANA x REDZ)
    Giao diện: Rayfield (Siêu đẹp) | Tính năng: 1-2800 Level, Gacha, Store, Teleport
]]

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- 1. KHỞI TẠO CỬA SỔ
local Window = Rayfield:CreateWindow({
   Name = "🇻🇳 VIETNAM HUB v1.0",
   LoadingTitle = "Đang khởi động Vietnam Hub...",
   LoadingSubtitle = "By Gemini AI",
   ConfigurationSaving = {Enabled = false},
   KeySystem = false
})

-- 2. TẠO LOGO VN (NÚT ẨN/HIỆN CHUYÊN NGHIỆP)
local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
local ImageButton = Instance.new("ImageButton", ScreenGui)
ImageButton.Size = UDim2.new(0, 60, 0, 60)
ImageButton.Position = UDim2.new(0.1, 0, 0.2, 0)
ImageButton.Image = "rbxassetid://135431627051515" -- ID Logo của bạn
ImageButton.Draggable = true
local UICorner = Instance.new("UICorner", ImageButton)
UICorner.CornerRadius = UDim.new(1, 0)

ImageButton.MouseButton1Click:Connect(function()
    local main = game:GetService("CoreGui").Rayfield.Main
    main.Visible = not main.Visible
end)

-- 3. CÁC TÍNH NĂNG ĐÃ KẾT HỢP (FIX XUNG ĐỘT)
local MainTab = Window:CreateTab("Auto Farm", 4483362458)
local FruitTab = Window:CreateTab("Trái Ác Quỷ", 4483362458)
local MiscTab = Window:CreateTab("Hệ Thống", 4483362458)

-- --- TÍNH NĂNG FARM (REDZ LOGIC) ---
MainTab:CreateSection("Farm Cấp Độ 1 - 2800")
MainTab:CreateButton({
   Name = "Kích Hoạt Farm Level (Logic Redz)",
   Callback = function()
        -- Nhúng trực tiếp để không lỗi
        loadstring(game:HttpGet("https://raw.githubusercontent.com/REALVOI/RedzHub/main/BloxFruit.lua"))()
        Rayfield:Notify({Title = "Vietnam Hub", Content = "Đã kích hoạt Farm Level!", Duration = 3})
   end,
})

MainTab:CreateDropdown({
   Name = "Chọn Vũ Khí",
   Options = {"Melee","Sword","Fruit"},
   CurrentOption = "Melee",
   Callback = function(Option) _G.SelectWeapon = Option end,
})

-- --- TÍNH NĂNG TRÁI ÁC QUỶ (BANANA LOGIC) ---
FruitTab:CreateSection("Gacha & Cất Kho")
FruitTab:CreateButton({
   Name = "Mở Menu Banana (Quay Trái/Săn Trái)",
   Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ObscureScripter/BananaHub/main/BloxFruit.lua"))()
   end,
})

FruitTab:CreateButton({
   Name = "Tự Động Cất Trái (Store Fruit)",
   Callback = function()
        local tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
        if tool and tool:FindFirstChild("Fruit") then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StoreFruit", tool:GetAttribute("FruitName"), tool)
        end
   end,
})

-- --- HỆ THỐNG & DỊCH CHUYỂN ---
MiscTab:CreateSection("Hỗ Trợ Treo Máy")
MiscTab:CreateButton({
   Name = "Dịch Chuyển Đảo (Teleport Island)",
   Callback = function()
        -- Kích hoạt nhanh menu dịch chuyển
        loadstring(game:HttpGet("https://raw.githubusercontent.com/REALVOI/RedzHub/main/BloxFruit.lua"))()
   end,
})

MiscTab:CreateToggle({
   Name = "Chống Văng Game (Anti-AFK)",
   CurrentValue = true,
   Callback = function(Value)
      _G.AntiAFK = Value
      game.Players.LocalPlayer.Idled:Connect(function()
          if _G.AntiAFK then 
              game:GetService("VirtualUser"):Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
          end
      end)
   end,
})

Rayfield:Notify({Title = "Thành Công!", Content = "Vietnam Hub đã sẵn sàng!", Duration = 5})
