-- Minuzin Hub | Drone Universal FE (Versão Estável Mobile)
-- Dono: minuzin | Discord: https://discord.gg/GY2FRPtJF

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local Camera = Workspace.CurrentCamera or Workspace:WaitForChild("Camera")

-- Função segura para proteger GUI no Mobile
local function ObterContainerGui()
    local ok, core = pcall(function()
        return game:GetService("CoreGui")
    end)
    if ok and core then
        local teste = Instance.new("Folder")
        local podeUsarCore = pcall(function()
            teste.Parent = core
            teste:Destroy()
        end)
        if podeUsarCore then
            return core
        end
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local GuiContainer = ObterContainerGui()

-- Carregar WindUI com segurança
local WindUI = nil
pcall(function()
    local codigoWind = game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua", true)
    if codigoWind and #codigoWind > 100 then
        local fn = loadstring(codigoWind)
        if type(fn) == "function" then
            WindUI = fn()
        end
    end
end)

-- Variáveis de Estado
local DroneAtivo = false
local ModoFEVisivel = false
local VelocidadeDrone = 40
local ShiftLockAtivo = false
local ShiftTravado = false
local ESPAtivo = false
local DetectarStun = true

local DroneModel = nil
local DroneCore = nil
local Helices = {}
local DroneConexao = nil
local ESPConexao = nil
local ShiftLockConexao = nil

local SubirPressionado = false
local DescerPressionado = false

-- ==========================================
-- BOTÕES DE CONTROLE NA TELA (MOBILE)
-- ==========================================
local ControlesGui = Instance.new("ScreenGui")
ControlesGui.Name = "MinuzinControlesMobile"
ControlesGui.ResetOnSpawn = false
ControlesGui.IgnoreGuiInset = true
ControlesGui.Enabled = false
ControlesGui.Parent = GuiContainer

local function CriarBotaoTela(nome, texto, pos, cor)
    local btn = Instance.new("TextButton")
    btn.Name = nome
    btn.Size = UDim2.new(0, 64, 0, 64)
    btn.Position = pos
    btn.BackgroundColor3 = cor
    btn.BackgroundTransparency = 0.2
    btn.Text = texto
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.ZIndex = 20
    btn.Parent = ControlesGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Thickness = 1.5
    stroke.Parent = btn

    return btn
end

local BtnSubir = CriarBotaoTela("BtnSubir", "SUBIR", UDim2.new(1, -85, 0.45, -75), Color3.fromRGB(0, 160, 255))
local BtnDescer = CriarBotaoTela("BtnDescer", "DESCER", UDim2.new(1, -85, 0.45, 5), Color3.fromRGB(240, 75, 75))
local BtnShift = CriarBotaoTela("BtnShift", "SHIFT", UDim2.new(1, -85, 0.45, 85), Color3.fromRGB(120, 80, 255))
BtnShift.Visible = false

BtnSubir.MouseButton1Down:Connect(function() SubirPressionado = true end)
BtnSubir.MouseButton1Up:Connect(function() SubirPressionado = false end)
BtnSubir.MouseLeave:Connect(function() SubirPressionado = false end)

BtnDescer.MouseButton1Down:Connect(function() DescerPressionado = true end)
BtnDescer.MouseButton1Up:Connect(function() DescerPressionado = false end)
BtnDescer.MouseLeave:Connect(function() DescerPressionado = false end)

BtnShift.MouseButton1Click:Connect(function()
    ShiftTravado = not ShiftTravado
    BtnShift.BackgroundColor3 = ShiftTravado and Color3.fromRGB(0, 220, 120) or Color3.fromRGB(120, 80, 255)
end)

