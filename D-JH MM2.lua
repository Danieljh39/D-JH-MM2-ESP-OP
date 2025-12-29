-- D-JH MM2 SOVEREIGN V13.0 (BILLBOARD ESP + OPTIMIZED)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")

-- 💎 INTERFAZ PREMIUM SLIM
local sg = Instance.new("ScreenGui", game:GetService("CoreGui"))
local main = Instance.new("Frame", sg)
local btn = Instance.new("TextButton", sg)
local scroll = Instance.new("ScrollingFrame", main)

-- Botón Menú
btn.Size, btn.Position = UDim2.new(0, 60, 0, 60), UDim2.new(0.02, 0, 0.4, 0)
btn.Text, btn.BackgroundColor3 = "D-JH", Color3.fromRGB(15, 15, 15)
btn.TextColor3, btn.Font, btn.TextSize = Color3.fromRGB(255, 215, 0), Enum.Font.SourceSansLight, 18
btn.Draggable, btn.Active = true, true
Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", btn).Color = Color3.fromRGB(212, 175, 55)

-- Panel Principal
main.Visible, main.Size = false, UDim2.new(0, 220, 0, 320)
main.Position = UDim2.new(0.5, -110, 0.5, -160)
main.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
Instance.new("UICorner", main)
Instance.new("UIStroke", main).Color = Color3.fromRGB(212, 175, 55)

scroll.Size, scroll.Position = UDim2.new(1, 0, 0.85, 0), UDim2.new(0, 0, 0.1, 0)
scroll.BackgroundTransparency, scroll.CanvasSize, scroll.ScrollBarThickness = 1, UDim2.new(0, 0, 2, 0), 0
local layout = Instance.new("UIListLayout", scroll)
layout.HorizontalAlignment, layout.Padding = "Center", UDim.new(0, 8)

-- 🎯 BOTÓN FIRE (ARRASTRABLE)
local trigger = Instance.new("TextButton", sg)
trigger.Visible = false
trigger.Size, trigger.Position = UDim2.new(0, 80, 0, 80), UDim2.new(0.8, 0, 0.5, 0)
trigger.BackgroundColor3, trigger.Text = Color3.fromRGB(10, 10, 10), "F I R E"
trigger.TextColor3, trigger.Font, trigger.TextSize = Color3.fromRGB(255, 215, 0), Enum.Font.SourceSansLight, 18
trigger.Draggable, trigger.Active = true, true
Instance.new("UICorner", trigger).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", trigger).Color = Color3.fromRGB(212, 175, 55)

getgenv().JH = {Aim = false, Reach = false, ESP = false, Speed = false, ActiveShoot = false, NoClip = false}

local function AddToggle(txt, var)
    local tBtn = Instance.new("TextButton", scroll)
    tBtn.Size, tBtn.BackgroundColor3 = UDim2.new(0.9, 0, 0, 35), Color3.fromRGB(25, 25, 25)
    tBtn.Text, tBtn.TextColor3 = txt .. " [-]", Color3.new(0.8, 0.8, 0.8)
    tBtn.Font, tBtn.TextSize = Enum.Font.SourceSansLight, 16
    Instance.new("UICorner", tBtn)
    
    tBtn.MouseButton1Click:Connect(function()
        getgenv().JH[var] = not getgenv().JH[var]
        tBtn.Text = txt .. (getgenv().JH[var] and " [+]" or " [-]")
        tBtn.TextColor3 = getgenv().JH[var] and Color3.fromRGB(255, 215, 0) or Color3.new(0.8, 0.8, 0.8)
        if var == "Aim" then trigger.Visible = getgenv().JH.Aim end
    end)
end

AddToggle("Sheriff Trigger", "Aim")
AddToggle("Murder Reach", "Reach")
AddToggle("Tactical ESP", "ESP")
AddToggle("Agility Speed", "Speed")
AddToggle("Wall Phase", "NoClip")

btn.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)
trigger.MouseButton1Down:Connect(function() getgenv().JH.ActiveShoot = true end)
trigger.MouseButton1Up:Connect(function() getgenv().JH.ActiveShoot = false end)

-- 👁️ MOTOR ESP NATIVO (STABLE)
local function ManageESP(p)
    local function Create()
        if p == LocalPlayer then return end
        local bbg = Instance.new("BillboardGui", game.CoreGui)
        bbg.Name = p.Name .. "_JH"
        bbg.Adornee = p.Character and p.Character:FindFirstChild("Head")
        bbg.Size, bbg.AlwaysOnTop = UDim2.new(0, 100, 0, 50), true
        bbg.ExtentsOffset = Vector3.new(0, 3, 0)

        local label = Instance.new("TextLabel", bbg)
        label.Size, label.BackgroundTransparency = UDim2.new(1, 0, 1, 0), 1
        label.Font, label.TextSize, label.RichText = Enum.Font.SourceSansLight, 14, true

        RunService.RenderStepped:Connect(function()
            if getgenv().JH.ESP and p.Character and p.Character:FindFirstChild("Head") then
                bbg.Enabled, bbg.Adornee = true, p.Character.Head
                local isM = p.Backpack:FindFirstChild("Knife") or p.Character:FindFirstChild("Knife")
                local isS = p.Backpack:FindFirstChild("Gun") or p.Character:FindFirstChild("Gun")
                local dist = math.floor((LocalPlayer.Character.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude)
                
                local color = isM and "#ff0000" or (isS and "#00aaff" or "#00ff6a")
                local role = isM and "MURDERER" or (isS and "SHERIFF" or "INNOCENT")
                label.Text = string.format("<font color='%s'>%s</font>\n<font color='#ffffff'>[%sm]</font>", color, role, dist)
            else bbg.Enabled = false end
        end)
    end
    p.CharacterAdded:Connect(Create)
    Create()
end

for _, p in pairs(Players:GetPlayers()) do ManageESP(p) end
Players.PlayerAdded:Connect(ManageESP)

-- 🚀 MOTOR DE JUEGO
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end

    if getgenv().JH.ActiveShoot and char:FindFirstChild("Gun") then
        for _, v in pairs(Players:GetPlayers()) do
            if v.Character and (v.Backpack:FindFirstChild("Knife") or v.Character:FindFirstChild("Knife")) then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, v.Character.HumanoidRootPart.Position)
                char.Gun:Activate()
                VirtualUser:Button1Down(Vector2.new(0,0))
                task.wait(0.01)
                VirtualUser:Button1Up(Vector2.new(0,0))
            end
        end
    end

    if getgenv().JH.Reach and char:FindFirstChild("Knife") then
        char.Knife:Activate()
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                if (v.Character.HumanoidRootPart.Position - char.HumanoidRootPart.Position).Magnitude < 35 then
                    firetouchinterest(v.Character.HumanoidRootPart, char.Knife.Handle, 0)
                    firetouchinterest(v.Character.HumanoidRootPart, char.Knife.Handle, 1)
                end
            end
        end
    end

    if getgenv().JH.Speed then char.Humanoid.WalkSpeed = 35 end
    if getgenv().JH.NoClip then for _, part in pairs(char:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end end
end)
