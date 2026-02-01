-- [[ DEREKBLOXL HUB MM2 | PREMUM OPTIMIZED EDITION ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

-- Variables de Estado (Poder activado!)
_G.CoinMagnet = false
_G.AutoShotEnabled = false
_G.AutoKillAll = false

-- Limpieza con estilo
if CoreGui:FindFirstChild("DerekBloxlHub") then 
    CoreGui.DerekBloxlHub:Destroy() 
end

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "DerekBloxlHub"

-- MARCO PRINCIPAL (Estilo Moderno)
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
MainFrame.Position = UDim2.new(0.5, -250, 0.4, -150)
MainFrame.Size = UDim2.new(0, 500, 0, 360)
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 15)

-- BORDE RGB DE ALTA CALIDAD
local UIStroke = Instance.new("UIStroke", MainFrame)
UIStroke.Thickness = 3
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

task.spawn(function()
    local h = 0
    while true do
        UIStroke.Color = Color3.fromHSV(h, 0.8, 1)
        h = (h + 0.005) % 1
        task.wait(0.02)
    end
end)

-- BARRA DE TÍTULO CON NOMBRE RGB
local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, 0, 0, 50)
TopBar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Instance.new("UICorner", TopBar)

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "✨ DEREKBLOXL HUB MM2 ✨"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 22

task.spawn(function()
    local h = 0
    while true do
        Title.TextColor3 = Color3.fromHSV(h, 0.7, 1)
        h = (h + 0.01) % 1
        task.wait(0.03)
    end
end)

-- BOTONES DE CONTROL (X y _)
local CloseBtn = Instance.new("TextButton", TopBar)
CloseBtn.Text = "X"
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -45, 0, 7)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 60)
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", CloseBtn)

local MinBtn = Instance.new("TextButton", TopBar)
MinBtn.Text = "_"
MinBtn.Size = UDim2.new(0, 35, 0, 35)
MinBtn.Position = UDim2.new(1, -85, 0, 7)
MinBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
MinBtn.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", MinBtn)

-- PERFIL DE USUARIO (Diseño Pro)
local UserInfo = Instance.new("Frame", MainFrame)
UserInfo.Size = UDim2.new(0, 180, 0, 55)
UserInfo.Position = UDim2.new(1, -190, 1, -65)
UserInfo.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Instance.new("UICorner", UserInfo)

local UserImage = Instance.new("ImageLabel", UserInfo)
UserImage.Size = UDim2.new(0, 45, 0, 45)
UserImage.Position = UDim2.new(0, 5, 0, 5)
UserImage.Image = "rbxthumb://type=AvatarHeadShot&id="..LocalPlayer.UserId.."&w=150&h=150"
Instance.new("UICorner", UserImage).CornerRadius = UDim.new(1, 0)

local UserName = Instance.new("TextLabel", UserInfo)
UserName.Size = UDim2.new(1, -60, 1, 0)
UserName.Position = UDim2.new(0, 55, 0, 0)
UserName.Text = "Hola,\n" .. LocalPlayer.Name
UserName.TextColor3 = Color3.new(1, 1, 1)
UserName.Font = Enum.Font.GothamBold
UserName.TextSize = 12
UserName.BackgroundTransparency = 1
UserName.TextXAlignment = Enum.TextXAlignment.Left

-- SECCIÓN DE BOTONES
local BtnList = Instance.new("ScrollingFrame", MainFrame)
BtnList.Size = UDim2.new(1, -20, 1, -130)
BtnList.Position = UDim2.new(0, 10, 0, 60)
BtnList.BackgroundTransparency = 1
BtnList.ScrollBarThickness = 0

local Layout = Instance.new("UIListLayout", BtnList)
Layout.Padding = UDim.new(0, 10)
Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function CreateActionBtn(txt, color)
    local b = Instance.new("TextButton", BtnList)
    b.Size = UDim2.new(0.9, 0, 0, 50)
    b.Text = txt
    b.BackgroundColor3 = color
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 16
    Instance.new("UICorner", b)
    return b
end

local MagnetBtn = CreateActionBtn("🧲 IMÁN DE MONEDAS: OFF", Color3.fromRGB(40, 40, 50))
local EspBtn = CreateActionBtn("👁️ ACTIVAR ESP ROLES", Color3.fromRGB(40, 40, 50))
local ShotBtn = CreateActionBtn("🎯 AUTO-SHOT (GUN)", Color3.fromRGB(40, 40, 50))
local KillAll = CreateActionBtn("💀 COMBATE: KILL ALL", Color3.fromRGB(80, 20, 20))

-- VENTANA DE ADVERTENCIA (Súper Clara)
local WarnFrame = Instance.new("Frame", ScreenGui)
WarnFrame.Size = UDim2.new(0, 320, 0, 160)
WarnFrame.Position = UDim2.new(0.5, -160, 0.5, -80)
WarnFrame.BackgroundColor3 = Color3.fromRGB(25, 10, 10)
WarnFrame.Visible = false
Instance.new("UICorner", WarnFrame)
Instance.new("UIStroke", WarnFrame).Thickness = 2