-- ==========================================
-- CONSTRUÇÃO DO DRONE COM PEÇAS
-- ==========================================
local function CriarModeloDrone(posInicial)
    if DroneModel then
        pcall(function() DroneModel:Destroy() end)
        DroneModel = nil
    end
    Helices = {}

    local modelo = Instance.new("Model")
    modelo.Name = "MinuzinDroneModel"
    modelo.Parent = Workspace

    local core = Instance.new("Part")
    core.Name = "DroneCore"
    core.Size = Vector3.new(2.2, 0.6, 2.8)
    core.CFrame = CFrame.new(posInicial)
    core.Anchored = true
    core.CanCollide = false
    core.Material = Enum.Material.SmoothPlastic
    core.Color = Color3.fromRGB(25, 25, 32)
    core.Parent = modelo

    local lente = Instance.new("Part")
    lente.Name = "DroneCameraLens"
    lente.Size = Vector3.new(0.7, 0.35, 0.35)
    lente.Anchored = true
    lente.CanCollide = false
    lente.Material = Enum.Material.Neon
    lente.Color = Color3.fromRGB(0, 220, 255)
    lente.Parent = modelo

    local configBracos = {
        {offset = Vector3.new(1.5, 0.1, 1.5), rot = math.rad(45), led = Color3.fromRGB(0, 255, 110)},
        {offset = Vector3.new(-1.5, 0.1, 1.5), rot = math.rad(-45), led = Color3.fromRGB(0, 255, 110)},
        {offset = Vector3.new(1.5, 0.1, -1.5), rot = math.rad(-45), led = Color3.fromRGB(255, 55, 55)},
        {offset = Vector3.new(-1.5, 0.1, -1.5), rot = math.rad(45), led = Color3.fromRGB(255, 55, 55)},
    }

    local pecas = {}

    for i, item in ipairs(configBracos) do
        local braco = Instance.new("Part")
        braco.Name = "Braco_" .. i
        braco.Size = Vector3.new(0.3, 0.25, 2.2)
        braco.Anchored = true
        braco.CanCollide = false
        braco.Material = Enum.Material.Metal
        braco.Color = Color3.fromRGB(50, 50, 58)
        braco.Parent = modelo

        local motor = Instance.new("Part")
        motor.Name = "Motor_" .. i
        motor.Shape = Enum.PartType.Cylinder
        motor.Size = Vector3.new(0.45, 0.5, 0.5)
        motor.Anchored = true
        motor.CanCollide = false
        motor.Material = Enum.Material.Neon
        motor.Color = item.led
        motor.Parent = modelo

        local helice = Instance.new("Part")
        helice.Name = "Helice_" .. i
        helice.Size = Vector3.new(1.8, 0.05, 0.25)
        helice.Anchored = true
        helice.CanCollide = false
        helice.Material = Enum.Material.SmoothPlastic
        helice.Color = Color3.fromRGB(220, 220, 220)
        helice.Transparency = 0.2
        helice.Parent = modelo

        table.insert(pecas, {
            braco = braco,
            motor = motor,
            offset = item.offset,
            rot = item.rot
        })

        table.insert(Helices, {
            parte = helice,
            offset = item.offset + Vector3.new(0, 0.3, 0),
            fase = i * 0.7
        })
    end

    DroneModel = modelo
    DroneCore = core
    return lente, pecas
end

local function AtualizarVisibilidadeBotoes()
    ControlesGui.Enabled = DroneAtivo or ShiftLockAtivo
    BtnSubir.Visible = DroneAtivo
    BtnDescer.Visible = DroneAtivo
    BtnShift.Visible = ShiftLockAtivo
end

