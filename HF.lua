local success, err = pcall(function()
    if game:GetService("CoreGui"):FindFirstChild("Orion") then
        game:GetService("CoreGui").Orion:Destroy()
    end

    local OrionLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/jensonhirst/Orion/main/source'))()

    local Window = OrionLib:MakeWindow({
        Name = "Hole Fishing By Nicha",
        HidePremium = false,
        SaveConfig = false,
        ConfigFolder = "HoleFishingConfig"
    })

    local Players = game:GetService("Players")
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local LocalPlayer = Players.LocalPlayer

    local AutoFishing = false

    local MainTab = Window:MakeTab({
        Name = "Fishing Auto",
        Icon = "rbxassetid://4483345998",
        PremiumOnly = false
    })

    MainTab:AddSection({ Name = "Auto Fishing (TextLabel x2.00 Reader)" })

    MainTab:AddToggle({
        Name = "Auto Fishing (รอข้อความ x2.00 ค่อยปล่อย)",
        Default = false,
        Callback = function(Value)
            AutoFishing = Value
            if AutoFishing then
                task.spawn(function()
                    while AutoFishing do
                        local character = LocalPlayer.Character
                        if character then
                            -- 1. เช็คและสวมใส่เบ็ด
                            local tool = character:FindFirstChildOfClass("Tool")
                            if not tool then
                                local backpackTool = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
                                if backpackTool then
                                    character.Humanoid:EquipTool(backpackTool)
                                    tool = backpackTool
                                end
                            end

                            if tool then
                                local playerGui = LocalPlayer:FindFirstChild("PlayerGui")

                                -- เริ่มกดชาร์จหลอดฝั่งขวาบน
                                VirtualInputManager:SendMouseButtonEvent(850, 250, 0, true, game, 0)
                                
                                local isMaxed = false
                                local timeout = tick() + 2.5 -- กันสคริปต์ค้างถ้าชาร์จไม่ขึ้น

                                -- 2. เช็คค่า Text จาก TextLabel จนกว่าจะขึ้น x2.00
                                while AutoFishing and tick() < timeout and not isMaxed do
                                    pcall(function()
                                        local textLabel = playerGui.FishingUI.Cast.Frame.TextLabel
                                        local text = textLabel.Text

                                        -- ตรวจจับว่าข้อความมีคำว่า 2.0, 2.00 หรือ x2 อยู่ไหม
                                        if string.find(text, "2.0") or string.find(text, "2.00") or string.find(text, "x2") then
                                            isMaxed = true
                                        end
                                    end)
                                    task.wait(0.01) -- เช็คถี่มากทุกๆ 0.01 วินาที
                                end

                                -- ปล่อยเมาส์ทันทีที่ค่าขึ้น x2.00
                                VirtualInputManager:SendMouseButtonEvent(850, 250, 0, false, game, 0)

                                -- 3. รอปลากินเบ็ด
                                task.wait(1.8)

                                -- 4. ดึงปลา (Hold To Catch)
                                local catchTimer = 0
                                while AutoFishing and catchTimer < 2.5 do
                                    VirtualInputManager:SendMouseButtonEvent(150, 250, 0, true, game, 0)
                                    task.wait(0.1)
                                    catchTimer = catchTimer + 0.1
                                end
                                VirtualInputManager:SendMouseButtonEvent(150, 250, 0, false, game, 0)
                            end
                        end
                        task.wait(1.2)
                    end
                end)
            end
        end
    })

    OrionLib:Init()
end)

if not success then
    warn("Script Execution Error: " .. tostring(err))
end