local WarnText = Instance.new("TextLabel", WarnFrame)
WarnText.Size = UDim2.new(1, 0, 0.6, 0)
WarnText.Text = "¿ESTÁS SEGURO DE DESTRUIR ESTE SCRIPT?\n(DerekBloxl Hub se cerrará)"
WarnText.TextColor3 = Color3.new(1, 1, 1)
WarnText.Font = Enum.Font.GothamBold
WarnText.BackgroundTransparency = 1

local YesBtn = Instance.new("TextButton", WarnFrame)
YesBtn.Text = "SÍ, CERRAR"
YesBtn.Size = UDim2.new(0.4, 0, 0, 35)
YesBtn.Position = UDim2.new(0.05, 0, 0.7, 0)
YesBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
YesBtn.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", YesBtn)

local NoBtn = Instance.new("TextButton", WarnFrame)
NoBtn.Text = "CANCELAR"
NoBtn.Size = UDim2.new(0.4, 0, 0, 35)
NoBtn.Position = UDim2.new(0.55, 0, 0.7, 0)
NoBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
NoBtn.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", NoBtn)

--- FUNCIONALIDAD POSITIVA ---

CloseBtn.MouseButton1Click:Connect(function() WarnFrame.Visible = true end)
NoBtn.MouseButton1Click:Connect(function() WarnFrame.Visible = false end)
YesBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

MinBtn.MouseButton1Click:Connect(function()
    BtnList.Visible = not BtnList.Visible
    UserInfo.Visible = BtnList.Visible
    MainFrame:TweenSize(BtnList.Visible and UDim2.new(0, 500, 0, 360) or UDim2.new(0, 500, 0, 50), "Out", "Back", 0.4)
end)

-- Imán de Monedas Pro
MagnetBtn.MouseButton1Click:Connect(function()
    _G.CoinMagnet = not _G.CoinMagnet
    MagnetBtn.Text = _G.CoinMagnet and "🧲 IMÁN: ACTIVADO" or "🧲 IMÁN DE MONEDAS: OFF"
    MagnetBtn.BackgroundColor3 = _G.CoinMagnet and Color3.fromRGB(0, 150, 70) or Color3.fromRGB(40, 40, 50)
    task.spawn(function()
        while _G.CoinMagnet do
            for _, v in pairs(workspace:GetDescendants()) do
                if v.Name == "Coin_Server" or v.Name == "Coin" then
                    if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        v.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
                    end
                end
            end
            task.wait(0.1)
        end
    end)
end)

-- ESP de Roles Optimizado
EspBtn.MouseButton1Click:Connect(function()
    EspBtn.Text = "👁️ ESP ACTIVADO"
    RunService.RenderStepped:Connect(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local h = p.Character:FindFirstChild("Highlight") or Instance.new("Highlight", p.Character)
                if p.Backpack:FindFirstChild("Knife") or p.Character:FindFirstChild("Knife") then
                    h.FillColor = Color3.new(1, 0, 0)
                elseif p.Backpack:FindFirstChild("Gun") or p.Character:FindFirstChild("Gun") then
                    h.FillColor = Color3.new(0, 0, 1)
                else h.FillColor = Color3.new(0, 1, 0) end
            end
        end
    end)
end)

-- Auto-Shot (Aparece el botón circular que pediste antes)
local ShotCircle = Instance.new("TextButton", ScreenGui)
ShotCircle.Size = UDim2.new(0, 90, 0, 90)
ShotCircle.Position = UDim2.new(0.85, 0, 0.7, 0)
ShotCircle.BackgroundColor3 = Color3.fromRGB(255, 0, 50)
ShotCircle.Text = "SHOT"
ShotCircle.TextColor3 = Color3.new(1,1,1)
ShotCircle.Visible = false
Instance.new("UICorner", ShotCircle).CornerRadius = UDim.new(1,0)

ShotBtn.MouseButton1Click:Connect(function()
    _G.AutoShotEnabled = not _G.AutoShotEnabled
    ShotCircle.Visible = _G.AutoShotEnabled
    ShotBtn.BackgroundColor3 = _G.AutoShotEnabled and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(40, 40, 50)
end)

ShotCircle.MouseButton1Click:Connect(function()
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character and (p.Backpack:FindFirstChild("Knife") or p.Character:FindFirstChild("Knife")) then
            local gun = LocalPlayer.Character:FindFirstChild("Gun") or LocalPlayer.Backpack:FindFirstChild("Gun")
            if gun then
                LocalPlayer.Character.Humanoid:EquipTool(gun)
                gun.KnifeServer.ShootGun:InvokeServer(p.Character.HumanoidRootPart.Position)
            end
        end
    end
end)