local function ToggleDrone(estado)
    DroneAtivo = estado
    AtualizarVisibilidadeBotoes()

    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if DroneAtivo then
        if not hrp then
            DroneAtivo = false
            AtualizarVisibilidadeBotoes()
            return
        end

        if not ModoFEVisivel then
            pcall(function() hrp.Anchored = true end)
        end

        local lente, pecas = CriarModeloDrone(hrp.Position + Vector3.new(0, 5, 0))
        Camera = Workspace.CurrentCamera
        Camera.CameraSubject = DroneCore

        local anguloHelice = 0

        if DroneConexao then DroneConexao:Disconnect() end
        DroneConexao = RunService.RenderStepped:Connect(function(dt)
            if not DroneAtivo or not DroneCore then return end

            local currentChar = LocalPlayer.Character
            local currentHrp = currentChar and currentChar:FindFirstChild("HumanoidRootPart")
            local currentHum = currentChar and currentChar:FindFirstChildOfClass("Humanoid")

            Camera = Workspace.CurrentCamera
            local camCF = Camera.CFrame
            local lookFlat = Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z)
            local rightFlat = Vector3.new(camCF.RightVector.X, 0, camCF.RightVector.Z)

            if lookFlat.Magnitude > 0 then lookFlat = lookFlat.Unit end
            if rightFlat.Magnitude > 0 then rightFlat = rightFlat.Unit end

            local moveDir = currentHum and currentHum.MoveDirection or Vector3.new(0, 0, 0)
            local dirHorizontal = moveDir.Magnitude > 0 and moveDir.Unit or Vector3.new(0, 0, 0)

            local vertical = 0
            if SubirPressionado or UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                vertical = vertical + 1
            end
            if DescerPressionado or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                vertical = vertical - 1
            end

            local deltaMov = dirHorizontal + Vector3.new(0, vertical, 0)
            if deltaMov.Magnitude > 0 then
                deltaMov = deltaMov.Unit * VelocidadeDrone * dt
            end

            local novaPos = DroneCore.Position + deltaMov
            local alvoOlhar = novaPos + (lookFlat.Magnitude > 0 and lookFlat or Vector3.new(0, 0, -1))
            local baseCF = CFrame.lookAt(novaPos, alvoOlhar)

            local inclinaZ = -dirHorizontal:Dot(rightFlat) * math.rad(18)
            local inclinaX = -dirHorizontal:Dot(lookFlat) * math.rad(18)
            DroneCore.CFrame = baseCF * CFrame.Angles(inclinaX, 0, inclinaZ)

            lente.CFrame = DroneCore.CFrame * CFrame.new(0, -0.05, -1.45)

            for _, p in ipairs(pecas) do
                p.braco.CFrame = DroneCore.CFrame * CFrame.new(p.offset * 0.55) * CFrame.Angles(0, p.rot, 0)
                p.motor.CFrame = DroneCore.CFrame * CFrame.new(p.offset) * CFrame.Angles(0, 0, math.rad(90))
            end

            anguloHelice = anguloHelice + (38 * dt)
            for _, h in ipairs(Helices) do
                h.parte.CFrame = DroneCore.CFrame * CFrame.new(h.offset) * CFrame.Angles(0, anguloHelice + h.fase, 0)
            end

            if ModoFEVisivel and currentHrp then
                pcall(function()
                    currentHrp.Anchored = false
                    currentHrp.AssemblyLinearVelocity = Vector3.zero
                    currentHrp.CFrame = DroneCore.CFrame
                end)
            end
        end)
    else
        if DroneConexao then
            DroneConexao:Disconnect()
            DroneConexao = nil
        end
        if DroneModel then
            pcall(function() DroneModel:Destroy() end)
            DroneModel = nil
        end
        if hrp then
            pcall(function()
                hrp.Anchored = false
                hrp.AssemblyLinearVelocity = Vector3.zero
            end)
        end
        if hum then
            Camera.CameraSubject = hum
        end
    end
end

-- ==========================================
-- SHIFT LOCK UNIVERSAL (MOBILE)
-- ==========================================
local function ToggleShiftLock(estado)
    ShiftLockAtivo = estado
    ShiftTravado = estado
    AtualizarVisibilidadeBotoes()
    BtnShift.BackgroundColor3 = ShiftTravado and Color3.fromRGB(0, 220, 120) or Color3.fromRGB(120, 80, 255)

    if estado then
        if ShiftLockConexao then ShiftLockConexao:Disconnect() end
        ShiftLockConexao = RunService.RenderStepped:Connect(function()
            if not ShiftLockAtivo or not ShiftTravado or DroneAtivo then return end
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum then
                hum.AutoRotate = false
                Camera = Workspace.CurrentCamera
                local look = Camera.CFrame.LookVector
                local flat = Vector3.new(look.X, 0, look.Z)
                if flat.Magnitude > 0 then
                    hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + flat.Unit)
                end
            end
        end)
    else
        if ShiftLockConexao then
            ShiftLockConexao:Disconnect()
            ShiftLockConexao = nil
        end
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = true end
    end
end

-- ==========================================
-- ESP + DETECTOR DE STUN
-- ==========================================
local function EstaStunado(char, hum)
    if not DetectarStun then return false end
    if hum.PlatformStand or hum.Sit then return true end
    if hum.WalkSpeed > 0 and hum.WalkSpeed <= 4 then return true end
    if hum.JumpPower == 0 and hum.JumpHeight == 0 then return true end

    for _, nomeAttr in ipairs({"Stun", "Stunned", "Ragdoll", "Ragdolled", "Freeze", "Frozen", "Hitstun", "Combo"}) do
        if char:GetAttribute(nomeAttr) == true then
            return true
        end
    end

    for _, obj in ipairs(char:GetChildren()) do
        local n = obj.Name:lower()
        if n:find("stun") or n:find("ragdoll") or n:find("freeze") or n:find("hit") then
            return true
        end
    end

    return false
end

local function LimparESP()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr.Character then
            local hl = plr.Character:FindFirstChild("MinuzinHL")
            if hl then hl:Destroy() end
            local head = plr.Character:FindFirstChild("Head")
            local tag = head and head:FindFirstChild("MinuzinTag")
            if tag then tag:Destroy() end
        end
    end
end

