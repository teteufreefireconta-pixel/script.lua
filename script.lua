-- [[ TH MODZ VIP V2 - TELA DE LOGIN + FIREBASE ]] --
local Player = game:GetService("Players").LocalPlayer
local Camera = workspace.CurrentCamera
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local FB_URL = "https://th-system-database-default-rtdb.firebaseio.com/Whitelist/"

local Settings = {
    Aimbot = false, ESP = false, AutoEat = false, 
    Visible = true, FOV = 100, RS = false, RU = false, ShowFOV = false
}

-- [ FUNÇÃO PARA LIMPAR TUDO ]
local function ApagarScript(HUD)
    if HUD then HUD:Destroy() end
    for _, v in pairs(Player.PlayerGui:GetChildren()) do
        if v.Name == "TH_TAG_STILL" or v.Name == "TH_FOV_UI" then v:Destroy() end
    end
end

-- [ FUNÇÃO ARRASTAR ]
local function Drag(obj)
    local d, s, sp, si
    obj.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then d = true si = i.Position sp = obj.Position end end)
    UIS.InputChanged:Connect(function(i) if d and i.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = i.Position - si
        obj.Position = UDim2.new(sp.X.Scale, sp.X.Offset + delta.X, sp.Y.Scale, sp.Y.Offset + delta.Y)
    end end)
    obj.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then d = false end end)
end

-- [ JANELAS DE RADAR ]
local function CriarJanelaRadar(HUD, titulo, cor)
    local Frame = Instance.new("Frame", HUD); Frame.Size = UDim2.new(0, 180, 0, 150); Frame.Position = UDim2.new(0, 10, 0.4, 0); Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20); Frame.Visible = false; Instance.new("UICorner", Frame); Instance.new("UIStroke", Frame).Color = cor; Drag(Frame)
    local T = Instance.new("TextLabel", Frame); T.Size = UDim2.new(1, -30, 0, 30); T.Text = titulo; T.TextColor3 = cor; T.Font = "GothamBold"; T.BackgroundTransparency = 1; T.TextSize = 10
    local Close = Instance.new("TextButton", Frame); Close.Size = UDim2.new(0, 20, 0, 20); Close.Position = UDim2.new(1, -25, 0, 5); Close.Text = "X"; Close.TextColor3 = Color3.fromRGB(255, 255, 255); Close.BackgroundColor3 = Color3.fromRGB(200, 0, 0); Instance.new("UICorner", Close); Close.MouseButton1Click:Connect(function() Frame.Visible = false end)
    return Frame
end

-- [ ESP NAME + DIST ]
local function AplicarESP(target)
    if target == Player then return end
    local function Setup(char)
        local head = char:WaitForChild("Head", 10)
        local bg = Instance.new("BillboardGui", Player.PlayerGui); bg.Name = "TH_TAG_STILL"; bg.Adornee = head; bg.Size = UDim2.new(0, 200, 0, 50); bg.AlwaysOnTop = true
        local label = Instance.new("TextLabel", bg); label.BackgroundTransparency = 1; label.Size = UDim2.new(1, 0, 1, 0); label.Font = "GothamBold"; label.TextSize = 12; label.TextColor3 = Color3.fromRGB(255, 0, 150); label.TextStrokeTransparency = 0
        RS.RenderStepped:Connect(function()
            if not char or not char:FindFirstChild("HumanoidRootPart") or not bg.Parent then bg:Destroy() return end
            if Settings.ESP then
                local dist = math.floor((Player.Character.HumanoidRootPart.Position - char.HumanoidRootPart.Position).Magnitude)
                label.Text = target.Name .. " [" .. dist .. "m]"; bg.Enabled = true
            else bg.Enabled = false end
        end)
    end
    if target.Character then Setup(target.Character) end
    target.CharacterAdded:Connect(Setup)
end