local function ToggleESP(estado)
    ESPAtivo = estado
    if not estado then
        if ESPConexao then ESPConexao:Disconnect() ESPConexao = nil end
        LimparESP()
        return
    end

    ESPConexao = RunService.Heartbeat:Connect(function()
        if not ESPAtivo then return end
        local meuHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local char = plr.Character
                local hum = char:FindFirstChildOfClass("Humanoid")
                local head = char:FindFirstChild("Head")
                local hrp = char:FindFirstChild("HumanoidRootPart")

                if hum and head and hrp and hum.Health > 0 then
                    local stunado = EstaStunado(char, hum)
                    local cor = stunado and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(255, 65, 65)

                    local hl = char:FindFirstChild("MinuzinHL")
                    if not hl then
                        hl = Instance.new("Highlight")
                        hl.Name = "MinuzinHL"
                        hl.FillTransparency = 0.5
                        hl.OutlineTransparency = 0
                        hl.Parent = char
                    end
                    hl.FillColor = cor
                    hl.OutlineColor = stunado and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(255, 110, 110)

                    local tag = head:FindFirstChild("MinuzinTag")
                    if not tag then
                        tag = Instance.new("BillboardGui")
                        tag.Name = "MinuzinTag"
                        tag.Size = UDim2.new(0, 210, 0, 48)
                        tag.StudsOffset = Vector3.new(0, 2.8, 0)
                        tag.AlwaysOnTop = true
                        tag.Parent = head

                        local lbl = Instance.new("TextLabel")
                        lbl.Name = "Texto"
                        lbl.Size = UDim2.new(1, 0, 1, 0)
                        lbl.BackgroundTransparency = 1
                        lbl.Font = Enum.Font.GothamBold
                        lbl.TextSize = 13
                        lbl.TextStrokeTransparency = 0
                        lbl.Parent = tag
                    end

                    local dist = meuHrp and math.floor((meuHrp.Position - hrp.Position).Magnitude) or 0
                    local lbl = tag:FindFirstChild("Texto")
                    if lbl then
                        lbl.TextColor3 = cor
                        if stunado then
                            lbl.Text = string.format("[⚡ STUNNED ⚡]\n%s | HP: %d | %dm", plr.DisplayName, math.floor(hum.Health), dist)
                        else
                            lbl.Text = string.format("%s | HP: %d | %dm", plr.DisplayName, math.floor(hum.Health), dist)
                        end
                    end
                else
                    local hl = char:FindFirstChild("MinuzinHL")
                    if hl then hl:Destroy() end
                end
            end
        end
    end)
end

-- ==========================================
-- INTERFACE WINDUI (COM FALLBACK SE NECESSÁRIO)
-- ==========================================
local abriuWindUI = false

if WindUI then
    pcall(function()
        local Window = WindUI:CreateWindow({
            Title = "Minuzin Hub | Drone FE",
            Icon = "plane",
            Author = "Dono: minuzin",
            Folder = "MinuzinHub_Drone",
            Size = UDim2.fromOffset(500, 360),
            Transparent = true,
            Theme = "Dark",
        })

        pcall(function()
            WindUI:Notify({
                Title = "Minuzin Hub Ativo!",
                Content = "Dono: minuzin | Discord: https://discord.gg/GY2FRPtJF",
                Duration = 6,
            })
        end)

        local TabInicio = Window:Tab({ Title = "Início", Icon = "home" })
        TabInicio:Paragraph({
            Title = "Minuzin Hub - Drone Universal FE",
            Desc = "Dono: minuzin\nDiscord: https://discord.gg/GY2FRPtJF"
        })
        TabInicio:Button({
            Title = "Copiar Link do Discord",
            Desc = "https://discord.gg/GY2FRPtJF",
            Callback = function()
                if setclipboard then
                    pcall(function() setclipboard("https://discord.gg/GY2FRPtJF") end)
                end
            end
        })

        local TabDrone = Window:Tab({ Title = "Drone", Icon = "plane" })
        TabDrone:Toggle({
            Title = "Ativar Drone FE",
            Desc = "Cria o drone com peças e abre botões SUBIR/DESCER",
            Default = false,
            Callback = ToggleDrone
        })
        TabDrone:Toggle({
            Title = "Modo FE Físico (Outros Veem)",
            Desc = "Move seu personagem junto com o drone",
            Default = false,
            Callback = function(v)
                ModoFEVisivel = v
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if DroneAtivo and hrp and not v then
                    pcall(function() hrp.Anchored = true end)
                end
            end
        })
        TabDrone:Slider({
            Title = "Velocidade do Drone",
            Desc = "0 até 100",
            Step = 1,
            Value = { Min = 0, Max = 100, Default = 40 },
            Callback = function(v)
                VelocidadeDrone = v
            end
        })

        local TabExtra = Window:Tab({ Title = "ESP & Shift", Icon = "eye" })
        TabExtra:Toggle({
            Title = "Shift Lock Mobile",
            Desc = "Trava mira + botão SHIFT na tela",
            Default = false,
            Callback = ToggleShiftLock
        })
        TabExtra:Toggle({
            Title = "ESP Jogadores",
            Desc = "Mostra jogadores através das paredes",
            Default = false,
            Callback = ToggleESP
        })
        TabExtra:Toggle({
            Title = "Detector de Stun",
            Desc = "Destaca em amarelo quando o jogador está em stun",
            Default = true,
            Callback = function(v)
                DetectarStun = v
            end
        })

        abriuWindUI = true
    end)
end

-- Menu alternativo garantido caso o WindUI não abra no executor
if not abriuWindUI then
    local MenuFallback = Instance.new("ScreenGui")
    MenuFallback.Name = "MinuzinHubFallback"
    MenuFallback.ResetOnSpawn = false
    MenuFallback.IgnoreGuiInset = true
    MenuFallback.Parent = GuiContainer

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 290, 0, 310)
    Frame.Position = UDim2.new(0.5, -145, 0.5, -155)
    Frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    Frame.BorderSizePixel = 0
    Frame.Active = true
    Frame.Draggable = true
    Frame.Parent = MenuFallback
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)

    local Titulo = Instance.new("TextLabel")
    Titulo.Size = UDim2.new(1, -40, 0, 44)
    Titulo.Position = UDim2.new(0, 10, 0, 0)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "Minuzin Hub | Dono: minuzin\ndiscord.gg/GY2FRPtJF"
    Titulo.TextColor3 = Color3.fromRGB(255, 255, 255)
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextSize = 12
    Titulo.TextXAlignment = Enum.TextXAlignment.Left
    Titulo.Parent = Frame

    local Fechar = Instance.new("TextButton")
    Fechar.Size = UDim2.new(0, 28, 0, 28)
    Fechar.Position = UDim2.new(1, -34, 0, 8)
    Fechar.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
    Fechar.Text = "X"
    Fechar.TextColor3 = Color3.fromRGB(255, 255, 255)
    Fechar.Font = Enum.Font.GothamBold
    Fechar.Parent = Frame
    Instance.new("UICorner", Fechar).CornerRadius = UDim.new(0, 6)
    Fechar.MouseButton1Click:Connect(function() Frame.Visible = not Frame.Visible end)

    local yPos = 52
    local function AddToggle(texto, callback)
        local ativo = false
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, -20, 0, 34)
        b.Position = UDim2.new(0, 10, 0, yPos)
        b.BackgroundColor3 = Color3.fromRGB(38, 38, 48)
        b.Text = texto .. ": OFF"
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 12
        b.Parent = Frame
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
        b.MouseButton1Click:Connect(function()
            ativo = not ativo
            b.Text = texto .. ": " .. (ativo and "ON" or "OFF")
            b.BackgroundColor3 = ativo and Color3.fromRGB(0, 150, 100) or Color3.fromRGB(38, 38, 48)
            callback(ativo)
        end)
        yPos = yPos + 40
    end

    AddToggle("Drone FE", ToggleDrone)
    AddToggle("Modo FE Físico", function(v) ModoFEVisivel = v end)
    AddToggle("Shift Lock", ToggleShiftLock)
    AddToggle("ESP + Stun", ToggleESP)

    local VelBtn = Instance.new("TextButton")
    VelBtn.Size = UDim2.new(1, -20, 0, 34)
    VelBtn.Position = UDim2.new(0, 10, 0, yPos)
    VelBtn.BackgroundColor3 = Color3.fromRGB(50, 70, 130)
    VelBtn.Text = "Velocidade Drone: " .. VelocidadeDrone .. " (Toque p/ mudar)"
    VelBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    VelBtn.Font = Enum.Font.GothamBold
    VelBtn.TextSize = 11
    VelBtn.Parent = Frame
    Instance.new("UICorner", VelBtn).CornerRadius = UDim.new(0, 6)
    VelBtn.MouseButton1Click:Connect(function()
        VelocidadeDrone = VelocidadeDrone + 20
        if VelocidadeDrone > 100 then VelocidadeDrone = 0 end
        VelBtn.Text = "Velocidade Drone: " .. VelocidadeDrone .. " (Toque p/ mudar)"
    end)
end