-- [ TELA PRINCIPAL DO HUB ]
local function AbrirScript()
    local HUD = Instance.new("ScreenGui", Player.PlayerGui); HUD.Name = "TH_FINAL_HUB"; HUD.ResetOnSpawn = false
    local WinStaff = CriarJanelaRadar(HUD, "STAFF ONLINE", Color3.fromRGB(255, 0, 0))
    local WinUser = CriarJanelaRadar(HUD, "USERS TH VIP", Color3.fromRGB(0, 255, 150))

    local FOVFrame = Instance.new("Frame", HUD); FOVFrame.Name = "TH_FOV_UI"; FOVFrame.Size = UDim2.new(0, Settings.FOV*2, 0, Settings.FOV*2); FOVFrame.BackgroundTransparency = 1; FOVFrame.Visible = false; local stroke = Instance.new("UIStroke", FOVFrame); stroke.Color = Color3.fromRGB(255, 0, 150); stroke.Thickness = 2; local corner = Instance.new("UICorner", FOVFrame); corner.CornerRadius = UDim.new(1, 0)

    local Main = Instance.new("Frame", HUD); Main.Size = UDim2.new(0, 220, 0, 400); Main.Position = UDim2.new(0.5, -110, 0.4, -200); Main.BackgroundColor3 = Color3.fromRGB(12, 12, 17); Instance.new("UICorner", Main); Instance.new("UIStroke", Main).Color = Color3.fromRGB(255, 0, 150); Drag(Main)
    local CloseBtn = Instance.new("TextButton", Main); CloseBtn.Size = UDim2.new(0, 25, 0, 25); CloseBtn.Position = UDim2.new(1, -30, 0, 5); CloseBtn.Text = "X"; CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 50); CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255); Instance.new("UICorner", CloseBtn); CloseBtn.MouseButton1Click:Connect(function() ApagarScript(HUD) end)
    
    local T = Instance.new("TextLabel", Main); T.Size = UDim2.new(1, 0, 0, 50); T.Text = "TH MODZ VIP V2\nF1: MINIMIZAR"; T.TextColor3 = Color3.fromRGB(255, 0, 150); T.Font = "GothamBold"; T.BackgroundTransparency = 1; T.TextSize = 13
    local Scroll = Instance.new("ScrollingFrame", Main); Scroll.Size = UDim2.new(1, -20, 1, -80); Scroll.Position = UDim2.new(0, 10, 0, 70); Scroll.BackgroundTransparency = 1; Scroll.ScrollBarThickness = 0; Instance.new("UIListLayout", Scroll).Padding = UDim.new(0, 5)

    local function AddSwitch(txt, key, callback)
        local b = Instance.new("TextButton", Scroll); b.Size = UDim2.new(1, 0, 0, 35); b.BackgroundColor3 = Color3.fromRGB(20, 20, 25); b.Text = " " .. txt; b.TextColor3 = Color3.fromRGB(200, 200, 200); b.Font = "GothamBold"; b.TextXAlignment = "Left"; Instance.new("UICorner", b)
        b.MouseButton1Click:Connect(function()
            Settings[key] = not Settings[key]
            b.TextColor3 = Settings[key] and Color3.fromRGB(255, 0, 150) or Color3.fromRGB(200, 200, 200)
            if callback then callback(Settings[key]) end
        end)
    end

    AddSwitch("AIMBOT (M2)", "Aimbot")
    AddSwitch("EXIBIR FOV", "ShowFOV", function(v) FOVFrame.Visible = v end)
    AddSwitch("ESP NAME + DIST", "ESP")
    AddSwitch("AUTO COMER", "AutoEat")
    AddSwitch("RADAR STAFF", "RS", function(v) WinStaff.Visible = v end)
    AddSwitch("RADAR USERS", "RU", function(v) WinUser.Visible = v end)

    UIS.InputBegan:Connect(function(i) if i.KeyCode == Enum.KeyCode.F1 then Main.Visible = not Main.Visible end end)

    RS.RenderStepped:Connect(function()
        if FOVFrame.Visible then FOVFrame.Position = UDim2.new(0, UIS:GetMouseLocation().X - Settings.FOV, 0, UIS:GetMouseLocation().Y - Settings.FOV) end
        if Settings.Aimbot and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            local t, d = nil, Settings.FOV
            for _,v in pairs(game.Players:GetPlayers()) do
                if v ~= Player and v.Character and v.Character:FindFirstChild("Head") then
                    local p, s = Camera:WorldToViewportPoint(v.Character.Head.Position)
                    if s then
                        local m = (Vector2.new(UIS:GetMouseLocation().X, UIS:GetMouseLocation().Y) - Vector2.new(p.X, p.Y)).Magnitude
                        if m < d then t = v.Character.Head; d = m end
                    end
                end
            end
            if t then Camera.CFrame = CFrame.new(Camera.CFrame.Position, t.Position) end
        end
    end)

    for _, p in pairs(game.Players:GetPlayers()) do AplicarESP(p) end
    game.Players.PlayerAdded:Connect(AplicarESP)
end

-- [ TELA DE LOGIN / SPLASH SCREEN ]
local function CriarTelaLogin()
    local LoginGui = Instance.new("ScreenGui", Player.PlayerGui); LoginGui.Name = "TH_LOGIN_SYSTEM"
    local Frame = Instance.new("Frame", LoginGui); Frame.Size = UDim2.new(0, 250, 0, 120); Frame.Position = UDim2.new(0.5, -125, 0.5, -60); Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20); Instance.new("UICorner", Frame); Instance.new("UIStroke", Frame).Color = Color3.fromRGB(255, 0, 150)
    
    local Title = Instance.new("TextLabel", Frame); Title.Size = UDim2.new(1, 0, 0, 40); Title.Text = "TH SYSTEM"; Title.TextColor3 = Color3.fromRGB(255, 0, 150); Title.Font = "GothamBold"; Title.TextSize = 18; Title.BackgroundTransparency = 1
    local Status = Instance.new("TextLabel", Frame); Status.Size = UDim2.new(1, 0, 0, 40); Status.Position = UDim2.new(0, 0, 0, 50); Status.Text = "Verificando acesso..."; Status.TextColor3 = Color3.fromRGB(200, 200, 200); Status.Font = "Gotham"; Status.TextSize = 14; Status.BackgroundTransparency = 1

    task.wait(1.5) -- Simula um tempo de carregamento para ficar profissional

    local ok, res = pcall(function() return game:HttpGet(FB_URL .. Player.Name .. ".json") end)

    if ok and res ~= "null" then
        Status.Text = "Acesso Permitido!"; Status.TextColor3 = Color3.fromRGB(0, 255, 150)
        task.wait(1)
        LoginGui:Destroy()
        AbrirScript()
    else
        Status.Text = "Acesso Negado!"; Status.TextColor3 = Color3.fromRGB(255, 50, 50)
        task.wait(3)
        LoginGui:Destroy()
    end
end

CriarTelaLogin()
