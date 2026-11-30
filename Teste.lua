-- ================================================================
--  FANTASMA1L HUB v54 (sem Buraco Negro / Fly / Tornado; Gojo com modelo)
--  Brookhaven Edition carregado separado (sem código visível aqui)
--  → executa primeiro, depois sobe o painel admin
-- ================================================================
pcall(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/feijaocomfarinha869-collab/Fantasma1l-hub/refs/heads/main/hub2.lua"))()
end)

-- ================================================================
--  PAINEL ADMIN (WindUI) — carrega logo após o hub acima
-- ================================================================
--[[
    ==========================================================
    FANTASMA1L HUB - COMPLETO UNIFICADO v51
    (+ LOCUST COM REDE | POOLROOMS | PREFIXO ; | TORNADO EF5
     | IMAGENS CORRIGIDAS | EXPANSAO DE DOMINIO DO GOJO)
    ==========================================================
]]--

local Players            = game:GetService("Players")
local TextChatService    = game:GetService("TextChatService")
local StarterGui         = game:GetService("StarterGui")
local ReplicatedStorage  = game:GetService("ReplicatedStorage")
local Lighting           = game:GetService("Lighting")
local RunService         = game:GetService("RunService")
local UserInputService   = game:GetService("UserInputService")
local PathfindingService = game:GetService("PathfindingService")
local LocalPlayer        = Players.LocalPlayer

-- ================== WHITELIST ==================
local WHITELIST = {
    -- DONO
    ["renegado6661l"]             = { Role = "DONO" },
    
    -- SUB DONO (2 VAGAS)
    ["BaconSigmaaura67420"]  = { Role = "SUB DONO" },
    ["darkADM_ofc"]  = { Role = "SUB DONO" },
    
    -- ADMS (9 VAGAS)
    ["Fantasma1l40"]       = { Role = "ADM" },
    ["PREENCHA_AQUI_ADM_2"]       = { Role = "ADM" },
    ["PREENCHA_AQUI_ADM_3"]       = { Role = "ADM" },
    ["PREENCHA_AQUI_ADM_4"]       = { Role = "ADM" },
    ["PREENCHA_AQUI_ADM_5"]       = { Role = "ADM" },
    ["PREENCHA_AQUI_ADM_6"]       = { Role = "ADM" },
    ["PREENCHA_AQUI_ADM_7"]       = { Role = "ADM" },
    ["PREENCHA_AQUI_ADM_8"]       = { Role = "ADM" },
    ["PREENCHA_AQUI_ADM_9"]       = { Role = "ADM" },
}

local NETWORK_ROLES = {}
local REQUIRE_WHITELIST = true
local IS_ADMIN, MY_ROLE = false, "USER"

-- Verifica o nome ignorando maiúsculas e minúsculas
local myNameLower = string.lower(LocalPlayer.Name)
local entry = nil

for name, data in pairs(WHITELIST) do
    if string.lower(name) == myNameLower then
        entry = data
        break
    end
end

if entry then
    IS_ADMIN = true
    MY_ROLE = entry.Role
end

if IS_ADMIN then print("[Fantasma1l Hub] Modo: ADMIN - " .. MY_ROLE) end

-- ================== IDs ==================
local ICON_ID          = "rbxassetid://72455921762458"
local CUSTOM_ANIM_ID   = "rbxassetid://15489784732"
local SKYLINE_MODEL_ID = 96341548276150
local HDPAINEL_MODEL_ID = "857927023"   -- modelo colocado pelo ;hdpainel (só aparece pra você)
local SUK_SHRINE       = "18726352770"
local SUK_CUTS         = "17225837968"
local SUK_AUDIO        = "rbxassetid://6590147536"
local SHRINE_Y         = 13
local SUK_SHRINE_MODEL = 16303278003
local SUK_MESH_BASE    = "14741511539"
local SUK_TEX_BASE     = "14741577814"
local SUK_MESH_TEETH   = "14741511361"
local SUK_TEX_TEETH    = "14741606287"
local SUK_MESH_SKULLS  = "14741511460"
local SUK_TEX_SKULLS   = "14741593918"
local SUK_MESH_HORNS   = "14741511478"
local SUK_TEX_HORNS    = "14741553001"
local SUK_SKYBOX         = "95851846624912"
local WINGS_ID         = "123746248186771"
local HALO1_ID         = "75992910653222"
local HALO2_ID         = "105905055095426"
local FLY_IDLE         = "rbxassetid://98353973763565"
local FLY_MOVE         = "rbxassetid://134861929761233"
local KAMUI_IMG        = "rbxassetid://110456504694881"
local KAMUI_SND        = "rbxassetid://997057912"
local TACO_ID          = "5132229429"
local TACO_SOUND_ID    = "142376088"   -- som que cai do céu junto com os tacos
local OUTLET_MODEL_ID  = "112967019690019"

local LIFEFORM_IMG     = "rbxassetid://92640402847884"
local LIFEFORM_SOUND   = "rbxassetid://1840320106"
local BACKROOMS_MUSIC  = "rbxassetid://7009793551"

local DRAWING_IDS = {
    "rbxassetid://124381749642171",
    "rbxassetid://92443187697064",
    "rbxassetid://73774479856131",
    "rbxassetid://102128184178316",
}

local JUMPS = {
    ["JUMPSCARE_1"] = { Img = "rbxassetid://80832692858099",  Snd = "rbxassetid://6754147732" },
    ["JUMPSCARE_2"] = { Img = "rbxassetid://73907265132523",  Snd = "rbxassetid://8819324666" },
    ["JUMPSCARE_3"] = { Img = "rbxassetid://129901898312338", Snd = "rbxassetid://5410084802" },
}

local MEMES = {
    MEME1 = "4710801040", MEME2 = "6090344677", MEME3 = "1107231023",
    MEME4 = "1159595282", MEME5 = "8373881918",
}

local TEX_WALL        = "rbxassetid://133566929836216"
local TEX_CEILING     = "rbxassetid://81871305628274"
local TEX_FLOOR       = "rbxassetid://129329284263154"

-- ================== ESTADO ==================
local kamuiEnabled       = false
local kamuiFolder        = nil
local kamuiSize          = Vector3.new(700, 400, 700)
local activeScriptUsers  = { [LocalPlayer.Name] = true }
local selectedPlayerName = LocalPlayer.Name
local customChatText     = ""
local isControlling      = false
local flyWingsActive     = false
local flyConnections     = {}
local wingsModel, halo1Model, halo2Model
local lifeformState      = { model = nil, active = false }
local castigoState       = nil   -- { returnCFrame, oldWS, oldJP, conn } enquanto VOCÊ está preso no Castigo
local CASTIGO_IMG_ID     = "131737343653758"   -- imagem que cobre os lados, o chão e o teto da caixa do Castigo

-- ================== HELPERS ==================
local function notify(t, txt)
    pcall(function() StarterGui:SetCore("SendNotification", { Title = t, Text = txt, Duration = 5 }) end)
end

local function getRealImageIdDelta(id)
    local cleanId = tostring(id):match("%d+")
    if not cleanId then return "rbxassetid://" .. id end
    return "rbxassetid://" .. cleanId
end

-- >>> CORREÇÃO DAS IMAGENS: converte ID de Decal em textura de imagem <<<
local imageCache = {}
local function resolveImage(id)
    local clean = tostring(id):match("%d+")
    if not clean then return tostring(id) end
    if imageCache[clean] then return imageCache[clean] end

    local fallback = "rbxassetid://" .. clean
    local result = fallback
    local objs
    local ok, r = pcall(function() return game:GetObjects(fallback) end)
    if ok and r and r[1] then objs = r end
    if not objs then
        local ok2, m = pcall(function() return game:GetService("InsertService"):LoadAsset(tonumber(clean)) end)
        if ok2 and m then objs = m:GetChildren() end
    end
    if objs and objs[1] then
        local o = objs[1]
        local tex
        if o:IsA("Decal") or o:IsA("Texture") then
            tex = o.Texture
        elseif o:IsA("ImageLabel") or o:IsA("ImageButton") then
            tex = o.Image
        else
            local d = o:FindFirstChildWhichIsA("Decal", true) or o:FindFirstChildWhichIsA("Texture", true)
            if d then tex = d.Texture end
        end
        if tex and tex ~= "" then result = tex end
        pcall(function() o:Destroy() end)
    end

    imageCache[clean] = result
    return result
end

-- pré-carrega as imagens (evita atraso no jumpscare/kamui)
task.spawn(function()
    for _, id in ipairs({ KAMUI_IMG, LIFEFORM_IMG, ICON_ID }) do pcall(resolveImage, id) end
    for _, j in pairs(JUMPS) do pcall(resolveImage, j.Img) end
end)

local function safePlayAnimation(character, animId)
    if not character then return nil end
    local hum = character:FindFirstChild("Humanoid")
    local anim = hum and hum:FindFirstChild("Animator")
    if not anim then return nil end
    local a = Instance.new("Animation")
    a.AnimationId = animId
    local ok, track = pcall(function() return anim:LoadAnimation(a) end)
    if ok and track then track:Play() return track end
    return nil
end

local function fetchAssetAsModel(id)
    local s, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
    if s and objs and #objs > 0 then
        local m = Instance.new("Model")
        for _, o in ipairs(objs) do o.Parent = m end
        if not m.PrimaryPart then m.PrimaryPart = m:FindFirstChildWhichIsA("BasePart", true) end
        return m
    end
    return nil
end

local function makeModelFallSlowly(model)
    task.spawn(function()
        while model and model.Parent do
            for _, p in ipairs(model:GetDescendants()) do
                if p:IsA("BasePart") and not p.Anchored then
                    p.AssemblyLinearVelocity = Vector3.new(0, -7, 0)
                end
            end
            task.wait(0.1)
        end
    end)
end

local function sendNetCmd(cmd)
    pcall(function()
        if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            local ch = TextChatService:FindFirstChild("TextChannels") and TextChatService.TextChannels:FindFirstChild("RBXGeneral")
            if ch then ch:SendAsync(cmd) end
        else
            local sayReq = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
                and ReplicatedStorage.DefaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")
            if sayReq then sayReq:FireServer(cmd, "All") end
        end
    end)
end

-- ================== TAG ==================
-- Regras:
--  * usuário comum NÃO vê a própria tag e não recebe mensagem nenhuma ao abrir o hub
--    (só recebe aviso se tiver DONO / SUB DONO / ADM no servidor);
--  * usuário vê a tag dos admins; admin vê a tag de todo mundo que usa o hub (e a própria).
FantasmaTag = { enabled = true, colorIdx = nil, peers = {}, hooked = {}, aliases = {}, usedAlias = {}, wl = {}, lastAnnounce = 0 }
for name, data in pairs(WHITELIST) do FantasmaTag.wl[string.lower(name)] = data.Role end

FantasmaTag.PRESETS = {
    { name = "Roxo → Azul",        a = Color3.fromRGB(168, 85, 247), b = Color3.fromRGB(59, 130, 246) },
    { name = "Dourado brilhante",  gold = true },
    { name = "Vermelho → Laranja", a = Color3.fromRGB(239, 68, 68),  b = Color3.fromRGB(251, 146, 60) },
    { name = "Verde → Ciano",      a = Color3.fromRGB(34, 197, 94),  b = Color3.fromRGB(6, 182, 212) },
    { name = "Rosa → Roxo",        a = Color3.fromRGB(236, 72, 153), b = Color3.fromRGB(139, 92, 246) },
    { name = "Azul → Ciano",       a = Color3.fromRGB(37, 99, 235),  b = Color3.fromRGB(34, 211, 238) },
    { name = "Branco → Cinza",     a = Color3.fromRGB(255, 255, 255), b = Color3.fromRGB(148, 163, 184) },
}

function FantasmaTag.presetNames()
    local t = {}
    for _, pr in ipairs(FantasmaTag.PRESETS) do table.insert(t, pr.name) end
    return t
end
function FantasmaTag.indexOf(name)
    for i, pr in ipairs(FantasmaTag.PRESETS) do if pr.name == name then return i end end
    return 1
end
function FantasmaTag.roleOf(name) return FantasmaTag.wl[string.lower(name or "")] end
function FantasmaTag.myColor() return FantasmaTag.colorIdx or (IS_ADMIN and 2 or 1) end
function FantasmaTag.colorOf(player)
    if player == LocalPlayer then return FantasmaTag.myColor() end
    local peer = FantasmaTag.peers[player.Name]
    if peer and peer.color and FantasmaTag.PRESETS[peer.color] then return peer.color end
    return FantasmaTag.roleOf(player.Name) and 2 or 1
end

function FantasmaTag.shouldShow(player)
    if not FantasmaTag.enabled then return false end
    if player == LocalPlayer then return IS_ADMIN end          -- usuário não vê a própria tag
    if not activeScriptUsers[player.Name] then return false end
    local peer = FantasmaTag.peers[player.Name]
    if peer and peer.off then return false end                 -- a pessoa desligou a tag dela
    if IS_ADMIN then return true end                           -- admin vê todos
    return FantasmaTag.roleOf(player.Name) ~= nil              -- usuário só vê admins
end

function FantasmaTag.remove(player)
    local ch = player and player.Character
    local head = ch and ch:FindFirstChild("Head")
    local old = head and head:FindFirstChild("FantasmaOverhead")
    if old then old:Destroy() end
end

function FantasmaTag.seq(...)
    local kp = {}
    for _, v in ipairs({ ... }) do table.insert(kp, ColorSequenceKeypoint.new(v[1], v[2])) end
    return ColorSequence.new(kp)
end

function FantasmaTag.build(player)
    pcall(function()
        local ch = player.Character
        local head = ch and (ch:FindFirstChild("Head") or ch:WaitForChild("Head", 3))
        if not head then return end
        local old = head:FindFirstChild("FantasmaOverhead")
        if old then old:Destroy() end

        local pr = FantasmaTag.PRESETS[FantasmaTag.colorOf(player)] or FantasmaTag.PRESETS[1]
        local role = (player == LocalPlayer and IS_ADMIN) and MY_ROLE or FantasmaTag.roleOf(player.Name)
        local text = role and ("FANTASMA1L • " .. role) or "Fantasma1l usuário"

        -- cores (dourado = preto + ouro brilhante | demais = degradê)
        local fillSeq, edgeSeq, textSeq, glow
        if pr.gold then
            fillSeq = FantasmaTag.seq({ 0, Color3.fromRGB(0, 0, 0) }, { 0.5, Color3.fromRGB(34, 26, 6) }, { 1, Color3.fromRGB(0, 0, 0) })
            edgeSeq = FantasmaTag.seq({ 0, Color3.fromRGB(184, 134, 11) }, { 0.35, Color3.fromRGB(255, 215, 0) },
                { 0.5, Color3.fromRGB(255, 250, 200) }, { 0.65, Color3.fromRGB(255, 215, 0) }, { 1, Color3.fromRGB(184, 134, 11) })
            textSeq = edgeSeq
            glow = Color3.fromRGB(255, 200, 40)
        else
            fillSeq = FantasmaTag.seq({ 0, pr.a:Lerp(Color3.new(0, 0, 0), 0.62) }, { 1, pr.b:Lerp(Color3.new(0, 0, 0), 0.62) })
            edgeSeq = FantasmaTag.seq({ 0, pr.a }, { 1, pr.b })
            textSeq = FantasmaTag.seq({ 0, pr.a:Lerp(Color3.new(1, 1, 1), 0.35) }, { 1, pr.b:Lerp(Color3.new(1, 1, 1), 0.35) })
            glow = pr.a
        end

        local bb = Instance.new("BillboardGui")
        bb.Name, bb.Adornee = "FantasmaOverhead", head
        bb.Size, bb.StudsOffset = UDim2.new(0, 268, 0, 62), Vector3.new(0, 3.4, 0)
        bb.AlwaysOnTop, bb.MaxDistance, bb.LightInfluence = true, 160, 0

        -- brilho (glow) atrás do cartão
        local gl = Instance.new("Frame", bb)
        gl.Size, gl.BackgroundTransparency = UDim2.fromScale(1, 1), 1
        Instance.new("UICorner", gl).CornerRadius = UDim.new(0, 18)
        local gs = Instance.new("UIStroke", gl)
        gs.Color, gs.Thickness, gs.Transparency = glow, 5, 0.72

        local fr = Instance.new("Frame", bb)
        fr.Position, fr.Size = UDim2.new(0, 6, 0, 6), UDim2.new(1, -12, 1, -12)
        fr.BackgroundColor3, fr.BackgroundTransparency, fr.BorderSizePixel = Color3.new(1, 1, 1), 0.05, 0
        Instance.new("UICorner", fr).CornerRadius = UDim.new(0, 14)
        local fg = Instance.new("UIGradient", fr)
        fg.Color, fg.Rotation = fillSeq, 20

        local st = Instance.new("UIStroke", fr)
        st.Thickness, st.Color = 2.2, Color3.new(1, 1, 1)
        local sg = Instance.new("UIGradient", st)
        sg.Color = edgeSeq

        -- foto de perfil do jogador
        local av = Instance.new("ImageLabel", fr)
        av.Size, av.Position, av.BackgroundColor3 = UDim2.new(0, 36, 0, 36), UDim2.new(0, 8, 0.5, -18), Color3.fromRGB(20, 20, 28)
        av.Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150"
        Instance.new("UICorner", av).CornerRadius = UDim.new(1, 0)
        local avs = Instance.new("UIStroke", av)
        avs.Thickness, avs.Color = 1.8, Color3.new(1, 1, 1)
        Instance.new("UIGradient", avs).Color = edgeSeq

        local lbl = Instance.new("TextLabel", fr)
        lbl.Size, lbl.Position, lbl.BackgroundTransparency = UDim2.new(1, -58, 1, 0), UDim2.new(0, 52, 0, 0), 1
        lbl.Text, lbl.TextColor3, lbl.TextSize = text, Color3.new(1, 1, 1), role and 15 or 16
        lbl.Font, lbl.TextXAlignment, lbl.TextTruncate = Enum.Font.GothamBlack, Enum.TextXAlignment.Left, Enum.TextTruncate.AtEnd
        local lg = Instance.new("UIGradient", lbl)
        lg.Color = textSeq

        -- brilho correndo (só no dourado, leve: 2 tweens por tag)
        if pr.gold then
            local TS = game:GetService("TweenService")
            local info = TweenInfo.new(2.4, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1)
            sg.Offset, lg.Offset = Vector2.new(-1, 0), Vector2.new(-1, 0)
            TS:Create(sg, info, { Offset = Vector2.new(1, 0) }):Play()
            TS:Create(lg, info, { Offset = Vector2.new(1, 0) }):Play()
        end

        bb.Parent = head
    end)
end

function FantasmaTag.refresh(player)
    if not player then return end
    if FantasmaTag.shouldShow(player) then FantasmaTag.build(player) else FantasmaTag.remove(player) end
end
function FantasmaTag.refreshByName(name)
    local p = Players:FindFirstChild(name)
    if p then FantasmaTag.refresh(p) end
end
function FantasmaTag.refreshAll()
    for _, p in ipairs(Players:GetPlayers()) do FantasmaTag.refresh(p) end
end

function FantasmaTag.hook(player)
    if FantasmaTag.hooked[player] then return end
    FantasmaTag.hooked[player] = true
    player.CharacterAdded:Connect(function()
        task.wait(1.2)
        FantasmaTag.refresh(player)
    end)
    if player.Character then FantasmaTag.refresh(player) end
end

-- avisa a rede (cargo é conferido pelo NOME de quem enviou, então não dá para forjar)
function FantasmaTag.announce(force)
    local now = os.clock()
    if not force and now - FantasmaTag.lastAnnounce < 2 then return end
    FantasmaTag.lastAnnounce = now
    sendNetCmd(";PONG " .. LocalPlayer.Name .. " COL_" .. FantasmaTag.myColor() .. " TAG_" .. (FantasmaTag.enabled and 1 or 0))
end

function FantasmaTag.setEnabled(v)
    FantasmaTag.enabled = v and true or false
    FantasmaTag.refreshAll()
    FantasmaTag.announce(true)
end
function FantasmaTag.setColor(idx)
    if not FantasmaTag.PRESETS[idx] then return end
    FantasmaTag.colorIdx = idx
    FantasmaTag.refreshAll()
    FantasmaTag.announce(true)
end

-- nome falso fixo por jogador: Fantasma1lhub_1234
function FantasmaTag.alias(name)
    if FantasmaTag.aliases[name] then return FantasmaTag.aliases[name] end
    local n
    repeat n = math.random(1000, 9999) until not FantasmaTag.usedAlias[n]
    FantasmaTag.usedAlias[n] = true
    FantasmaTag.aliases[name] = "Fantasma1lhub_" .. n
    return FantasmaTag.aliases[name]
end

-- ;verificar -> lista só os apelidos de quem está usando o hub
function FantasmaTag.verify()
    sendNetCmd(";PING ALL")
    task.wait(2.5)
    local list = {}
    for n in pairs(activeScriptUsers) do
        if Players:FindFirstChild(n) then table.insert(list, FantasmaTag.alias(n)) end
    end
    table.sort(list)
    notify("Hub", table.concat(list, "\n"))
    for _, a in ipairs(list) do WORLD.localChat(a) end   -- aparece no chat só pra você: Fantasma1lhub_1234
end

-- aviso de início: usuário comum só recebe se houver DONO / SUB DONO / ADM no servidor
function FantasmaTag.notice(text)
    pcall(function() StarterGui:SetCore("SendNotification", { Title = "Fantasma1l Hub", Text = text, Duration = 5 }) end)
end
task.spawn(function()
    if IS_ADMIN then FantasmaTag.notice(MY_ROLE) return end
    task.wait(2)
    for _, p in ipairs(Players:GetPlayers()) do
        local r = p ~= LocalPlayer and FantasmaTag.roleOf(p.Name)
        if r then FantasmaTag.notice("Hub ativo • " .. r .. " no servidor") break end
    end
end)
Players.PlayerAdded:Connect(function(p)
    FantasmaTag.hook(p)
    if not IS_ADMIN then
        local r = FantasmaTag.roleOf(p.Name)
        if r then task.wait(1.5) FantasmaTag.notice("Hub ativo • " .. r .. " entrou no servidor") end
    end
end)
Players.PlayerRemoving:Connect(function(p)
    FantasmaTag.peers[p.Name] = nil
    FantasmaTag.hooked[p] = nil
    activeScriptUsers[p.Name] = nil
end)
for _, p in ipairs(Players:GetPlayers()) do FantasmaTag.hook(p) end

-- ================== ANTI-LAG (desempenho) ==================
FantasmaPerf = { level = "Desligado", saved = nil }
function FantasmaPerf.save()
    if FantasmaPerf.saved then return end
    local sv = { shadows = Lighting.GlobalShadows, fx = {} }
    pcall(function() sv.quality = settings().Rendering.QualityLevel end)
    for _, e in ipairs(Lighting:GetChildren()) do
        if e:IsA("BloomEffect") or e:IsA("BlurEffect") or e:IsA("SunRaysEffect") or e:IsA("DepthOfFieldEffect") then
            sv.fx[e] = e.Enabled
        end
    end
    local t = workspace:FindFirstChildOfClass("Terrain")
    if t then sv.deco = t.Decoration end
    FantasmaPerf.saved = sv
end
function FantasmaPerf.set(level)
    FantasmaPerf.save()
    local sv = FantasmaPerf.saved
    FantasmaPerf.level = level
    local t = workspace:FindFirstChildOfClass("Terrain")
    if level == "Desligado" then
        pcall(function() Lighting.GlobalShadows = sv.shadows end)
        for e, v in pairs(sv.fx) do if e.Parent then e.Enabled = v end end
        if t and sv.deco ~= nil then pcall(function() t.Decoration = sv.deco end) end
        if sv.quality then pcall(function() settings().Rendering.QualityLevel = sv.quality end) end
        return
    end
    -- Leve / Forte: só reduz gráficos do mapa (nenhuma função do hub é removida)
    pcall(function() Lighting.GlobalShadows = false end)
    for e in pairs(sv.fx) do if e.Parent then e.Enabled = false end end
    if level == "Forte" then
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        if t then pcall(function() t.Decoration = false end) end
    else
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level05 end)
    end
end


-- ================== TACOS (com som + desligar) ==================
TACOFX = { token = 0, models = {} }

function TACOFX.clear()
    TACOFX.token = TACOFX.token + 1
    for m in pairs(TACOFX.models) do pcall(function() m:Destroy() end) end   -- leva o som junto
    TACOFX.models = {}
end

function TACOFX.rain()
    TACOFX.token = TACOFX.token + 1
    local myToken = TACOFX.token
    for _ = 1, 15 do
        if TACOFX.token ~= myToken then return end
        local m = fetchAssetAsModel(TACO_ID)
        if m then
            for _, p in ipairs(m:GetDescendants()) do
                if p:IsA("BasePart") then p.Anchored, p.CanCollide = false, false end
            end
            pcall(function() m:ScaleTo(12) end)
            m:PivotTo(CFrame.new(math.random(-200,200), 150, math.random(-200,200)))
            m.Parent = workspace
            TACOFX.models[m] = true
            -- som que cai do céu junto com o taco
            pcall(function()
                local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
                if part then
                    local snd = Instance.new("Sound")
                    snd.Name = "TacoSound"
                    snd.SoundId = "rbxassetid://" .. TACO_SOUND_ID
                    snd.Volume = 2
                    snd.RollOffMaxDistance = 400
                    snd.Parent = part
                    snd:Play()
                end
            end)
            makeModelFallSlowly(m)
            task.delay(12, function()
                TACOFX.models[m] = nil
                if m and m.Parent then m:Destroy() end
            end)
        end
        task.wait(0.4)
    end
end

-- ================== C00LKIDD EFFECT ==================
-- SKYBOX + logo c00lkidd espalhada no mapa. Vem do "Set Skybox" + "Decal Spam" do text_3,
-- mas LEVE: só nas peças perto de você, em lotes (não trava) e dá pra desligar (;unc00lkidd).
COOLKIDFX = { decals = {}, hiddenSky = {}, busy = false, token = 0, oldClock = nil, banner = nil, sound = nil,
    HINT_TEXT = "join team c00lkidd!",   -- texto do Hint (TROQUE AQUI pelo hint novo)
    MUSIC_ID = "102193217451832",       -- música que toca quando o c00lkidd Effect é ativado
    SKY_ID   = "8408806737",    -- skybox
    DECAL_ID = "157755295",     -- logo c00lkidd (preset "c00lkidd" do text_3)
    RADIUS   = 220,             -- só peças até essa distância de você (studs)
    MAX_PARTS = 300,            -- limite de peças (mais = mais lag)
    BATCH    = 25 }             -- peças por frame

function COOLKIDFX.clear()
    COOLKIDFX.token = COOLKIDFX.token + 1
    for _, d in ipairs(COOLKIDFX.decals) do pcall(function() d:Destroy() end) end
    COOLKIDFX.decals = {}
    local sk = Lighting:FindFirstChild("CoolkidSky")
    if sk then pcall(function() sk:Destroy() end) end
    for _, old in ipairs(COOLKIDFX.hiddenSky) do pcall(function() old.Parent = Lighting end) end
    COOLKIDFX.hiddenSky = {}
    if COOLKIDFX.sound then pcall(function() COOLKIDFX.sound:Stop() COOLKIDFX.sound:Destroy() end) COOLKIDFX.sound = nil end
    if COOLKIDFX.banner then pcall(function() COOLKIDFX.banner:Destroy() end) COOLKIDFX.banner = nil end
    if COOLKIDFX.oldClock then
        pcall(function() Lighting.ClockTime = COOLKIDFX.oldClock end)
        COOLKIDFX.oldClock = nil
    end
    COOLKIDFX.busy = false
end

local function executeCoolkidEffect()
    if COOLKIDFX.busy then return end
    COOLKIDFX.clear()
    COOLKIDFX.busy = true
    local myToken = COOLKIDFX.token

    -- 1) SKYBOX (junto com o efeito)
    pcall(function()
        for _, c in ipairs(Lighting:GetChildren()) do
            if c:IsA("Sky") then table.insert(COOLKIDFX.hiddenSky, c) c.Parent = nil end   -- só um Sky funciona por vez
        end
        local okF, face = pcall(resolveImage, COOLKIDFX.SKY_ID)
        if not okF or not face or face == "" then face = "http://www.roblox.com/asset/?id=" .. COOLKIDFX.SKY_ID end
        local sky = Instance.new("Sky")
        sky.Name = "CoolkidSky"
        sky.SkyboxBk, sky.SkyboxDn, sky.SkyboxFt = face, face, face
        sky.SkyboxLf, sky.SkyboxRt, sky.SkyboxUp = face, face, face
        sky.Parent = Lighting
        COOLKIDFX.oldClock = Lighting.ClockTime
        Lighting.ClockTime = 12
    end)
    if COOLKIDFX.token ~= myToken then return end

    -- 1.5) MÚSICA (toca quando o efeito é ativado; para no ;unc00lkidd)
    pcall(function()
        local snd = Instance.new("Sound")
        snd.Name = "CoolkidMusic"
        snd.SoundId = "rbxassetid://" .. COOLKIDFX.MUSIC_ID
        snd.Volume = 3
        snd.Looped = true
        snd.Parent = game:GetService("SoundService")
        snd:Play()
        COOLKIDFX.sound = snd
    end)

    -- 1.6) HINT (só a barra no topo da tela; o Hint clássico foi removido)
    pcall(function()
        local pg = LocalPlayer:WaitForChild("PlayerGui")
        local sg = Instance.new("ScreenGui")
        sg.Name, sg.ResetOnSpawn, sg.IgnoreGuiInset, sg.DisplayOrder = "CoolkidHintBar", false, true, 999
        local bar = Instance.new("TextLabel", sg)
        bar.Size = UDim2.new(1, 0, 0, 28)
        bar.BackgroundColor3, bar.BackgroundTransparency = Color3.new(0, 0, 0), 0.25
        bar.BorderSizePixel = 0
        bar.Font, bar.TextSize = Enum.Font.SourceSansBold, 20
        bar.TextColor3 = Color3.new(1, 1, 1)
        bar.Text = COOLKIDFX.HINT_TEXT
        sg.Parent = pg
        COOLKIDFX.banner = sg
    end)
    if COOLKIDFX.token ~= myToken then return end

    -- 2) LOGO c00lkidd nas peças perto de você, em lotes
    task.spawn(function()
        local chr = LocalPlayer.Character
        local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
        if not hrp then COOLKIDFX.busy = false return end
        local center = hrp.Position
        local okT, tex = pcall(resolveImage, COOLKIDFX.DECAL_ID)
        if not okT or not tex or tex == "" then tex = "http://www.roblox.com/asset/?id=" .. COOLKIDFX.DECAL_ID end

        local chars = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p.Character then chars[p.Character] = true end
        end
        local found = {}
        local all = workspace:GetDescendants()
        for i, d in ipairs(all) do
            if COOLKIDFX.token ~= myToken then return end
            if d:IsA("BasePart") and d ~= workspace.Terrain and d.Transparency < 1 and d.Size.Magnitude >= 4 then
                local dist = (d.Position - center).Magnitude
                if dist <= COOLKIDFX.RADIUS then
                    local m = d:FindFirstAncestorOfClass("Model")
                    if not (m and chars[m]) then found[#found + 1] = { d, dist } end   -- não mexe em personagens
                end
            end
            if i % 3000 == 0 then task.wait() end
        end
        table.sort(found, function(a, b) return a[2] < b[2] end)

        local n = math.min(#found, COOLKIDFX.MAX_PARTS)
        for i = 1, n do
            if COOLKIDFX.token ~= myToken then return end
            local part = found[i][1]
            if part.Parent then
                local big = math.max(part.Size.X, part.Size.Y, part.Size.Z) >= 10
                local faces = big and { Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Top }
                    or { Enum.NormalId.Front, Enum.NormalId.Top }
                for _, f in ipairs(faces) do
                    local dc = Instance.new("Decal")
                    dc.Name, dc.Texture, dc.Face = "CoolkidDecal", tex, f
                    dc.Parent = part
                    COOLKIDFX.decals[#COOLKIDFX.decals + 1] = dc
                end
            end
            if i % COOLKIDFX.BATCH == 0 then task.wait() end
        end
        COOLKIDFX.busy = false
        notify("c00lkidd Effect", "Skybox + logo + hint + música aplicados (" .. #COOLKIDFX.decals .. " decals).")
    end)
end

-- ================== KAMUI ==================
local function toggleKamuiDimensionLocal(state)
    kamuiEnabled = state
    if kamuiEnabled then
        Lighting.FogColor = Color3.fromRGB(0, 0, 0)
        Lighting.FogStart, Lighting.FogEnd = 0, 300
        Lighting.Ambient, Lighting.OutdoorAmbient = Color3.fromRGB(15, 15, 20), Color3.fromRGB(15, 15, 20)

        kamuiFolder = Instance.new("Folder", workspace)
        kamuiFolder.Name = "KamuiDimensionBox"

        local c = Vector3.new(0, 500, 0)
        local hx, hy, hz = kamuiSize.X / 2, kamuiSize.Y / 2, kamuiSize.Z / 2
        local wt = 12

        local function wall(sz, pos)
            local p = Instance.new("Part", kamuiFolder)
            p.Size, p.Position, p.Anchored, p.CanCollide, p.CastShadow = sz, c + pos, true, true, false
            p.Material, p.Color = Enum.Material.SmoothPlastic, Color3.fromRGB(10, 10, 10)
        end
        wall(Vector3.new(kamuiSize.X, wt, kamuiSize.Z), Vector3.new(0, -hy, 0))
        wall(Vector3.new(kamuiSize.X, wt, kamuiSize.Z), Vector3.new(0, hy, 0))
        wall(Vector3.new(wt, kamuiSize.Y, kamuiSize.Z), Vector3.new(-hx, 0, 0))
        wall(Vector3.new(wt, kamuiSize.Y, kamuiSize.Z), Vector3.new(hx, 0, 0))
        wall(Vector3.new(kamuiSize.X, kamuiSize.Y, wt), Vector3.new(0, 0, -hz))
        wall(Vector3.new(kamuiSize.X, kamuiSize.Y, wt), Vector3.new(0, 0, hz))

        local cx, cz = hx - 15, hz - 15
        local lh = kamuiSize.Y - 40
        for _, pos in ipairs({Vector3.new(-cx,0,-cz), Vector3.new(cx,0,-cz), Vector3.new(-cx,0,cz), Vector3.new(cx,0,cz)}) do
            local l = Instance.new("Part", kamuiFolder)
            l.Size, l.Position, l.Anchored, l.CanCollide = Vector3.new(6, lh, 6), c + pos, true, false
            l.Material, l.Color = Enum.Material.Neon, Color3.fromRGB(200, 220, 255)
            local pl = Instance.new("PointLight", l)
            pl.Color, pl.Range, pl.Brightness = Color3.fromRGB(200, 220, 255), 250, 3
        end

        local bs, sp, gr = 18, 6, 12
        local fy = c.Y - hy + wt / 2
        for x = -gr, gr do
            for z = -gr, gr do
                if math.abs(x) > 2 or math.abs(z) > 2 then
                    local h = math.random(25, 140)
                    local b = Instance.new("Part", kamuiFolder)
                    b.Size = Vector3.new(bs, h, bs)
                    b.Position = Vector3.new(c.X + x * (bs + sp), fy + h / 2, c.Z + z * (bs + sp))
                    b.Anchored, b.Material, b.Color = true, Enum.Material.Concrete, Color3.fromRGB(115, 125, 135)
                end
            end
        end

        local pf = Instance.new("Part", kamuiFolder)
        pf.Name, pf.Size = "KamuiTargetPlatform", Vector3.new(70, 4, 70)
        pf.Position, pf.Anchored = Vector3.new(c.X, fy + 85, c.Z), true
        pf.Material, pf.Color = Enum.Material.Slate, Color3.fromRGB(190, 200, 210)

        task.spawn(function()
            task.wait(0.1)
            local chr = LocalPlayer.Character
            local h = chr and chr:FindFirstChild("HumanoidRootPart")
            if h then h.CFrame = pf.CFrame + Vector3.new(0, 6, 0) end
        end)
        notify("Kamui", "Dimensão gerada com sucesso!")
    else
        if kamuiFolder then kamuiFolder:Destroy() kamuiFolder = nil end
        Lighting.FogEnd = 100000
        notify("Kamui", "Dimensão fechada!")
    end
end

-- ================== THE LIFEFORM ==================
local function spawnLifeform(spawnPos, folder, targetPlayerName)
    if lifeformState.model and lifeformState.model.Parent then
        lifeformState.model:Destroy()
    end

    local targetFolder = folder or workspace:FindFirstChild("Backrooms_Level0") or workspace

    local model = Instance.new("Model", targetFolder)
    model.Name = "TheLifeform"

    local body = Instance.new("Part", model)
    body.Name = "Body"
    body.Size = Vector3.new(2, 5, 1)
    body.CFrame = CFrame.new(spawnPos)
    body.Anchored = true
    body.CanCollide = false
    body.Transparency = 1
    body.Material = Enum.Material.SmoothPlastic
    body.CastShadow = false
    body.Massless = true
    model.PrimaryPart = body

    local bb = Instance.new("BillboardGui", body)
    bb.Name = "LifeformImage"
    bb.Size = UDim2.new(0, 170, 0, 240)
    bb.StudsOffset = Vector3.new(0, 2.5, 0)
    bb.AlwaysOnTop = false
    bb.LightInfluence = 0
    bb.MaxDistance = 250

    local img = Instance.new("ImageLabel", bb)
    img.Size = UDim2.new(1, 0, 1, 0)
    img.BackgroundTransparency = 1
    img.Image = getRealImageIdDelta(LIFEFORM_IMG)
    img.ScaleType = Enum.ScaleType.Fit
    task.spawn(function()
        local r = resolveImage(LIFEFORM_IMG)
        if img.Parent then img.Image = r end
    end)

    local snd = Instance.new("Sound", body)
    snd.Name = "ChaseSound"
    snd.SoundId = LIFEFORM_SOUND
    snd.Looped = true
    snd.Volume = 4
    snd.RollOffMaxDistance = 200
    snd.RollOffMode = Enum.RollOffMode.InverseTapered

    local light = Instance.new("PointLight", body)
    light.Color = Color3.fromRGB(180, 0, 0)
    light.Brightness = 3
    light.Range = 30
    light.Shadows = true

    lifeformState.model = model
    lifeformState.active = true

    task.spawn(function()
        local path = PathfindingService:CreatePath({
            AgentRadius = 2,
            AgentHeight = 5,
            AgentCanJump = false,
            AgentMaxSlope = 45,
        })

        local waypoints = {}
        local wpi = 1
        local cooldown = 0
        local SPEED = 22
        local DETECT_RANGE = 500

        while lifeformState.active and model.Parent do
            local targetPlr = Players:FindFirstChild(targetPlayerName) or LocalPlayer
            local chr = targetPlr and targetPlr.Character
            local th = chr and chr:FindFirstChild("HumanoidRootPart")
            local thum = chr and chr:FindFirstChildOfClass("Humanoid")

            if th and thum and thum.Health > 0 then
                local myPos = body.Position
                local targetPos = th.Position
                local dist = (targetPos - myPos).Magnitude

                if dist <= DETECT_RANGE then
                    if not snd.IsPlaying then
                        pcall(function() snd:Play() end)
                    end

                    if tick() - cooldown > 0.4 then
                        cooldown = tick()
                        pcall(function() path:ComputeAsync(myPos, targetPos) end)
                        if path.Status == Enum.PathStatus.Success then
                            waypoints = path:GetWaypoints()
                            wpi = 2
                        end
                    end

                    local moveTarget
                    if wpi <= #waypoints then
                        local wp = waypoints[wpi]
                        moveTarget = wp.Position
                        if (Vector3.new(myPos.X, 0, myPos.Z) - Vector3.new(wp.Position.X, 0, wp.Position.Z)).Magnitude < 3 then
                            wpi = wpi + 1
                        end
                    else
                        moveTarget = targetPos
                    end

                    local dir = moveTarget - myPos
                    dir = Vector3.new(dir.X, 0, dir.Z)
                    if dir.Magnitude > 0.5 then
                        dir = dir.Unit
                        local newPos = myPos + dir * SPEED * 0.05
                        newPos = Vector3.new(newPos.X, myPos.Y, newPos.Z)
                        body.CFrame = CFrame.lookAt(newPos, Vector3.new(targetPos.X, newPos.Y, targetPos.Z))
                    end

                    if dist < 4 then
                        thum.Health = 0
                        task.wait(2)
                    end
                else
                    if snd.IsPlaying then
                        pcall(function() snd:Stop() end)
                    end
                end
            else
                if snd.IsPlaying then
                    pcall(function() snd:Stop() end)
                end
            end

            task.wait(0.05)
        end
    end)

    notify("The Lifeform", "Ele acordou perseguindo " .. targetPlayerName .. ".")
    return model
end

local function clearLifeform()
    lifeformState.active = false
    if lifeformState.model then
        pcall(function() lifeformState.model:Destroy() end)
        lifeformState.model = nil
    end
end

-- ================== BACKROOMS LEVEL 0 ==================
local backroomsSaved = nil
local backroomsToken = 0

local function salvarLighting()
    if backroomsSaved then return end
    backroomsSaved = {
        Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        Brightness = Lighting.Brightness,
        FogStart = Lighting.FogStart,
        FogEnd = Lighting.FogEnd,
        FogColor = Lighting.FogColor,
        GlobalShadows = Lighting.GlobalShadows,
        ExposureCompensation = Lighting.ExposureCompensation,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
    }
end

local function restaurarLighting()
    if not backroomsSaved then return end
    for k, v in pairs(backroomsSaved) do
        pcall(function() Lighting[k] = v end)
    end
    backroomsSaved = nil
end

local function limparEfeitosLighting()
    for _, n in ipairs({ "Backrooms_CC", "Backrooms_Bloom", "BackroomsAtmosphere" }) do
        local o = Lighting:FindFirstChild(n)
        if o then o:Destroy() end
    end
    local a = workspace:FindFirstChild("BackroomsAtmosphere")
    if a then a:Destroy() end
end

local BACKROOMS_MODEL_ID = "10581711055"
local function spawnBackrooms(targetPartnerName)
    notify("Backrooms", "Carregando o mapa das Backrooms...")

    backroomsToken += 1
    local myToken = backroomsToken

    local old = workspace:FindFirstChild("Backrooms_Level0")
    if old then old:Destroy() end
    limparEfeitosLighting()
    clearLifeform()

    local folder = Instance.new("Folder")
    folder.Name = "Backrooms_Level0"
    folder.Parent = workspace

    -- carrega o modelo pronto
    local model
    local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. BACKROOMS_MODEL_ID) end)
    if ok and objs and objs[1] then
        model = objs[1]
        if not model:IsA("Model") then
            local wrap = Instance.new("Model")
            for _, o in ipairs(objs) do o.Parent = wrap end
            model = wrap
        end
    end
    if not model then
        local ok2, m2 = pcall(function() return game:GetService("InsertService"):LoadAsset(tonumber(BACKROOMS_MODEL_ID)) end)
        if ok2 and m2 then model = m2 end
    end
    if backroomsToken ~= myToken then return end
    if not model then
        notify("Backrooms", "Não consegui carregar o mapa (ID " .. BACKROOMS_MODEL_ID .. ").")
        pcall(function() folder:Destroy() end)
        return
    end

    for _, p in ipairs(model:GetDescendants()) do
        if p:IsA("BasePart") then p.Anchored = true p.CanCollide = true end
    end
    if not model.PrimaryPart then model.PrimaryPart = model:FindFirstChildWhichIsA("BasePart", true) end
    model.Parent = folder

    -- posiciona o mapa
    local BASE = Vector3.new(18000, 400, 0)
    local spawnCF = CFrame.new(BASE + Vector3.new(0, 20, 0))
    
    if model.PrimaryPart then
        local bcf, bs = model:GetBoundingBox()
        local bo = model:GetPivot().Position.Y - (bcf.Position.Y - bs.Y / 2)
        model:PivotTo(CFrame.new(BASE.X, BASE.Y + bo, BASE.Z))

        -- ✅ Correção do chão (raycast do meio pra baixo)
        local bcf2, bs2 = model:GetBoundingBox()
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Include
        rp.FilterDescendantsInstances = { model }
        
        local centerY = bcf2.Position.Y 
        local res = workspace:Raycast(Vector3.new(bcf2.Position.X, centerY, bcf2.Position.Z), Vector3.new(0, -3000, 0), rp)
        
        local landY = res and res.Position.Y or (bcf2.Position.Y - bs2.Y / 2)
        spawnCF = CFrame.new(bcf2.Position.X, landY + 6, bcf2.Position.Z)
    end

    salvarLighting()
    pcall(function()
        Lighting.Ambient = Color3.fromRGB(125, 108, 58)
        Lighting.OutdoorAmbient = Color3.fromRGB(110, 95, 50)
        Lighting.Brightness = 2
        Lighting.GlobalShadows = true
        Lighting.ExposureCompensation = 0.15
        Lighting.FogColor = Color3.fromRGB(70, 58, 25)
        Lighting.FogStart = 60
        Lighting.FogEnd = 650
    end)

    pcall(function()
        local cc = Instance.new("ColorCorrectionEffect")
        cc.Name = "Backrooms_CC"
        cc.TintColor = Color3.fromRGB(255, 243, 175)
        cc.Saturation = 0.08
        cc.Contrast = 0.08
        cc.Brightness = -0.01
        cc.Parent = Lighting

        local bl = Instance.new("BloomEffect")
        bl.Name = "Backrooms_Bloom"
        bl.Intensity = 0.35
        bl.Size = 22
        bl.Threshold = 0.92
        bl.Parent = Lighting

        local atm = Instance.new("Atmosphere")
        atm.Name = "BackroomsAtmosphere"
        atm.Density = 0.28
        atm.Offset = 0
        atm.Color = Color3.fromRGB(200, 175, 95)
        atm.Decay = Color3.fromRGB(70, 55, 20)
        atm.Glare = 0
        atm.Haze = 0
        atm.Parent = Lighting
    end)

    pcall(function()
        local sndPart = Instance.new("Part")
        sndPart.Anchored, sndPart.CanCollide, sndPart.Transparency = true, false, 1
        sndPart.Size = Vector3.new(1, 1, 1)
        sndPart.CFrame = spawnCF
        sndPart.Name = "BackroomsMusicEmitter"
        sndPart.Parent = folder

        local sound = Instance.new("Sound")
        sound.SoundId = BACKROOMS_MUSIC
        sound.Looped = true
        sound.Volume = 2.5
        sound.RollOffMaxDistance = 10000
        sound.Parent = sndPart
        sound:Play()
    end)

    -- ======= PARTE NOVA DO FADE (TELA PRETA) =======
    task.spawn(function()
        local TweenService = game:GetService("TweenService")
        local pg = LocalPlayer:WaitForChild("PlayerGui")
        
        local fadeGui = Instance.new("ScreenGui")
        fadeGui.Name = "BackroomsFade"
        fadeGui.IgnoreGuiInset = true
        fadeGui.ResetOnSpawn = false
        fadeGui.DisplayOrder = 999
        fadeGui.Parent = pg

        local fadeFrame = Instance.new("Frame")
        fadeFrame.Size = UDim2.new(1, 0, 1, 0)
        fadeFrame.BackgroundColor3 = Color3.new(0, 0, 0)
        fadeFrame.BackgroundTransparency = 1
        fadeFrame.BorderSizePixel = 0
        fadeFrame.Parent = fadeGui

        -- Fade para preto
        local fadeOut = TweenService:Create(fadeFrame, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0})
        fadeOut:Play()
        fadeOut.Completed:Wait()

        if backroomsToken ~= myToken then 
            if fadeGui then fadeGui:Destroy() end
            return 
        end

        -- Teleporta
        local chr = LocalPlayer.Character
        local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.Anchored = true
            hrp.CFrame = spawnCF
            task.wait(0.3)
            hrp.Anchored = false
        end

        if targetPartnerName and targetPartnerName ~= "" then
            local partner = Players:FindFirstChild(targetPartnerName)
            if partner and partner.Character and partner.Character:FindFirstChild("HumanoidRootPart") then
                partner.Character.HumanoidRootPart.CFrame = spawnCF + Vector3.new(4, 0, 4)
            end
        end

        task.wait(0.6)

        -- Fade para claro
        local fadeIn = TweenService:Create(fadeFrame, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1})
        fadeIn:Play()
        fadeIn.Completed:Wait()

        if fadeGui then fadeGui:Destroy() end
        notify("Backrooms", "Mapa pronto!")
    end)

    return true
end
local function clearBackrooms()
    backroomsToken += 1
    clearLifeform()
    local f = workspace:FindFirstChild("Backrooms_Level0")
    if f then f:Destroy() end
    limparEfeitosLighting()
    restaurarLighting()
    notify("Backrooms", "Backrooms removidas.")
    return true
end

-- ================== POOLROOMS (LEVEL 37 - MAPA ÚNICO) ==================
local POOL = { token = 0, saved = nil, S = nil, hidden = {} }

do
    local TweenService = game:GetService("TweenService")
    local POOL_MODEL_ID = "79020643964376"
    
    local LIGHT_PROPS = {
        "Ambient", "OutdoorAmbient", "Brightness", "ColorShift_Top", "ColorShift_Bottom",
        "ExposureCompensation", "ClockTime", "FogColor", "FogStart", "FogEnd", "GlobalShadows",
        "ShadowSoftness", "EnvironmentDiffuseScale", "EnvironmentSpecularScale",
    }

    local function envSave()
        local s = {}
        for _, k in ipairs(LIGHT_PROPS) do
            pcall(function() s[k] = Lighting[k] end)
        end
        return s
    end

    local function envRestore()
        local s = POOL.saved
        if not s then return end
        POOL.saved = nil
        for _, k in ipairs(LIGHT_PROPS) do
            if s[k] ~= nil then pcall(function() Lighting[k] = s[k] end) end
        end
    end

    function POOL.clear(silent)
        POOL.token += 1
        local S = POOL.S
        POOL.S = nil
        
        if S and S.folder then 
            pcall(function() S.folder:Destroy() end) 
        end
        if S and S.charConn then
            pcall(function() S.charConn:Disconnect() end)
        end
        
        for _, n in ipairs({ "Pool_CC", "Pool_Bloom", "Pool_Atmosphere" }) do
            local o = Lighting:FindFirstChild(n)
            if o then o:Destroy() end
        end
        
        envRestore()
        if S and not silent then notify("Poolrooms", "Poolrooms removidas.") end
        return true
    end

    function POOL.spawn(partnerName)
        notify("Poolrooms", "Carregando o mapa das Poolrooms...")
        POOL.clear(true)
        local myToken = POOL.token

        local S = {}
        POOL.S = S
        local folder = Instance.new("Folder")
        folder.Name = "Poolrooms_Level"
        folder.Parent = workspace
        S.folder = folder

        -- Carrega o modelo
        local model
        local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. POOL_MODEL_ID) end)
        if ok and objs and objs[1] then
            model = objs[1]
            if not model:IsA("Model") then
                local wrap = Instance.new("Model")
                for _, o in ipairs(objs) do o.Parent = wrap end
                model = wrap
            end
        end
        if not model then
            local ok2, m2 = pcall(function() return game:GetService("InsertService"):LoadAsset(tonumber(POOL_MODEL_ID)) end)
            if ok2 and m2 then model = m2 end
        end

        if POOL.token ~= myToken then return end
        if not model then
            notify("Poolrooms", "Não consegui carregar o mapa (ID " .. POOL_MODEL_ID .. ").")
            pcall(function() folder:Destroy() end)
            return
        end

        -- Trava as peças
        for _, p in ipairs(model:GetDescendants()) do
            if p:IsA("BasePart") then p.Anchored = true p.CanCollide = true end
        end
        if not model.PrimaryPart then model.PrimaryPart = model:FindFirstChildWhichIsA("BasePart", true) end
        model.Parent = folder
-- Posiciona o mapa no lugar certo
local BASE = Vector3.new(25000, 400, 0)

if model.PrimaryPart then
    local bcf, bs = model:GetBoundingBox()
    local bo = model:GetPivot().Position.Y - (bcf.Position.Y - bs.Y / 2)
    model:PivotTo(CFrame.new(BASE.X, BASE.Y + bo, BASE.Z))
end

-- ✅ LOCAL DE SPAWN FIXO (Puxado da sua imagem)
-- Coloquei + 3 no Y para você não nascer afundado dentro do chão
local spawnCF = CFrame.new(24937.9, 411.4 + 3, 231.3)

        -- Iluminação das Poolrooms
        POOL.saved = envSave()
        pcall(function()
            Lighting.ClockTime = 14
            Lighting.Brightness = 2.2
            Lighting.Ambient = Color3.fromRGB(125, 148, 156)
            Lighting.OutdoorAmbient = Color3.fromRGB(140, 160, 168)
            Lighting.ExposureCompensation = 0.25
            Lighting.FogColor = Color3.fromRGB(205, 228, 236)
            Lighting.FogStart = 70
            Lighting.FogEnd = 800

            local cc = Instance.new("ColorCorrectionEffect")
            cc.Name = "Pool_CC"
            cc.TintColor = Color3.fromRGB(235, 248, 255)
            cc.Saturation = 0.1
            cc.Contrast = 0.08
            cc.Parent = Lighting

            local bl = Instance.new("BloomEffect")
            bl.Name = "Pool_Bloom"
            bl.Intensity = 0.35
            bl.Size = 24
            bl.Threshold = 0.95
            bl.Parent = Lighting
            
            local at = Instance.new("Atmosphere")
            at.Name = "Pool_Atmosphere"
            at.Density = 0.22
            at.Offset = 0
            at.Color = Color3.fromRGB(210, 230, 238)
            at.Decay = Color3.fromRGB(150, 180, 190)
            at.Haze = 0.9
            at.Parent = Lighting
        end)

        -- ======= FADE PRETO E TELEPORTE =======
        task.spawn(function()
            local pg = LocalPlayer:WaitForChild("PlayerGui")
            local fadeGui = Instance.new("ScreenGui")
            fadeGui.Name = "PoolroomsFade"
            fadeGui.IgnoreGuiInset = true
            fadeGui.ResetOnSpawn = false
            fadeGui.DisplayOrder = 999
            fadeGui.Parent = pg

            local fadeFrame = Instance.new("Frame")
            fadeFrame.Size = UDim2.new(1, 0, 1, 0)
            fadeFrame.BackgroundColor3 = Color3.new(0, 0, 0)
            fadeFrame.BackgroundTransparency = 1
            fadeFrame.BorderSizePixel = 0
            fadeFrame.Parent = fadeGui

            -- Fade para preto (0.8s)
            local fadeOut = TweenService:Create(fadeFrame, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0})
            fadeOut:Play()
            fadeOut.Completed:Wait()

            if POOL.token ~= myToken then 
                if fadeGui then fadeGui:Destroy() end
                return 
            end

            -- Teleporta
            local chr = LocalPlayer.Character
            local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.Anchored = true
                hrp.CFrame = spawnCF
                task.wait(0.3)
                hrp.Anchored = false
            end

            if partnerName and partnerName ~= "" then
                local partner = Players:FindFirstChild(partnerName)
                if partner and partner.Character and partner.Character:FindFirstChild("HumanoidRootPart") then
                    partner.Character.HumanoidRootPart.CFrame = spawnCF + Vector3.new(4, 0, 4)
                end
            end

            task.wait(0.6)

            -- Fade para claro (1s)
            local fadeIn = TweenService:Create(fadeFrame, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1})
            fadeIn:Play()
            fadeIn.Completed:Wait()

            if fadeGui then fadeGui:Destroy() end
            notify("Poolrooms", "Pronto! Poolrooms carregadas.")
        end)

        -- Se o jogador morrer e der respawn, teleporta de volta pro mapa
        S.charConn = LocalPlayer.CharacterAdded:Connect(function(c)
            local h = c:WaitForChild("HumanoidRootPart", 10)
            if h and POOL.token == myToken then
                task.wait(0.5)
                h.AssemblyLinearVelocity = Vector3.zero
                h.CFrame = spawnCF
            end
        end)

        return true
    end
end

-- ================== SERVIÇOS E VARIÁVEIS PADRÃO ==================
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer

-- Função de notificação (para não dar erro se o executor não tiver uma)
local function notify(title, text)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = 5
        })
    end)
    print("[NOTIFICAÇÃO] " .. title .. ": " .. text)
end
-- ================== SERVIÇOS E VARIÁVEIS PADRÃO ==================
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- Função de notificação
local function notify(title, text)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = 5
        })
    end)
    print("[NOTIFICAÇÃO] " .. title .. ": " .. text)
end

-- ================== LEVEL 188 "COURTYARD OF WINDOWS" ==================
local LEVEL188 = {
    token = 0, S = nil, saved = nil, hidden = {},
    MODEL_ID = "15169021437",
}

do
    local LIGHT_PROPS = {
        "Ambient", "OutdoorAmbient", "Brightness", "ClockTime", "FogColor", "FogStart", "FogEnd",
        "GlobalShadows", "ExposureCompensation", "EnvironmentDiffuseScale", "EnvironmentSpecularScale",
    }

    local function loadModel(id)
        local m
        local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
        if ok and objs and objs[1] then
            m = objs[1]
            if #objs > 1 or not m:IsA("Model") then
                local wrap = Instance.new("Model")
                for _, o in ipairs(objs) do o.Parent = wrap end
                m = wrap
            end
        end
        if not m then
            local ok2, m2 = pcall(function() return game:GetService("InsertService"):LoadAsset(tonumber(id)) end)
            if ok2 and m2 then m = m2 end
        end
        return m
    end

    function LEVEL188.clear(silent)
        LEVEL188.token += 1
        local S = LEVEL188.S
        LEVEL188.S = nil
        if S and S.folder then pcall(function() S.folder:Destroy() end) end
        if S and S.charConn then pcall(function() S.charConn:Disconnect() end) end
        for _, n in ipairs({ "L188_CC", "L188_Atm" }) do
            local o = Lighting:FindFirstChild(n)
            if o then o:Destroy() end
        end
        for _, a in ipairs(LEVEL188.hidden) do pcall(function() a.Parent = Lighting end) end
        LEVEL188.hidden = {}
        if LEVEL188.saved then
            for k, v in pairs(LEVEL188.saved) do pcall(function() Lighting[k] = v end) end
            LEVEL188.saved = nil
        end
        if S and not silent then notify("Level 188", "Você saiu do Courtyard of Windows.") end
        return true
    end

    function LEVEL188.spawn(partnerName)
        notify("Level 188", "Carregando o Courtyard of Windows...")
        LEVEL188.clear(true)
        local myToken = LEVEL188.token

        local S = {}
        LEVEL188.S = S
        local folder = Instance.new("Folder")
        folder.Name = "Level188_Courtyard"
        folder.Parent = workspace
        S.folder = folder

        -- ===== carrega o modelo =====
        local model = loadModel(LEVEL188.MODEL_ID)
        if LEVEL188.token ~= myToken then return end
        if not model then
            notify("Level 188", "Não consegui carregar o mapa (ID " .. LEVEL188.MODEL_ID .. ").")
            pcall(function() folder:Destroy() end)
            LEVEL188.S = nil
            return
        end

        local partCount = 0
        for _, p in ipairs(model:GetDescendants()) do
            if p:IsA("BasePart") then
                p.Anchored = true
                p.CanCollide = true
                p.CanQuery = true
                partCount += 1
            end
        end
        if partCount == 0 then
            notify("Level 188", "O modelo carregou mas não tem nenhuma peça.")
            pcall(function() folder:Destroy() end)
            LEVEL188.S = nil
            return
        end
        if not model.PrimaryPart then
            model.PrimaryPart = model:FindFirstChildWhichIsA("BasePart", true)
        end
        model.Parent = folder

        -- ===== POSICIONA O MAPA E ACHA O CHÃO =====
        local MAPBASE = Vector3.new(19000, 400, 0)
        local bcf0, bs0 = model:GetBoundingBox()
        -- coloca a base do mapa em MAPBASE
        local offY = model:GetPivot().Position.Y - (bcf0.Position.Y - bs0.Y / 2)
        model:PivotTo(CFrame.new(MAPBASE.X, MAPBASE.Y + offY, MAPBASE.Z))

        local bcf, bsize = model:GetBoundingBox()
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Include
        params.FilterDescendantsInstances = { model }

        local spawnCF
        local bottomY = bcf.Position.Y - bsize.Y / 2
        local startY  = bottomY + 45   -- começa perto do chão, abaixo dos tetos

        -- grade de pontos: centro + anéis em volta
        local tries = { Vector3.zero }
        for _, rad in ipairs({ 0.1, 0.2, 0.3, 0.4 }) do
            for i = 1, 12 do
                local a = i / 12 * math.pi * 2
                table.insert(tries, Vector3.new(
                    math.cos(a) * bsize.X * rad, 0, math.sin(a) * bsize.Z * rad))
            end
        end

        for _, o in ipairs(tries) do
            local res = workspace:Raycast(
                Vector3.new(bcf.Position.X + o.X, startY, bcf.Position.Z + o.Z),
                Vector3.new(0, -120, 0), params)
            -- só aceita se for chão de verdade (perto da base), não teto
            if res and res.Position.Y < bottomY + 30 then
                spawnCF = CFrame.new(res.Position + Vector3.new(0, 4, 0))
                break
            end
        end

        if not spawnCF then
            -- nada achado: plataforma na base do mapa pra não cair no vazio
            local plat = Instance.new("Part")
            plat.Anchored = true
            plat.Transparency = 1
            plat.Size = Vector3.new(40, 1, 40)
            plat.Position = Vector3.new(bcf.Position.X, bottomY + 0.5, bcf.Position.Z)
            plat.Parent = folder
            spawnCF = CFrame.new(bcf.Position.X, bottomY + 5, bcf.Position.Z)
        end

        -- ===== iluminação =====
        LEVEL188.saved = {}
        for _, k in ipairs(LIGHT_PROPS) do pcall(function() LEVEL188.saved[k] = Lighting[k] end) end
        pcall(function()
            for _, c in ipairs(Lighting:GetChildren()) do
                if c:IsA("Atmosphere") then table.insert(LEVEL188.hidden, c) c.Parent = nil end
            end
        end)
        local function set(k, v) pcall(function() Lighting[k] = v end) end
        set("ClockTime", 13)
        set("Brightness", 1.4)
        set("Ambient", Color3.fromRGB(150, 150, 150))
        set("OutdoorAmbient", Color3.fromRGB(150, 150, 150))
        set("FogColor", Color3.fromRGB(210, 210, 210))
        set("FogStart", 40)
        set("FogEnd", 260)
        set("GlobalShadows", true)
        set("ExposureCompensation", -0.1)
        pcall(function()
            local cc = Instance.new("ColorCorrectionEffect")
            cc.Name = "L188_CC"
            cc.Saturation = -0.35
            cc.Contrast = 0.1
            cc.Brightness = -0.02
            cc.Parent = Lighting
            local atm = Instance.new("Atmosphere")
            atm.Name = "L188_Atm"
            atm.Density = 0.16
            atm.Offset = 0
            atm.Color = Color3.fromRGB(205, 205, 205)
            atm.Decay = Color3.fromRGB(150, 150, 150)
            atm.Glare, atm.Haze = 0, 0.5
            atm.Parent = Lighting
        end)

        -- ===== FADE PRETO + TELEPORTE =====
        task.spawn(function()
            local pg = LocalPlayer:WaitForChild("PlayerGui")
            local fadeGui = Instance.new("ScreenGui")
            fadeGui.Name = "Level188Fade"
            fadeGui.IgnoreGuiInset = true
            fadeGui.ResetOnSpawn = false
            fadeGui.DisplayOrder = 999
            fadeGui.Parent = pg

            local fadeFrame = Instance.new("Frame")
            fadeFrame.Size = UDim2.new(1, 0, 1, 0)
            fadeFrame.BackgroundColor3 = Color3.new(0, 0, 0)
            fadeFrame.BackgroundTransparency = 1
            fadeFrame.BorderSizePixel = 0
            fadeFrame.Parent = fadeGui

            local fadeOut = TweenService:Create(fadeFrame, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
            fadeOut:Play()
            fadeOut.Completed:Wait()

            if LEVEL188.token ~= myToken then
                if fadeGui then fadeGui:Destroy() end
                return
            end

            local chr = LocalPlayer.Character
            local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.Anchored = true
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.CFrame = spawnCF
                task.wait(0.6)   -- dá tempo do mapa/colisão assentar antes de soltar
                hrp.Anchored = false
            end

            if partnerName and partnerName ~= "" then
                local partner = Players:FindFirstChild(partnerName)
                if partner and partner ~= LocalPlayer and partner.Character
                    and partner.Character:FindFirstChild("HumanoidRootPart") then
                    partner.Character.HumanoidRootPart.CFrame = spawnCF + Vector3.new(3, 0, 0)
                end
            end

            task.wait(0.6)
            local fadeIn = TweenService:Create(fadeFrame, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = 1 })
            fadeIn:Play()
            fadeIn.Completed:Wait()

            if fadeGui then fadeGui:Destroy() end
            notify("Level 188", "Pronto! Courtyard of Windows carregado.")
        end)

        -- ===== respawn automático de volta pro mapa =====
        S.charConn = LocalPlayer.CharacterAdded:Connect(function(c)
            local h = c:WaitForChild("HumanoidRootPart", 10)
            if h and LEVEL188.token == myToken then
                task.wait(0.5)
                h.AssemblyLinearVelocity = Vector3.zero
                h.CFrame = spawnCF
            end
        end)

        return true
    end
end

-- ================== SALA BRANCA (dimensão própria, lá no céu) ==================
local SALABRANCA = { token = 0, S = nil, saved = nil, hidden = {} }

do
    local BASE = Vector3.new(9000, 5000, 0)   -- bem longe do mapa, lá em cima
    local CW, CH, CL = 7, 4.2, 10

    local function mk(parent, size, cf, color, mat, collide)
        local p = Instance.new("Part")
        p.Anchored = true
        p.Size = size
        p.CFrame = cf
        p.Color = color
        p.Material = mat or Enum.Material.Concrete
        p.CanCollide = collide ~= false
        p.CanQuery = collide ~= false
        p.CanTouch = false
        p.TopSurface = Enum.SurfaceType.Smooth
        p.BottomSurface = Enum.SurfaceType.Smooth
        p.Parent = parent
        return p
    end

    local LIGHT_PROPS = {
        "Ambient", "OutdoorAmbient", "Brightness", "ClockTime", "FogColor", "FogStart", "FogEnd",
        "GlobalShadows", "ExposureCompensation", "EnvironmentDiffuseScale", "EnvironmentSpecularScale",
    }

    function SALABRANCA.clear(silent)
        SALABRANCA.token += 1
        local S = SALABRANCA.S
        SALABRANCA.S = nil
        if S and S.folder then pcall(function() S.folder:Destroy() end) end
        local o = Lighting:FindFirstChild("SalaBranca_CC")
        if o then o:Destroy() end
        for _, a in ipairs(SALABRANCA.hidden) do pcall(function() a.Parent = Lighting end) end
        SALABRANCA.hidden = {}
        if SALABRANCA.saved then
            for k, v in pairs(SALABRANCA.saved) do pcall(function() Lighting[k] = v end) end
            SALABRANCA.saved = nil
        end
        if S and not silent then notify("Sala Branca", "Você saiu da Sala Branca.") end
        return true
    end

    function SALABRANCA.spawn(partnerName)
        notify("Sala Branca", "Gerando a Sala Branca...")
        SALABRANCA.clear(true)
        local myToken = SALABRANCA.token

        local S = {}
        SALABRANCA.S = S
        local folder = Instance.new("Folder")
        folder.Name = "SalaBranca"
        folder.Parent = workspace
        S.folder = folder

        local floorCol  = Color3.fromRGB(78, 64, 46)   -- carpete marrom
        local wallCol   = Color3.fromRGB(205, 195, 175) -- parede bege clara
        local ceilCol   = Color3.fromRGB(245, 245, 240)

        mk(folder, Vector3.new(CW, 0.3, CL), CFrame.new(BASE) * CFrame.new(0, 0.15, 0), floorCol, Enum.Material.Fabric, true)
        mk(folder, Vector3.new(CW, 0.3, CL), CFrame.new(BASE) * CFrame.new(0, CH - 0.15, 0), ceilCol, Enum.Material.SmoothPlastic, true)
        mk(folder, Vector3.new(0.3, CH, CL), CFrame.new(BASE) * CFrame.new(-CW / 2, CH / 2, 0), wallCol, Enum.Material.Concrete, true)
        mk(folder, Vector3.new(0.3, CH, CL), CFrame.new(BASE) * CFrame.new(CW / 2, CH / 2, 0), wallCol, Enum.Material.Concrete, true)
        mk(folder, Vector3.new(CW + 0.3, CH, 0.3), CFrame.new(BASE) * CFrame.new(0, CH / 2, -CL / 2), wallCol, Enum.Material.Concrete, true)
        mk(folder, Vector3.new(CW + 0.3, CH, 0.3), CFrame.new(BASE) * CFrame.new(0, CH / 2, CL / 2), wallCol, Enum.Material.Concrete, true)

        local light = mk(folder, Vector3.new(2.2, 0.2, 0.7), CFrame.new(BASE) * CFrame.new(0, CH - 0.25, 0), Color3.fromRGB(255, 255, 250), Enum.Material.Neon, false)
        local pl = Instance.new("PointLight")
        pl.Color, pl.Range, pl.Brightness = Color3.fromRGB(255, 250, 240), 24, 1.6
        pl.Parent = light

        -- ponto de spawn no TETO da sala: você nasce lá em cima e cai dentro dela
        local spawnPos = BASE + Vector3.new(0, CH - 0.6, 0)
        local spawnCF = CFrame.new(spawnPos, spawnPos + Vector3.new(0, -1, -0.3))

        SALABRANCA.saved = {}
        for _, k in ipairs(LIGHT_PROPS) do pcall(function() SALABRANCA.saved[k] = Lighting[k] end) end
        pcall(function()
            for _, c in ipairs(Lighting:GetChildren()) do
                if c:IsA("Atmosphere") then table.insert(SALABRANCA.hidden, c) c.Parent = nil end
            end
        end)
        local function set(k, v) pcall(function() Lighting[k] = v end) end
        set("ClockTime", 13)
        set("Brightness", 1.3)
        set("Ambient", Color3.fromRGB(160, 155, 145))
        set("OutdoorAmbient", Color3.fromRGB(160, 155, 145))
        set("FogColor", Color3.fromRGB(200, 195, 185))
        set("FogStart", 20)
        set("FogEnd", 120)
        pcall(function()
            local cc = Instance.new("ColorCorrectionEffect")
            cc.Name = "SalaBranca_CC"
            cc.Saturation = -0.3
            cc.Contrast = 0.1
            cc.Parent = Lighting
        end)

        local function teleportMe()
            local chr = LocalPlayer.Character
            local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.Anchored = true
                hrp.CFrame = spawnCF
                task.wait(0.3)
                hrp.Anchored = false
            end
        end
        teleportMe()
        if partnerName and partnerName ~= "" then
            local partner = Players:FindFirstChild(partnerName)
            if partner and partner.Character and partner.Character:FindFirstChild("HumanoidRootPart") then
                partner.Character.HumanoidRootPart.CFrame = spawnCF + Vector3.new(1.5, 0, 0)
            end
        end

        S.charConn = LocalPlayer.CharacterAdded:Connect(function(c)
            local h = c:WaitForChild("HumanoidRootPart", 10)
            if h and SALABRANCA.token == myToken then
                task.wait(0.5)
                h.AssemblyLinearVelocity = Vector3.zero
                h.CFrame = spawnCF
            end
        end)

        notify("Sala Branca", "Pronto! Você nasce no teto e cai dentro da sala.")
        return true
    end
end

-- ================== ILHA DO BLOX (mapa do Blox Fruits + águas) ==================
local ILHABLOX = {
    token = 0, S = nil, saved = nil, hidden = {},
    MODEL_ID = "89625645114556",     -- ilha (mapa do Blox Fruits)
    WATER_ID = "11387489894",        -- águas / mar em volta da ilha
}

do
    local BASE = Vector3.new(14000, 6000, 0)   -- bem longe do mapa, lá em cima

    local LIGHT_PROPS = {
        "Ambient", "OutdoorAmbient", "Brightness", "ClockTime", "FogColor", "FogStart", "FogEnd",
        "GlobalShadows", "ExposureCompensation", "EnvironmentDiffuseScale", "EnvironmentSpecularScale",
    }

    function ILHABLOX.clear(silent)
        ILHABLOX.token += 1
        local S = ILHABLOX.S
        ILHABLOX.S = nil
        if S and S.folder then pcall(function() S.folder:Destroy() end) end
        for _, a in ipairs(ILHABLOX.hidden) do pcall(function() a.Parent = Lighting end) end
        ILHABLOX.hidden = {}
        if ILHABLOX.saved then
            for k, v in pairs(ILHABLOX.saved) do pcall(function() Lighting[k] = v end) end
            ILHABLOX.saved = nil
        end
        if S and not silent then notify("Ilha do Blox", "Você saiu da Ilha do Blox.") end
        return true
    end

    -- carrega um asset como Model (GetObjects + fallback InsertService)
    local function loadModel(id)
        local m
        local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
        if ok and objs and objs[1] then
            m = objs[1]
            if not m:IsA("Model") then
                local wrap = Instance.new("Model")
                for _, o in ipairs(objs) do o.Parent = wrap end
                m = wrap
            end
        end
        if not m then
            local ok2, m2 = pcall(function() return game:GetService("InsertService"):LoadAsset(tonumber(id)) end)
            if ok2 and m2 then m = m2 end
        end
        return m
    end

    function ILHABLOX.spawn(partnerName)
        notify("Ilha do Blox", "Carregando o mapa do Blox Fruits...")
        ILHABLOX.clear(true)
        local myToken = ILHABLOX.token

        local S = {}
        ILHABLOX.S = S
        local folder = Instance.new("Folder")
        folder.Name = "IlhaDoBlox"
        folder.Parent = workspace
        S.folder = folder

        -- ===== carrega a ILHA =====
        local model = loadModel(ILHABLOX.MODEL_ID)
        if ILHABLOX.token ~= myToken then return end
        if not model then
            notify("Ilha do Blox", "Não consegui carregar o mapa (ID " .. ILHABLOX.MODEL_ID .. ").")
            pcall(function() folder:Destroy() end)
            ILHABLOX.S = nil
            return
        end

        for _, p in ipairs(model:GetDescendants()) do
            if p:IsA("BasePart") then p.Anchored = true p.CanCollide = true end
        end
        if not model.PrimaryPart then model.PrimaryPart = model:FindFirstChildWhichIsA("BasePart", true) end
        model.Parent = folder

        -- posiciona a ilha (base encostando em BASE)
        local spawnCF = CFrame.new(BASE + Vector3.new(0, 50, 0))
        if model.PrimaryPart then
            local bcf, bs = model:GetBoundingBox()
            local bo = model:GetPivot().Position.Y - (bcf.Position.Y - bs.Y / 2)
            model:PivotTo(CFrame.new(BASE.X, BASE.Y + bo, BASE.Z))

            local bcf2, bs2 = model:GetBoundingBox()
            local rp = RaycastParams.new()
            rp.FilterType = Enum.RaycastFilterType.Include
            rp.FilterDescendantsInstances = { model }
            local topY = bcf2.Position.Y + bs2.Y / 2
            local res = workspace:Raycast(Vector3.new(bcf2.Position.X, topY + 400, bcf2.Position.Z), Vector3.new(0, -3000, 0), rp)
            local landY = res and res.Position.Y or topY
            spawnCF = CFrame.new(bcf2.Position.X, landY + 6, bcf2.Position.Z)
        end

        -- ===== carrega as ÁGUAS em volta da ilha =====
        if ILHABLOX.WATER_ID and ILHABLOX.WATER_ID ~= "" then
            local waterModel = loadModel(ILHABLOX.WATER_ID)
            if ILHABLOX.token ~= myToken then return end
            if waterModel then
                for _, p in ipairs(waterModel:GetDescendants()) do
                    if p:IsA("BasePart") then
                        p.Anchored = true
                        p.CanCollide = true
                        p.CanQuery = true
                        p.CanTouch = true
                    end
                end
                if not waterModel.PrimaryPart then
                    waterModel.PrimaryPart = waterModel:FindFirstChildWhichIsA("BasePart", true)
                end
                waterModel.Parent = folder

                if waterModel.PrimaryPart and model.PrimaryPart then
                    -- centraliza as águas no X/Z da ilha, com a base alinhada ao mesmo
                    -- nível vertical (BASE.Y) — assim o mar fica em volta da terra
                    local ibcf = model:GetBoundingBox()
                    local wbcf, wbs = waterModel:GetBoundingBox()
                    local wbo = waterModel:GetPivot().Position.Y - (wbcf.Position.Y - wbs.Y / 2)
                    waterModel:PivotTo(CFrame.new(ibcf.Position.X, BASE.Y + wbo, ibcf.Position.Z))
                end
            else
                notify("Ilha do Blox", "Aviso: não carregou as águas (ID " .. ILHABLOX.WATER_ID .. "). A ilha continua.")
            end
        end

        -- ===== iluminação =====
        ILHABLOX.saved = {}
        for _, k in ipairs(LIGHT_PROPS) do pcall(function() ILHABLOX.saved[k] = Lighting[k] end) end
        local function set(k, v) pcall(function() Lighting[k] = v end) end
        set("ClockTime", 13)
        set("Brightness", 2)
        set("GlobalShadows", true)
        -- deixa o céu/fog bonitos pra combinar com o mar
        set("FogColor", Color3.fromRGB(180, 215, 235))
        set("FogStart", 200)
        set("FogEnd", 5000)
        set("Ambient", Color3.fromRGB(140, 170, 190))
        set("OutdoorAmbient", Color3.fromRGB(150, 180, 200))

        -- ===== teleporte =====
        local function teleportMe()
            local chr = LocalPlayer.Character
            local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.Anchored = true
                hrp.CFrame = spawnCF
                task.wait(0.3)
                hrp.Anchored = false
            end
        end
        teleportMe()
        if partnerName and partnerName ~= "" then
            local partner = Players:FindFirstChild(partnerName)
            if partner and partner.Character and partner.Character:FindFirstChild("HumanoidRootPart") then
                partner.Character.HumanoidRootPart.CFrame = spawnCF + Vector3.new(6, 0, 0)
            end
        end

        S.charConn = LocalPlayer.CharacterAdded:Connect(function(c)
            local h = c:WaitForChild("HumanoidRootPart", 10)
            if h and ILHABLOX.token == myToken then
                task.wait(0.5)
                h.AssemblyLinearVelocity = Vector3.zero
                h.CFrame = spawnCF
            end
        end)

        notify("Ilha do Blox", "Pronto! Mapa do Blox Fruits + águas carregados.")
        return true
    end
end

-- ================== FLASH & AURA (REDE) ==================
local FXNET = {
    flash = {},
    aura  = {},
    actions = { FLASH_ON = true, FLASH_OFF = true, AURA_ON = true, AURA_OFF = true },
}

do
    local Debris         = game:GetService("Debris")
    local TweenService   = game:GetService("TweenService")
    local rand           = math.random
    local function rr(a, b) return a + (b - a) * rand() end

    local GOLD   = Color3.fromRGB(255, 200, 0)
    local BRIGHT = Color3.fromRGB(255, 235, 110)
    local CORE   = Color3.fromRGB(255, 248, 200)
    local ORANGE = Color3.fromRGB(255, 140, 0)

    local function fxFolder()
        local cam = workspace.CurrentCamera
        local f = cam:FindFirstChild("F1L_FX")
        if not f then
            f = Instance.new("Folder")
            f.Name = "F1L_FX"
            f.Parent = cam
        end
        return f
    end

    local function clearObjs(st)
        for _, o in ipairs(st.objs) do pcall(function() o:Destroy() end) end
        st.objs = {}
    end

    local function bolt(p0, p1, thick, straight)
        local dist = (p1 - p0).Magnitude
        if dist < 0.5 then return end
        local segs = math.clamp(math.floor(dist * 1.6), 5, 24)
        local cf = CFrame.lookAt(p0, p1)
        local jit = dist * (straight and 0.01 or 0.075)

        local part = Instance.new("Part")
        part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch = true, false, false, false
        part.Transparency = 1
        part.Size = Vector3.new(0.1, 0.1, 0.1)
        part.CFrame = CFrame.new(p0)
        part.Parent = fxFolder()

        local atts = {}
        for i = 0, segs do
            local j = (i == 0 or i == segs) and 0 or jit
            local a = Instance.new("Attachment")
            a.Parent = part
            a.WorldPosition = p0:Lerp(p1, i / segs)
                + cf.RightVector * (rand() - 0.5) * 2 * j
                + cf.UpVector * (rand() - 0.5) * 2 * j
            atts[i + 1] = a
        end

        for i = 1, segs do
            for _, L in ipairs({
                { Color3.fromRGB(255, 215, 40), 0.55 * thick, 0.6 },
                { Color3.new(1, 1, 1),          0.14 * thick, 0   },
            }) do
                local b = Instance.new("Beam")
                b.Attachment0, b.Attachment1 = atts[i], atts[i + 1]
                b.Segments, b.FaceCamera = 1, true
                b.Color = ColorSequence.new(L[1])
                b.LightEmission, b.LightInfluence = 1, 0
                b.Width0, b.Width1 = L[2], L[2]
                b.Transparency = NumberSequence.new(L[3])
                b.Parent = part
            end
        end
        Debris:AddItem(part, rr(0.07, 0.13))
    end

    local function flashApply(plr, st)
        local char = plr.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if not root then return end

        clearObjs(st)
        st.char = char
        local function keep(o) table.insert(st.objs, o) return o end

        if plr == LocalPlayer and hum then hum.WalkSpeed = 200 end

        local att = keep(Instance.new("Attachment"))
        att.Parent = root
        local em = Instance.new("ParticleEmitter")
        em.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 230, 60)),
            ColorSequenceKeypoint.new(1, ORANGE),
        })
        em.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 0) })
        em.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
        em.Rate, em.Lifetime, em.Speed = 60, NumberRange.new(0.1, 0.3), NumberRange.new(8, 20)
        em.SpreadAngle = Vector2.new(360, 360)
        em.LightEmission = 1
        em.Parent = att

        local top = keep(Instance.new("Attachment"))
        top.Position = Vector3.new(0, 2, 0)
        top.Parent = root
        local bot = keep(Instance.new("Attachment"))
        bot.Position = Vector3.new(0, -2, 0)
        bot.Parent = root
        local trail = keep(Instance.new("Trail"))
        trail.Attachment0, trail.Attachment1 = top, bot
        trail.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 220, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 120, 0)),
        })
        trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
        trail.LightEmission, trail.Lifetime, trail.MinLength = 1, 0.3, 0.01
        trail.Parent = root

        local light = keep(Instance.new("PointLight"))
        light.Color, light.Brightness, light.Range = Color3.fromRGB(255, 220, 60), 3, 14
        light.Parent = root

        local hl = keep(Instance.new("Highlight"))
        hl.FillColor, hl.OutlineColor = Color3.fromRGB(255, 220, 40), Color3.new(1, 1, 1)
        hl.FillTransparency, hl.OutlineTransparency = 0.88, 0.3
        hl.DepthMode = Enum.HighlightDepthMode.Occluded
        hl.Parent = char

        task.spawn(function()
            while FXNET.flash[plr.Name] == st and st.char == char and root.Parent do
                local vel = root.AssemblyLinearVelocity
                local speed = vel.Magnitude
                local qtd = speed > 25 and 3 or (speed > 5 and 2 or 1)

                for _ = 1, qtd do
                    local origem = root.Position + Vector3.new(rr(-1.3, 1.3), rr(-2.6, 2.2), rr(-1.3, 1.3))
                    local rnd = Vector3.new(rand() - 0.5, rand() - 0.5, rand() - 0.5)
                    if rnd.Magnitude < 0.01 then rnd = Vector3.new(0, 1, 0) end
                    local velH = Vector3.new(vel.X, 0, vel.Z)

                    if velH.Magnitude > 20 then
                        local dir = (-velH.Unit + rnd.Unit * 0.06).Unit
                        bolt(origem, origem + dir * rr(18, 36), rr(0.9, 1.3), true)
                    else
                        local dir = rnd.Unit
                        if speed > 5 then dir = (dir * 0.8 - vel.Unit * 0.9).Unit end
                        bolt(origem, origem + dir * rr(10, 20), rr(0.8, 1.3), false)
                    end
                end

                light.Brightness = rr(2, 6)
                hl.FillTransparency = rr(0.78, 0.93)
                task.wait(rr(0.03, 0.07))
            end
        end)
    end

    function FXNET.flashOn(plr)
        if not plr or FXNET.flash[plr.Name] then return end
        local st = { objs = {} }
        FXNET.flash[plr.Name] = st
        st.conn = plr.CharacterAdded:Connect(function(c)
            c:WaitForChild("HumanoidRootPart", 10)
            task.wait(0.5)
            if FXNET.flash[plr.Name] == st then flashApply(plr, st) end
        end)
        flashApply(plr, st)
    end

    function FXNET.flashOff(name)
        local st = FXNET.flash[name]
        if not st then return end
        FXNET.flash[name] = nil
        if st.conn then st.conn:Disconnect() end
        clearObjs(st)
        local plr = Players:FindFirstChild(name)
        if plr == LocalPlayer then
            local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end
    end

    local function column(groundPos, height, thick)
        local part = Instance.new("Part")
        part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch = true, false, false, false
        part.Transparency = 1
        part.Size = Vector3.new(0.1, 0.1, 0.1)
        part.CFrame = CFrame.new(groundPos)
        part.Parent = fxFolder()

        local a0 = Instance.new("Attachment")
        a0.Parent = part
        local a1 = Instance.new("Attachment")
        a1.Position = Vector3.new(rr(-0.7, 0.7), height, rr(-0.7, 0.7))
        a1.Parent = part

        for _, L in ipairs({
            { GOLD, 0.55 * thick, 0.05, 0.5, 1 },
            { CORE, 0.16 * thick, 0,    0,   0.8 },
        }) do
            local b = Instance.new("Beam")
            b.Attachment0, b.Attachment1 = a0, a1
            b.Segments, b.FaceCamera = 1, true
            b.Color = ColorSequence.new(L[1])
            b.LightEmission, b.LightInfluence = 1, 0
            b.Width0, b.Width1 = L[2], L[3]
            b.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, L[4]), NumberSequenceKeypoint.new(1, L[5]) })
            b.Parent = part
        end
        Debris:AddItem(part, 0.35)
    end

    local function wave(groundPos, finalSize)
        local w = Instance.new("Part")
        w.Shape = Enum.PartType.Cylinder
        w.Anchored, w.CanCollide, w.CanQuery, w.CanTouch = true, false, false, false
        w.Material, w.Color, w.Transparency = Enum.Material.Neon, GOLD, 0.3
        w.Size = Vector3.new(0.2, 4, 4)
        w.CFrame = CFrame.new(groundPos + Vector3.new(0, 0.1, 0)) * CFrame.Angles(0, 0, math.rad(90))
        w.Parent = fxFolder()
        TweenService:Create(w, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = Vector3.new(0.2, finalSize, finalSize),
            Transparency = 1,
        }):Play()
        Debris:AddItem(w, 1)
    end

    local function auraApply(plr, st)
        local char = plr.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end

        clearObjs(st)
        st.char = char
        local function keep(o) table.insert(st.objs, o) return o end

        local groundDist = hum.RigType == Enum.HumanoidRigType.R6 and 3 or (hum.HipHeight + root.Size.Y / 2)

        local hl = keep(Instance.new("Highlight"))
        hl.FillColor, hl.OutlineColor = GOLD, BRIGHT
        hl.FillTransparency, hl.OutlineTransparency = 0.8, 0.1
        hl.DepthMode = Enum.HighlightDepthMode.Occluded
        hl.Parent = char

        local light = keep(Instance.new("PointLight"))
        light.Color, light.Brightness, light.Range = GOLD, 4, 24
        light.Parent = root

        local parts = {}
        for _, p in ipairs(char:GetChildren()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then table.insert(parts, p) end
        end
        local n = math.max(#parts, 1)
        for _, p in ipairs(parts) do
            local att = keep(Instance.new("Attachment"))
            att.Parent = p
            local s = math.clamp(p.Size.Magnitude * 0.9, 1.2, 3)
            local fl = Instance.new("ParticleEmitter")
            fl.Texture = "rbxasset://textures/particles/fire_main.dds"
            fl.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, CORE),
                ColorSequenceKeypoint.new(0.35, GOLD),
                ColorSequenceKeypoint.new(1, ORANGE),
            })
            fl.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, s), NumberSequenceKeypoint.new(1, 0) })
            fl.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 1) })
            fl.Lifetime = NumberRange.new(0.5, 0.9)
            fl.Rate = math.max(2, 130 / n)
            fl.Speed = NumberRange.new(1, 3)
            fl.SpreadAngle = Vector2.new(12, 12)
            fl.EmissionDirection = Enum.NormalId.Top
            fl.Acceleration = Vector3.new(0, 7, 0)
            fl.Rotation, fl.RotSpeed = NumberRange.new(0, 360), NumberRange.new(-30, 30)
            fl.LightEmission = 1
            fl.LockedToPart = false
            fl.Parent = att
        end

        local attRoot = keep(Instance.new("Attachment"))
        attRoot.Parent = root

        local fog = Instance.new("ParticleEmitter")
        fog.Texture = "rbxasset://textures/particles/smoke_main.dds"
        fog.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, BRIGHT),
            ColorSequenceKeypoint.new(0.5, GOLD),
            ColorSequenceKeypoint.new(1, ORANGE),
        })
        fog.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 4), NumberSequenceKeypoint.new(1, 9) })
        fog.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(1, 1) })
        fog.Lifetime, fog.Rate, fog.Speed = NumberRange.new(0.7, 1.2), 34, NumberRange.new(2, 5)
        fog.SpreadAngle = Vector2.new(30, 30)
        fog.EmissionDirection = Enum.NormalId.Top
        fog.LightEmission = 1
        fog.Rotation, fog.RotSpeed = NumberRange.new(0, 360), NumberRange.new(-40, 40)
        fog.Parent = attRoot

        local sp = Instance.new("ParticleEmitter")
        sp.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(0.4, GOLD),
            ColorSequenceKeypoint.new(1, ORANGE),
        })
        sp.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(1, 0) })
        sp.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
        sp.Lifetime, sp.Rate, sp.Speed = NumberRange.new(0.9, 1.8), 55, NumberRange.new(5, 14)
        sp.SpreadAngle = Vector2.new(40, 40)
        sp.EmissionDirection = Enum.NormalId.Top
        sp.Acceleration = Vector3.new(0, 5, 0)
        sp.LightEmission = 1
        sp.Parent = attRoot

        local function ring(d, t, off)
            local a = keep(Instance.new("Part"))
            a.Shape = Enum.PartType.Cylinder
            a.Size = Vector3.new(0.2, d, d)
            a.Material, a.Color, a.Transparency = Enum.Material.Neon, GOLD, t
            a.CanCollide, a.CanQuery, a.CanTouch, a.Massless = false, false, false, true
            a.CFrame = root.CFrame * CFrame.new(0, -(groundDist - off), 0) * CFrame.Angles(0, 0, math.rad(90))
            a.Parent = char
            local w = Instance.new("WeldConstraint")
            w.Part0, w.Part1, w.Parent = root, a, a
            return a
        end
        local r1, r2 = ring(6, 0.5, 0), ring(9, 0.7, 0.05)

        if plr == LocalPlayer then
            local bloom = keep(Instance.new("BloomEffect"))
            bloom.Intensity, bloom.Size, bloom.Threshold = 0.8, 28, 0.85
            bloom.Parent = Lighting
        end

        task.spawn(function()
            local tc, tw = 0, 0
            while FXNET.aura[plr.Name] == st and st.char == char and root.Parent do
                local dt = task.wait()
                local pulse = (math.sin(os.clock() * 4) + 1) / 2

                hl.FillTransparency = 0.7 + 0.2 * pulse
                light.Brightness = 3 + 3 * pulse
                local d1, d2 = 6 + 1.2 * pulse, 9 + 1.5 * (1 - pulse)
                r1.Size, r2.Size = Vector3.new(0.2, d1, d1), Vector3.new(0.2, d2, d2)
                r1.Transparency, r2.Transparency = 0.4 + 0.35 * pulse, 0.6 + 0.3 * (1 - pulse)

                local ground = root.Position - Vector3.new(0, groundDist, 0)

                tc += dt
                if tc >= 0.05 then
                    tc = 0
                    for _ = 1, 3 do
                        local ang, rad = rand() * math.pi * 2, rr(1.8, 3.8)
                        column(ground + Vector3.new(math.cos(ang) * rad, 0, math.sin(ang) * rad), rr(7, 16) * 1.4, rr(0.8, 1.3))
                    end
                end

                tw += dt
                if tw >= 1.1 then
                    tw = 0
                    wave(ground, 34)
                end
            end
        end)
    end

    function FXNET.auraOn(plr)
        if not plr or FXNET.aura[plr.Name] then return end
        local st = { objs = {} }
        FXNET.aura[plr.Name] = st
        st.conn = plr.CharacterAdded:Connect(function(c)
            c:WaitForChild("HumanoidRootPart", 10)
            c:WaitForChild("Humanoid", 10)
            task.wait(0.6)
            if FXNET.aura[plr.Name] == st then auraApply(plr, st) end
        end)
        auraApply(plr, st)
    end

    function FXNET.auraOff(name)
        local st = FXNET.aura[name]
        if not st then return end
        FXNET.aura[name] = nil
        if st.conn then st.conn:Disconnect() end
        clearObjs(st)
    end

    function FXNET.run(action, name)
        if not name or name == "" then return end
        local isOn = action:sub(-3) == "_ON"
        local kind = action:sub(1, 5) == "FLASH" and "flash" or "aura"

        local targets = {}
        if name == "ALL" then
            if isOn then
                for n in pairs(activeScriptUsers) do table.insert(targets, n) end
            else
                for n in pairs(FXNET[kind]) do table.insert(targets, n) end
            end
        else
            targets = { name }
        end

        for _, n in ipairs(targets) do
            if isOn then
                local plr = Players:FindFirstChild(n)
                if plr then FXNET[kind .. "On"](plr) end
            else
                FXNET[kind .. "Off"](n)
            end
        end
    end

    function FXNET.send(action, name)
        if not name or name == "" then return end
        FXNET.run(action, name)
        sendNetCmd(";" .. action .. " " .. name)
        notify("Hub", action .. " → " .. name)
    end

    Players.PlayerRemoving:Connect(function(p)
        FXNET.flashOff(p.Name)
        FXNET.auraOff(p.Name)
    end)
end

-- ================== BRAINROT + PATCH v37 ==================
local BRAIN = { token = 0, S = nil, saved = nil, hidden = {}, count = 0, cache = {} }

do
    local Debris = game:GetService("Debris")

    local START_MONEY = 2e12

    local C_GRASS = Color3.fromRGB(58, 196, 72)

    local BRAINROTS = {
        { name = "Noobini Pizzanini", rarity = "Common", rc = Color3.fromRGB(90, 230, 90), inc = 1, price = 25, w = 55,
          asset = 88544724314302, sound = 110659131769092, yaw = 0, col = Color3.fromRGB(240, 225, 70), col2 = Color3.fromRGB(70, 160, 255) },
        { name = "67", rarity = "Secret", rc = Color3.fromRGB(255, 70, 200), inc = 7.5e6, price = 1.25e9, w = 30,
          asset = 189020661701506, sound = 106000088638410, yaw = 0, col = Color3.fromRGB(60, 60, 70), col2 = Color3.fromRGB(240, 240, 240) },
        { name = "Strawberry Elephant", rarity = "Secret", rc = Color3.fromRGB(255, 70, 200), inc = 7.5e8, price = 7.5e11, w = 15,
          asset = 248295212434663, sound = 89155583651513, yaw = 0, col = Color3.fromRGB(255, 120, 150), col2 = Color3.fromRGB(255, 190, 205) },
    }
    local LIGHT_PROPS = {
        "Ambient", "OutdoorAmbient", "Brightness", "ClockTime", "FogStart", "FogEnd", "FogColor",
        "GlobalShadows", "ExposureCompensation", "ColorShift_Top", "ColorShift_Bottom",
        "EnvironmentDiffuseScale", "EnvironmentSpecularScale",
    }

    local function fmt(n)
        local units = { { 1e12, "T" }, { 1e9, "B" }, { 1e6, "M" }, { 1e3, "K" } }
        for _, u in ipairs(units) do
            if n >= u[1] then
                local s = string.format("%.2f", n / u[1])
                s = (s:gsub("(%..-)0+$", "%1"))
                s = (s:gsub("%.$", ""))
                return s .. u[2]
            end
        end
        return tostring(math.floor(n))
    end

    local function playSound(id)
        if not id then return end
        pcall(function()
            local s = Instance.new("Sound")
            s.SoundId = "rbxassetid://" .. id
            s.Volume = 2
            s.Parent = workspace
            s:Play()
            Debris:AddItem(s, 20)
        end)
    end

    local function fetchObjects(id)
        local lastErr = "desconhecido"
        for _ = 1, 2 do
            for _, url in ipairs({ "rbxassetid://" .. id, "http://www.roblox.com/asset/?id=" .. id }) do
                local ok, objs = pcall(function() return game:GetObjects(url) end)
                if ok and objs and #objs > 0 then return objs end
                lastErr = ok and "retornou vazio" or tostring(objs)
            end
            local ok2, mdl = pcall(function() return game:GetService("InsertService"):LoadAsset(tonumber(id)) end)
            if ok2 and mdl then
                local kids = mdl:GetChildren()
                if #kids > 0 then return kids end
            end
            task.wait(0.6)
        end
        return nil, lastErr
    end

    local function loadTemplate(def)
        local c = BRAIN.cache[def.asset]
        if c ~= nil then return c or nil end

        local ids = { def.asset }
        for _, a in ipairs(def.alt or {}) do table.insert(ids, a) end

        local tpl, reason
        for _, id in ipairs(ids) do
            local objs, err = fetchObjects(id)
            if objs then
                local m = Instance.new("Model")
                for _, o in ipairs(objs) do o.Parent = m end
                for _, d in ipairs(m:GetDescendants()) do
                    if d:IsA("LuaSourceContainer") or d:IsA("Humanoid") or d:IsA("ProximityPrompt") then
                        pcall(function() d:Destroy() end)
                    end
                end
                for _, d in ipairs(m:GetDescendants()) do
                    if d:IsA("BasePart") then tpl = m break end
                end
                if tpl then break end
                reason = "asset " .. id .. " carregou mas não tem nenhuma peça (BasePart)"
            else
                reason = "asset " .. id .. ": " .. tostring(err)
            end
        end

        if not tpl then
            warn("[Brainrot] " .. def.name .. " -> " .. tostring(reason))
            notify("Brainrot", def.name .. " não carregou (" .. tostring(reason):sub(1, 70) .. "). Veja o F9.")
        end
        BRAIN.cache[def.asset] = tpl or false
        return tpl
    end

    local function makeBrainrot(def, parent)
        local tpl = loadTemplate(def)
        local m = Instance.new("Model")
        m.Name = def.name
        local root = Instance.new("Part")
        root.Name = "Root"
        root.Size = Vector3.new(1, 1, 1)
        root.Transparency = 1
        root.Anchored = true
        root.CanCollide = false
        root.CanTouch = false
        root.Parent = m
        m.PrimaryPart = root

        local height
        if tpl then
            local clone = tpl:Clone()
            for _, d in ipairs(clone:GetDescendants()) do
                if d:IsA("BasePart") then
                    d.Anchored = true
                    d.CanCollide = false
                end
            end
            clone.Parent = m
            local cf, size = clone:GetBoundingBox()
            root.CFrame = CFrame.new(cf.Position.X, cf.Position.Y - size.Y / 2, cf.Position.Z)
            height = size.Y
        else
            local function part(sz, off, col)
                local p = Instance.new("Part")
                p.Anchored = true
                p.CanCollide = false
                p.Size = sz
                p.Color = col
                p.Material = Enum.Material.SmoothPlastic
                p.TopSurface = Enum.SurfaceType.Smooth
                p.BottomSurface = Enum.SurfaceType.Smooth
                p.CFrame = CFrame.new(off)
                p.Parent = m
                return p
            end
            part(Vector3.new(3.2, 3.6, 2.2), Vector3.new(0, 3.2, 0), def.col)
            part(Vector3.new(3.4, 3, 3), Vector3.new(0, 5.9, 0), def.col2)
            for _, sx in ipairs({ -0.8, 0.8 }) do
                part(Vector3.new(0.9, 0.9, 0.4), Vector3.new(sx, 6.2, -1.5), Color3.new(1, 1, 1))
                part(Vector3.new(0.4, 0.4, 0.2), Vector3.new(sx, 6.2, -1.78), Color3.new(0, 0, 0))
                part(Vector3.new(1, 2, 1), Vector3.new(sx, 1, 0), def.col2)
            end
            root.CFrame = CFrame.new(0, 0, 0)
            height = 7.5
        end

        local anchor = Instance.new("Attachment")
        anchor.Name = "PromptAnchor"
        anchor.Position = Vector3.new(0, height / 2, 0)
        anchor.Parent = root

        local bb = Instance.new("BillboardGui")
        bb.Name = "Info"
        bb.Size = UDim2.new(0, 170, 0, 76)
        bb.StudsOffset = Vector3.new(0, height + 2.5, 0)
        bb.MaxDistance = 160
        bb.Adornee = root
        bb.Parent = root
        local function lab(name, text, color, y)
            local l = Instance.new("TextLabel")
            l.Name = name
            l.BackgroundTransparency = 1
            l.Size = UDim2.new(1, 0, 0.25, 0)
            l.Position = UDim2.new(0, 0, y, 0)
            l.Text = text
            l.TextColor3 = color
            l.TextStrokeTransparency = 0
            l.Font = Enum.Font.GothamBold
            l.TextScaled = true
            l.Parent = bb
        end
        lab("Name", def.name, Color3.new(1, 1, 1), 0)
        lab("Rarity", def.rarity, def.rc, 0.25)
        lab("Inc", "$" .. fmt(def.inc) .. "/s", Color3.fromRGB(90, 255, 110), 0.5)
        lab("Price", "$" .. fmt(def.price), Color3.fromRGB(255, 225, 80), 0.75)
        m.Parent = parent
        return m
    end

    local function setPrompt(model, action, hold, cb)
        local root = model.PrimaryPart
        local anchor = root:FindFirstChild("PromptAnchor") or root
        local old = anchor:FindFirstChildOfClass("ProximityPrompt")
        if old then old:Destroy() end
        local pp = Instance.new("ProximityPrompt")
        pp.ActionText = action
        pp.ObjectText = model.Name
        pp.HoldDuration = hold
        pp.MaxActivationDistance = 14
        pp.RequiresLineOfSight = false
        pp.Parent = anchor
        pp.Triggered:Connect(cb)
        return pp
    end

    local function setPriceText(model, text)
        local info = model.PrimaryPart and model.PrimaryPart:FindFirstChild("Info")
        local l = info and info:FindFirstChild("Price")
        if l then l.Text = text end
    end

    local function setMoney(S)
        if S.hudMoney then S.hudMoney.Text = "  $" .. fmt(S.money) end
        if S.hudInc then S.hudInc.Text = "  +$" .. fmt(S.income) .. "/s" end
    end

    local function freeSlot(slots)
        for _, s in ipairs(slots) do
            if not s.model then return s end
        end
    end

    local function placeModel(model, slot, def)
        local p = slot.pos
        model:PivotTo(CFrame.lookAt(p, p + slot.look) * CFrame.Angles(0, math.rad(def.yaw or 0), 0))
    end

    local function claimMine(S, model, def, slot)
        slot.model = model
        slot.def = def
        placeModel(model, slot, def)
        S.income += def.inc
        setPriceText(model, "Seu  |  vender $" .. fmt(math.floor(def.price / 2)))
        setMoney(S)
        playSound(def.sound)
        setPrompt(model, "Vender", 0.8, function()
            if slot.model ~= model then return end
            slot.model, slot.def = nil, nil
            S.money += math.floor(def.price / 2)
            S.income -= def.inc
            setMoney(S)
            model:Destroy()
        end)
    end

    local function makeHud(S)
        local pg = LocalPlayer:WaitForChild("PlayerGui")
        local sg = Instance.new("ScreenGui")
        sg.Name = "BrainrotHUD"
        sg.ResetOnSpawn = false
        sg.Parent = pg
        local function box(y, size, color)
            local l = Instance.new("TextLabel")
            l.Size = UDim2.new(0, 260, 0, y == 70 and 40 or 26)
            l.Position = UDim2.new(0, 12, 0, y)
            l.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
            l.BackgroundTransparency = 0.3
            l.TextColor3 = color
            l.Font = Enum.Font.GothamBlack
            l.TextSize = size
            l.TextXAlignment = Enum.TextXAlignment.Left
            l.Parent = sg
            Instance.new("UICorner", l).CornerRadius = UDim.new(0, 8)
            return l
        end
        S.hudMoney = box(70, 24, Color3.fromRGB(90, 255, 110))
        S.hudInc = box(114, 16, Color3.fromRGB(255, 225, 80))
        S.gui = sg
        setMoney(S)
    end

    function BRAIN.clear(silent)
        BRAIN.token += 1
        local S = BRAIN.S
        BRAIN.S = nil
        if S then
            if S.conn then pcall(function() S.conn:Disconnect() end) end
            if S.charConn then pcall(function() S.charConn:Disconnect() end) end
            if S.folder then pcall(function() S.folder:Destroy() end) end
            if S.gui then pcall(function() S.gui:Destroy() end) end
        end
        for _, n in ipairs({ "BR_Sky", "BR_CC" }) do
            local o = Lighting:FindFirstChild(n)
            if o then o:Destroy() end
        end
        for _, a in ipairs(BRAIN.hidden) do
            pcall(function() a.Parent = Lighting end)
        end
        BRAIN.hidden = {}
        local sv = BRAIN.saved
        BRAIN.saved = nil
        if sv then
            for k, v in pairs(sv) do pcall(function() Lighting[k] = v end) end
        end
        -- limpa o cache do pack (pra recarregar na próxima vez)
        for k in pairs(BRAIN.cache) do
            if tostring(k):find("^pack_") then BRAIN.cache[k] = nil end
        end
        if S and not silent then notify("Brainrot", "Mundo removido.") end
        return true
    end

    -- ===== CONFIG DO NOVO BRAINROT =====
    BRAIN.CFG = {
        MAP_ID   = "101491434169003",
        PACK_ID  = "72466520546640",
        MAP_BASE = Vector3.new(33000, 500, 0),  -- onde o mapa nasce (longe dos outros)
        SPEED    = 12,                          -- velocidade na esteira
        GAP      = 1.2,                         -- pausa entre um brainrot e o próximo
    }

    function BRAIN.spawn()
        notify("Brainrot", "Carregando o mapa...")
        BRAIN.clear(true)
        pcall(POOL.clear, true)
        if workspace:FindFirstChild("Backrooms_Level0") then pcall(clearBackrooms) end
        local myToken = BRAIN.token
        local CFG = BRAIN.CFG

        local S = { money = START_MONEY, income = 0, pending = 0, walkers = {}, mySlots = {} }
        BRAIN.S = S
        local f = Instance.new("Folder")
        f.Name = "RoubeUmBrainrot_World"
        f.Parent = workspace
        S.folder = f

        -- ===== carrega o MAPA =====
        local mobjs, merr = fetchObjects(CFG.MAP_ID)
        if BRAIN.token ~= myToken then return end
        if not mobjs then
            notify("Brainrot", "Não consegui carregar o mapa (" .. tostring(merr):sub(1, 60) .. ")")
            BRAIN.clear(true)
            return
        end
        local map = Instance.new("Model")
        map.Name = "BrainrotMap"
        for _, o in ipairs(mobjs) do o.Parent = map end
        local hasPart = false
        for _, d in ipairs(map:GetDescendants()) do
            if d:IsA("LuaSourceContainer") or d:IsA("ProximityPrompt") then
                pcall(function() d:Destroy() end)
            elseif d:IsA("BasePart") then
                d.Anchored, d.CanCollide, d.CanQuery = true, true, true
                hasPart = true
            end
        end
        if not hasPart then
            notify("Brainrot", "O mapa carregou sem nenhuma peça.")
            BRAIN.clear(true)
            return
        end
        map.Parent = f

        -- encosta a base do mapa em MAP_BASE
        local bcf0, bs0 = map:GetBoundingBox()
        local bottomCenter = Vector3.new(bcf0.Position.X, bcf0.Position.Y - bs0.Y / 2, bcf0.Position.Z)
        map:PivotTo(map:GetPivot() + (CFG.MAP_BASE - bottomCenter))

        local bcf, bs = map:GetBoundingBox()
        local bottomY = bcf.Position.Y - bs.Y / 2

        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Include
        rp.FilterDescendantsInstances = { map }
        local function groundAt(x, z)
            local r = workspace:Raycast(Vector3.new(x, bottomY + 45, z), Vector3.new(0, -120, 0), rp)
            return r and r.Position.Y or nil
        end

        -- ===== acha a ESTEIRA (maior peça com nome de esteira/tapete) =====
        local best, bestLen
        for _, d in ipairs(map:GetDescendants()) do
            if d:IsA("BasePart") then
                local n = string.lower(d.Name)
                if n:find("esteira") or n:find("conveyor") or n:find("belt") or n:find("carpet") or n:find("tapete") then
                    local len = math.max(d.Size.X, d.Size.Z)
                    if not bestLen or len > bestLen then best, bestLen = d, len end
                end
            end
        end

        local A, B
        if best then
            local ax = (best.Size.X >= best.Size.Z) and best.CFrame.RightVector or best.CFrame.LookVector
            ax = Vector3.new(ax.X, 0, ax.Z).Unit
            local c = Vector3.new(best.Position.X, best.Position.Y + best.Size.Y / 2, best.Position.Z)
            A, B = c - ax * bestLen / 2, c + ax * bestLen / 2
        else
            local ax = (bs.X >= bs.Z) and Vector3.xAxis or Vector3.zAxis
            local len = math.max(bs.X, bs.Z) * 0.8
            local cx, cz = bcf.Position.X, bcf.Position.Z
            local y = groundAt(cx, cz) or (bottomY + 3)
            local c = Vector3.new(cx, y, cz)
            A, B = c - ax * len / 2, c + ax * len / 2
            notify("Brainrot", "Não achei a esteira pelo nome, usei uma linha no meio do mapa.")
            warn("[Brainrot] Nenhuma peça com nome esteira/conveyor/belt/carpet/tapete. Renomeie ou ajuste A/B.")
        end
        local pathLen = (B - A).Magnitude
        local dir = (B - A).Unit
        local side = Vector3.new(-dir.Z, 0, dir.X)

        -- ===== ponto de spawn + slots da sua base (do lado da esteira) =====
        local sBase = A + side * 16
        local sy = groundAt(sBase.X, sBase.Z) or A.Y
        local spawnCF = CFrame.lookAt(Vector3.new(sBase.X, sy + 4, sBase.Z), Vector3.new(A.X, sy + 4, A.Z) + dir * 10)

        for i = 0, 7 do
            local p = sBase + dir * ((i % 4) * 9) + side * (6 + math.floor(i / 4) * 9)
            local gy = groundAt(p.X, p.Z) or sy
            table.insert(S.mySlots, { pos = Vector3.new(p.X, gy + 0.2, p.Z), look = -side, model = nil })
        end

        -- ===== carrega o PACK de brainrots =====
        local RARS = {
            { "Common",    Color3.fromRGB(90, 230, 90) },
            { "Rare",      Color3.fromRGB(70, 150, 255) },
            { "Epic",      Color3.fromRGB(180, 90, 255) },
            { "Legendary", Color3.fromRGB(255, 160, 40) },
            { "Secret",    Color3.fromRGB(255, 70, 200) },
        }
        local defs = {}
        local pobjs = fetchObjects(CFG.PACK_ID)
        if pobjs then
            local root = pobjs[1]
            if #pobjs > 1 then
                root = Instance.new("Model")
                for _, o in ipairs(pobjs) do o.Parent = root end
            end
            -- desce até achar o nível onde estão os brainrots (2 ou mais modelos)
            local function findItems(r)
                local cur = r
                for _ = 1, 5 do
                    local cands = {}
                    for _, k in ipairs(cur:GetChildren()) do
                        if k:IsA("Model") or k:IsA("Tool") or k:IsA("Accessory") then
                            table.insert(cands, k)
                        elseif k:IsA("Folder") then
                            for _, g in ipairs(k:GetChildren()) do
                                if g:IsA("Model") or g:IsA("Tool") or g:IsA("Accessory") then
                                    table.insert(cands, g)
                                end
                            end
                        end
                    end
                    if #cands >= 2 then return cands end
                    if #cands == 1 then cur = cands[1] else break end
                end
                return { r }
            end
            local items = findItems(root)

            for _, it in ipairs(items) do
                local ok = it:IsA("BasePart") or it:FindFirstChildWhichIsA("BasePart", true)
                if ok then
                    local m = it
                    if not it:IsA("Model") then
                        m = Instance.new("Model")
                        it.Parent = m
                    end
                    m.Name = it.Name
                    for _, d in ipairs(m:GetDescendants()) do
                        if d:IsA("LuaSourceContainer") or d:IsA("Humanoid") or d:IsA("ProximityPrompt") then
                            pcall(function() d:Destroy() end)
                        end
                    end
                    local i = #defs + 1
                    local r = RARS[math.min(i, #RARS)]
                    local price = 25 * (4 ^ (i - 1))
                    local def = {
                        name = it.Name, rarity = r[1], rc = r[2],
                        price = price, inc = math.max(1, price / 10), w = 1,
                        asset = "pack_" .. i, yaw = 0,
                        col = Color3.fromRGB(240, 225, 70), col2 = Color3.fromRGB(70, 160, 255),
                    }
                    BRAIN.cache[def.asset] = m   -- loadTemplate usa esse cache
                    table.insert(defs, def)
                end
            end
        end
        if #defs == 0 then
            notify("Brainrot", "Pack não carregou. Usando os brainrots antigos.")
            defs = BRAINROTS
        else
            notify("Brainrot", #defs .. " brainrots no pack.")
        end
        if BRAIN.token ~= myToken then return end

        -- ===== iluminação =====
        BRAIN.saved = {}
        for _, k in ipairs(LIGHT_PROPS) do pcall(function() BRAIN.saved[k] = Lighting[k] end) end
        pcall(function() Lighting.ClockTime = 14 Lighting.Brightness = 2.4 end)

        makeHud(S)

        -- ===== esteira: UM brainrot por vez, na ordem do pack =====
        local idx, current, waitT = 0, nil, 0.5
        local function placeWalker(w)
            local bob = math.abs(math.sin(w.t * 8)) * 0.4
            local p = A:Lerp(B, w.p) + Vector3.new(0, bob, 0)
            w.model:PivotTo(CFrame.lookAt(p, p + dir) * CFrame.Angles(0, math.rad(w.def.yaw or 0), 0))
        end
        local function nextWalker()
            idx = idx % #defs + 1
            local def = defs[idx]
            local model = makeBrainrot(def, f)
            local w = { model = model, def = def, p = 0, t = 0, gone = false }
            current = w
            placeWalker(w)
            setPrompt(model, "Comprar", 0.4, function()
                if w.gone then return end
                if S.money < def.price then
                    notify("Brainrot", "Dinheiro insuficiente ($" .. fmt(def.price) .. ")")
                    return
                end
                local slot = freeSlot(S.mySlots)
                if not slot then notify("Brainrot", "Sua base está cheia!") return end
                S.money -= def.price
                w.gone = true
                waitT = CFG.GAP
                claimMine(S, model, def, slot)
            end)
        end

        -- ===== teleporte =====
        local function teleportMe()
            local chr = LocalPlayer.Character
            local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.Anchored = true
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.CFrame = spawnCF
                task.wait(0.5)
                hrp.Anchored = false
            end
        end
        teleportMe()
        S.charConn = LocalPlayer.CharacterAdded:Connect(function(c)
            local h = c:WaitForChild("HumanoidRootPart", 10)
            if h and BRAIN.token == myToken then
                task.wait(0.5)
                h.AssemblyLinearVelocity = Vector3.zero
                h.CFrame = spawnCF
            end
        end)

        S.conn = RunService.Heartbeat:Connect(function(dt)
            local pc = LocalPlayer.Character
            local ph = pc and pc:FindFirstChild("HumanoidRootPart")
            if ph and ph.Position.Y < bottomY - 60 and ph.Position.Y > bottomY - 600 then
                ph.AssemblyLinearVelocity = Vector3.zero
                ph.CFrame = spawnCF
            end

            if current and not current.gone then
                current.p += CFG.SPEED * dt / pathLen
                current.t += dt
                if current.p >= 1 then
                    pcall(function() current.model:Destroy() end)
                    current = nil
                    waitT = CFG.GAP
                else
                    placeWalker(current)
                end
            else
                current = nil
                waitT -= dt
                if waitT <= 0 then nextWalker() end
            end
        end)

        -- renda por segundo cai direto no dinheiro
        task.spawn(function()
            while BRAIN.token == myToken do
                task.wait(1)
                S.money += S.income
                setMoney(S)
            end
        end)

        notify("Brainrot", "Pronto! Segure E no brainrot da esteira para comprar.")
        return true
    end
end

local function roubeUmBrainrot(modo)
    modo = modo and string.upper(modo) or (BRAIN.S and "OFF" or "ON")
    if modo == "OFF" then BRAIN.clear() else BRAIN.spawn() end
end

-- (Tornado removido por enquanto)
-- Aqui ficou só a rede de chat que ainda serve pro Goner / Coolkid (;GONER_TURN / ;COOLKIDP_TURN)
do
local NET_ENABLED = true
local NET_ACCEPT_FROM_ALL = true   -- false = só aceita de quem estiver em NET_TRUSTED
local NET_TRUSTED = {              -- ex: NET_TRUSTED["SeuNome"] = true
}

local netSeen = {}

local function matchesTarget(arg)
    arg = string.lower(arg or "")
    if arg == "" or arg == "all" or arg == "todos" then return true, true end
    local n = string.lower(LocalPlayer.Name)
    local dn = string.lower(LocalPlayer.DisplayName)
    if string.sub(n, 1, #arg) == arg or string.sub(dn, 1, #arg) == arg then
        return true, false
    end
    return false, false
end

local function handleNet(senderName, msg)
    if not NET_ENABLED or type(msg) ~= "string" then return end
    local cmd, arg = string.match(msg, "^;%s*(%S+)%s*(.-)%s*$")
    if not cmd then return end
    cmd = string.upper(cmd)
    if cmd ~= "GONER_TURN" and cmd ~= "COOLKIDP_TURN" then return end

    -- evita executar 2x a mesma mensagem (chat antigo + novo)
    local key = senderName .. "|" .. msg
    local now = os.clock()
    if netSeen[key] and now - netSeen[key] < 1.5 then return end
    netSeen[key] = now

    if senderName ~= LocalPlayer.Name and not NET_ACCEPT_FROM_ALL and not NET_TRUSTED[senderName] then
        return
    end

    local ok, isAll = matchesTarget(arg)
    if not ok then return end

    if cmd == "GONER_TURN" then
        if not isAll and FantasmaGoner then task.spawn(FantasmaGoner.turnSelf) end
        return
    end
    if cmd == "COOLKIDP_TURN" then
        if not isAll and FantasmaCoolkid then task.spawn(FantasmaCoolkid.turnSelf) end
        return
    end
end

local function hookPlayer(plr)
    plr.Chatted:Connect(function(msg) handleNet(plr.Name, msg) end)
end
for _, p in ipairs(Players:GetPlayers()) do hookPlayer(p) end
Players.PlayerAdded:Connect(hookPlayer)

-- chat novo (TextChatService) como reforço
pcall(function()
    local TCS = game:GetService("TextChatService")
    TCS.MessageReceived:Connect(function(m)
        local src = m.TextSource
        if src then
            local plr = Players:GetPlayerByUserId(src.UserId)
            if plr then handleNet(plr.Name, m.Text) end
        end
    end)
end)
end

-- ================== EFEITOS VISÍVEIS PARA TODOS (JAIL / EXPLODE / ICE) ==================
-- Antes só o alvo executava; agora TODO mundo com o script desenha o efeito no alvo.
local BROADCAST_ACTIONS = { JAIL = true, UNJAIL = true, EXPLODE = true, ICE = true, UNICE = true, CASTIGO = true, UNCASTIGO = true }

local function broadcastTargets(name)
    local list = {}
    if not name or name == "" then return list end
    if string.upper(name) == "ALL" then
        for _, p in ipairs(Players:GetPlayers()) do table.insert(list, p) end
    else
        local l = string.lower(name)
        local p = Players:FindFirstChild(name)
        if not p then
            for _, q in ipairs(Players:GetPlayers()) do
                if string.lower(q.Name) == l or string.lower(q.DisplayName) == l then p = q break end
            end
        end
        if p then table.insert(list, p) end
    end
    return list
end

local function runBroadcast(action, senderName, targetName)
    local TweenService = game:GetService("TweenService")
    for _, plr in ipairs(broadcastTargets(targetName)) do
        local chr = plr.Character
        local thrp = chr and chr:FindFirstChild("HumanoidRootPart")
        local thum = chr and chr:FindFirstChildOfClass("Humanoid")
        local isMeTarget = (plr == LocalPlayer)

        if action == "JAIL" then
            if thrp then
                local old = workspace:FindFirstChild("Jail_" .. plr.Name)
                if old then old:Destroy() end
                local cage = Instance.new("Model")
                cage.Name = "Jail_" .. plr.Name
                -- cubo roxo, do mesmo tamanho pros 3 lados, com o chão na altura dos pés
                local N, T = 8, 0.5
                local pes = thrp.Position - Vector3.new(0, 3, 0)
                local centro = CFrame.new(pes.X, pes.Y + N / 2, pes.Z)
                for _, d in ipairs({
                    { Vector3.new(N + T*2, T, N + T*2), Vector3.new(0, -(N/2 + T/2), 0) },   -- chão
                    { Vector3.new(N + T*2, T, N + T*2), Vector3.new(0,  (N/2 + T/2), 0) },   -- teto
                    { Vector3.new(T, N, N),             Vector3.new( (N/2 + T/2), 0, 0) },
                    { Vector3.new(T, N, N),             Vector3.new(-(N/2 + T/2), 0, 0) },
                    { Vector3.new(N + T*2, N, T),       Vector3.new(0, 0,  (N/2 + T/2)) },
                    { Vector3.new(N + T*2, N, T),       Vector3.new(0, 0, -(N/2 + T/2)) },
                }) do
                    local p = Instance.new("Part")
                    p.Size, p.CFrame = d[1], centro * CFrame.new(d[2])
                    p.Color, p.Material = Color3.fromRGB(168, 85, 247), Enum.Material.Neon
                    p.Anchored, p.Transparency = true, 0.3
                    p.CanCollide = true
                    p.Parent = cage
                end

        elseif action == "UNJAIL" then
            local old = workspace:FindFirstChild("Jail_" .. plr.Name)
            if old then old:Destroy() end

        elseif action == "CASTIGO" then
            if thrp then
                local old = workspace:FindFirstChild("Castigo_" .. plr.Name)
                if old then old:Destroy() end

                -- ponto no céu (bem longe do mapa, acima de onde o alvo está)
                local center = Vector3.new(thrp.Position.X, 4500, thrp.Position.Z)
                local hw, hh, hd = 7, 7, 7   -- metade do tamanho da caixa (interior ~14x14x14 studs)

                local okImg, face = pcall(resolveImage, CASTIGO_IMG_ID)
                if not okImg or not face or face == "" then face = "rbxassetid://" .. CASTIGO_IMG_ID end

                local box = Instance.new("Model")
                box.Name = "Castigo_" .. plr.Name

                local function mkWall(size, pos, faces)
                    local p = Instance.new("Part")
                    p.Size, p.CFrame = size, CFrame.new(pos)
                    p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch = true, true, true, false
                    p.Material, p.Color = Enum.Material.SmoothPlastic, Color3.fromRGB(20, 20, 20)
                    p.Parent = box
                    for _, f in ipairs(faces or {}) do
                        local d = Instance.new("Decal")
                        d.Face, d.Texture = f, face
                        d.Parent = p
                    end
                    return p
                end

                -- paredes (4 lados com a imagem, visível de dentro e de fora)
                mkWall(Vector3.new(1, hh * 2, hd * 2), center + Vector3.new( hw, 0, 0), {Enum.NormalId.Left, Enum.NormalId.Right})
                mkWall(Vector3.new(1, hh * 2, hd * 2), center + Vector3.new(-hw, 0, 0), {Enum.NormalId.Left, Enum.NormalId.Right})
                mkWall(Vector3.new(hw * 2, hh * 2, 1), center + Vector3.new(0, 0,  hd), {Enum.NormalId.Front, Enum.NormalId.Back})
                mkWall(Vector3.new(hw * 2, hh * 2, 1), center + Vector3.new(0, 0, -hd), {Enum.NormalId.Front, Enum.NormalId.Back})
                -- chão e teto (também com a imagem, visível de dentro e de fora)
                mkWall(Vector3.new(hw * 2, 1, hd * 2), center + Vector3.new(0, -hh, 0), {Enum.NormalId.Top, Enum.NormalId.Bottom})
                mkWall(Vector3.new(hw * 2, 1, hd * 2), center + Vector3.new(0,  hh, 0), {Enum.NormalId.Top, Enum.NormalId.Bottom})

                box.Parent = workspace

                -- só quem É o alvo fica realmente preso (cada cliente controla o próprio personagem)
                if isMeTarget and thum and thum.Health > 0 then
                    if not castigoState then
                        castigoState = {
                            returnCFrame = thrp.CFrame,
                            oldWS = thum.WalkSpeed,
                            oldJP = thum.JumpPower,
                        }
                    end
                    thrp.AssemblyLinearVelocity = Vector3.zero
                    thrp.CFrame = CFrame.new(center)
                    thum.WalkSpeed, thum.JumpPower = 0, 0
                    thrp.Anchored = true   -- obriga a ficar parado e preso dentro da caixa

                    if castigoState.conn then castigoState.conn:Disconnect() end
                    castigoState.conn = RunService.Heartbeat:Connect(function()
                        -- vigia: se algo tirar o Anchored ou mover o personagem, ele é posto de volta no centro da caixa
                        local c = LocalPlayer.Character
                        local h = c and c:FindFirstChild("HumanoidRootPart")
                        if not h then return end
                        if not h.Anchored then h.Anchored = true end
                        if (h.Position - center).Magnitude > 2 then h.CFrame = CFrame.new(center) end
                    end)
                end
            end

        elseif action == "UNCASTIGO" then
            local old = workspace:FindFirstChild("Castigo_" .. plr.Name)
            if old then old:Destroy() end

            if isMeTarget and castigoState then
                if castigoState.conn then castigoState.conn:Disconnect() end
                if thrp and thum then
                    thrp.Anchored = false
                    thum.WalkSpeed = castigoState.oldWS or 16
                    thum.JumpPower = castigoState.oldJP or 50
                    thrp.AssemblyLinearVelocity = Vector3.zero
                    thrp.CFrame = castigoState.returnCFrame   -- volta livremente pra onde estava
                end
                castigoState = nil
            end

        elseif action == "EXPLODE" then
            if thrp then
                local pos = thrp.Position
                local ex = Instance.new("Explosion")
                ex.Position = pos
                ex.BlastRadius = 14
                ex.BlastPressure = 0
                ex.DestroyJointRadiusPercent = 0
                ex.Parent = workspace

                local ball = Instance.new("Part")
                ball.Shape = Enum.PartType.Ball
                ball.Anchored, ball.CanCollide, ball.CanQuery, ball.CanTouch = true, false, false, false
                ball.Material = Enum.Material.Neon
                ball.Color = Color3.fromRGB(255, 140, 20)
                ball.Transparency = 0.2
                ball.Size = Vector3.new(2, 2, 2)
                ball.Position = pos
                ball.Parent = workspace
                local light = Instance.new("PointLight", ball)
                light.Color, light.Range, light.Brightness = Color3.fromRGB(255, 170, 60), 40, 8
                TweenService:Create(ball, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new(30, 30, 30), Transparency = 1,
                }):Play()
                game:GetService("Debris"):AddItem(ball, 0.8)

                if isMeTarget and thum then thum.Health = 0 end
            end

        elseif action == "ICE" then
            if thrp then
                local old = workspace:FindFirstChild("Ice_" .. plr.Name)
                if old then old:Destroy() end
                local ip = Instance.new("Part")
                ip.Name, ip.Size, ip.CFrame = "Ice_" .. plr.Name, Vector3.new(6, 8, 6), thrp.CFrame
                ip.Anchored, ip.CanCollide = true, false
                ip.Color, ip.Material, ip.Transparency = Color3.fromRGB(0, 170, 255), Enum.Material.Glass, 0.4
                ip.Parent = workspace
                if isMeTarget then
                    if thum then thum.WalkSpeed = 0 end
                    thrp.Anchored = true
                end
            end

        elseif action == "UNICE" then
            local old = workspace:FindFirstChild("Ice_" .. plr.Name)
            if old then old:Destroy() end
            if isMeTarget then
                if thum then thum.WalkSpeed = 16 end
                if thrp then thrp.Anchored = false end
            end
        end
    end
end

-- ================== SUKUNA: CORTES (CLEAVE) + CENÁRIO SOMBRIO (usados no domínio e no choque) ==================
SHRINE_YAW = 0   -- ajuste da direção do santuário (0/90/180/270) — também no painel > Configuração
CLEAVE_LOW = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

-- corte do Sukuna: núcleo branco/prateado + rastro preto + brilho vermelho, risca o ar e deixa rastro
function cleaveLine(parent, a, b, w, life)
    life = life or 0.4
    local TSv = game:GetService("TweenService")
    local DBv = game:GetService("Debris")
    local holder = Instance.new("Part")
    holder.Anchored, holder.CanCollide, holder.CanQuery, holder.CanTouch, holder.CastShadow = true, false, false, false, false
    holder.Transparency = 1
    holder.Size = Vector3.new(0.2, 0.2, 0.2)
    holder.CFrame = CFrame.new(a)
    holder.Parent = parent
    local function att(pos)
        local at = Instance.new("Attachment")
        at.Parent = holder
        at.WorldPosition = pos
        return at
    end
    local a0, am, a1 = att(a), att(a), att(a)
    local beams = {}
    local function bm(x0, x1, w0, w1, color, emis, tr)
        local m = Instance.new("Beam")
        m.Attachment0, m.Attachment1 = x0, x1
        m.Width0, m.Width1 = w0, w1
        m.FaceCamera, m.Segments = true, 1
        m.Color = ColorSequence.new(color)
        m.Transparency = NumberSequence.new(tr)
        m.LightEmission, m.LightInfluence = emis, 0
        m.Parent = holder
        beams[#beams + 1] = m
    end
    local RED, BLK, WHT = Color3.fromRGB(235, 0, 12), Color3.new(0, 0, 0), Color3.fromRGB(245, 248, 255)
    bm(a0, am, 0, w * 4, RED, 1, 0.6)
    bm(am, a1, w * 4, 0, RED, 1, 0.6)
    bm(a0, am, 0, w * 2.2, BLK, 0, 0.05)
    bm(am, a1, w * 2.2, 0, BLK, 0, 0.05)
    bm(a0, am, 0, w, WHT, 1, 0)
    bm(am, a1, w, 0, WHT, 1, 0)
    local trail
    if not CLEAVE_LOW then
        trail = Instance.new("Beam")
        trail.Attachment0, trail.Attachment1 = a0, a1
        trail.Width0, trail.Width1 = w * 0.5, w * 0.5
        trail.FaceCamera, trail.Segments = true, 1
        trail.Color = ColorSequence.new(Color3.fromRGB(150, 0, 10))
        trail.Transparency = NumberSequence.new(0.4)
        trail.LightEmission, trail.LightInfluence = 0, 0
        trail.Parent = holder
    end
    DBv:AddItem(holder, life + 1.6)
    task.spawn(function()
        pcall(function()
            for i = 1, 5 do
                local p1 = a + (b - a) * (i / 5)
                a1.WorldPosition = p1
                am.WorldPosition = (a + p1) / 2
                RunService.Heartbeat:Wait()
            end
            -- faíscas no fim do corte
            local sp = Instance.new("Part")
            sp.Anchored, sp.CanCollide, sp.CanQuery, sp.CanTouch, sp.CastShadow = true, false, false, false, false
            sp.Transparency = 1
            sp.Size = Vector3.new(0.2, 0.2, 0.2)
            sp.Position = b
            sp.Parent = parent
            local e = Instance.new("ParticleEmitter")
            e.Rate = 0
            e.Lifetime = NumberRange.new(0.3, 0.7)
            e.Speed = NumberRange.new(10, 35)
            e.SpreadAngle = Vector2.new(180, 180)
            e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(1, 0) })
            e.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(255, 30, 30))
            e.LightEmission, e.LightInfluence = 1, 0
            e.Parent = sp
            e:Emit(CLEAVE_LOW and 4 or 10)
            DBv:AddItem(sp, 1)
            for _, m in ipairs(beams) do
                TSv:Create(m, TweenInfo.new(life, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Width0 = 0, Width1 = 0 }):Play()
            end
            if trail then
                TSv:Create(trail, TweenInfo.new(life + 0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Width0 = 0, Width1 = 0 }):Play()
            end
        end)
    end)
end

-- cenário do Santuário Malevolente: chão rachado brilhando, entulho, pilares e montanhas cortados ao meio
function buildSukunaScenery(parent, center, halfX, halfZ, count, avoid)
    avoid = avoid or 0
    local function mk(size, cf, color, mat, transp)
        local p = Instance.new("Part")
        p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = true, false, false, false, true
        p.Size, p.CFrame, p.Color = size, cf, color
        p.Material = mat or Enum.Material.Slate
        p.Transparency = transp or 0
        p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
        p.Parent = parent
        return p
    end
    local function rpos()
        local pos
        for _ = 1, 8 do
            pos = center + Vector3.new((math.random() * 2 - 1) * halfX, 0, (math.random() * 2 - 1) * halfZ)
            if (Vector3.new(pos.X - center.X, 0, pos.Z - center.Z)).Magnitude >= avoid then break end
        end
        return pos
    end
    local ROCK, ROCK2 = Color3.fromRGB(34, 28, 30), Color3.fromRGB(22, 18, 20)
    local GLOW = Color3.fromRGB(255, 25, 25)

    -- rachaduras brilhando no chão
    for _ = 1, count * 5 do
        local p = rpos()
        local c = mk(Vector3.new(0.5 + math.random() * 0.8, 0.15, 18 + math.random() * 60),
            CFrame.new(p + Vector3.new(0, 0.12, 0)) * CFrame.Angles(0, math.random() * math.pi, 0), GLOW, Enum.Material.Neon, 0.1)
        c.CastShadow = false
    end
    -- entulho espalhado
    for _ = 1, count * 12 do
        local p = rpos()
        local s = 0.8 + math.random() * 4
        mk(Vector3.new(s * (0.6 + math.random()), s * (0.4 + math.random() * 0.8), s * (0.6 + math.random())),
            CFrame.new(p + Vector3.new(0, s * 0.3, 0)) * CFrame.Angles(math.random() * 0.8, math.random() * 6.28, math.random() * 0.8),
            (math.random() < 0.5) and ROCK or ROCK2)
    end
    -- bloco cortado ao meio (parte de cima desliza), com a linha do corte brilhando
    local function sliced(p, w, h, d)
        local base = CFrame.new(p) * CFrame.Angles(0, math.random() * math.pi, 0)
        local cutH = h * (0.35 + math.random() * 0.3)
        mk(Vector3.new(w, cutH, d), base * CFrame.new(0, cutH / 2, 0), ROCK)
        local slide = (math.random() < 0.5 and 1 or -1) * (w * 0.06 + math.random() * 4)
        mk(Vector3.new(w * 0.97, h - cutH, d * 0.97),
            base * CFrame.new(slide, cutH + (h - cutH) / 2 + 1.5, slide * 0.4) * CFrame.Angles(0, 0, math.rad(slide * 0.8)), ROCK)
        local g = mk(Vector3.new(w * 1.02, 0.35, d * 1.02), base * CFrame.new(0, cutH + 0.2, 0), GLOW, Enum.Material.Neon, 0.1)
        g.CastShadow = false
    end
    for _ = 1, count do
        sliced(rpos(), 12 + math.random() * 16, 40 + math.random() * 70, 12 + math.random() * 16)
    end
    -- montanhas cortadas ao fundo
    for _ = 1, 3 do
        local ang = math.random() * math.pi * 2
        local p = center + Vector3.new(math.cos(ang) * halfX * 0.9, 0, math.sin(ang) * halfZ * 0.9)
        sliced(p, 90 + math.random() * 60, 110 + math.random() * 80, 90 + math.random() * 60)
    end
    -- pedaços de terra flutuando
    for _ = 1, count * 2 do
        local p = rpos() + Vector3.new(0, 15 + math.random() * 55, 0)
        local s = 2 + math.random() * 7
        mk(Vector3.new(s * 1.3, s * 0.7, s), CFrame.new(p) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6), ROCK2)
    end
end

SUKUNA_BUSY, SUKUNA_ABORT, SUKUNA_CASTER = false, false, nil
DOMAIN_BATTLE = { active = false, token = 0, count = 0 }

-- ======== CHOQUE DE DOMÍNIOS 3D (Sukuna vermelho x Gojo azul) ========
do
    local TS = game:GetService("TweenService")
    local DB = game:GetService("Debris")
    local LOWFX = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

    local function part(parent, size, cf, color, mat, transp, shape)
        local p = Instance.new("Part")
        p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = true, false, false, false, false
        if shape then p.Shape = shape end
        p.Size, p.CFrame, p.Color = size, cf, color
        p.Material = mat or Enum.Material.SmoothPlastic
        p.Transparency = transp or 0
        p.Parent = parent
        return p
    end

    local function tween(o, t, props, style, dir)
        local tw = TS:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
        tw:Play()
        return tw
    end

    -- pedaços de vidro caindo (domínio destruído)
    local function shatter(center, radius, count, glowC, baseC)
        local folder = Instance.new("Folder")
        folder.Name = "DomainShatter"
        folder.Parent = workspace
        for _ = 1, count do
            task.delay(math.random() * 0.5, function()
                local pc = Instance.new("Part")
                pc.Size = Vector3.new(1 + math.random() * 6, 1 + math.random() * 5, 0.12 + math.random() * 0.3)
                pc.Material = Enum.Material.Neon
                pc.Color = glowC
                pc.Transparency = 0.05
                pc.CanCollide, pc.CanQuery, pc.CanTouch, pc.CastShadow = false, false, false, false
                local ang, elev = math.random() * math.pi * 2, (math.random() - 0.5) * math.pi
                local r = radius * (0.25 + 0.75 * math.random())
                local off = Vector3.new(math.cos(ang) * math.cos(elev) * r, math.sin(elev) * r * 0.7, math.sin(ang) * math.cos(elev) * r)
                pc.CFrame = CFrame.new(center + off) * CFrame.Angles(math.random() * 6.28, math.random() * 6.28, math.random() * 6.28)
                pc.Anchored = false
                pc.Parent = folder
                pc.AssemblyLinearVelocity = off.Unit * (4 + math.random() * 16) + Vector3.new(0, -2 - math.random() * 18, 0)
                pc.AssemblyAngularVelocity = Vector3.new((math.random() - 0.5) * 14, (math.random() - 0.5) * 14, (math.random() - 0.5) * 14)
                task.delay(0.12, function()
                    if pc.Parent then
                        pc.Material = Enum.Material.Glass
                        pc.Color = baseC
                        pc.Transparency = 0.3
                    end
                end)
                task.delay(2.2, function()
                    if pc.Parent then tween(pc, 0.9, { Transparency = 1 }) end
                end)
                DB:AddItem(pc, 4)
            end)
        end
        pcall(function()
            local sn = Instance.new("Sound")
            sn.SoundId, sn.Volume = "rbxassetid://5221180459", 3.5
            sn.Parent = workspace
            sn:Play()
            DB:AddItem(sn, 4)
        end)
        DB:AddItem(folder, 6)
    end

    local function runBattle(token, gojoName, sukunaName, targetL)
        -- cancela os domínios individuais e espera eles se limparem
        GOJO.cancelFlag = true
        SUKUNA_ABORT = true
        local w0 = os.clock()
        while (GOJO.busy or SUKUNA_BUSY) and os.clock() - w0 < 6 do task.wait(0.05) end
        GOJO.cancelFlag = false
        SUKUNA_ABORT = false
        if DOMAIN_BATTLE.token ~= token then return end

        local me = LocalPlayer.Name
        local meL, myDisp = string.lower(me), string.lower(LocalPlayer.DisplayName)
        local isSukuna = (sukunaName == me)
        local isGojo = (gojoName == me)
        local isTarget = (not isSukuna) and (not isGojo) and targetL ~= nil and targetL ~= ""
            and (targetL == meL or targetL == myDisp)
        local participant = isSukuna or isGojo or isTarget

        local myChar = LocalPlayer.Character
        local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        if participant and (not myHrp or not myHum or myHum.Health <= 0) then participant = false end

        local gp = gojoName and Players:FindFirstChild(gojoName)
        local gHrp = gp and gp.Character and gp.Character:FindFirstChild("HumanoidRootPart")
        local near = participant or (gHrp ~= nil and myHrp ~= nil and (myHrp.Position - gHrp.Position).Magnitude <= 300)

        -- resultado igual pra todo mundo (calculado com os nomes)
        local sum = DOMAIN_BATTLE.count
        for _, nm in ipairs({ gojoName or "", sukunaName or "" }) do
            for i = 1, #nm do sum += string.byte(nm, i) end
        end
        DOMAIN_BATTLE.count += 1
        local sukunaWins = (sum % 100) < 65

        local C = Vector3.new(0, 8000, 0)
        local folder = Instance.new("Folder")
        folder.Name = "DomainBattleWorld"
        folder.Parent = workspace

        local cam = workspace.CurrentCamera
        local oldFov = cam and cam.FieldOfView or 70
        local oldLook = cam and cam.CFrame.LookVector or Vector3.new(0, 0, -1)
        local renderName = "DomainBattle" .. tostring(math.random(1, 1000000))
        local saved, hiddenAtm, hiddenSky = {}, {}, {}
        local cc, bloom, gui, flash, ttl, sky, bb, L, shrine, wall
        local teleported, returnCF = false, nil
        local aimFrames = 0
        local arenaOn, redOn, blueOn = false, true, true
        local smokesRed, smokesBlue = {}, {}
        local barrier = {}
        local lineData, wallX, techSaved, atm, dof, dome = {}, 0, nil, nil, nil, nil
        local T0 = os.clock()

        local function alive() return DOMAIN_BATTLE.token == token end
        local function waitUntil(t)
            while alive() and os.clock() - T0 < t do task.wait() end
            return alive()
        end

        local function crack()
            if not gui then return end
            local cx, cy = 0.2 + math.random() * 0.6, 0.25 + math.random() * 0.5
            for i = 1, 16 do
                local f = Instance.new("Frame")
                f.AnchorPoint = Vector2.new(0, 0.5)
                f.Position = UDim2.fromScale(cx, cy)
                f.Size = UDim2.new(0, 0, 0, 2 + math.random() * 2)
                f.Rotation = (i / 16) * 360 + math.random(-10, 10)
                f.BackgroundColor3, f.BorderSizePixel, f.ZIndex = Color3.new(1, 1, 1), 0, 40
                f.Parent = gui
                tween(f, 0.18 + math.random() * 0.12, { Size = UDim2.new(0, 260 + math.random() * 700, 0, f.Size.Y.Offset) })
                task.delay(0.55, function()
                    if f.Parent then tween(f, 0.3, { BackgroundTransparency = 1 }) end
                end)
                DB:AddItem(f, 1.2)
            end
        end

        -- risco afilado (feixe): grosso no meio, pontudo nas pontas, branco com borda preta
        local function beamLine(a, b, w, coreC, outC, life)
            local holder = part(folder, Vector3.new(0.2, 0.2, 0.2), CFrame.new(a), Color3.new(1, 1, 1), nil, 1)
            local a0 = Instance.new("Attachment")
            a0.Parent = holder
            a0.WorldPosition = a
            local am = Instance.new("Attachment")
            am.Parent = holder
            am.WorldPosition = (a + b) / 2
            local a1 = Instance.new("Attachment")
            a1.Parent = holder
            a1.WorldPosition = b
            local made = {}
            local function bm(x0, x1, w0, w1, color, emis, tr)
                local m = Instance.new("Beam")
                m.Attachment0, m.Attachment1 = x0, x1
                m.Width0, m.Width1 = w0, w1
                m.FaceCamera, m.Segments = true, 1
                m.Color = ColorSequence.new(color)
                m.Transparency = NumberSequence.new(tr or 0)
                m.LightEmission, m.LightInfluence = emis, 0
                m.Parent = holder
                made[#made + 1] = m
            end
            if outC then
                bm(a0, am, 0, w * 2.2, outC, 0, 0.25)
                bm(am, a1, w * 2.2, 0, outC, 0, 0.25)
            end
            bm(a0, am, 0, w, coreC, 1, 0)
            bm(am, a1, w, 0, coreC, 1, 0)
            for _, m in ipairs(made) do
                tween(m, life, { Width0 = 0, Width1 = 0 })
            end
            DB:AddItem(holder, life + 0.15)
        end

        local function randDir()
            local d = Vector3.new(math.random() - 0.5, (math.random() - 0.5) * 1.4, math.random() - 0.5)
            if d.Magnitude < 0.05 then d = Vector3.new(1, 0.3, 0) end
            return d.Unit
        end

        -- cortes do Sukuna (lado vermelho)
        local function slashRed()
            local base = C + Vector3.new(-130 + math.random() * 150, 5 + math.random() * 95, -120 + math.random() * 150)
            local d = randDir()
            local len = 60 + math.random() * 150
            local thin = math.random() < 0.45
            local w = thin and (0.25 + math.random() * 0.3) or (2 + math.random() * 3.5)
            cleaveLine(folder, base - d * len / 2, base + d * len / 2, thin and 0.35 or (1.2 + math.random() * 1.6), 0.45)
        end

        -- riscos finos vermelhos/roxos na borda esquerda (como na referência)
        local function edgeStreak()
            local base = C + Vector3.new(-170 + math.random() * 60, 5 + math.random() * 100, -120 + math.random() * 150)
            local d = Vector3.new(1, (math.random() - 0.5) * 0.6, (math.random() - 0.5) * 0.3).Unit
            local len = 90 + math.random() * 110
            local col = (math.random() < 0.5) and Color3.fromRGB(255, 30, 50) or Color3.fromRGB(90, 70, 255)
            beamLine(base - d * len / 2, base + d * len / 2, 0.6 + math.random() * 1.2, col, nil, 0.35)
        end

        -- riscos azuis/rosa do lado do Gojo
        local BLUES = { Color3.fromRGB(60, 120, 255), Color3.fromRGB(150, 90, 255), Color3.fromRGB(255, 80, 170), Color3.fromRGB(180, 230, 255) }
        local function streakBlue()
            local base = C + Vector3.new(10 + math.random() * 180, 5 + math.random() * 100, -150 + math.random() * 170)
            local d = Vector3.new(1, (math.random() - 0.5) * 0.15, (math.random() - 0.5) * 0.3).Unit
            local len = 80 + math.random() * 120
            beamLine(base - d * len / 2, base + d * len / 2, 0.7 + math.random() * 1.3, BLUES[math.random(#BLUES)], nil, 0.35)
        end

        -- rachadura / raio branco atravessando a parede de choque
        local function crackBolt()
            local a = C + Vector3.new(wallX + (math.random() - 0.5) * 6, 5 + math.random() * 100, -150 + math.random() * 170)
            local b = a + Vector3.new((math.random() - 0.5) * 8, (math.random() - 0.5) * 120, (math.random() - 0.5) * 160)
            local segs = 9
            local holder = part(folder, Vector3.new(0.2, 0.2, 0.2), CFrame.new(a), Color3.new(1, 1, 1), nil, 1)
            local atts = {}
            local dir = b - a
            for i = 0, segs do
                local at = Instance.new("Attachment")
                at.Parent = holder
                local jit = (i == 0 or i == segs) and 0 or 7
                at.WorldPosition = a + dir * (i / segs)
                    + Vector3.new((math.random() - 0.5) * jit, (math.random() - 0.5) * jit, (math.random() - 0.5) * jit)
                atts[#atts + 1] = at
            end
            local glow = (math.random() < 0.5) and Color3.fromRGB(255, 40, 60) or Color3.fromRGB(70, 110, 255)
            local made = {}
            for i = 1, segs do
                for _, spec in ipairs({ { glow, 1.8, 0.45 }, { Color3.new(1, 1, 1), 0.5, 0 } }) do
                    local m = Instance.new("Beam")
                    m.Attachment0, m.Attachment1 = atts[i], atts[i + 1]
                    m.Width0, m.Width1 = spec[2], spec[2]
                    m.FaceCamera, m.Segments = true, 1
                    m.Color = ColorSequence.new(spec[1])
                    m.Transparency = NumberSequence.new(spec[3])
                    m.LightEmission, m.LightInfluence = 1, 0
                    m.Parent = holder
                    made[#made + 1] = m
                end
            end
            for _, m in ipairs(made) do tween(m, 0.3, { Width0 = 0, Width1 = 0 }) end
            DB:AddItem(holder, 0.4)
        end

        local ok, err = pcall(function()
            -- ===== 1) BOLINHA PRETA DO GOJO (todo mundo perto vê) =====
            if near and gHrp then
                local pos = gHrp.Position + Vector3.new(0, 4, 0)
                local ball = part(folder, Vector3.new(1, 1, 1), CFrame.new(pos), Color3.new(0, 0, 0), nil, 0, Enum.PartType.Ball)
                local shell = part(folder, Vector3.new(1, 1, 1), CFrame.new(pos), Color3.fromRGB(150, 220, 255), Enum.Material.Neon, 0.8, Enum.PartType.Ball)
                local rshell = part(folder, Vector3.new(1, 1, 1), CFrame.new(pos), Color3.fromRGB(255, 40, 40), Enum.Material.Neon, 0.85, Enum.PartType.Ball)
                tween(ball, 0.7, { Size = Vector3.new(7, 7, 7) }, Enum.EasingStyle.Back)
                tween(shell, 0.7, { Size = Vector3.new(9, 9, 9) }, Enum.EasingStyle.Back)
                tween(rshell, 0.9, { Size = Vector3.new(12, 12, 12) }, Enum.EasingStyle.Back)
                task.delay(1.6, function()
                    pcall(function()
                        tween(ball, 0.3, { Size = Vector3.new(1, 1, 1) })
                        tween(shell, 0.3, { Size = Vector3.new(1, 1, 1), Transparency = 1 })
                        tween(rshell, 0.3, { Size = Vector3.new(1, 1, 1), Transparency = 1 })
                    end)
                end)
            end

            -- ===== preparação de quem vai pro choque =====
            if participant then
                for _, k in ipairs({ "Ambient", "OutdoorAmbient", "Brightness", "ClockTime", "FogColor", "FogStart", "FogEnd", "ExposureCompensation" }) do
                    pcall(function() saved[k] = Lighting[k] end)
                end
                pcall(function()
                    for _, c in ipairs(Lighting:GetChildren()) do
                        if c:IsA("Atmosphere") then table.insert(hiddenAtm, c) c.Parent = nil
                        elseif c:IsA("Sky") then table.insert(hiddenSky, c) c.Parent = nil end
                    end
                end)

                local pg = LocalPlayer:WaitForChild("PlayerGui", 3)
                gui = Instance.new("ScreenGui")
                gui.Name, gui.IgnoreGuiInset, gui.ResetOnSpawn, gui.DisplayOrder = "DomainBattleGui", true, false, 70
                gui.Parent = pg
                flash = Instance.new("Frame")
                flash.Size = UDim2.new(1, 0, 1, 0)
                flash.BackgroundColor3, flash.BorderSizePixel, flash.BackgroundTransparency, flash.ZIndex = Color3.new(1, 1, 1), 0, 1, 100
                flash.Parent = gui

                ttl = Instance.new("TextLabel")
                ttl.Size, ttl.Position, ttl.BackgroundTransparency = UDim2.new(0.9, 0, 0, 40), UDim2.new(0.05, 0, 0.03, 0), 1
                ttl.Text, ttl.TextColor3, ttl.Font, ttl.TextSize = "", Color3.new(1, 1, 1), Enum.Font.GothamBlack, 28
                ttl.TextStrokeTransparency, ttl.ZIndex = 0, 30
                ttl.Parent = gui

                local ls = Instance.new("TextLabel")
                ls.Size, ls.Position, ls.BackgroundTransparency = UDim2.new(0.4, 0, 0, 34), UDim2.new(0.04, 0, 0.9, 0), 1
                ls.Text, ls.TextColor3, ls.Font, ls.TextSize, ls.TextStrokeTransparency, ls.ZIndex = "SUKUNA", Color3.fromRGB(255, 70, 70), Enum.Font.GothamBlack, 26, 0, 30
                ls.Parent = gui
                local rs = Instance.new("TextLabel")
                rs.Size, rs.Position, rs.BackgroundTransparency = UDim2.new(0.4, 0, 0, 34), UDim2.new(0.56, 0, 0.9, 0), 1
                rs.Text, rs.TextColor3, rs.Font, rs.TextSize, rs.TextStrokeTransparency, rs.ZIndex = "GOJO SATORU", Color3.fromRGB(80, 180, 255), Enum.Font.GothamBlack, 26, 0, 30
                rs.Parent = gui

                cc = Instance.new("ColorCorrectionEffect")
                cc.Parent = Lighting
                bloom = Instance.new("BloomEffect")
                bloom.Intensity, bloom.Size, bloom.Threshold = 0, 40, 0.8
                bloom.Parent = Lighting
                tween(bloom, 1.0, { Intensity = 2.2, Size = 60 })

                -- realismo: luz Future (sombras de luzes), névoa roxa, profundidade de campo, luzes de contorno
                pcall(function() techSaved = gethiddenproperty(Lighting, "Technology") end)
                pcall(function() sethiddenproperty(Lighting, "Technology", Enum.Technology.Future) end)
                pcall(function()
                    atm = Instance.new("Atmosphere")
                    atm.Name = "DomainBattleAtm"
                    atm.Density, atm.Offset, atm.Glare, atm.Haze = 0.3, 0.1, 0, 1.2
                    atm.Color, atm.Decay = Color3.fromRGB(90, 30, 100), Color3.fromRGB(40, 10, 50)
                    atm.Parent = Lighting
                    dof = Instance.new("DepthOfFieldEffect")
                    dof.Name = "DomainBattleDOF"
                    dof.FarIntensity, dof.NearIntensity, dof.FocusDistance, dof.InFocusRadius = 0.3, 0, 40, 70
                    dof.Parent = Lighting
                end)
                for _, sx in ipairs({ -1, 1 }) do
                    local lp = part(folder, Vector3.new(1, 1, 1), CFrame.new(C + Vector3.new(sx * 34, 14, 20)), Color3.new(1, 1, 1), nil, 1)
                    local pl = Instance.new("PointLight")
                    pl.Color = sx < 0 and Color3.fromRGB(255, 25, 30) or Color3.fromRGB(70, 130, 255)
                    pl.Range, pl.Brightness, pl.Shadows = 45, 7, true
                    pl.Parent = lp
                end

                -- ---------- ARENA ----------
                local function solid(size, off)
                    local b = part(folder, size, CFrame.new(C + off), Color3.new(1, 1, 1), nil, 1)
                    b.CanCollide = true
                end
                solid(Vector3.new(300, 4, 260), Vector3.new(0, -2, -20))
                solid(Vector3.new(4, 300, 260), Vector3.new(-150, 140, -20))
                solid(Vector3.new(4, 300, 260), Vector3.new(150, 140, -20))
                solid(Vector3.new(300, 300, 4), Vector3.new(0, 140, -150))
                solid(Vector3.new(300, 300, 4), Vector3.new(0, 140, 110))
                solid(Vector3.new(300, 4, 260), Vector3.new(0, 290, -20))

                sky = Instance.new("Sky")
                sky.Name = "DomainBattleSky"
                sky.StarCount = 4000
                sky.CelestialBodiesShown = false
                sky.Parent = Lighting

                local function setL(k, v) pcall(function() Lighting[k] = v end) end
                setL("Ambient", Color3.fromRGB(40, 10, 48))
                setL("OutdoorAmbient", Color3.fromRGB(25, 5, 35))
                setL("Brightness", 0.3)
                setL("ClockTime", 0)
                setL("FogColor", Color3.fromRGB(16, 0, 26))
                setL("FogStart", 250)
                setL("FogEnd", 1800)
                setL("ExposureCompensation", 0)
                setL("GlobalShadows", true)
                setL("EnvironmentDiffuseScale", 0.4)
                setL("EnvironmentSpecularScale", 0.6)

                -- luzes coloridas (vermelho à esquerda, azul à direita)
                for i = 1, 4 do
                    local rl = part(folder, Vector3.new(1, 1, 1), CFrame.new(C + Vector3.new(-40 - i * 35, 30, -120 + i * 45)), Color3.new(1, 1, 1), nil, 1)
                    local pl = Instance.new("PointLight")
                    pl.Color, pl.Range, pl.Brightness = Color3.fromRGB(255, 20, 20), 60, 5
                    pl.Parent = rl
                    local bl = part(folder, Vector3.new(1, 1, 1), CFrame.new(C + Vector3.new(40 + i * 35, 30, -120 + i * 45)), Color3.new(1, 1, 1), nil, 1)
                    local pl2 = Instance.new("PointLight")
                    pl2.Color, pl2.Range, pl2.Brightness = Color3.fromRGB(60, 140, 255), 60, 5
                    pl2.Parent = bl
                end

                -- fumaça: vermelha manchada (Sukuna) e azul-turquesa igual ao domínio normal do Gojo
                local function puff(pos, seq, list, glow, szA, szB, rate, tr0)
                    local sp = part(folder, Vector3.new(4, 4, 4), CFrame.new(pos), Color3.new(1, 1, 1), nil, 1)
                    local e = Instance.new("ParticleEmitter")
                    e.Texture = "rbxasset://textures/particles/smoke_main.dds"
                    e.Rate = rate
                    e.Lifetime = NumberRange.new(7, 11)
                    e.Speed = NumberRange.new(2, 7)
                    e.SpreadAngle = Vector2.new(180, 180)
                    e.Rotation = NumberRange.new(0, 360)
                    e.RotSpeed = NumberRange.new(-10, 10)
                    e.Drag = 0.5
                    e.LightEmission, e.LightInfluence = glow, 0
                    e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, szA), NumberSequenceKeypoint.new(1, szB) })
                    e.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.18, tr0),
                        NumberSequenceKeypoint.new(0.8, math.min(tr0 + 0.1, 1)), NumberSequenceKeypoint.new(1, 1) })
                    e.Color = seq
                    e.Parent = sp
                    list[#list + 1] = e
                    return sp
                end

                local redBright = ColorSequence.new(Color3.fromRGB(235, 10, 12), Color3.fromRGB(170, 0, 8))
                local redDark   = ColorSequence.new(Color3.fromRGB(110, 0, 10), Color3.fromRGB(60, 0, 6))
                local redBlack  = ColorSequence.new(Color3.fromRGB(18, 0, 6), Color3.fromRGB(8, 0, 4))
                local redGlow   = ColorSequence.new(Color3.fromRGB(255, 40, 30), Color3.fromRGB(200, 0, 0))
                local tealSeq   = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 140, 170)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 80, 115)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 30, 55)) })

                -- lado vermelho SOMBRIO: nuvens densas escuras e névoa baixa (sem fumaça vermelha viva)
                local mistRed = ColorSequence.new(Color3.fromRGB(70, 0, 6), Color3.fromRGB(25, 0, 3))
                local cloudBlack = ColorSequence.new(Color3.fromRGB(10, 2, 4), Color3.fromRGB(28, 4, 8))
                for _ = 1, (LOWFX and 6 or 10) do
                    local pos = C + Vector3.new(-190 + math.random() * 182, 150 + math.random() * 110, -190 + math.random() * 230)
                    puff(pos, cloudBlack, smokesRed, 0, 120, 240, 1.4, 0.35)
                    puff(pos, mistRed, smokesRed, 0.05, 110, 220, 1.0, 0.5)
                end
                for _ = 1, (LOWFX and 4 or 7) do
                    puff(C + Vector3.new(-190 + math.random() * 182, 4 + math.random() * 18, -180 + math.random() * 210),
                        mistRed, smokesRed, 0, 90, 170, 1.0, 0.65)
                end
                local moon = part(folder, Vector3.new(90, 90, 90), CFrame.new(C + Vector3.new(-110, 230, -170)),
                    Color3.fromRGB(150, 0, 10), Enum.Material.Neon, 0.1, Enum.PartType.Ball)
                moon.CastShadow = false

                -- lado azul: o mesmo cosmos do domínio normal do Gojo
                for i = 1, (LOWFX and 7 or 12) do
                    local a = (i / 12) * math.pi * 2
                    local pos = C + Vector3.new(120 + math.cos(a) * 90, 20 + math.random() * 110, -90 + math.sin(a) * 110)
                    puff(pos, tealSeq, smokesBlue, 0.35, 160, 320, LOWFX and 1.2 or 2.5, 0.55)
                end
                for _, off in ipairs({ Vector3.new(120, 40, -100), Vector3.new(55, -5, -95), Vector3.new(105, 75, -120) }) do
                    local sp = part(folder, Vector3.new(4, 4, 4), CFrame.new(C + off), Color3.new(1, 1, 1), nil, 1)
                    local e = Instance.new("ParticleEmitter")
                    e.Texture = "rbxasset://textures/particles/smoke_main.dds"
                    e.Rate = LOWFX and 3 or 6
                    e.Lifetime = NumberRange.new(4, 7)
                    e.Speed = NumberRange.new(4, 14)
                    e.SpreadAngle = Vector2.new(180, 180)
                    e.Rotation = NumberRange.new(0, 360)
                    e.RotSpeed = NumberRange.new(-40, 40)
                    e.Drag = 1.2
                    e.LightEmission, e.LightInfluence = 0.8, 0
                    e.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 14), NumberSequenceKeypoint.new(0.5, 32), NumberSequenceKeypoint.new(1, 44) })
                    e.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.1),
                        NumberSequenceKeypoint.new(0.7, 0.45), NumberSequenceKeypoint.new(1, 1) })
                    e.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(200, 225, 245))
                    e.Parent = sp
                    smokesBlue[#smokesBlue + 1] = e
                end

                -- estrelas (fundo do cosmos do Gojo)
                local starPart = part(folder, Vector3.new(460, 460, 460), CFrame.new(C + Vector3.new(0, 100, -20)), Color3.new(1, 1, 1), nil, 1)
                local stars = Instance.new("ParticleEmitter")
                pcall(function()
                    stars.Shape = Enum.ParticleEmitterShape.Box
                    stars.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
                    stars.ShapeInOut = Enum.ParticleEmitterShapeInOut.InAndOut
                end)
                stars.Rate = LOWFX and 20 or 45
                stars.Lifetime = NumberRange.new(6, 10)
                stars.Speed = NumberRange.new(0, 2)
                stars.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.2, 5),
                    NumberSequenceKeypoint.new(0.8, 5), NumberSequenceKeypoint.new(1, 0) })
                stars.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.6, Color3.fromRGB(150, 220, 255)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 150, 255)) })
                stars.LightEmission, stars.LightInfluence = 1, 0
                stars.Parent = starPart
                stars:Emit(LOWFX and 80 or 200)

                -- fogo e brasas no lado vermelho
                for _ = 1, (LOWFX and 5 or 10) do
                    local fp = part(folder, Vector3.new(4, 4, 4), CFrame.new(C + Vector3.new(-170 + math.random() * 150, 2 + math.random() * 30, -160 + math.random() * 190)), Color3.new(1, 1, 1), nil, 1)
                    local fe = Instance.new("ParticleEmitter")
                    fe.Texture = "rbxasset://textures/particles/fire_main.dds"
                    fe.Rate = LOWFX and 3 or 6
                    fe.Lifetime = NumberRange.new(1, 2)
                    fe.Speed = NumberRange.new(6, 16)
                    fe.SpreadAngle = Vector2.new(25, 25)
                    fe.EmissionDirection = Enum.NormalId.Top
                    fe.Acceleration = Vector3.new(0, 10, 0)
                    fe.Rotation = NumberRange.new(0, 360)
                    fe.RotSpeed = NumberRange.new(-60, 60)
                    fe.LightEmission, fe.LightInfluence = 1, 0
                    fe.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 7), NumberSequenceKeypoint.new(1, 0) })
                    fe.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
                    fe.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 190, 80)),
                        ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 50, 20)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 0, 0)) })
                    fe.Parent = fp
                    smokesRed[#smokesRed + 1] = fe
                end

                -- domo vermelho enorme na borda esquerda (domínio do Sukuna visto de longe)
                dome = part(folder, Vector3.new(300, 300, 300), CFrame.new(C + Vector3.new(-250, 60, -50)), Color3.fromRGB(95, 0, 8), Enum.Material.Neon, 0.1, Enum.PartType.Ball)
                buildSukunaScenery(folder, C + Vector3.new(-85, 0, -115), 70, 75, LOWFX and 3 or 6, 0)

                -- linhas de velocidade vermelhas/azuis saindo do buraco negro
                local holeC = C + Vector3.new(80, 45, -140)
                local LC = { Color3.fromRGB(255, 30, 60), Color3.fromRGB(255, 30, 60), Color3.fromRGB(60, 80, 255),
                    Color3.fromRGB(60, 80, 255), Color3.fromRGB(150, 90, 255), Color3.new(1, 1, 1) }
                for i = 1, (LOWFX and 30 or 60) do
                    local tgt = C + Vector3.new(-130 + math.random() * 260, math.random() * 100, math.random() * 60)
                    local d = (tgt - holeC).Unit
                    local len = 60 + math.random() * 120
                    local pt = part(folder, Vector3.new(0.35, 0.35, len), CFrame.new(holeC), LC[math.random(#LC)], Enum.Material.Neon, 0.1)
                    lineData[i] = { part = pt, d = d, r = 30 + math.random() * 400, sp = 260 + math.random() * 420, V = holeC }
                end

                -- parede de choque no meio
                wall = part(folder, Vector3.new(2.5, 260, 260), CFrame.new(C + Vector3.new(0, 110, -20)), Color3.fromRGB(255, 235, 200), Enum.Material.Neon, 0.75)
                local sparks = Instance.new("ParticleEmitter")
                pcall(function()
                    sparks.Shape = Enum.ParticleEmitterShape.Box
                    sparks.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
                end)
                sparks.Rate = LOWFX and 40 or 90
                sparks.Lifetime = NumberRange.new(0.4, 0.9)
                sparks.Speed = NumberRange.new(20, 60)
                sparks.SpreadAngle = Vector2.new(180, 180)
                sparks.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.4), NumberSequenceKeypoint.new(1, 0) })
                sparks.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(255, 150, 60))
                sparks.LightEmission, sparks.LightInfluence = 1, 0
                sparks.Parent = wall

                -- BARREIRA: parede de fumaça (vermelha do lado do Sukuna, azul do lado do Gojo)
                for _, zz in ipairs({ -170, -120, -70, -20, 30 }) do
                    for _, yy in ipairs({ 20, 60, 100 }) do
                        if not LOWFX or ((zz + yy) % 100 == 0) then
                            local hr = puff(C + Vector3.new(-8, yy, zz), mistRed, smokesRed, 0.05, 40, 90, 1.0, 0.45)
                            local hb = puff(C + Vector3.new(8, yy, zz), tealSeq, smokesBlue, 0.35, 40, 90, 1.2, 0.3)
                            barrier[#barrier + 1] = { part = hr, dx = -8, y = yy, z = zz }
                            barrier[#barrier + 1] = { part = hb, dx = 8, y = yy, z = zz }
                        end
                    end
                end

                -- santuário do Sukuna (lado vermelho)
                task.spawn(function()
                    local sm = fetchAssetAsModel(SUK_SHRINE)
                    if not sm or not alive() then return end
                    shrine = sm
                    sm.Parent = folder
                    pcall(function() sm:ScaleTo(7) end)
                    for _, p in ipairs(sm:GetDescendants()) do
                        if p:IsA("BasePart") then p.Anchored, p.CanCollide = true, false end
                    end
                    local bcf, bs = sm:GetBoundingBox()
                    local bo = sm:GetPivot().Position.Y - (bcf.Position.Y - bs.Y / 2)
                    local tcf = CFrame.new(C.X - 85, C.Y + bo + SHRINE_Y, C.Z - 150)
                        * CFrame.lookAt(Vector3.zero, Vector3.new(0, 0, 1)).Rotation * CFrame.Angles(0, math.rad(SHRINE_YAW), 0)
                    local scf = tcf * CFrame.new(0, -40, 0)
                    sm:PivotTo(scf)
                    for i = 1, 50 do
                        if not sm.Parent then return end
                        local a = i / 50
                        sm:PivotTo(scf:Lerp(tcf, a * a * (3 - 2 * a)))
                        task.wait(0.015)
                    end
                    if sm.Parent then sm:PivotTo(tcf) end
                end)

                -- loop visual
                RunService:BindToRenderStep(renderName, Enum.RenderPriority.Camera.Value + 1, function(dt)
                    local t = os.clock() - T0
                    if aimFrames > 0 and cam and myHrp and myHrp.Parent then
                        aimFrames -= 1
                        local p = myHrp.Position
                        cam.CFrame = CFrame.lookAt(p + Vector3.new(0, 5, 16), p + Vector3.new(0, 9, -60))
                    end
                    if L then
                        L.rainbowGrad.Rotation = (L.rainbowGrad.Rotation + 22 * dt) % 360
                        L.swirlGrad.Rotation = (L.swirlGrad.Rotation - 12 * dt) % 360
                        for _, w in ipairs(L.wisps) do w.g.Rotation = (w.g.Rotation + w.speed * dt) % 360 end
                    end
                    if wall and wall.Parent and arenaOn then
                        local pr = math.clamp((t - 1.9) / 7.5, 0, 1)
                        local k = pr * pr * (3 - 2 * pr)
                        local x = (sukunaWins and 1 or -1) * 62 * k + math.sin(t * 6.5) * 7 * (1 - k * 0.6)
                        wallX = x
                        wall.CFrame = CFrame.new(C + Vector3.new(x, 110, -20))
                        for _, bz in ipairs(barrier) do
                            if bz.part.Parent then bz.part.CFrame = CFrame.new(C + Vector3.new(x + bz.dx, bz.y, bz.z)) end
                        end
                        if pr < 1 then wall.Transparency = 0.7 + 0.15 * math.sin(t * 17) end
                    end
                    if arenaOn then
                        for _, ln in ipairs(lineData) do
                            ln.r += ln.sp * dt
                            if ln.r > 460 then ln.r = 30 end
                            local pos = ln.V + ln.d * ln.r
                            ln.part.CFrame = CFrame.lookAt(pos, pos + ln.d)
                        end
                    end
                    if arenaOn and cam then
                        local sh = 0.012
                        cam.CFrame = cam.CFrame * CFrame.Angles(
                            (math.random() - 0.5) * sh, (math.random() - 0.5) * sh, (math.random() - 0.5) * sh * 0.4)
                    end
                end)

                -- cortes vermelhos (esquerda) e riscos azuis (direita)
                task.spawn(function()
                    while alive() and gui and gui.Parent do
                        if arenaOn then
                            if redOn then
                                for _ = 1, (LOWFX and 1 or 2) do slashRed() end
                                if math.random() < 0.7 then edgeStreak() end
                            end
                            if blueOn then for _ = 1, (LOWFX and 1 or 2) do streakBlue() end end
                            if math.random() < 0.45 then crackBolt() end
                        end
                        task.wait(0.07)
                    end
                end)
            end

            -- ===== 2) TELA BRANCA -> TELEPORTE PRO CHOQUE =====
            if not waitUntil(1.4) then return end
            if flash then tween(flash, 0.25, { BackgroundTransparency = 0 }) end
            if not waitUntil(1.75) then return end

            if participant then
                returnCF = myHrp.CFrame
                local spot
                if isSukuna then
                    spot = CFrame.lookAt(C + Vector3.new(-24, 4, 0), C + Vector3.new(-24, 4, -80))
                elseif isGojo then
                    spot = CFrame.lookAt(C + Vector3.new(24, 4, 0), C + Vector3.new(24, 4, -80))
                else
                    spot = CFrame.lookAt(C + Vector3.new(36, 4, 10), C + Vector3.new(36, 4, -80))
                end
                myHrp.AssemblyLinearVelocity = Vector3.zero
                myHrp.CFrame = spot
                teleported = true
                aimFrames = 12
                arenaOn = true

                tween(cc, 0.6, { TintColor = Color3.fromRGB(235, 200, 245), Saturation = 0.3, Contrast = 0.3 })
                tween(bloom, 0.6, { Intensity = 1.2, Size = 30 })
                tween(flash, 1.0, { BackgroundTransparency = 1 })
                if ttl then ttl.Text = "CHOQUE DE DOMINIOS" end
                if cam then tween(cam, 1.2, { FieldOfView = oldFov - 6 }) end

                -- buraco negro do Gojo (lado azul)
                local holeAnchor = part(folder, Vector3.new(1, 1, 1), CFrame.new(C + Vector3.new(80, 45, -140)), Color3.new(1, 1, 1), nil, 1)
                local rootF
                bb, rootF, L = GOJO.buildHole(holeAnchor, 190)
                tween(rootF, 0.9, { Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Back)
                task.delay(0.6, function()
                    if L then
                        for _, sp in ipairs(L.splash) do
                            task.delay(math.random() * 0.25, function()
                                if sp.f.Parent then tween(sp.f, 0.35, { Size = UDim2.fromScale(sp.w, sp.h) }, Enum.EasingStyle.Back) end
                            end)
                        end
                    end
                end)
            end

            -- ===== 3) A DISPUTA (7.5s) =====
            if not waitUntil(9.4) then return end

            -- ===== 4) RESULTADO: o domínio perdedor quebra como vidro =====
            if sukunaWins then
                if ttl then ttl.Text, ttl.TextColor3, ttl.TextSize = "SUKUNA VENCE! O DOMINIO DO GOJO QUEBROU!", Color3.fromRGB(255, 60, 60), 22 end
                blueOn = false
                if dome then tween(dome, 1.5, { Size = Vector3.new(420, 420, 420) }) end
                for _, e in ipairs(smokesBlue) do e.Enabled = false end
                if participant then
                    crack()
                    if flash then
                        flash.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
                        flash.BackgroundTransparency = 0.3
                        tween(flash, 1.2, { BackgroundTransparency = 1 })
                    end
                    if L and bb then
                        pcall(function() tween(bb.Root, 0.5, { Size = UDim2.fromScale(0, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.In) end)
                    end
                    shatter(C + Vector3.new(85, 55, -80), 130, LOWFX and 60 or 110, Color3.fromRGB(150, 210, 255), Color3.fromRGB(60, 130, 255))
                    if not isSukuna and myHum and myHum.Parent then
                        task.spawn(function()
                            for _ = 1, 4 do
                                task.wait(0.38)
                                if myHum and myHum.Parent and myHum.Health > 0 then
                                    pcall(function() myHum:TakeDamage(myHum.MaxHealth * 0.17) end)
                                end
                            end
                        end)
                    end
                end
            else
                if ttl then ttl.Text, ttl.TextColor3, ttl.TextSize = "GOJO VENCE! O DOMINIO DO SUKUNA QUEBROU!", Color3.fromRGB(90, 200, 255), 22 end
                redOn = false
                if dome then tween(dome, 0.6, { Transparency = 1 }) end
                for _, e in ipairs(smokesRed) do e.Enabled = false end
                if participant then
                    crack()
                    if flash then
                        flash.BackgroundColor3 = Color3.fromRGB(0, 70, 190)
                        flash.BackgroundTransparency = 0.3
                        tween(flash, 1.2, { BackgroundTransparency = 1 })
                    end
                    if shrine then
                        for _, p in ipairs(shrine:GetDescendants()) do
                            if p:IsA("BasePart") then
                                p.Anchored = false
                                p.AssemblyLinearVelocity = Vector3.new((math.random() - 0.5) * 20, -5 - math.random() * 15, (math.random() - 0.5) * 20)
                                p.AssemblyAngularVelocity = Vector3.new((math.random() - 0.5) * 6, (math.random() - 0.5) * 6, (math.random() - 0.5) * 6)
                            end
                        end
                    end
                    shatter(C + Vector3.new(-85, 55, -80), 130, LOWFX and 60 or 110, Color3.fromRGB(255, 90, 90), Color3.fromRGB(170, 20, 20))
                    if isSukuna and myHum and myHum.Parent and myHum.Health > 0 then
                        task.delay(0.5, function()
                            if myHum and myHum.Parent then pcall(function() myHum:TakeDamage(myHum.MaxHealth * 0.55) end) end
                        end)
                    end
                end
            end
            if wall and wall.Parent then tween(wall, 0.6, { Transparency = 1 }) end

            if not waitUntil(13.2) then return end
        end)
        if not ok then warn("[DomainBattle] " .. tostring(err)) end

        -- ===== 5) FINAL: clarão, todo mundo volta, tudo é limpo =====
        arenaOn = false
        pcall(function() RunService:UnbindFromRenderStep(renderName) end)
        pcall(function()
            if flash then
                flash.BackgroundColor3, flash.BackgroundTransparency = Color3.new(1, 1, 1), 0.15
            end
            task.wait(0.2)
            if participant and teleported and returnCF and myHrp and myHrp.Parent and myHum and myHum.Health > 0 then
                myHrp.AssemblyLinearVelocity = Vector3.zero
                myHrp.CFrame = returnCF
                if cam then
                    for _ = 1, 6 do
                        local p = myHrp.Position
                        cam.CFrame = CFrame.lookAt(p - oldLook * 12 + Vector3.new(0, 3, 0), p + oldLook * 40)
                        RunService.RenderStepped:Wait()
                    end
                end
            end
        end)
        pcall(function() if cam then cam.FieldOfView = oldFov end end)
        pcall(function() folder:Destroy() end)
        pcall(function() if bb then bb:Destroy() end end)
        pcall(function() if sky then sky:Destroy() end end)
        pcall(function() if atm then atm:Destroy() end end)
        pcall(function() if dof then dof:Destroy() end end)
        if techSaved ~= nil then pcall(function() sethiddenproperty(Lighting, "Technology", techSaved) end) end
        pcall(function() if cc then cc:Destroy() end end)
        pcall(function() if bloom then bloom:Destroy() end end)
        for k, v in pairs(saved) do pcall(function() Lighting[k] = v end) end
        for _, a in ipairs(hiddenAtm) do pcall(function() a.Parent = Lighting end) end
        for _, a in ipairs(hiddenSky) do pcall(function() a.Parent = Lighting end) end
        if flash then pcall(function() tween(flash, 0.9, { BackgroundTransparency = 1 }) end) end
        task.delay(1.0, function() pcall(function() if gui then gui:Destroy() end end) end)
        if isGojo then GOJO.cdEnd = os.clock() + 20 end
    end

    function startDomainBattle(gojoName, sukunaName, targetL)
        if DOMAIN_BATTLE.active then return end
        DOMAIN_BATTLE.active = true
        DOMAIN_BATTLE.token += 1
        local token = DOMAIN_BATTLE.token
        task.spawn(function()
            local ok, err = pcall(runBattle, token, gojoName, sukunaName, targetL)
            if not ok then warn("[DomainBattle] " .. tostring(err)) end
            DOMAIN_BATTLE.active = false
            SUKUNA_BUSY = false
        end)
    end
end

-- ================== EXPANSÃO DE DOMÍNIO (SUKUNA) - SANTUÁRIO MALEVOLENTE ==================
-- Igual ao jeito que a expansão do Gojo é feita: o lançador é teleportado para um domínio
-- isolado, longe do mapa, em vez de um efeito preso no mesmo lugar. Antes de teleportar,
-- aparece a bolinha preta/ciano (igual a do Gojo). Lá dentro: fundo com a skybox vermelha,
-- chão azul escuro, o santuário sobe primeiro, depois cortes brancos finos, e a câmera treme
-- como se o personagem estivesse sendo cortado. Afeta só o próprio lançador: ninguém mais é
-- teleportado, atingido ou perde vida por esse domínio.
local function buildMalevolentShrine(parent)
    local built
    local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. SUK_SHRINE_MODEL) end)
    if ok and objs and objs[1] then
        built = objs[1]
        if not built:IsA("Model") then
            local wrap = Instance.new("Model")
            for _, o in ipairs(objs) do o.Parent = wrap end
            built = wrap
        end
    end
    if not built then
        -- modelo unificado não carregou: monta na mão com as 4 partes (base, dentes, crânios, chifres)
        built = Instance.new("Model")
        local function meshPart(meshId, texId, size, cf)
            local mp = Instance.new("MeshPart")
            mp.MeshId = "rbxassetid://" .. meshId
            mp.TextureID = "rbxassetid://" .. texId
            mp.Size = size
            mp.CFrame = cf
            mp.Anchored = true
            mp.CanCollide = false
            mp.Parent = built
            return mp
        end
        local base = meshPart(SUK_MESH_BASE, SUK_TEX_BASE, Vector3.new(70, 45, 70), CFrame.new(0, 25, 0))
        built.PrimaryPart = base
        meshPart(SUK_MESH_TEETH, SUK_TEX_TEETH, Vector3.new(55, 22, 12), CFrame.new(0, 12, -28))
        meshPart(SUK_MESH_SKULLS, SUK_TEX_SKULLS, Vector3.new(60, 2, 60), CFrame.new(0, 0.5, 0))
        for _, ang in ipairs({ 0, 90, 180, 270 }) do
            meshPart(SUK_MESH_HORNS, SUK_TEX_HORNS, Vector3.new(4, 34, 4), CFrame.new(0, 17, 0) * CFrame.Angles(0, math.rad(ang), 0) * CFrame.new(28, 0, 0))
        end
    end
    for _, p in ipairs(built:GetDescendants()) do
        if p:IsA("BasePart") then p.Anchored, p.CanCollide = true, false end
    end
    if not built.PrimaryPart then built.PrimaryPart = built:FindFirstChildWhichIsA("BasePart", true) end
    built.Parent = parent
    return built
end

-- domo esférico (bola), em vez da Sky tradicional em caixa/hexaedro
local function buildSkyDome(parent, center, radius, imageId)
    local ball = Instance.new("Part")
    -- sem Shape = Ball: a forma nativa de bola competia com o SpecialMesh e escondia
    -- o decal por dentro (você via de fora, mas nada de dentro). Deixando o Shape padrão,
    -- só o SpecialMesh desenha a esfera, e a textura aparece certinho por dentro.
    ball.Anchored, ball.CanCollide, ball.CanQuery, ball.CanTouch, ball.CastShadow = true, false, false, false, false
    ball.Size = Vector3.new(radius * 2, radius * 2, radius * 2)
    ball.CFrame = CFrame.new(center)
    ball.Color = Color3.new(1, 1, 1)
    ball.Material = Enum.Material.SmoothPlastic
    ball.Transparency = 0
    ball.Parent = parent
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.Sphere
    mesh.Scale = Vector3.new(-1, 1, 1)   -- inverte a normal pra ficar visível por dentro
    mesh.Parent = ball
    local tex = "rbxassetid://" .. tostring(imageId):gsub("%D", "")
    for _, face in ipairs({ Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left,
        Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom }) do
        local dec = Instance.new("Decal")
        dec.Face = face
        dec.Texture = tex
        dec.Parent = ball
    end
    return ball
end

-- ===== CONFIG DE DANO (coloque no topo do script) =====
HUB_ACEITAR_DANO = true        -- false = você não toma dano de domínio dos outros
SUKUNA_DANO_PERCENT = 0.5      -- 0.5 = 50% da vida máxima do alvo; 1 = mata
SUKUNA_RAIO = 600              -- quem usa o hub dentro desse raio (studs) é PUXADO pro domínio via rede
SUKUNA_RECOVER = nil           -- (interno) limpeza de emergência caso a expansão dê erro no meio

function runSukunaDomainInner(senderName)
    local sp = Players:FindFirstChild(senderName)
    local sc = sp and sp.Character
    local sh = sc and sc:FindFirstChild("HumanoidRootPart")
    local sHum = sc and sc:FindFirstChildOfClass("Humanoid")
    if not sh or not sHum or sHum.Health <= 0 then return end

    if type(GOJO) == "table" and GOJO.busy and not DOMAIN_BATTLE.active then
        SUKUNA_CASTER = senderName
        startDomainBattle(GOJO.casterName, senderName, GOJO.currentTarget)
        return
    end
    if DOMAIN_BATTLE.active or SUKUNA_BUSY then return end
    SUKUNA_BUSY = true
    SUKUNA_ABORT = false
    SUKUNA_CASTER = senderName

    local TweenService = game:GetService("TweenService")
    local Debris = game:GetService("Debris")
    local iAmCaster = (senderName == LocalPlayer.Name)
    local casterPos = sh.Position

    -- personagem de quem roda o script (caster OU usuário do hub que recebeu o comando pela rede)
    local myChar = LocalPlayer.Character
    local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if iAmCaster and (not myHrp or not myHum or myHum.Health <= 0) then
        SUKUNA_BUSY = false
        return
    end
    local dist = myHrp and (myHrp.Position - casterPos).Magnitude or math.huge
    local near = iAmCaster or dist <= 80                       -- só pra bolinha de invocação
    -- >>> CORREÇÃO: usuário do hub dentro do raio TAMBÉM é teleportado pro domínio (antes só tomava dano parado no mapa)
    local participant = iAmCaster or (dist <= SUKUNA_RAIO and HUB_ACEITAR_DANO ~= false
        and myHum ~= nil and myHum.Health > 0)
    local oldWS = 16
    if iAmCaster and sHum.WalkSpeed > 0 then oldWS = sHum.WalkSpeed end

    local function mkp(parent, size, cf, color, mat, transp, shape)
        local p = Instance.new("Part")
        p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = true, false, false, false, false
        if shape then p.Shape = shape end
        p.Size, p.CFrame, p.Color = size, cf, color
        p.Material = mat or Enum.Material.SmoothPlastic
        p.Transparency = transp or 0
        p.Parent = parent
        return p
    end
    local function tw(obj, t, props, style, dir)
        local tween = TweenService:Create(obj, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
        tween:Play()
        return tween
    end

    local folder = Instance.new("Folder")
    folder.Name = "SukunaDomain"
    folder.Parent = workspace

    -- Bolinha preta/ciano de invocação
    if near then
        local sphere = mkp(folder, Vector3.new(1, 1, 1), CFrame.new(casterPos), Color3.new(0, 0, 0), nil, 0, Enum.PartType.Ball)
        local shell  = mkp(folder, Vector3.new(1, 1, 1), CFrame.new(casterPos), Color3.fromRGB(150, 220, 255), Enum.Material.Neon, 0.85, Enum.PartType.Ball)
        tw(sphere, 0.7, { Size = Vector3.new(22, 22, 22) }, Enum.EasingStyle.Back)
        tw(shell, 0.7, { Size = Vector3.new(26, 26, 26) }, Enum.EasingStyle.Back)
        task.delay(1.1, function()
            pcall(function()
                tw(sphere, 0.3, { Size = Vector3.new(1, 1, 1) })
                tw(shell, 0.3, { Size = Vector3.new(1, 1, 1), Transparency = 1 })
            end)
        end)
    end
    if iAmCaster then sHum.WalkSpeed = 0 end
    pcall(function()
        local snd = Instance.new("Sound", sh)
        snd.SoundId, snd.Volume = SUK_AUDIO, 5
        snd:Play()
        Debris:AddItem(snd, 20)
    end)

    task.wait(1.1)
    if SUKUNA_ABORT then
        pcall(function() folder:Destroy() end)
        if iAmCaster then sHum.WalkSpeed = oldWS end
        SUKUNA_BUSY = false
        return
    end

    if not participant then
        -- longe demais (ou com HUB_ACEITAR_DANO = false): não é puxado, só assiste o efeito e libera
        task.wait(3)
        pcall(function() folder:Destroy() end)
        SUKUNA_BUSY = false
        return
    end

    local saved, hiddenAtm, hiddenSky = {}, {}, {}
    local atm, sky
    local returnCF = myHrp.CFrame
    local C = Vector3.new(((tonumber(sp.UserId) or 0) % 40) * 800, 9503, 500)
    local spawnSpot = CFrame.lookAt(C + Vector3.new(0, 8, 40), C + Vector3.new(0, 4, 0))

    for _, k in ipairs({ "Ambient", "OutdoorAmbient", "Brightness", "ClockTime", "FogColor", "FogStart", "FogEnd", "ExposureCompensation" }) do
        pcall(function() saved[k] = Lighting[k] end)
    end
    pcall(function()
        for _, c in ipairs(Lighting:GetChildren()) do
            if c:IsA("Atmosphere") then table.insert(hiddenAtm, c) c.Parent = nil
            elseif c:IsA("Sky") then table.insert(hiddenSky, c) c.Parent = nil end
        end
    end)

    -- Chão do domínio
    local floorPart = mkp(folder, Vector3.new(500, 4, 500), CFrame.new(C), Color3.fromRGB(8, 14, 40), Enum.Material.SmoothPlastic, 0)
    floorPart.CanCollide = true
    for _, off in ipairs({ Vector3.new(-250, 120, 0), Vector3.new(250, 120, 0), Vector3.new(0, 120, -250), Vector3.new(0, 120, 250), Vector3.new(0, 245, 0) }) do
        local b = mkp(folder, Vector3.new(500, 500, 4), CFrame.new(C + off), Color3.new(1, 1, 1), nil, 1)
        b.CanCollide = true
    end

    -- ===== 1. SOMENTE O CÉU VERMELHO =====
    -- Offset = 1 faz a atmosfera afetar só o céu, sem pintar o resto do mapa
    pcall(function() Lighting.ClockTime = 0 end)
    pcall(function() Lighting.Ambient = Color3.fromRGB(90, 90, 110) end)
    pcall(function() Lighting.OutdoorAmbient = Color3.fromRGB(90, 90, 110) end)

    sky = Instance.new("Sky")
    sky.Name = "SukunaSky"
    sky.StarCount = 0
    sky.CelestialBodiesShown = false
    sky.Parent = Lighting

    atm = Instance.new("Atmosphere")
    atm.Name = "SukunaAtmosphere"
    atm.Color = Color3.fromRGB(255, 0, 0)
    atm.Decay = Color3.fromRGB(190, 0, 0)
    atm.Density, atm.Offset, atm.Glare, atm.Haze = 0.6, 1, 0, 10
    atm.Parent = Lighting

    -- ===== LIMPEZA (idempotente: roda no fim normal OU se a expansão der erro no meio) =====
    local shakeName = "SukunaShake" .. tostring(math.random(1, 1000000))
    local domainOn = true
    local function cleanupAll()
        domainOn = false
        pcall(function() RunService:UnbindFromRenderStep(shakeName) end)
        pcall(function()
            myHrp.Anchored = false
            myHrp.AssemblyLinearVelocity = Vector3.zero
            myChar:PivotTo(returnCF)
        end)
        pcall(function() atm:Destroy() end)
        pcall(function() sky:Destroy() end)
        for k, v in pairs(saved) do pcall(function() Lighting[k] = v end) end
        for _, a in ipairs(hiddenAtm) do pcall(function() a.Parent = Lighting end) end
        for _, a in ipairs(hiddenSky) do pcall(function() a.Parent = Lighting end) end
        if iAmCaster then pcall(function() sHum.WalkSpeed = oldWS end) end
        pcall(function() folder:Destroy() end)
        SUKUNA_BUSY = false
        SUKUNA_RECOVER = nil
    end
    SUKUNA_RECOVER = cleanupAll

    -- ===== TELEPORTE PRO DOMÍNIO (reforçado: se o jogo puxar de volta, teleporta de novo) =====
    local function goDomain()
        pcall(function()
            myHum.Sit = false
            myHrp.Anchored = false
            myHrp.AssemblyLinearVelocity = Vector3.zero
            myChar:PivotTo(spawnSpot)
        end)
    end
    goDomain()
    task.spawn(function()
        local t0 = os.clock()
        while domainOn and os.clock() - t0 < 1.5 and myHrp.Parent do
            task.wait(0.1)
            if (myHrp.Position - C).Magnitude > 400 then goDomain() end
        end
    end)
    notify("Sukuna", "Você entrou no Santuário Malevolente!")

    -- quem foi puxado pela rede (não é o Sukuna) leva dano durante a expansão
    if not iAmCaster then
        task.spawn(function()
            local total = myHum.MaxHealth * SUKUNA_DANO_PERCENT
            for _ = 1, 20 do
                if SUKUNA_ABORT or not domainOn or myHum.Health <= 0 then break end
                pcall(function() myHum:TakeDamage(total / 20) end)
                task.wait(0.5)
            end
        end)
    end

    -- Santuário do Sukuna
    local shrine = buildMalevolentShrine(folder)
    if shrine and shrine.PrimaryPart then
        local floorTop = C.Y + 2
        local bcf, bs = shrine:GetBoundingBox()
        local bo = shrine:GetPivot().Position.Y - (bcf.Position.Y - bs.Y / 2)
        local tcf = CFrame.new(C.X, floorTop + bo + 0, C.Z - 40)
        local scf = tcf * CFrame.new(0, -45, 0)
        shrine:PivotTo(scf)
        for i = 1, 50 do
            local a = i / 50
            shrine:PivotTo(scf:Lerp(tcf, a * a * (3 - 2 * a)))
            task.wait(0.015)
        end
        shrine:PivotTo(tcf)
    end

    -- Tremor de câmera
    local cam = workspace.CurrentCamera
    local shake = 0
    RunService:BindToRenderStep(shakeName, Enum.RenderPriority.Camera.Value + 1, function()
        if shake > 0.01 and cam then
            local s = shake
            cam.CFrame = cam.CFrame
                * CFrame.Angles((math.random() - 0.5) * 0.05 * s, (math.random() - 0.5) * 0.05 * s, (math.random() - 0.5) * 0.08 * s)
                + Vector3.new((math.random() - 0.5) * 0.6 * s, (math.random() - 0.5) * 0.6 * s, 0)
            shake *= 0.9
        end
    end)

    -- ===== 2. CORTES (EFEITO DO MODELO 18618934824, TAMANHO AJUSTADO) =====
    local SUKUNA_CUT_ID = 18618934824
    local cutTemplate
    local cok, cobjs = pcall(function() return game:GetObjects("rbxassetid://" .. SUKUNA_CUT_ID) end)
    if cok and cobjs and cobjs[1] then
        cutTemplate = cobjs[1]
        if not cutTemplate:IsA("Model") then
            local wrap = Instance.new("Model")
            for _, o in ipairs(cobjs) do o.Parent = wrap end
            cutTemplate = wrap
        end
    else
        notify("Sukuna", "Não consegui carregar o efeito dos cortes.")
    end

    -- tamanho original do efeito (maior dimensão), para ajustar pelo tamanho desejado em studs
    local cutBaseSize = 1
    if cutTemplate then
        pcall(function()
            local s = cutTemplate:GetExtentsSize()
            cutBaseSize = math.max(s.X, s.Y, s.Z, 0.01)
        end)
    end

    local function spawnNewCut(pos, dir)
        if not cutTemplate then return end
        local m = cutTemplate:Clone()
        for _, p in ipairs(m:GetDescendants()) do
            if p:IsA("BasePart") then
                p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch = true, false, false, false
            elseif p:IsA("ParticleEmitter") or p:IsA("Trail") or p:IsA("Beam") then
                p.Enabled = true
            elseif p:IsA("Script") or p:IsA("LocalScript") then
                p:Destroy()
            end
        end
        -- ajuste o tamanho aqui: (mín, máx) em studs da maior dimensão do corte
        local targetSize = math.random(45, 95)
        pcall(function() m:ScaleTo(targetSize / cutBaseSize) end)
        m:PivotTo(CFrame.lookAt(pos, pos + dir))
        m.Parent = folder
        Debris:AddItem(m, 1.2)
    end

    local DOMAIN_R = 230
    local st = os.clock()
    while os.clock() - st < 10 and not SUKUNA_ABORT and myHrp.Parent and myHum.Health > 0 do
        shake = math.min(shake + 0.12, 1.4)
        -- cortes espalhados por TODO o domínio (chão, ar e altura)
        for _ = 1, 6 do
            local ang = math.random() * math.pi * 2
            local r = math.sqrt(math.random()) * DOMAIN_R
            local pos = C + Vector3.new(math.cos(ang) * r, 5 + math.random() * 120, math.sin(ang) * r)
            local dir = Vector3.new(math.random() - 0.5, (math.random() - 0.5) * 0.8, math.random() - 0.5)
            if dir.Magnitude < 0.05 then dir = Vector3.new(1, 0, 0) end
            spawnNewCut(pos, dir.Unit)
        end
        -- alguns bem em volta de você
        for _ = 1, 2 do
            local pos = myHrp.Position + Vector3.new(math.random(-25, 25), math.random(0, 15), math.random(-25, 25))
            local dir = Vector3.new(math.random() - 0.5, (math.random() - 0.5) * 0.6, math.random() - 0.5)
            if dir.Magnitude < 0.05 then dir = Vector3.new(1, 0, 0) end
            spawnNewCut(pos, dir.Unit)
        end
        task.wait(0.12)
    end

    -- ===== 3. LIMPEZA =====
    cleanupAll()
end

-- wrapper: se a expansão der erro em qualquer ponto, desfaz tudo (antes o SUKUNA_BUSY ficava preso e nunca mais rodava)
local function runSukunaDomain(senderName)
    local ok, err = pcall(runSukunaDomainInner, senderName)
    if not ok then
        warn("[Sukuna] " .. tostring(err))
        if SUKUNA_RECOVER then pcall(SUKUNA_RECOVER) end
        SUKUNA_RECOVER = nil
        SUKUNA_BUSY = false
        pcall(function()
            local f = workspace:FindFirstChild("SukunaDomain")
            if f then f:Destroy() end
        end)
    end
end

-- ================== EXPANSÃO DE DOMÍNIO (GOJO) - VAZIO ILIMITADO v3 (estilo Jujutsu Shenanigans) ==================
-- Sequência (baseada no vídeo de referência):
--  1) pose do Gojo + esfera preta + brilho (bloom) branco
--  2) tela branca -> você e o alvo MAIS PRÓXIMO são teleportados pro domínio
--  3) riscos magenta/roxo/vermelho irradiando num cosmos roxo
--  4) transição pro cosmos azul-turquesa com fumaça, respingos brancos e o BURACO NEGRO distante
--  5) alvo paralisado (chão invisível) e morrendo devagar em 5s -> domínio colapsa e todos voltam
GOJO = { busy = false, cancelFlag = false, cdEnd = 0, token = 0 }

do
    local TweenService = game:GetService("TweenService")
    local Debris       = game:GetService("Debris")

    -- ======== CONFIGURAÇÃO ========
    local COOLDOWN    = 20     -- recarga (s) depois que a expansão termina
    local HOLD_TIME   = 9.5    -- tempo do domínio depois da abertura (alvo paralisado até o fim) -> duração total ~15s
    local MAX_DIST    = 600    -- distância máxima pra achar o alvo mais próximo
    local HOLE_STUDS  = 150    -- diâmetro do buraco negro (como na imagem de referência)
    local GOJO_SOUND  = "rbxassetid://6667923288"   -- música que toca quando a expansão ativa
    local COSMOS_SKY  = "108682468477856"          -- skybox do domínio (some quando a expansão termina)
    local LOW         = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

    local C_WHITE  = Color3.new(1, 1, 1)
    local C_CYAN   = Color3.fromRGB(150, 220, 255)
    local WHITE, BLACK, OLIVE = C_WHITE, Color3.new(0, 0, 0), Color3.fromRGB(128, 128, 0)
    local LIGHT_KEYS = { "Ambient", "OutdoorAmbient", "Brightness", "ClockTime", "FogColor", "FogStart", "FogEnd", "ExposureCompensation" }
    local SMOKE_TEX = "rbxasset://textures/particles/smoke_main.dds"

    local RAINBOW = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.15, Color3.fromRGB(255, 220, 150)),
        ColorSequenceKeypoint.new(0.30, Color3.fromRGB(190, 255, 170)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(140, 220, 255)),
        ColorSequenceKeypoint.new(0.60, Color3.fromRGB(170, 140, 255)),
        ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 160, 220)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 255, 255)),
    })

    local function tw(obj, t, props, style, dir)
        local tween = TweenService:Create(obj, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
        tween:Play()
        return tween
    end

    local function mkp(parent, size, cf, color, mat, transp, shape)
        local p = Instance.new("Part")
        p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = true, false, false, false, false
        if shape then p.Shape = shape end
        p.Size, p.CFrame, p.Color = size, cf, color
        p.Material = mat or Enum.Material.SmoothPlastic
        p.Transparency = transp or 0
        p.Parent = parent
        return p
    end

    -- ======== BURACO NEGRO (BillboardGui - o seu código, sempre encara a câmera) ========
    local function circle(parent, scale, color, z, transp)
        local f = Instance.new("Frame")
        f.AnchorPoint = Vector2.new(.5, .5)
        f.Position = UDim2.fromScale(.5, .5)
        f.Size = UDim2.fromScale(scale, scale)
        f.BackgroundColor3 = color
        f.BackgroundTransparency = transp or 0
        f.BorderSizePixel = 0
        f.ZIndex = z
        Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
        f.Parent = parent
        return f
    end
    local function ring(parent, scale, thickness, color, z, transp)
        local f = circle(parent, scale, color, z, 1)
        local s = Instance.new("UIStroke", f)
        s.Color = color; s.Thickness = thickness; s.Transparency = transp or 0
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        return f, s
    end

    local function buildBlackHoleBillboard(adornee, studs)
        local bb = Instance.new("BillboardGui")
        bb.Name = "VoidEye"
        bb.Adornee = adornee
        bb.Size = UDim2.fromScale(studs, studs)   -- tamanho em studs
        bb.LightInfluence = 0
        bb.AlwaysOnTop = false
        bb.MaxDistance = 100000
        bb.ResetOnSpawn = false
        bb.Parent = LocalPlayer:WaitForChild("PlayerGui")

        local rootF = Instance.new("Frame", bb)
        rootF.Size = UDim2.fromScale(1, 1)
        rootF.BackgroundTransparency = 1
        rootF.Name = "Root"

        local L = {}
        L.glow = circle(rootF, 1.0, Color3.fromRGB(120, 160, 255), 1, .85)
        local gg = Instance.new("UIGradient", L.glow)
        gg.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, .2), NumberSequenceKeypoint.new(.5, .7), NumberSequenceKeypoint.new(1, .2)
        })

        -- anel dourado fino (como no vídeo) + anéis bege/oliva (como na imagem)
        L.gold, L.goldStroke = ring(rootF, .95, 7, Color3.fromRGB(255, 225, 90), 2, .1)
        L.olive, L.oliveStroke = ring(rootF, .9, 18, OLIVE, 2, .15)
        local og = Instance.new("UIGradient", L.oliveStroke)
        og.Color = ColorSequence.new(Color3.fromRGB(230, 225, 190), Color3.fromRGB(150, 145, 100))
        L.oliveGrad = og
        L.olive2, L.olive2Stroke = ring(rootF, .82, 6, Color3.fromRGB(240, 236, 210), 2, .3)

        L.rainbow, L.rainbowStroke = ring(rootF, .74, 10, WHITE, 3, 0)
        L.rainbowGrad = Instance.new("UIGradient", L.rainbowStroke)
        L.rainbowGrad.Color = RAINBOW
        L.rainbowGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(.35, .1),
            NumberSequenceKeypoint.new(.6, .75), NumberSequenceKeypoint.new(.85, .2), NumberSequenceKeypoint.new(1, 0)
        })
        L.rainbowThin, L.rainbowThinStroke = ring(rootF, .7, 3, WHITE, 3, 0)
        L.rainbowThinGrad = Instance.new("UIGradient", L.rainbowThinStroke)
        L.rainbowThinGrad.Color = RAINBOW

        L.swirl = circle(rootF, .68, Color3.fromRGB(150, 160, 210), 4, 0)
        L.swirlGrad = Instance.new("UIGradient", L.swirl)
        L.swirlGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(230, 235, 255)),
            ColorSequenceKeypoint.new(.25, Color3.fromRGB(90, 100, 150)),
            ColorSequenceKeypoint.new(.5, Color3.fromRGB(200, 210, 245)),
            ColorSequenceKeypoint.new(.75, Color3.fromRGB(70, 80, 130)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(230, 235, 255)),
        })

        L.wisps = {}
        for i = 1, 6 do
            local w, ws = ring(rootF, .66 - i * .025, 4 + (i % 3) * 2, WHITE, 5, .35)
            local wg = Instance.new("UIGradient", ws)
            wg.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(.2, .2),
                NumberSequenceKeypoint.new(.45, 1), NumberSequenceKeypoint.new(1, 1)
            })
            wg.Rotation = i * 60
            L.wisps[i] = { g = wg, speed = (40 + i * 18) * (i % 2 == 0 and -1 or 1) }
        end

        L.coreEdge = circle(rootF, .43, Color3.fromRGB(20, 22, 40), 6, .3)
        L.core = circle(rootF, .4, BLACK, 7, 0)

        L.splats = {}
        for i = 1, 26 do
            local ang = math.random() * math.pi * 2
            local d = .1 + math.random() * .32
            local s = .015 + math.random() * .05
            local sp = Instance.new("Frame", rootF)
            sp.AnchorPoint = Vector2.new(.5, .5)
            sp.Position = UDim2.fromScale(.5 + math.cos(ang) * d, .5 + math.sin(ang) * d)
            sp.Size = UDim2.fromScale(s * (1 + math.random() * 1.5), s)
            sp.Rotation = math.random(0, 360)
            sp.BackgroundColor3 = WHITE
            sp.BackgroundTransparency = 0
            sp.BorderSizePixel = 0
            sp.ZIndex = 8
            Instance.new("UICorner", sp).CornerRadius = UDim.new(1, 0)
            L.splats[i] = sp
        end

        -- mancha branca GRANDE no centro (aparece no impacto, como na imagem de referência)
        L.splash = {}
        local function blob(x, y, w, h, rot)
            local f = Instance.new("Frame")
            f.AnchorPoint = Vector2.new(.5, .5)
            f.Position = UDim2.fromScale(x, y)
            f.Size = UDim2.fromScale(0, 0)
            f.Rotation = rot or 0
            f.BackgroundColor3 = WHITE
            f.BorderSizePixel = 0
            f.ZIndex = 9
            Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
            f.Parent = rootF
            L.splash[#L.splash + 1] = { f = f, w = w, h = h }
        end
        for _ = 1, 26 do
            local a, d = math.random() * math.pi * 2, math.random() * .13
            local s = .05 + math.random() * .11
            blob(.5 + math.cos(a) * d, .5 + math.sin(a) * d, s * (1 + math.random()), s, math.random(0, 360))
        end
        for _ = 1, 34 do
            local a, d = math.random() * math.pi * 2, .12 + math.random() * .3
            local s = .01 + math.random() * .035
            blob(.5 + math.cos(a) * d, .5 + math.sin(a) * d, s * (1 + math.random() * 2), s, math.random(0, 360))
        end
        for _ = 1, 8 do
            local a, d = math.random() * math.pi * 2, .15 + math.random() * .25
            blob(.5 + math.cos(a) * d, .5 + math.sin(a) * d, .12 + math.random() * .1, .008, math.deg(a))
        end

        rootF.Size = UDim2.fromScale(0, 0)
        rootF.AnchorPoint = Vector2.new(.5, .5)
        rootF.Position = UDim2.fromScale(.5, .5)
        return bb, rootF, L
    end

    GOJO.buildHole = buildBlackHoleBillboard

    -- ======== CONTROLE ========
    function GOJO.cancel()
        if GOJO.busy then GOJO.cancelFlag = true end
    end

    function GOJO.cancelAll()
        GOJO.cancel()
        sendNetCmd(";GOJO_CANCEL ALL")
    end

    function GOJO.cooldownLeft()
        return math.max(GOJO.cdEnd - os.clock(), 0)
    end

    -- alvo mais próximo entre quem usa o hub (só eles podem ser teleportados)
    function GOJO.findNearest()
        local myChar = LocalPlayer.Character
        local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
        if not myHrp then return nil end
        local best, bestD = nil, MAX_DIST
        for name in pairs(activeScriptUsers) do
            if name ~= LocalPlayer.Name then
                local plr = Players:FindFirstChild(name)
                local c = plr and plr.Character
                local h = c and c:FindFirstChild("HumanoidRootPart")
                local hm = c and c:FindFirstChildOfClass("Humanoid")
                if h and hm and hm.Health > 0 then
                    local d = (h.Position - myHrp.Position).Magnitude
                    if d < bestD then best, bestD = name, d end
                end
            end
        end
        return best
    end

    -- target = "NEAREST" (alvo mais próximo) ou o nome de um jogador
    function GOJO.cast(target)
        if not target or target == "" then return false end
        if GOJO.busy then notify("Gojo", "A expansão já está ativa.") return false end
        local left = GOJO.cooldownLeft()
        if left > 0 then notify("Gojo", "Em recarga: " .. math.ceil(left) .. "s") return false end

        local name = target
        if string.upper(target) == "NEAREST" then
            name = GOJO.findNearest()
            if not name then
                notify("Gojo", "Nenhum jogador com o hub por perto.")
                return false
            end
        end
        task.spawn(function() pcall(GOJO.run, LocalPlayer.Name, name) end)
        sendNetCmd(";GOJO_DOMAIN " .. name)
        return true
    end

    -- ======== A EXPANSÃO ========
    function GOJO.runOriginal(senderName, targetName)   -- expansão ORIGINAL (cosmos + buraco negro), guardada pra poder voltar
        local sp = Players:FindFirstChild(senderName)
        local sc = sp and sp.Character
        local sh = sc and sc:FindFirstChild("HumanoidRootPart")
        local sHum = sc and sc:FindFirstChildOfClass("Humanoid")
        if GOJO.busy or not sh or not sHum or sHum.Health <= 0 then return end
        -- Choque de Domínios: se Sukuna está ativo, batalha!
        if SUKUNA_BUSY and not DOMAIN_BATTLE.active then
            startDomainBattle(senderName, SUKUNA_CASTER, string.lower(tostring(targetName or "")))
            return
        end
        if DOMAIN_BATTLE.active then return end
        GOJO.busy = true
        GOJO.cancelFlag = false
        GOJO.token += 1
        local token = GOJO.token

        local tname = string.lower(tostring(targetName or ""))
        GOJO.casterName = senderName
        GOJO.currentTarget = tname
        local iAmCaster = (senderName == LocalPlayer.Name)
        local nameIsMe = (string.lower(LocalPlayer.Name) == tname or string.lower(LocalPlayer.DisplayName) == tname)
        local selfCast = iAmCaster and nameIsMe          -- você escolheu o seu próprio nome: só pra ver o domínio (não paralisa nem mata você)
        local iAmTarget = nameIsMe and not iAmCaster     -- você é a vítima de outro jogador
        local participant = iAmCaster or iAmTarget

        local myChar = LocalPlayer.Character
        local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        if participant and (not myHrp or not myHum or myHum.Health <= 0) then
            GOJO.busy = false
            return
        end
        local casterPos = sh.Position
        local near = participant or (myHrp ~= nil and (myHrp.Position - casterPos).Magnitude <= 300)

        local function alive()
            return GOJO.token == token and not GOJO.cancelFlag
                and sc.Parent ~= nil and sh.Parent ~= nil and sHum.Health > 0
        end

        -- layout do domínio (longe do mapa, no céu)
        local C = Vector3.new(((tonumber(sp.UserId) or 0) % 40) * 800, 6000, 0)
        local casterSpot = CFrame.lookAt(C + Vector3.new(-6, 4, -12), C + Vector3.new(-6, 4, 80))
        local targetSpot = CFrame.lookAt(C + Vector3.new(7, 4, 8), C + Vector3.new(7, 4, 90))
        local holeC = C + Vector3.new(0, 18, 118)

        local oldWS = myHum and myHum.WalkSpeed or 16
        local oldJP = myHum and myHum.JumpPower or 50
        local oldCasterWS = sHum.WalkSpeed

        local folder = Instance.new("Folder")
        folder.Name = "GojoDomain"
        folder.Parent = workspace

        local cam = workspace.CurrentCamera
        local oldFov = cam and cam.FieldOfView or 70
        local renderName = "GojoRender" .. tostring(math.random(1, 1000000))
        local saved, hiddenAtm, hiddenSky = {}, {}, {}
        local cc, bloom, gui, flash, domainSky, bb, domainSnd
        local running, paralyzed, teleported = true, false, false
        local frozen = {}
        local casterTrack
        local returnCF
        local aimFrames = 0
        local oldLook = cam and cam.CFrame.LookVector or Vector3.new(0, 0, -1)
        local T0 = os.clock()

        local function waitUntil(t)
            while alive() and os.clock() - T0 < t do task.wait() end
            return alive()
        end

        local ok, err = pcall(function()
            -- ===== 1) ESFERA PRETA no local original (todos que estão perto veem) =====
            if near then
                local sphere = mkp(folder, Vector3.new(1, 1, 1), CFrame.new(casterPos), BLACK, nil, 0, Enum.PartType.Ball)
                local shell = mkp(folder, Vector3.new(1, 1, 1), CFrame.new(casterPos), C_CYAN, Enum.Material.Neon, 0.85, Enum.PartType.Ball)
                tw(sphere, 0.8, { Size = Vector3.new(24, 24, 24) }, Enum.EasingStyle.Back)
                tw(shell, 0.8, { Size = Vector3.new(28, 28, 28) }, Enum.EasingStyle.Back)
                task.delay(1.15, function()
                    pcall(function()
                        tw(sphere, 0.35, { Size = Vector3.new(1, 1, 1) })
                        tw(shell, 0.35, { Size = Vector3.new(1, 1, 1), Transparency = 1 })
                    end)
                end)
                if casterTrack == nil then casterTrack = safePlayAnimation(sc, CUSTOM_ANIM_ID) end
            end
            if iAmCaster then sHum.WalkSpeed = 0 end

            if GOJO_SOUND ~= "" and near then
                domainSnd = Instance.new("Sound")
                domainSnd.SoundId, domainSnd.Volume = GOJO_SOUND, 4
                domainSnd.Looped = false
                -- quem vai pro domínio ouve sem perder volume pela distância; os outros ouvem do Gojo
                domainSnd.Parent = participant and game:GetService("SoundService") or sh
                domainSnd:Play()
                Debris:AddItem(domainSnd, 60)
            end

            -- ===== preparação de quem vai pro domínio (você e o alvo) =====
            local lineData, smokes, splashE, stars = {}, {}, {}, nil
            local inkGroup
            local holeOpened, linesOn, ringT0 = false, false, 0
            local L

            local function setLook(kind, t)
                local p
                if kind == "A" then
                    p = { Ambient = Color3.fromRGB(70, 25, 100), OutdoorAmbient = Color3.fromRGB(50, 20, 85), Brightness = 0.3,
                          ClockTime = 0, FogColor = Color3.fromRGB(22, 6, 40), FogStart = 120, FogEnd = 1000, ExposureCompensation = 0 }
                else
                    p = { Ambient = Color3.fromRGB(25, 55, 85), OutdoorAmbient = Color3.fromRGB(18, 40, 70), Brightness = 0.3,
                          ClockTime = 0, FogColor = Color3.fromRGB(3, 12, 22), FogStart = 250, FogEnd = 1800, ExposureCompensation = 0 }
                end
                pcall(function()
                    if t <= 0 then
                        for k, v in pairs(p) do Lighting[k] = v end
                    else
                        tw(Lighting, t, p)
                    end
                end)
            end

            if participant then
                for _, k in ipairs(LIGHT_KEYS) do pcall(function() saved[k] = Lighting[k] end) end
                pcall(function()
                    for _, c in ipairs(Lighting:GetChildren()) do
                        if c:IsA("Atmosphere") then table.insert(hiddenAtm, c) c.Parent = nil
                        elseif c:IsA("Sky") then table.insert(hiddenSky, c) c.Parent = nil end
                    end
                end)

                local pg = LocalPlayer:WaitForChild("PlayerGui", 3)
                gui = Instance.new("ScreenGui")
                gui.Name, gui.IgnoreGuiInset, gui.ResetOnSpawn, gui.DisplayOrder = "GojoDomainGui", true, false, 60
                gui.Parent = pg
                flash = Instance.new("Frame")
                flash.Size = UDim2.new(1, 0, 1, 0)
                flash.BackgroundColor3, flash.BorderSizePixel = C_WHITE, 0
                flash.BackgroundTransparency = 1
                flash.ZIndex = 100
                flash.Parent = gui

                cc = Instance.new("ColorCorrectionEffect")
                cc.Parent = Lighting
                bloom = Instance.new("BloomEffect")
                bloom.Intensity, bloom.Size, bloom.Threshold = 0, 40, 0.8
                bloom.Parent = Lighting
                tw(bloom, 1.0, { Intensity = 2.2, Size = 60 })   -- brilho branco da abertura
                if cam then tw(cam, 1.0, { FieldOfView = oldFov - 12 }) end

                -- --- céu/cosmos ---
                domainSky = Instance.new("Sky")
                domainSky.Name = "GojoCosmos"
                local face = ""
                if COSMOS_SKY ~= "" then face = resolveImage(COSMOS_SKY) end
                domainSky.SkyboxBk, domainSky.SkyboxDn, domainSky.SkyboxFt = face, face, face
                domainSky.SkyboxLf, domainSky.SkyboxRt, domainSky.SkyboxUp = face, face, face
                domainSky.StarCount = 4000
                domainSky.CelestialBodiesShown = false
                domainSky.Parent = Lighting

                -- --- chão INVISÍVEL (mas sólido) e barreiras invisíveis ---
                local function solid(size, off)
                    local b = mkp(folder, size, CFrame.new(C + off), C_WHITE, nil, 1)
                    b.CanCollide = true
                end
                solid(Vector3.new(170, 4, 170), Vector3.new(0, -2, 0))
                solid(Vector3.new(4, 260, 170), Vector3.new(-85, 110, 0))
                solid(Vector3.new(4, 260, 170), Vector3.new(85, 110, 0))
                solid(Vector3.new(170, 260, 4), Vector3.new(0, 110, -85))
                solid(Vector3.new(170, 260, 4), Vector3.new(0, 110, 85))
                solid(Vector3.new(170, 4, 170), Vector3.new(0, 240, 0))

                -- --- estrelas ---
                local starPart = mkp(folder, Vector3.new(460, 460, 460), CFrame.new(C + Vector3.new(0, 100, 0)), C_WHITE, nil, 1)
                stars = Instance.new("ParticleEmitter")
                pcall(function()
                    stars.Shape = Enum.ParticleEmitterShape.Box
                    stars.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
                    stars.ShapeInOut = Enum.ParticleEmitterShapeInOut.InAndOut
                end)
                stars.Rate = LOW and 20 or 45
                stars.Lifetime = NumberRange.new(6, 10)
                stars.Speed = NumberRange.new(0, 2)
                stars.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.2, 5),
                    NumberSequenceKeypoint.new(0.8, 5), NumberSequenceKeypoint.new(1, 0) })
                stars.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, C_WHITE), ColorSequenceKeypoint.new(0.6, C_CYAN),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 150, 255)) })
                stars.LightEmission, stars.LightInfluence = 1, 0
                stars.Parent = starPart
                stars:Emit(LOW and 80 or 200)

                -- --- riscos magenta/roxo/vermelho (fase da ativação) ---
                local cols = { Color3.fromRGB(255, 40, 220), Color3.fromRGB(180, 50, 255), Color3.fromRGB(255, 45, 90), Color3.fromRGB(255, 170, 255) }
                for i = 1, (LOW and 36 or 70) do
                    local side = (i % 2 == 0) and 1 or -1
                    local V = C + Vector3.new(0, 20, 320 * side)
                    local d = Vector3.new((math.random() - 0.5) * 1.8, (math.random() - 0.5) * 1.2, -side * (0.5 + math.random() * 0.8)).Unit
                    local len = 60 + math.random() * 160
                    local p = mkp(folder, Vector3.new(0.5, 0.5, len), CFrame.new(V), cols[math.random(#cols)], Enum.Material.Neon, 1)
                    lineData[i] = { part = p, V = V, d = d, r = 60 + math.random() * 500, sp = 260 + math.random() * 420 }
                end

                -- --- fumaça azul-turquesa do cosmos (fase final) ---
                local teal = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 140, 170)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 80, 115)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 30, 55)) })
                local nSmoke = LOW and 7 or 12
                for i = 1, nSmoke do
                    local a = (i / nSmoke) * math.pi * 2
                    local rad = 200 + math.random() * 120
                    local pos = C + Vector3.new(math.cos(a) * rad, 20 + math.random() * 120, math.sin(a) * rad)
                    local sPart = mkp(folder, Vector3.new(4, 4, 4), CFrame.new(pos), C_WHITE, nil, 1)
                    local e = Instance.new("ParticleEmitter")
                    e.Texture = SMOKE_TEX
                    e.Rate = LOW and 1.2 or 2.5
                    e.Lifetime = NumberRange.new(14, 20)
                    e.Speed = NumberRange.new(2, 6)
                    e.SpreadAngle = Vector2.new(180, 180)
                    e.Rotation = NumberRange.new(0, 360)
                    e.RotSpeed = NumberRange.new(-6, 6)
                    e.Drag = 0.5
                    e.LightEmission, e.LightInfluence = 0.35, 0
                    e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 160), NumberSequenceKeypoint.new(1, 320) })
                    e.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.55),
                        NumberSequenceKeypoint.new(0.75, 0.7), NumberSequenceKeypoint.new(1, 1) })
                    e.Color = teal
                    e.Enabled = false
                    e.Parent = sPart
                    smokes[#smokes + 1] = e
                end

                -- --- respingos brancos (lado direito, como no vídeo) ---
                for _, off in ipairs({ Vector3.new(130, 30, 110), Vector3.new(105, -10, 135), Vector3.new(150, 60, 140) }) do
                    local sPart = mkp(folder, Vector3.new(4, 4, 4), CFrame.new(C + off), C_WHITE, nil, 1)
                    local e = Instance.new("ParticleEmitter")
                    e.Texture = SMOKE_TEX
                    e.Rate = LOW and 3 or 6
                    e.Lifetime = NumberRange.new(4, 7)
                    e.Speed = NumberRange.new(4, 14)
                    e.SpreadAngle = Vector2.new(180, 180)
                    e.Rotation = NumberRange.new(0, 360)
                    e.RotSpeed = NumberRange.new(-40, 40)
                    e.Drag = 1.2
                    e.LightEmission, e.LightInfluence = 0.8, 0
                    e.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 14), NumberSequenceKeypoint.new(0.5, 32), NumberSequenceKeypoint.new(1, 44) })
                    e.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.1),
                        NumberSequenceKeypoint.new(0.7, 0.45), NumberSequenceKeypoint.new(1, 1) })
                    e.Color = ColorSequence.new(C_WHITE, Color3.fromRGB(200, 225, 245))
                    e.Enabled = false
                    e.Parent = sPart
                    splashE[#splashE + 1] = e
                end

                -- --- tinta branca pintada ao fundo do domínio (manchas brancas como na referência) ---
                do
                    local backWall = mkp(folder, Vector3.new(900, 450, 1), CFrame.new(C + Vector3.new(0, 90, 360)), C_WHITE, nil, 1)
                    local sgui = Instance.new("SurfaceGui")
                    sgui.Face = Enum.NormalId.Front
                    sgui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
                    sgui.CanvasSize = Vector2.new(1800, 900)
                    sgui.LightInfluence = 0
                    sgui.AlwaysOnTop = false
                    sgui.Parent = backWall
                    inkGroup = Instance.new("CanvasGroup")
                    inkGroup.Size = UDim2.fromScale(1, 1)
                    inkGroup.BackgroundTransparency = 1
                    inkGroup.GroupTransparency = 1
                    inkGroup.Parent = sgui
                    local function blob(cx, cy, px, col, tr)
                        local f = Instance.new("Frame")
                        f.AnchorPoint = Vector2.new(0.5, 0.5)
                        f.Position = UDim2.fromScale(cx, cy)
                        f.Size = UDim2.fromOffset(px, px * (0.7 + math.random() * 0.6))
                        f.Rotation = math.random(0, 360)
                        f.BackgroundColor3 = col
                        f.BackgroundTransparency = tr
                        f.BorderSizePixel = 0
                        Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
                        f.Parent = inkGroup
                    end
                    for _ = 1, (LOW and 7 or 12) do
                        local cx, cy = 0.06 + math.random() * 0.88, 0.1 + math.random() * 0.8
                        for _ = 1, 9 do
                            local a, d = math.random() * math.pi * 2, math.random() * 0.07
                            local bx, by = cx + math.cos(a) * d * 0.5, cy + math.sin(a) * d
                            local px = 40 + math.random() * 150
                            blob(bx, by, px * 1.5, Color3.fromRGB(190, 225, 255), 0.6)   -- brilho azulado em volta
                            blob(bx, by, px, C_WHITE, 0.03)                                -- mancha branca
                        end
                    end
                end

                -- --- loop visual único ---
                local rt0 = os.clock()
                RunService:BindToRenderStep(renderName, Enum.RenderPriority.Camera.Value + 1, function(dt)
                    local t = os.clock() - rt0
                    if aimFrames > 0 and cam and myHrp and myHrp.Parent then
                        -- vira a câmera pro buraco negro (sem isso o alvo olhava pro lado errado e via só preto)
                        aimFrames -= 1
                        local p = myHrp.Position
                        cam.CFrame = CFrame.lookAt(p + Vector3.new(0, 4, -13), p + Vector3.new(0, 6, 40))
                    end
                    if linesOn then
                        for _, ln in ipairs(lineData) do
                            ln.r += ln.sp * dt
                            if ln.r > 650 then ln.r = 40 end
                            local pos = ln.V + ln.d * ln.r
                            ln.part.CFrame = CFrame.lookAt(pos, pos + ln.d)
                        end
                    end
                    if L then
                        L.rainbowGrad.Rotation = (L.rainbowGrad.Rotation + 22 * dt) % 360
                        L.swirlGrad.Rotation = (L.swirlGrad.Rotation - 12 * dt) % 360
                        for _, w in ipairs(L.wisps) do
                            w.g.Rotation = (w.g.Rotation + w.speed * dt) % 360
                        end
                    end
                    if iAmTarget and paralyzed and cam then
                        cam.FieldOfView = oldFov + math.sin(t * 7) * 3
                        cam.CFrame = cam.CFrame * CFrame.Angles(
                            (math.random() - 0.5) * 0.008, (math.random() - 0.5) * 0.008, (math.random() - 0.5) * 0.012)
                    end
                end)
            end

            -- ===== 2) BRILHO BRANCO -> TELA BRANCA -> TELEPORTE =====
            if not waitUntil(0.9) then return end
            if flash then tw(flash, 0.25, { BackgroundTransparency = 0 }) end

            if not waitUntil(1.15) then return end
            if participant then
                returnCF = myHrp.CFrame
                myHrp.AssemblyLinearVelocity = Vector3.zero
                myHrp.CFrame = iAmCaster and casterSpot or targetSpot
                teleported = true
                aimFrames = 12
                if iAmTarget then
                    myHrp.Anchored = true
                    myHum.WalkSpeed, myHum.JumpPower = 0, 0
                    pcall(function() myHum.JumpHeight = 0 end)
                    pcall(function()
                        local an = myHum:FindFirstChildOfClass("Animator") or myHum
                        for _, tr in ipairs(an:GetPlayingAnimationTracks()) do
                            tr:AdjustSpeed(0)
                            table.insert(frozen, tr)
                        end
                    end)
                    paralyzed = true
                end
                setLook("A", 0)
                tw(cc, 0.6, { TintColor = Color3.fromRGB(255, 190, 255), Saturation = 0.25, Contrast = 0.2 })
                tw(bloom, 0.6, { Intensity = 0.9, Size = 30 })
                linesOn = true
                for _, ln in ipairs(lineData) do tw(ln.part, 0.5, { Transparency = 0.1 }) end
                tw(flash, 1.1, { BackgroundTransparency = 1 })   -- a tela branca se dissolve nos riscos
                if cam then tw(cam, 1.1, { FieldOfView = oldFov }) end
            end

            -- ===== 3) RISCOS MAGENTA (pose do Gojo) até 4.0s =====
            if not waitUntil(4.0) then return end
            if casterTrack then pcall(function() casterTrack:Stop(0.5) end) end
            if iAmCaster then pcall(function() sHum.WalkSpeed = oldCasterWS end) end

            -- ===== 4) TRANSIÇÃO: névoa turquesa + buraco negro abrindo =====
            if participant then
                for _, ln in ipairs(lineData) do tw(ln.part, 0.9, { Transparency = 1 }) end
                task.delay(1.0, function() linesOn = false end)
                setLook("B", 1.2)
                tw(cc, 1.2, { TintColor = Color3.fromRGB(190, 225, 255), Saturation = 0.1, Contrast = 0.25 })
                for _, e in ipairs(smokes) do e.Enabled = true e:Emit(6) end
                for _, e in ipairs(splashE) do e.Enabled = true e:Emit(4) end

                local holeAnchor = mkp(folder, Vector3.new(1, 1, 1), CFrame.new(holeC), C_WHITE, nil, 1)
                local rootF
                bb, rootF, L = buildBlackHoleBillboard(holeAnchor, HOLE_STUDS)
                tw(rootF, 0.9, { Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Back)   -- abertura com impacto
                if inkGroup then tw(inkGroup, 1.4, { GroupTransparency = 0 }) end
                if cam then
                    tw(cam, 0.3, { FieldOfView = oldFov - 8 })
                    task.delay(0.35, function()
                        if running and cam then tw(cam, 1.2, { FieldOfView = oldFov }, Enum.EasingStyle.Quint) end
                    end)
                end
            end

            -- ===== 5) ALVO PARALISADO, MORRENDO EM HOLD_TIME SEGUNDOS =====
            if not waitUntil(5.2) then return end
            if participant and L then
                task.delay(0.4, function()
                    if not running then return end
                    for _, s in ipairs(L.splash) do
                        task.delay(math.random() * 0.25, function()
                            if running and s.f.Parent then
                                tw(s.f, 0.35, { Size = UDim2.fromScale(s.w, s.h) }, Enum.EasingStyle.Back)
                            end
                        end)
                    end
                end)
            end
            local h0 = (iAmTarget and myHum) and myHum.Health or 0
            local st = os.clock()
            while alive() and os.clock() - st < HOLD_TIME do
                if iAmTarget and myHum and myHum.Parent and myHum.Health > 0 then
                    local a = (os.clock() - st) / HOLD_TIME
                    myHum.Health = math.min(myHum.Health, h0 * (1 - a))
                end
                task.wait()
            end
            if alive() and iAmTarget and myHum and myHum.Parent then
                if myHrp then myHrp.Anchored = false end
                paralyzed = false
                myHum.Health = 0
            end
        end)
        if not ok then warn("[Gojo] " .. tostring(err)) end

        -- ===== 6) FINAL: clarão, todo mundo volta pro lugar, tudo é limpo =====
        running = false
        pcall(function() RunService:UnbindFromRenderStep(renderName) end)
        pcall(function()
            if flash then
                flash.BackgroundColor3, flash.BackgroundTransparency = C_WHITE, 0.15
            end
            task.wait(0.2)
            if participant and teleported and returnCF and myHrp and myHrp.Parent and myHum and myHum.Health > 0 then
                myHrp.AssemblyLinearVelocity = Vector3.zero
                myHrp.CFrame = returnCF
                if cam then
                    for _ = 1, 6 do
                        local p = myHrp.Position
                        cam.CFrame = CFrame.lookAt(p - oldLook * 12 + Vector3.new(0, 3, 0), p + oldLook * 40)
                        RunService.RenderStepped:Wait()
                    end
                end
            end
        end)
        pcall(function()
            if iAmTarget then
                if myHrp and myHrp.Parent and paralyzed then myHrp.Anchored = false end
                if myHum and myHum.Parent then myHum.WalkSpeed, myHum.JumpPower = oldWS, oldJP end
                for _, tr in ipairs(frozen) do pcall(function() tr:AdjustSpeed(1) end) end
                paralyzed = false
            end
            if iAmCaster then sHum.WalkSpeed = oldCasterWS end
            if casterTrack then casterTrack:Stop(0.3) end
        end)
        pcall(function() if cam then cam.FieldOfView = oldFov end end)
        pcall(function() folder:Destroy() end)
        pcall(function() if bb then bb:Destroy() end end)
        pcall(function() if domainSky then domainSky:Destroy() end end)
        pcall(function()
            if domainSnd then
                tw(domainSnd, 0.8, { Volume = 0 })
                Debris:AddItem(domainSnd, 1)
            end
        end)
        pcall(function() if cc then cc:Destroy() end end)
        pcall(function() if bloom then bloom:Destroy() end end)
        for k, v in pairs(saved) do pcall(function() Lighting[k] = v end) end
        for _, a in ipairs(hiddenAtm) do pcall(function() a.Parent = Lighting end) end
        for _, a in ipairs(hiddenSky) do pcall(function() a.Parent = Lighting end) end
        if flash then pcall(function() tw(flash, 0.9, { BackgroundTransparency = 1 }) end) end
        task.delay(1.0, function() pcall(function() if gui then gui:Destroy() end end) end)
        if iAmCaster then GOJO.cdEnd = os.clock() + COOLDOWN end
        GOJO.busy = false
    end

    -- ======== EXPANSÃO VIA MODELO (TESTE) ========
    -- GOJO_USE_MODEL = true  -> usa o modelo do ID abaixo
    -- GOJO_USE_MODEL = false -> volta pra expansão ORIGINAL (cosmos azul + buraco negro)
    GOJO_USE_MODEL  = false
    GOJO_MODEL_ID   = 16607857759
    GOJO_MODEL_HOLD = 12      -- segundos que você fica dentro do modelo

    local function loadDomainModel()
        local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(GOJO_MODEL_ID)) end)
        if not ok or type(objs) ~= "table" or #objs == 0 then
            ok, objs = pcall(function()
                local m = game:GetService("InsertService"):LoadAsset(GOJO_MODEL_ID)
                return m:GetChildren()
            end)
        end
        if ok and type(objs) == "table" and #objs > 0 then return objs end
        return nil
    end

    function GOJO.runModel(senderName, targetName)
        local sp = Players:FindFirstChild(senderName)
        local sc = sp and sp.Character
        local sh = sc and sc:FindFirstChild("HumanoidRootPart")
        local sHum = sc and sc:FindFirstChildOfClass("Humanoid")
        if GOJO.busy or not sh or not sHum or sHum.Health <= 0 then return end

        GOJO.busy = true
        GOJO.cancelFlag = false
        GOJO.token += 1
        local token = GOJO.token

        local tname = string.lower(tostring(targetName or ""))
        GOJO.casterName = senderName
        GOJO.currentTarget = tname
        local iAmCaster = (senderName == LocalPlayer.Name)
        local nameIsMe = (string.lower(LocalPlayer.Name) == tname or string.lower(LocalPlayer.DisplayName) == tname)
        local iAmTarget = nameIsMe and not iAmCaster
        local participant = iAmCaster or iAmTarget

        local myChar = LocalPlayer.Character
        local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        if participant and (not myHrp or not myHum or myHum.Health <= 0) then
            GOJO.busy = false
            return
        end
        local near = participant or (myHrp ~= nil and (myHrp.Position - sh.Position).Magnitude <= 300)
        local oldCasterWS = sHum.WalkSpeed

        local function alive()
            return GOJO.token == token and not GOJO.cancelFlag
                and sc.Parent ~= nil and sh.Parent ~= nil and sHum.Health > 0
        end

        -- layout (longe do mapa, no céu) - mesmo esquema da expansão original
        local C = Vector3.new(((tonumber(sp.UserId) or 0) % 40) * 800, 6000, 0)
        local casterSpot = CFrame.lookAt(C + Vector3.new(-6, 4, -12), C + Vector3.new(-6, 4, 80))
        local targetSpot = CFrame.lookAt(C + Vector3.new(7, 4, 8), C + Vector3.new(7, 4, 90))

        local folder = Instance.new("Folder")
        folder.Name = "GojoModelDomain"
        folder.Parent = workspace

        local cam = workspace.CurrentCamera
        local oldFov = cam and cam.FieldOfView or 70
        local oldLook = cam and cam.CFrame.LookVector or Vector3.new(0, 0, -1)
        local gui, flash, domainSnd, casterTrack, returnCF
        local hiddenAtm, hiddenSky, modelSkies = {}, {}, {}
        local teleported = false
        local T0 = os.clock()

        local function waitUntil(t)
            while alive() and os.clock() - T0 < t do task.wait() end
            return alive()
        end

        local ok, err = pcall(function()
            -- ===== carrega o modelo e monta lá em cima =====
            local objs = loadDomainModel()
            local holder = Instance.new("Model")
            holder.Name = "GojoModel"
            holder.Parent = folder
            if objs then
                for _, o in ipairs(objs) do
                    if o:IsA("Sky") then table.insert(modelSkies, o) else o.Parent = holder end
                end
                -- scripts de dentro do modelo não rodam (só o visual interessa)
                for _, d in ipairs(holder:GetDescendants()) do
                    if d:IsA("Script") or d:IsA("LocalScript") then pcall(function() d:Destroy() end) end
                end
                for _, d in ipairs(holder:GetDescendants()) do
                    if d:IsA("BasePart") then
                        d.Anchored = true
                    end
                end
                pcall(function()
                    local cf, size = holder:GetBoundingBox()
                    -- centraliza em C e apoia a base do modelo na altura do chão do domínio
                    local delta = Vector3.new(C.X - cf.Position.X, C.Y - (cf.Position.Y - size.Y / 2), C.Z - cf.Position.Z)
                    holder:PivotTo(holder:GetPivot() + delta)
                end)
            else
                warn("[Gojo] não consegui carregar o modelo " .. tostring(GOJO_MODEL_ID))
            end
            -- chão invisível (pra ninguém cair se o modelo não tiver piso)
            local floor = Instance.new("Part")
            floor.Name = "GojoModelFloor"
            floor.Anchored, floor.CanCollide, floor.CanQuery, floor.CanTouch = true, true, false, false
            floor.Transparency = 1
            floor.Size = Vector3.new(400, 2, 400)
            floor.Position = C + Vector3.new(0, -1, 0)
            floor.Parent = folder

            -- ===== pose + som =====
            if near then
                casterTrack = safePlayAnimation(sc, CUSTOM_ANIM_ID)
                if GOJO_SOUND ~= "" then
                    domainSnd = Instance.new("Sound")
                    domainSnd.SoundId, domainSnd.Volume, domainSnd.Looped = GOJO_SOUND, 4, false
                    domainSnd.Parent = participant and game:GetService("SoundService") or sh
                    domainSnd:Play()
                    Debris:AddItem(domainSnd, 60)
                end
            end
            if iAmCaster then sHum.WalkSpeed = 0 end

            if participant then
                local pg = LocalPlayer:WaitForChild("PlayerGui", 3)
                gui = Instance.new("ScreenGui")
                gui.Name, gui.IgnoreGuiInset, gui.ResetOnSpawn, gui.DisplayOrder = "GojoModelGui", true, false, 60
                gui.Parent = pg
                flash = Instance.new("Frame")
                flash.Size = UDim2.new(1, 0, 1, 0)
                flash.BackgroundColor3, flash.BorderSizePixel = C_WHITE, 0
                flash.BackgroundTransparency = 1
                flash.ZIndex = 100
                flash.Parent = gui
            end

            -- ===== tela branca -> teleporte =====
            if not waitUntil(0.9) then return end
            if flash then tw(flash, 0.25, { BackgroundTransparency = 0 }) end

            if not waitUntil(1.2) then return end
            if participant then
                returnCF = myHrp.CFrame
                myHrp.AssemblyLinearVelocity = Vector3.zero
                myHrp.CFrame = iAmCaster and casterSpot or targetSpot
                teleported = true
                -- se o modelo trouxe um céu, ele vira o céu enquanto você está lá dentro
                if #modelSkies > 0 then
                    pcall(function()
                        for _, c in ipairs(Lighting:GetChildren()) do
                            if c:IsA("Atmosphere") then table.insert(hiddenAtm, c) c.Parent = nil
                            elseif c:IsA("Sky") then table.insert(hiddenSky, c) c.Parent = nil end
                        end
                    end)
                    for _, s in ipairs(modelSkies) do s.Parent = Lighting end
                end
                if cam then
                    for _ = 1, 10 do
                        local p = myHrp.Position
                        cam.CFrame = CFrame.lookAt(p + Vector3.new(0, 4, -13), p + Vector3.new(0, 6, 40))
                        RunService.RenderStepped:Wait()
                    end
                end
                tw(flash, 1.0, { BackgroundTransparency = 1 })
            end
            if iAmCaster then pcall(function() sHum.WalkSpeed = oldCasterWS end) end
            if casterTrack then pcall(function() casterTrack:Stop(0.5) end) end

            -- ===== segura o domínio =====
            waitUntil(1.2 + GOJO_MODEL_HOLD)
        end)
        if not ok then warn("[Gojo] " .. tostring(err)) end

        -- ===== final: clarão, volta pro lugar, limpa =====
        pcall(function()
            if flash then flash.BackgroundColor3, flash.BackgroundTransparency = C_WHITE, 0.15 end
            task.wait(0.2)
            if participant and teleported and returnCF and myHrp and myHrp.Parent and myHum and myHum.Health > 0 then
                myHrp.AssemblyLinearVelocity = Vector3.zero
                myHrp.CFrame = returnCF
                if cam then
                    for _ = 1, 6 do
                        local p = myHrp.Position
                        cam.CFrame = CFrame.lookAt(p - oldLook * 12 + Vector3.new(0, 3, 0), p + oldLook * 40)
                        RunService.RenderStepped:Wait()
                    end
                end
            end
        end)
        pcall(function() if iAmCaster then sHum.WalkSpeed = oldCasterWS end end)
        pcall(function() if casterTrack then casterTrack:Stop(0.3) end end)
        pcall(function() if cam then cam.FieldOfView = oldFov end end)
        pcall(function() for _, s in ipairs(modelSkies) do s:Destroy() end end)
        pcall(function() folder:Destroy() end)
        pcall(function()
            if domainSnd then
                tw(domainSnd, 0.8, { Volume = 0 })
                Debris:AddItem(domainSnd, 1)
            end
        end)
        for _, a in ipairs(hiddenAtm) do pcall(function() a.Parent = Lighting end) end
        for _, a in ipairs(hiddenSky) do pcall(function() a.Parent = Lighting end) end
        if flash then pcall(function() tw(flash, 0.9, { BackgroundTransparency = 1 }) end) end
        task.delay(1.0, function() pcall(function() if gui then gui:Destroy() end end) end)
        if iAmCaster then GOJO.cdEnd = os.clock() + COOLDOWN end
        GOJO.busy = false
    end

    -- ponto de entrada (usado pelo comando e pela rede): escolhe modelo ou original
    function GOJO.run(senderName, targetName)
        -- Choque de Domínios com o Sukuna continua usando a versão original
        if GOJO_USE_MODEL and not SUKUNA_BUSY and not DOMAIN_BATTLE.active then
            return GOJO.runModel(senderName, targetName)
        end
        return GOJO.runOriginal(senderName, targetName)
    end
end

-- ================== COMANDOS ADM EXTRAS (FLOAT / LOOPKILL / REJOIN) ==================
HUBCFG = { kickReason = "", floatBP = nil, floatToken = 0, loopToken = 0 }

function HUBCFG.setFloat(on)
    HUBCFG.floatToken += 1
    local token = HUBCFG.floatToken
    if HUBCFG.floatBP then
        pcall(function() HUBCFG.floatBP:Destroy() end)
        HUBCFG.floatBP = nil
    end
    local chr = LocalPlayer.Character
    local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
    if not on or not hrp then return end
    local baseY = hrp.Position.Y + 12
    local bp = Instance.new("BodyPosition")
    bp.Name = "F1L_Float"
    bp.MaxForce = Vector3.new(0, 1e9, 0)   -- só controla a altura; você ainda anda
    bp.P, bp.D = 12000, 1200
    bp.Position = Vector3.new(0, baseY, 0)
    bp.Parent = hrp
    HUBCFG.floatBP = bp
    task.spawn(function()
        local t0 = os.clock()
        while HUBCFG.floatToken == token and bp.Parent do
            bp.Position = Vector3.new(0, baseY + math.sin((os.clock() - t0) * 2) * 1.2, 0)
            task.wait(0.03)
        end
    end)
end

function HUBCFG.setLoopKill(on)
    HUBCFG.loopToken += 1
    local token = HUBCFG.loopToken
    if not on then return end
    task.spawn(function()
        while HUBCFG.loopToken == token do
            local chr = LocalPlayer.Character
            local hum = chr and chr:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then hum.Health = 0 end
            task.wait(0.2)
        end
    end)
end

function HUBCFG.rejoin()
    local TeleportService = game:GetService("TeleportService")
    local ok = pcall(function()
        TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
    end)
    if not ok then pcall(function() TeleportService:Teleport(game.PlaceId, LocalPlayer) end) end
end

-- ================== MEEPCITY4 (modelo 16423000248 construído no workspace, igual às Backrooms) ==================
-- Não vai pro jogo MeepCity: o MAPA é carregado aqui, longe do mapa atual, e você é teleportado pra ele.
MEEP = { token = 0, S = nil, saved = nil, MODEL_ID = "16423000248", BASE = Vector3.new(-14000, 6000, 0) }

function MEEP.load()
    local m
    local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. MEEP.MODEL_ID) end)
    if ok and objs and objs[1] then
        m = Instance.new("Model")
        for _, o in ipairs(objs) do o.Parent = m end
    end
    if not m then
        local ok2, a = pcall(function() return game:GetService("InsertService"):LoadAsset(tonumber(MEEP.MODEL_ID)) end)
        if ok2 and a then m = a end
    end
    return m
end

function MEEP.clear(silent)
    MEEP.token += 1
    local S = MEEP.S
    MEEP.S = nil
    if S and S.folder then pcall(function() S.folder:Destroy() end) end
    if S and S.charConn then pcall(function() S.charConn:Disconnect() end) end
    if MEEP.saved then
        for k, v in pairs(MEEP.saved) do pcall(function() Lighting[k] = v end) end
        MEEP.saved = nil
    end
    if S and not silent then notify("MeepCity4", "Você saiu do MeepCity4.") end
    return true
end

function MEEP.spawn(partnerName)
    notify("MeepCity4", "Carregando o mapa do MeepCity4...")
    MEEP.clear(true)
    local myToken = MEEP.token
    local S = {}
    MEEP.S = S
    local folder = Instance.new("Folder")
    folder.Name = "MeepCity4_World"
    folder.Parent = workspace
    S.folder = folder

    local model = MEEP.load()
    if MEEP.token ~= myToken then return end
    if not model then
        notify("MeepCity4", "Não consegui carregar o mapa (ID " .. MEEP.MODEL_ID .. ").")
        pcall(function() folder:Destroy() end)
        MEEP.S = nil
        return
    end

    -- trava as peças e tira scripts do modelo (só o mapa interessa)
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("BasePart") then
            d.Anchored = true
        elseif d:IsA("LuaSourceContainer") then
            pcall(function() d:Destroy() end)
        end
    end
    local bcf, bs = model:GetBoundingBox()
    model.WorldPivot = bcf
    model:PivotTo(CFrame.new(MEEP.BASE.X, MEEP.BASE.Y + bs.Y / 2, MEEP.BASE.Z))
    model.Parent = folder

    -- ponto de spawn: SpawnLocation do modelo, senão o chão no meio do mapa
    local spawnCF
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("SpawnLocation") then
            spawnCF = CFrame.new(d.Position + Vector3.new(0, d.Size.Y / 2 + 4, 0))
            break
        end
    end
    if not spawnCF then
        local bcf2, bs2 = model:GetBoundingBox()
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Include
        rp.FilterDescendantsInstances = { model }
        local topY = bcf2.Position.Y + bs2.Y / 2
        for _, o in ipairs({ Vector3.zero, Vector3.new(40, 0, 0), Vector3.new(-40, 0, 0), Vector3.new(0, 0, 40),
            Vector3.new(0, 0, -40), Vector3.new(120, 0, 0), Vector3.new(-120, 0, 0), Vector3.new(0, 0, 120), Vector3.new(0, 0, -120) }) do
            local res = workspace:Raycast(Vector3.new(bcf2.Position.X + o.X, topY + 50, bcf2.Position.Z + o.Z), Vector3.new(0, -(bs2.Y + 200), 0), rp)
            if res then
                spawnCF = CFrame.new(res.Position + Vector3.new(0, 5, 0))
                break
            end
        end
        spawnCF = spawnCF or CFrame.new(bcf2.Position + Vector3.new(0, bs2.Y / 2 + 10, 0))
    end

    -- dia claro (guarda a luz original pra restaurar ao sair)
    MEEP.saved = {}
    for _, k in ipairs({ "ClockTime", "Brightness" }) do pcall(function() MEEP.saved[k] = Lighting[k] end) end
    pcall(function() Lighting.ClockTime = 14 end)

    -- tela preta -> teleporta -> tela clareia (igual às Backrooms)
    pcall(WORLD.fade, true, 0.8)
    if MEEP.token ~= myToken then pcall(WORLD.fade, false, 0.3) return end
    local chr = LocalPlayer.Character
    local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.Anchored = true
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = spawnCF
        task.wait(0.3)
        hrp.Anchored = false
    end
    if partnerName and partnerName ~= "" then
        local partner = Players:FindFirstChild(partnerName)
        if partner and partner.Character and partner.Character:FindFirstChild("HumanoidRootPart") then
            partner.Character.HumanoidRootPart.CFrame = spawnCF + Vector3.new(4, 0, 4)
        end
    end
    task.wait(0.6)
    pcall(WORLD.fade, false, 1)

    -- se morrer e renascer, volta pro mapa
    S.charConn = LocalPlayer.CharacterAdded:Connect(function(c)
        local h = c:WaitForChild("HumanoidRootPart", 10)
        if h and MEEP.token == myToken then
            task.wait(0.5)
            h.AssemblyLinearVelocity = Vector3.zero
            h.CFrame = spawnCF
        end
    end)
    notify("MeepCity4", "Pronto! Você está no MeepCity4.")
    return true
end

-- ================== FNAF 2 (mapa 134563815662337 + Freddy 13869142529 + Jumpscare 8765657361) ==================
-- O mapa é construído no workspace (longe do mapa atual) igual às Backrooms/MeepCity4.
-- Os animatrônicos (Freddy 13869142529) andam até VOCÊ e até o ALVO. Se pegarem você: animação + som e você morre.
FNAF2 = {
    token = 0, S = nil, saved = nil,
    MAP_ID = "90038372438162", ANIM_ID = "13869142529",   -- MAPA do FNaF 2 / Freddy
    HIGHLIGHT = true,  -- contorno vermelho no Freddy (ajuda a achar no escuro; ponha false pra tirar)
    SINGLE = true,     -- o asset inteiro é UM animatrônico
    JUMP_ID    = "8765657361",                -- JUMPSCARE: modelo + script (usa a tela/som/modelo de dentro dele)
    WALK_ANIM  = "rbxassetid://135552757941237",  -- animação do Freddy ANDANDO/CORRENDO (toca enquanto ele se move, para quando ele para)
    JUMP_FLIP  = false,                            -- se o jumpscare aparecer de costas, troque pra true
    JUMP_IMG   = "rbxassetid://134604574029060",  -- (reserva) imagem se o modelo acima não trouxer nada
    JUMP_SOUND = "rbxassetid://5111163553",       -- som do jumpscare (sempre usado)
    BASE = Vector3.new(-14000, 9000, 0),
    SPEED = 8,         -- velocidade do Freddy (studs/s) - menor = mais lento
    CATCH = 5,         -- distância pra "pegar"
    HOUR_SECONDS = 45, -- segundos reais de cada "hora" da noite (12 AM -> 6 AM = 6 horas)
    HOME = Vector3.new(-14032.9, 9006.7, 68.0),   -- onde o Freddy fica PARADO e CALMO (X, Y, Z do seu console)
    SPAWN_POS  = Vector3.new(-13941.9, 9003.9, -71.9),  -- ONDE VOCÊ NASCE no FNaF 2
    ATTACK_POS = Vector3.new(-13940.2, 9003.9, 3.0),    -- pra onde o Freddy TELEPORTA (depois da câmera) pra pegar/perseguir o alvo
    ERR_ID = "114583276912002",                   -- ERRO da câmera (imagem e/ou som)
    CAM_FIRST = 12,                -- segundos até o Freddy aparecer numa câmera pela 1ª vez
    CAM_MIN = 10, CAM_MAX = 20,    -- intervalo (s) entre uma aparição e outra (diminui conforme a noite avança)
    ERR_TIME = 3,                  -- quanto tempo a câmera fica com ERRO antes dele aparecer nela
    STARE_MIN = 7, STARE_MAX = 14, -- quanto tempo ele fica olhando pra câmera
    CHASE_HOUR = 0,                -- a partir dessa hora ele teleporta pro ATTACK_POS e persegue (0 = sempre; 4 = só de 4 AM em diante; 99 = nunca)
    CHASE_TIME = 20,               -- segundos perseguindo antes de voltar calmo pro lugar dele
    FLASH_ID = "14886536073",                      -- lanterna
    MONITOR_IMG = "194464827", MONITOR_TRANSP = 0.3,   -- adesivo do monitor (0 = opaco, 1 = invisível)
    CAM_MAP_IMG = "130782022950969",               -- mapa das câmeras (CAM 01, CAM 02...)
    SND_CAM_UP = "rbxassetid://6575973725",        -- som de abrir o monitor (FNAF Camera Up)
    SND_STATIC = "rbxassetid://98298255550047",    -- estática das câmeras (FNAF 2 Camera Static)
    MIN_ANIMS = 1,     -- se o modelo vier com 1 só, quantas cópias criar (suba pra 3-4 se quiser mais)
}

function FNAF2.loadAsset(id)
    local m
    local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. id) end)
    if ok and objs and objs[1] then
        m = Instance.new("Model")
        for _, o in ipairs(objs) do o.Parent = m end
    end
    if not m then
        local ok2, a = pcall(function() return game:GetService("InsertService"):LoadAsset(tonumber(id)) end)
        if ok2 and a then m = a end
    end
    return m
end

function FNAF2.clear(silent)
    FNAF2.token += 1
    local S = FNAF2.S
    FNAF2.S = nil
    if S and S.hbConn then pcall(function() S.hbConn:Disconnect() end) end
    if S and S.charConn then pcall(function() S.charConn:Disconnect() end) end
    if S then pcall(FNAF2.cleanupHUD, S) end
    if S and S.sound then pcall(function() S.sound:Destroy() end) end
    if S and S.jumpHandle then pcall(function() S.jumpHandle:Destroy() end) end
    if S and S.folder then pcall(function() S.folder:Destroy() end) end
    pcall(function()
        local g = LocalPlayer.PlayerGui:FindFirstChild("FNAF2Jump")
        if g then g:Destroy() end
    end)
    if FNAF2.saved then
        for k, v in pairs(FNAF2.saved) do pcall(function() Lighting[k] = v end) end
        FNAF2.saved = nil
    end
    if S and not silent then notify("FNAF 2", "Você saiu do FNAF 2.") end
    return true
end

-- ponto livre (6 studs de altura) e com teto acima = chão de DENTRO do prédio
function FNAF2.isIndoor(pos, rp)
    if workspace:Raycast(pos + Vector3.new(0, 0.5, 0), Vector3.new(0, 6, 0), rp) then return false end
    return workspace:Raycast(pos + Vector3.new(0, 6.5, 0), Vector3.new(0, 40, 0), rp) ~= nil
end

-- todos os chãos internos numa coluna (x, z), de cima pra baixo
function FNAF2.floors(x, z, topY, len, rp)
    local out = {}
    local y = topY + 50
    local bottom = topY - len
    for _ = 1, 14 do
        local res = workspace:Raycast(Vector3.new(x, y, z), Vector3.new(0, -(y - bottom), 0), rp)
        if not res then break end
        local p = res.Position
        if res.Normal.Y >= 0.7 and FNAF2.isIndoor(p, rp) then table.insert(out, p) end
        y = p.Y - 0.5
    end
    return out
end

-- acha onde você nasce no mapa (dentro do prédio)
function FNAF2.findSpawn(model)
    local bcf, bs = model:GetBoundingBox()
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Include
    rp.FilterDescendantsInstances = { model }
    local topY = bcf.Position.Y + bs.Y / 2
    local len = bs.Y + 200

    -- 1) SpawnLocation do mapa, se estiver dentro
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("SpawnLocation") then
            local p = d.Position + Vector3.new(0, d.Size.Y / 2, 0)
            if FNAF2.isIndoor(p, rp) then return CFrame.new(p + Vector3.new(0, 4, 0)) end
        end
    end

    -- 2) varre o mapa e pega o chão interno mais baixo perto do centro
    local step = math.max(8, math.min(bs.X, bs.Z) / 10)
    local nx = math.min(12, math.floor(bs.X / 2 / step))
    local nz = math.min(12, math.floor(bs.Z / 2 / step))
    local bottomY = bcf.Position.Y - bs.Y / 2
    local best, bestScore
    for ix = -nx, nx do
        for iz = -nz, nz do
            local x, z = bcf.Position.X + ix * step, bcf.Position.Z + iz * step
            for _, p in ipairs(FNAF2.floors(x, z, topY, len, rp)) do
                local score = Vector3.new(ix * step, 0, iz * step).Magnitude + (p.Y - bottomY) * 2
                if not bestScore or score < bestScore then best, bestScore = p, score end
            end
        end
        if ix % 4 == 0 then task.wait() end
    end
    if best then return CFrame.new(best + Vector3.new(0, 4, 0)) end

    -- 3) último recurso: chão no centro
    local res = workspace:Raycast(Vector3.new(bcf.Position.X, topY + 50, bcf.Position.Z), Vector3.new(0, -len, 0), rp)
    if res then return CFrame.new(res.Position + Vector3.new(0, 5, 0)) end
    return CFrame.new(bcf.Position + Vector3.new(0, bs.Y / 2 + 10, 0))
end

-- separa o asset dos animatrônicos em uma lista de modelos (1 por animatrônico)
function FNAF2.splitAnims(container)
    if FNAF2.SINGLE then
        local k = container:GetChildren()
        if #k == 1 and k[1]:IsA("Model") then return { k[1] } end
        return { container }
    end
    local function partCount(inst)
        local n = 0
        for _, d in ipairs(inst:GetDescendants()) do if d:IsA("BasePart") then n += 1 end end
        return n
    end
    local root = container
    local kids = container:GetChildren()
    if #kids == 1 and kids[1]:IsA("Model") then root = kids[1] end

    local list = {}
    for _, c in ipairs(root:GetChildren()) do
        if c:IsA("Model") and partCount(c) > 0 then table.insert(list, c) end
    end
    if #list >= 2 then return list end         -- o asset já tem vários animatrônicos
    if partCount(root) > 0 then                 -- senão o asset inteiro é UM animatrônico
        if root == container then
            local m = Instance.new("Model")
            for _, c in ipairs(container:GetChildren()) do c.Parent = m end
            return { m }
        end
        return { root }
    end
    return {}
end

-- ===== JUMPSCARE = modelo + script (asset FNAF2.JUMP_ID) =====
-- Lê o modelo e separa o que interessa: telas (ScreenGui), sons, modelos 3D e ids dentro dos scripts.
-- Os SCRIPTS do modelo NÃO rodam (o original sorteia 1/50 a cada 3s); só o visual/som é usado,
-- e ele dispara EXATAMENTE quando o Freddy te pega.
function FNAF2.scanJump(root)
    local J = { guis = {}, sounds = {}, models = {}, imgs = {}, sndIds = {}, scripts = 0 }
    if not root then return J end
    for _, d in ipairs(root:GetDescendants()) do
        if d:IsA("ScreenGui") then
            table.insert(J.guis, d)
        elseif d:IsA("Sound") then
            table.insert(J.sounds, d)
        elseif d:IsA("ImageLabel") and not d:FindFirstAncestorWhichIsA("ScreenGui") then
            if d.Image ~= "" then table.insert(J.imgs, d.Image) end
        elseif d:IsA("LuaSourceContainer") then
            J.scripts += 1
            -- tenta ler o código pra achar imagem/som usados no jumpscare (depende do executor)
            local okS, src = pcall(function() return (decompile and decompile(d)) or d.Source end)
            if okS and type(src) == "string" then
                for line in src:gmatch("[^\r\n]+") do
                    local id = line:match("rbxassetid://(%d+)")
                    if id then
                        local low = line:lower()
                        if low:find("sound") then
                            table.insert(J.sndIds, "rbxassetid://" .. id)
                        elseif low:find("image") or low:find("texture") then
                            table.insert(J.imgs, "rbxassetid://" .. id)
                        end
                    end
                end
            end
        end
    end
    for _, d in ipairs(root:GetDescendants()) do
        if d:IsA("Model") and not d:FindFirstAncestorWhichIsA("ScreenGui") and d:FindFirstChildWhichIsA("BasePart", true) then
            local nested = false
            for _, m in ipairs(J.models) do
                if d:IsDescendantOf(m) then nested = true break end
            end
            if not nested then table.insert(J.models, d) end
        end
    end
    if #J.models == 0 and #J.guis == 0 and root:FindFirstChildWhichIsA("BasePart", true) then J.models = { root } end
    print(string.format("[FNAF2 Jumpscare] telas=%d sons=%d modelos3D=%d imagens=%d scripts=%d",
        #J.guis, #J.sounds, #J.models, #J.imgs, J.scripts))
    for i, d in ipairs(root:GetDescendants()) do
        if i > 60 then break end
        print("   " .. d.ClassName .. "  " .. d.Name)
    end
    return J
end

-- mostra o jumpscare pra VOCÊ. Devolve um objeto com :Destroy()
function FNAF2.showJump(S)
    local J = S.jump
    local pg = LocalPlayer:WaitForChild("PlayerGui")
    local old = pg:FindFirstChild("Screamer")
    if old then old:Destroy() end
    local cleanups = {}
    local handle = { Destroy = function() for _, f in ipairs(cleanups) do pcall(f) end end }
    local function addClean(inst) table.insert(cleanups, function() inst:Destroy() end) end
    local function stripScripts(inst)
        for _, d in ipairs(inst:GetDescendants()) do
            if d:IsA("LuaSourceContainer") then pcall(function() d:Destroy() end) end
        end
    end
    local function playSoundId(id)
        local sn = Instance.new("Sound")
        sn.SoundId, sn.Volume = id, 10
        sn.Parent = game:GetService("SoundService")
        sn:Play()
        addClean(sn)
    end
    local function playLooseSound()
        playSoundId(FNAF2.JUMP_SOUND)   -- som novo, sempre
    end
    local function shakeGui(root)
        task.spawn(function()
            local items = {}
            for _, c in ipairs(root:GetChildren()) do
                if c:IsA("GuiObject") and c.Name ~= "F1L_Black" then table.insert(items, { c, c.Position }) end
            end
            local st = tick()
            while tick() - st < 2.5 and root.Parent do
                for _, it in ipairs(items) do
                    local p = it[2]
                    pcall(function()
                        it[1].Position = UDim2.new(p.X.Scale, p.X.Offset + math.random(-20, 20), p.Y.Scale, p.Y.Offset + math.random(-20, 20))
                    end)
                end
                task.wait(0.04)
            end
        end)
    end

    -- A) o modelo trouxe uma TELA (ScreenGui): usa ela
    local function routeGui()
        local g = J.guis[1]:Clone()
        stripScripts(g)
        g.Name, g.IgnoreGuiInset, g.ResetOnSpawn, g.DisplayOrder, g.Enabled = "Screamer", true, false, 1000, true
        for _, d in ipairs(g:GetDescendants()) do
            if d:IsA("GuiObject") then
                d.Visible = true
                if (d:IsA("ImageLabel") or d:IsA("ImageButton")) and d.ImageTransparency >= 0.99 then d.ImageTransparency = 0 end
            elseif d:IsA("Sound") then
                d.Looped, d.Volume = false, math.max(d.Volume, 5)
            end
        end
        local bgf = Instance.new("Frame")
        bgf.Name, bgf.Size, bgf.BackgroundColor3, bgf.BorderSizePixel, bgf.ZIndex = "F1L_Black", UDim2.new(1, 0, 1, 0), Color3.new(0, 0, 0), 0, 0
        bgf.Parent = g
        g.Parent = pg
        addClean(g)
        for _, d in ipairs(g:GetDescendants()) do
            if d:IsA("Sound") then pcall(function() d:Destroy() end) end
        end
        playLooseSound()
        shakeGui(g)
        return true
    end

    -- B) o modelo trouxe um MODELO 3D: fundo PRETO + o modelo bem de perto, pulando pra cima da tela
    local function route3D()
        local m = J.models[1]:Clone()
        stripScripts(m)
        for _, d in ipairs(m:GetDescendants()) do
            if d:IsA("BasePart") then d.Anchored, d.CanCollide, d.CanTouch = true, false, false end
        end
        local bcf, sz = m:GetBoundingBox()
        m.WorldPivot = bcf
        local ng = Instance.new("ScreenGui")
        ng.Name, ng.IgnoreGuiInset, ng.ResetOnSpawn, ng.DisplayOrder = "Screamer", true, false, 1000
        local bg = Instance.new("Frame", ng)
        bg.Size, bg.BackgroundColor3, bg.BorderSizePixel = UDim2.new(1, 0, 1, 0), Color3.new(0, 0, 0), 0
        local vp = Instance.new("ViewportFrame", bg)
        vp.Size, vp.BackgroundTransparency = UDim2.new(1, 0, 1, 0), 1
        vp.Ambient, vp.LightColor = Color3.fromRGB(210, 210, 210), Color3.fromRGB(255, 255, 255)
        m.Parent = vp
        local cam = Instance.new("Camera")
        cam.FieldOfView = 70
        cam.Parent = vp
        vp.CurrentCamera = cam
        -- foco: a cabeça (se tiver), senão o modelo inteiro
        local focus, h = bcf.Position, math.max(sz.Y, 0.5)
        local head = m:FindFirstChild("Head", true)
        if head and head:IsA("BasePart") then
            focus, h = head.Position, math.max(head.Size.X, head.Size.Y) * 1.6
        end
        local look = bcf.LookVector * (FNAF2.JUMP_FLIP and -1 or 1)
        local nearD = (h / 2) / math.tan(math.rad(35)) * 0.85   -- MUITO perto: enche a tela
        ng.Parent = pg
        addClean(ng)
        local t0 = tick()
        local conn = RunService.RenderStepped:Connect(function()
            local k = math.min((tick() - t0) / 0.18, 1)         -- avanço rápido pra cima da tela
            local dist = nearD * (2.6 - 1.6 * k)
            local pos = focus + look * dist
            cam.CFrame = CFrame.lookAt(pos, focus) * CFrame.new(math.random(-10, 10) / 60, math.random(-10, 10) / 60, 0)
        end)
        table.insert(cleanups, function() conn:Disconnect() end)
        playLooseSound()
        return true
    end

    -- C/D) imagem em tela cheia (achada nos scripts do modelo; senão a imagem de reserva)
    local function routeImage()
        local img = (J and J.imgs[1]) or FNAF2.JUMP_IMG
        local ng = Instance.new("ScreenGui", pg)
        ng.Name, ng.IgnoreGuiInset, ng.ResetOnSpawn, ng.DisplayOrder = "Screamer", true, false, 1000
        local bg = Instance.new("Frame", ng)
        bg.Size, bg.BackgroundColor3, bg.BorderSizePixel = UDim2.new(1, 0, 1, 0), Color3.new(0, 0, 0), 0
        local im = Instance.new("ImageLabel", bg)
        im.AnchorPoint, im.Size, im.BackgroundTransparency = Vector2.new(0.5, 0.5), UDim2.new(1.12, 0, 1.12, 0), 1
        im.Position = UDim2.new(0.5, 0, 0.5, 0)
        im.Image, im.ScaleType = resolveImage(img), Enum.ScaleType.Crop
        addClean(ng)
        playLooseSound()
        task.spawn(function()
            local st = tick()
            while tick() - st < 2.5 do
                if not im.Parent then break end
                im.Position = UDim2.new(0.5, math.random(-25, 25), 0.5, math.random(-25, 25))
                im.Rotation = math.random(-3, 3)
                task.wait(0.04)
            end
        end)
        return true
    end

    local routes = {}
    if J and #J.guis > 0 then table.insert(routes, routeGui) end
    if J and #J.models > 0 then table.insert(routes, route3D) end
    table.insert(routes, routeImage)
    for _, r in ipairs(routes) do
        local ok, res = pcall(r)
        if ok and res then return handle end
        handle:Destroy()   -- deu erro nessa opção: limpa e tenta a próxima
        cleanups = {}
        handle.Destroy = function() for _, f in ipairs(cleanups) do pcall(f) end end
    end
    return handle
end

-- Freddy pegou alguém: jumpscare (modelo + script do asset FNAF2.JUMP_ID) e, se foi VOCÊ, você morre
function FNAF2.catch(S, a, t, myToken, spawnCF)
    if S.catching then return end
    S.catching = true
    task.spawn(function()
        local m = a.model
        pcall(function()
            local pos = m:GetPivot().Position
            local tp = t.hrp.Position
            m:PivotTo(CFrame.lookAt(pos, Vector3.new(tp.X, pos.Y, tp.Z)))   -- Freddy vira pra quem ele pegou
        end)

        local ng
        if t.me then
            pcall(FNAF2.closeMonitor, S)                  -- fecha o monitor pra aparecer o jumpscare
            pcall(function() t.hrp.Anchored = true end)   -- você fica parado durante o jumpscare
            local okj, h = pcall(FNAF2.showJump, S)
            if okj then
                ng = h
                S.jumpHandle = h
            else
                warn("[FNAF2] jumpscare: " .. tostring(h))
            end
        elseif S.sound then
            pcall(function() S.sound.TimePosition = 0 S.sound:Play() end)   -- som aqui na sua tela
            -- >>> o JUMPSCARE aparece na tela do ALVO: manda o comando pra ele pela rede
            if IS_ADMIN and t.name then pcall(sendNetCmd, ";FNAF2_SCARE " .. string.lower(t.name)) end
        end

        task.wait(2.8)
        if ng then pcall(function() ng:Destroy() end) end
        if FNAF2.token ~= myToken then return end
        if t.me then
            pcall(function()
                t.hrp.Anchored = false
                local chr = LocalPlayer.Character
                local hum = chr and chr:FindFirstChildOfClass("Humanoid")
                if hum then hum.Health = 0 end
            end)
        end
        pcall(function() m:PivotTo(CFrame.new(a.home)) end)
        S.chasing = false
        S.catching = false
        -- (depois do ataque ele volta pro lugar dele e o "diretor" decide a próxima aparição)
    end)
end

-- roda na tela do ALVO quando o Freddy (do admin) pega ele: mostra o jumpscare (modelo) na tela dele
function FNAF2.scareMe()
    local S = FNAF2.S
    if not S or S.catching then return end
    S.catching = true
    pcall(FNAF2.closeMonitor, S)
    local myToken = FNAF2.token
    task.spawn(function()
        local chr = LocalPlayer.Character
        local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
        if hrp then pcall(function() hrp.Anchored = true end) end
        local okj, h = pcall(FNAF2.showJump, S)
        if okj then S.jumpHandle = h end
        task.wait(2.8)
        if okj and h then pcall(function() h:Destroy() end) end
        if hrp then pcall(function() hrp.Anchored = false end) end
        if FNAF2.token == myToken then S.catching = false end
    end)
end

-- ===== animação de andar =====
-- 1) usa a animação do asset (Animator.LoadAnimation, Looped + Priority Movement): toca ao andar, para ao parar
-- 2) se o ID da animação não carregar (bloqueado pra sua conta), balança braços/pernas por código
function FNAF2.limbs(a, on, now)
    if not a.limbList then
        a.limbList = {}
        local idx = 0
        for _, d in ipairs(a.model:GetDescendants()) do
            if d:IsA("Motor6D") and d.Part0 and d.Part1 then
                local n = (d.Name .. " " .. d.Part1.Name):lower()
                local kind
                if n:find("leg") or n:find("thigh") or n:find("hip") then
                    kind = "leg"
                elseif n:find("arm") or n:find("shoulder") then
                    kind = "arm"
                end
                if kind then
                    idx += 1
                    local side = n:find("left") and 1 or (n:find("right") and -1 or ((idx % 2 == 0) and 1 or -1))
                    table.insert(a.limbList, { m = d, kind = kind, side = side })
                end
            end
        end
    end
    for _, l in ipairs(a.limbList) do
        pcall(function()
            if on then
                local amp = (l.kind == "leg") and 0.7 or 0.5
                local sgn = (l.kind == "leg") and l.side or -l.side
                l.m.Transform = CFrame.Angles(math.sin(now * 8) * amp * sgn, 0, 0)
            else
                l.m.Transform = CFrame.new()
            end
        end)
    end
end

function FNAF2.setWalk(a, on, now, ratio)
    if not a then return end
    local w = a.walk
    if w and not a.walkFailed then
        if on and not w.IsPlaying then
            pcall(function() w:Play() end)
        elseif not on and w.IsPlaying then
            pcall(function() w:Stop() end)
        end
        if on and ratio then pcall(function() w:AdjustSpeed(math.clamp(ratio, 0.8, 1.8)) end) end   -- anda/corre mais rápido conforme a hora
        return
    end
    FNAF2.limbs(a, on, now or tick())
end

-- ===== helpers de UI/som =====
function FNAF2.mk(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end

function FNAF2.snd(id, vol, life)
    local sn = Instance.new("Sound")
    sn.SoundId, sn.Volume = id, vol or 5
    sn.Parent = game:GetService("SoundService")
    sn:Play()
    game:GetService("Debris"):AddItem(sn, life or 6)
    return sn
end

-- ===== câmeras nos CANTOS do mapa (+ uma na sala onde você nasce) =====
function FNAF2.buildCams(S, map, spawnCF)
    local bcf, bs = map:GetBoundingBox()
    local c = bcf.Position
    local floorY = spawnCF.Position.Y - 4
    local cams = {}
    for _, sg in ipairs({ Vector3.new(-1, 0, -1), Vector3.new(1, 0, -1), Vector3.new(1, 0, 1), Vector3.new(-1, 0, 1) }) do
        local cx, cz = c.X + sg.X * bs.X / 2, c.Z + sg.Z * bs.Z / 2
        local found
        for f = 0.06, 0.5, 0.05 do
            local x, z = cx + (c.X - cx) * f, cz + (c.Z - cz) * f
            for _, fp in ipairs(FNAF2.floors(x, z, S.topY, S.rayLen, S.rp)) do
                if math.abs(fp.Y - floorY) < 12 then
                    local h = 10
                    local hit = workspace:Raycast(fp + Vector3.new(0, 1, 0), Vector3.new(0, h, 0), S.rp)
                    if hit then h = math.max(hit.Distance - 1.5, 4) end   -- câmera de teto: nunca dentro do teto
                    found = Vector3.new(x, fp.Y + h, z)
                    break
                end
            end
            if found then break end
        end
        if found then
            table.insert(cams, { cf = CFrame.lookAt(found, Vector3.new(c.X, found.Y - 4, c.Z)) })
        end
    end
    local sp = spawnCF.Position + Vector3.new(0, 6, 0)
    table.insert(cams, { cf = CFrame.lookAt(sp, sp + Vector3.new(0, -2, 30)) })
    return cams
end

function FNAF2.switchCam(S, i)
    if not S.cams or not S.cams[i] then return end
    S.curCam = i
    if S.camLabel then S.camLabel.Text = string.format("CAM %02d", i) end
    for k, b in pairs(S.camBtns or {}) do
        b.BackgroundColor3 = (k == i) and Color3.fromRGB(30, 140, 50) or Color3.fromRGB(30, 30, 30)
    end
    -- estática ao trocar de câmera
    local token = (S.staticT or 0) + 1
    S.staticT = token
    FNAF2.snd(FNAF2.SND_STATIC, 4, 1.2)
    task.spawn(function()
        local t0 = tick()
        while tick() - t0 < 0.7 and S.staticT == token and S.static and S.static.Parent do
            S.static.BackgroundTransparency = 0.15 + math.random() * 0.5
            task.wait(0.05)
        end
        if S.static and S.static.Parent and S.staticT == token then S.static.BackgroundTransparency = 1 end
    end)
end

function FNAF2.openMonitor(S)
    if not S or S.monitorOpen or S.catching then return end
    if not S.cams or #S.cams == 0 then
        notify("FNAF 2", "Esse mapa não tem câmeras.")
        return
    end
    S.monitorOpen = true
    FNAF2.snd(FNAF2.SND_CAM_UP, 5, 4)
    local chr = LocalPlayer.Character
    local hum = chr and chr:FindFirstChildOfClass("Humanoid")
    if hum then
        S.saveWS = hum.WalkSpeed
        hum.WalkSpeed = 0     -- você fica parado vendo as câmeras
    end
    if S.monitorGui then S.monitorGui.Enabled = true end
    if S.camBtn then S.camBtn.Text = "FECHAR" end
    FNAF2.switchCam(S, S.curCam or 1)
    S.camConn = RunService.RenderStepped:Connect(function()
        local c = S.cams[S.curCam or 1]
        if not c then return end
        local cam = workspace.CurrentCamera
        cam.CameraType = Enum.CameraType.Scriptable
        cam.CFrame = c.cf * CFrame.Angles(0, math.sin(tick() * 0.5) * 0.3, 0)   -- câmera varrendo devagar, igual ao FNaF
        if S.errFrame then
            local e = (S.errCam ~= nil and S.errCam == (S.curCam or 1))   -- a câmera que vai receber o Freddy mostra ERRO
            S.errFrame.Visible = e
            if e then S.errFrame.BackgroundTransparency = math.random() * 0.25 end
        end
    end)
end

function FNAF2.closeMonitor(S)
    if not S or not S.monitorOpen then return end
    S.monitorOpen = false
    if S.camConn then pcall(function() S.camConn:Disconnect() end) S.camConn = nil end
    if S.monitorGui then S.monitorGui.Enabled = false end
    if S.camBtn then S.camBtn.Text = "CÂMERA" end
    local cam = workspace.CurrentCamera
    local chr = LocalPlayer.Character
    local hum = chr and chr:FindFirstChildOfClass("Humanoid")
    cam.CameraType = Enum.CameraType.Custom
    if hum then
        cam.CameraSubject = hum
        if S.saveWS then hum.WalkSpeed = S.saveWS end
    end
end

-- ===== lanterna =====
function FNAF2.toggleFlash(S)
    S.flashOn = not S.flashOn
    if S.flashBtn then
        S.flashBtn.Text = S.flashOn and "LANTERNA ON" or "LANTERNA"
        S.flashBtn.BackgroundColor3 = S.flashOn and Color3.fromRGB(150, 130, 20) or Color3.fromRGB(25, 25, 25)
    end
    if S.flashOn then
        if not S.flashLight then
            local p = Instance.new("Part")
            p.Name, p.Anchored, p.CanCollide, p.CanQuery, p.Transparency = "F1LFlash", true, false, false, 1
            p.Size = Vector3.new(0.5, 0.5, 0.5)
            p.Parent = S.folder
            local sl = Instance.new("SpotLight")
            sl.Range, sl.Angle, sl.Brightness, sl.Face = 75, 70, 8, Enum.NormalId.Front
            sl.Parent = p
            S.flashPart, S.flashLight = p, sl
            S.flashConn = RunService.RenderStepped:Connect(function()
                local cam = workspace.CurrentCamera
                if S.flashPart then S.flashPart.CFrame = cam.CFrame end
                if S.flashLight then S.flashLight.Enabled = S.flashOn and not S.monitorOpen end
            end)
        end
        -- se o asset da lanterna trouxe uma Tool, equipa também
        if S.flashTool and not S.flashEquipped then
            pcall(function()
                local t = S.flashTool:Clone()
                for _, d in ipairs(t:GetDescendants()) do
                    if d:IsA("LuaSourceContainer") then d:Destroy() elseif d:IsA("Light") then d.Enabled = true end
                end
                t.Parent = LocalPlayer.Backpack
                local chr = LocalPlayer.Character
                local hum = chr and chr:FindFirstChildOfClass("Humanoid")
                if hum then hum:EquipTool(t) end
                S.flashEquipped = t
            end)
        end
    else
        if S.flashEquipped then
            pcall(function() S.flashEquipped:Destroy() end)
            S.flashEquipped = nil
        end
    end
end

-- ===== HUD: relógio (canto de baixo), CÂMERA, LANTERNA e o MONITOR =====
function FNAF2.buildHUD(S)
    local mk = FNAF2.mk
    local pg = LocalPlayer:WaitForChild("PlayerGui")
    for _, n in ipairs({ "FNAF2HUD", "FNAF2Monitor" }) do
        local o = pg:FindFirstChild(n)
        if o then o:Destroy() end
    end
    local WHITE = Color3.new(1, 1, 1)

    -- monitor (só aparece quando você abre a câmera)
    local mon = mk("ScreenGui", { Name = "FNAF2Monitor", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 950, Enabled = false }, pg)
    local sticker = mk("ImageLabel", { Name = "Sticker", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        ImageTransparency = FNAF2.MONITOR_TRANSP, ScaleType = Enum.ScaleType.Stretch, ZIndex = 1 }, mon)
    local static = mk("Frame", { Name = "Static", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(190, 190, 190),
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2 }, mon)
    local errFrame = mk("Frame", { Name = "Err", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0),
        BorderSizePixel = 0, ZIndex = 3, Visible = false }, mon)
    local errImg = mk("ImageLabel", { Size = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.42, 0), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 4,
        Image = "rbxassetid://" .. FNAF2.ERR_ID }, errFrame)
    S.errFrame = errFrame
    mk("TextLabel", { Name = "ErrTxt", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.72, 0),
        Size = UDim2.new(0.8, 0, 0, 44), BackgroundTransparency = 1, Font = Enum.Font.Arcade, TextSize = 34,
        TextColor3 = Color3.fromRGB(255, 60, 60), Text = "ERRO DE CÂMERA", ZIndex = 5 }, errFrame)
    local camLabel = mk("TextLabel", { Name = "CamLabel", Position = UDim2.new(0, 18, 0, 14), Size = UDim2.new(0, 200, 0, 34),
        BackgroundTransparency = 1, Font = Enum.Font.Arcade, TextSize = 28, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Left,
        TextStrokeTransparency = 0.4, Text = "CAM 01", ZIndex = 5 }, mon)
    mk("TextLabel", { Name = "Rec", Position = UDim2.new(0, 18, 0, 46), Size = UDim2.new(0, 120, 0, 24), BackgroundTransparency = 1,
        Font = Enum.Font.Arcade, TextSize = 20, TextColor3 = Color3.fromRGB(255, 50, 50), TextXAlignment = Enum.TextXAlignment.Left,
        Text = "● REC", ZIndex = 5 }, mon)
    local closeB = mk("TextButton", { Name = "Close", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 14),
        Size = UDim2.new(0, 110, 0, 40), BackgroundColor3 = Color3.fromRGB(20, 20, 20), BackgroundTransparency = 0.2,
        Font = Enum.Font.Arcade, TextSize = 20, TextColor3 = WHITE, Text = "FECHAR", ZIndex = 8 }, mon)
    closeB.Activated:Connect(function() FNAF2.closeMonitor(S) end)

    -- mapa das câmeras: quadradinhos CAM 01, CAM 02, CAM 03... do lado do monitor
    local panel = mk("Frame", { Name = "Panel", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -12, 1, -78),
        Size = UDim2.new(0, 210, 0, 190), BackgroundColor3 = Color3.fromRGB(10, 10, 10), BackgroundTransparency = 0.35,
        BorderSizePixel = 0, ZIndex = 6 }, mon)
    local mapImg = mk("ImageLabel", { Name = "Map", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        ImageTransparency = 0.25, ScaleType = Enum.ScaleType.Fit, ZIndex = 6 }, panel)
    S.camBtns = {}
    for i = 1, #S.cams do
        local col, row = (i - 1) % 2, math.floor((i - 1) / 2)
        local b = mk("TextButton", { Name = "Cam" .. i, Size = UDim2.new(0.44, 0, 0.27, 0),
            Position = UDim2.new(0.04 + col * 0.5, 0, 0.05 + row * 0.31, 0), BackgroundColor3 = Color3.fromRGB(30, 30, 30),
            BackgroundTransparency = 0.2, BorderSizePixel = 2, BorderColor3 = WHITE, Font = Enum.Font.Arcade, TextSize = 16,
            TextColor3 = WHITE, Text = string.format("CAM %02d", i), ZIndex = 8 }, panel)
        b.Activated:Connect(function() FNAF2.switchCam(S, i) end)
        S.camBtns[i] = b
    end

    -- HUD fixo (fica por cima do monitor)
    local hud = mk("ScreenGui", { Name = "FNAF2HUD", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 960 }, pg)
    S.clock = mk("TextLabel", { Name = "Clock", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -14, 1, -14),
        Size = UDim2.new(0, 150, 0, 46), BackgroundTransparency = 1, Font = Enum.Font.Arcade, TextSize = 38, TextColor3 = WHITE,
        TextStrokeTransparency = 0.3, TextXAlignment = Enum.TextXAlignment.Right, Text = "12 AM" }, hud)
    local bar = mk("Frame", { Name = "Bar", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -14),
        Size = UDim2.new(0, 270, 0, 52), BackgroundTransparency = 1 }, hud)
    mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12),
        HorizontalAlignment = Enum.HorizontalAlignment.Center }, bar)
    local camBtn = mk("TextButton", { Name = "CamBtn", Size = UDim2.new(0, 128, 0, 52), BackgroundColor3 = Color3.fromRGB(25, 25, 25),
        BackgroundTransparency = 0.25, Font = Enum.Font.Arcade, TextSize = 20, TextColor3 = WHITE, Text = "CÂMERA" }, bar)
    mk("UIStroke", { Color = WHITE, Thickness = 2 }, camBtn)
    local flashBtn = mk("TextButton", { Name = "FlashBtn", Size = UDim2.new(0, 128, 0, 52), BackgroundColor3 = Color3.fromRGB(25, 25, 25),
        BackgroundTransparency = 0.25, Font = Enum.Font.Arcade, TextSize = 18, TextColor3 = WHITE, Text = "LANTERNA" }, bar)
    mk("UIStroke", { Color = WHITE, Thickness = 2 }, flashBtn)
    camBtn.Activated:Connect(function()
        if S.monitorOpen then FNAF2.closeMonitor(S) else FNAF2.openMonitor(S) end
    end)
    flashBtn.Activated:Connect(function() FNAF2.toggleFlash(S) end)

    S.hud, S.monitorGui, S.camBtn, S.flashBtn, S.camLabel, S.static = hud, mon, camBtn, flashBtn, camLabel, static

    -- imagens (adesivo do monitor, mapa das câmeras) e lanterna carregam em segundo plano
    task.spawn(function()
        local ok1, img1 = pcall(resolveImage, FNAF2.MONITOR_IMG)
        if ok1 and sticker.Parent then sticker.Image = img1 end
        local ok2, img2 = pcall(resolveImage, FNAF2.CAM_MAP_IMG)
        if ok2 and mapImg.Parent then mapImg.Image = img2 end
        local ok3, img3 = pcall(resolveImage, FNAF2.ERR_ID)
        if ok3 and errImg.Parent then errImg.Image = img3 end
        local box = FNAF2.loadAsset(FNAF2.FLASH_ID)
        if box and S.hud then
            S.flashTool = box:FindFirstChildWhichIsA("Tool", true)
        end
    end)
end

-- ===== relógio: 12 AM -> 6 AM. Nas primeiras horas eles ficam parados; às 6 AM ficam parados de novo =====
function FNAF2.runClock(S, myToken)
    S.hour = 0
    task.spawn(function()
        while FNAF2.token == myToken and FNAF2.S == S and S.hour < 6 do
            if S.clock then S.clock.Text = (S.hour == 0 and "12" or tostring(S.hour)) .. " AM" end
            task.wait(FNAF2.HOUR_SECONDS)
            S.hour += 1
        end
        if FNAF2.token ~= myToken or FNAF2.S ~= S then return end
        S.frozen, S.chasing = true, false   -- 6 AM: ficam PARADOS, imóveis
        if S.clock then S.clock.Text = "6 AM" end
        notify("FNAF 2", "6 AM! Você sobreviveu. Os animatrônicos pararam.")
        if S.hud then
            local big = FNAF2.mk("TextLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.4, 0),
                Size = UDim2.new(0, 400, 0, 90), BackgroundTransparency = 1, Font = Enum.Font.Arcade, TextSize = 64,
                TextColor3 = Color3.new(1, 1, 1), TextStrokeTransparency = 0.2, Text = "6 AM" }, S.hud)
            game:GetService("Debris"):AddItem(big, 5)
        end
    end)
end

-- a câmera sorteada dá ERRO (imagem + som do ERR_ID) antes do Freddy aparecer nela
function FNAF2.camError(S, ci, myToken)
    S.errCam = ci
    FNAF2.snd("rbxassetid://" .. FNAF2.ERR_ID, 4, 4)   -- se o ID for um som, toca; se for imagem, só aparece na tela
    local t0, on = tick(), false
    while tick() - t0 < FNAF2.ERR_TIME do
        if FNAF2.token ~= myToken or FNAF2.S ~= S then return end
        on = not on
        local b = S.camBtns and S.camBtns[ci]
        if b then b.BackgroundColor3 = on and Color3.fromRGB(170, 20, 20) or Color3.fromRGB(30, 30, 30) end   -- botão da CAM pisca vermelho
        task.wait(0.3)
    end
    local b = S.camBtns and S.camBtns[ci]
    if b then b.BackgroundColor3 = (S.curCam == ci) and Color3.fromRGB(30, 140, 50) or Color3.fromRGB(30, 30, 30) end
end

-- teleporta o animatrônico pra frente da câmera ci (com chão e sem parede no meio), virado pra câmera
function FNAF2.stareAt(S, a, ci)
    local c = S.cams and S.cams[ci]
    if not c or not a.model or not a.model.Parent then return false end
    local cpos = c.cf.Position
    local fwd = Vector3.new(c.cf.LookVector.X, 0, c.cf.LookVector.Z)
    if fwd.Magnitude < 0.1 then fwd = Vector3.new(0, 0, -1) end
    fwd = fwd.Unit
    local wallRp = RaycastParams.new()
    wallRp.FilterType = Enum.RaycastFilterType.Include
    wallRp.FilterDescendantsInstances = { S.map }
    wallRp.RespectCanCollide = true
    local spot
    for _, dist in ipairs({ 24, 18, 12, 8 }) do
        local px, pz = cpos.X + fwd.X * dist, cpos.Z + fwd.Z * dist
        local g = workspace:Raycast(Vector3.new(px, cpos.Y, pz), Vector3.new(0, -60, 0), S.rp)
        if g and cpos.Y - g.Position.Y < 16 then
            local eye = Vector3.new(px, g.Position.Y + 4, pz)
            if not workspace:Raycast(cpos, eye - cpos, wallRp) then   -- sem parede entre a câmera e ele
                spot = Vector3.new(px, g.Position.Y + a.hOff, pz)
                break
            end
        end
    end
    if not spot then return false end
    a.model:PivotTo(CFrame.lookAt(spot, Vector3.new(cpos.X, spot.Y, cpos.Z)))   -- olhando pra câmera
    return true
end

-- teleporta o animatrônico pro corredor de ataque (FNAF2.ATTACK_POS), virado pra onde você nasce
function FNAF2.teleportAttack(S, a, i)
    local ap = FNAF2.ATTACK_POS
    local x, z = ap.X + (i - 1) * 6, ap.Z
    local g = workspace:Raycast(Vector3.new(x, ap.Y + 8, z), Vector3.new(0, -40, 0), S.rp)
    local y = (g and g.Position.Y or (ap.Y - 3)) + a.hOff
    pcall(function()
        a.model:PivotTo(CFrame.lookAt(Vector3.new(x, y, z), Vector3.new(S.spawnCF.X, y, S.spawnCF.Z)))
    end)
end

-- Freddy fica CALMO no lugar dele. De tempos em tempos: câmera aleatória dá erro -> ele aparece nela e fica olhando.
-- Depois da câmera ele teleporta pro ATTACK_POS e persegue o alvo (a partir da hora CHASE_HOUR).
function FNAF2.runDirector(S, myToken)
    task.spawn(function()
        local function alive() return FNAF2.token == myToken and FNAF2.S == S and not S.frozen end
        local function wait2(t)
            local t0 = tick()
            while tick() - t0 < t do
                if not alive() then return false end
                task.wait(0.25)
            end
            return alive()
        end
        if not wait2(FNAF2.CAM_FIRST) then return end
        while alive() do
            local hour = S.hour or 0
            local n = S.cams and #S.cams or 0
            if n > 0 and S.anims[1] and not S.catching then
                local ci = math.random(1, n)
                FNAF2.camError(S, ci, myToken)                  -- 1) a câmera dá ERRO
                if not alive() then S.errCam = nil return end
                for _, a in ipairs(S.anims) do FNAF2.stareAt(S, a, ci) end   -- 2) ele teleporta e fica olhando
                S.errCam = nil
                if not wait2(math.random(FNAF2.STARE_MIN, FNAF2.STARE_MAX)) then return end
                if hour >= FNAF2.CHASE_HOUR and not S.catching then          -- 3) teleporta pro corredor e vai atrás do alvo
                    for i, a in ipairs(S.anims) do FNAF2.teleportAttack(S, a, i) end
                    S.chasing = true
                    local t0 = tick()
                    while alive() and S.chasing and tick() - t0 < FNAF2.CHASE_TIME do task.wait(0.25) end
                    S.chasing = false
                end
                for _, a in ipairs(S.anims) do                                 -- 4) volta calmo pro lugar dele
                    pcall(function()
                        a.model:PivotTo(CFrame.lookAt(a.home, Vector3.new(S.spawnCF.X, a.home.Y, S.spawnCF.Z)))
                    end)
                end
            end
            local gap = math.random(FNAF2.CAM_MIN, FNAF2.CAM_MAX) * math.max(0.4, 1 - 0.1 * hour)
            if not wait2(gap) then return end
        end
    end)
end

function FNAF2.cleanupHUD(S)
    pcall(FNAF2.closeMonitor, S)
    for _, k in ipairs({ "camConn", "flashConn" }) do
        if S[k] then pcall(function() S[k]:Disconnect() end) S[k] = nil end
    end
    if S.flashEquipped then pcall(function() S.flashEquipped:Destroy() end) S.flashEquipped = nil end
    for _, k in ipairs({ "hud", "monitorGui" }) do
        if S[k] then pcall(function() S[k]:Destroy() end) S[k] = nil end
    end
    S.flashOn = false
end

function FNAF2.spawn(partnerName)
    notify("FNAF 2", "Carregando o mapa do FNAF 2...")
    FNAF2.clear(true)
    local myToken = FNAF2.token
    local S = { anims = {}, chasing = false, lastCatch = 0 }
    FNAF2.S = S
    local folder = Instance.new("Folder")
    folder.Name = "FNAF2_World"
    folder.Parent = workspace
    S.folder = folder

    local jsnd = Instance.new("Sound")
    jsnd.Name, jsnd.SoundId, jsnd.Volume = "FNAF2JumpSound", FNAF2.JUMP_SOUND, 10
    jsnd.Parent = game:GetService("SoundService")
    S.sound = jsnd
    task.spawn(function() pcall(function() game:GetService("ContentProvider"):PreloadAsync({ jsnd }) end) end)
    -- jumpscare (modelo + script): carrega e analisa em segundo plano
    task.spawn(function()
        local okj, J = pcall(function() return FNAF2.scanJump(FNAF2.loadAsset(FNAF2.JUMP_ID)) end)
        if okj and J and FNAF2.token == myToken then
            S.jump = J
            notify("FNAF 2", string.format("Jumpscare carregado: %d tela(s), %d som(ns), %d modelo(s) 3D.", #J.guis, #J.sounds, #J.models))
        elseif not okj then
            warn("[FNAF2] jumpscare: " .. tostring(J))
        end
    end)

    -- ===== mapa =====
    local model = FNAF2.loadAsset(FNAF2.MAP_ID)
    if FNAF2.token ~= myToken then return end
    if not model then
        notify("FNAF 2", "Não consegui carregar o mapa (ID " .. FNAF2.MAP_ID .. ").")
        pcall(function() folder:Destroy() end)
        FNAF2.S = nil
        return
    end
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("BasePart") then
            d.Anchored = true
        elseif d:IsA("LuaSourceContainer") then
            pcall(function() d:Destroy() end)
        end
    end
    local bcf, bs = model:GetBoundingBox()
    model.WorldPivot = bcf
    model:PivotTo(CFrame.new(FNAF2.BASE.X, FNAF2.BASE.Y + bs.Y / 2, FNAF2.BASE.Z))
    model.Parent = folder
    S.map = model
    -- você nasce SEMPRE em FNAF2.SPAWN_POS (virado pro corredor); se o mapa não tiver chão ali, usa o spawn automático
    local rp0 = RaycastParams.new()
    rp0.FilterType = Enum.RaycastFilterType.Include
    rp0.FilterDescendantsInstances = { model }
    local sres = workspace:Raycast(FNAF2.SPAWN_POS + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0), rp0)
    local spawnCF
    if sres then
        local sp0 = Vector3.new(FNAF2.SPAWN_POS.X, sres.Position.Y + 4, FNAF2.SPAWN_POS.Z)
        spawnCF = CFrame.lookAt(sp0, sp0 + Vector3.new(0, 0, 30))
    else
        spawnCF = FNAF2.findSpawn(model)
    end
    S.spawnCF = spawnCF

    -- ===== animatrônicos =====
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Include
    rp.FilterDescendantsInstances = { model }
    S.rp = rp
    local mbcf, mbs = model:GetBoundingBox()
    S.topY = mbcf.Position.Y + mbs.Y / 2
    S.rayLen = mbs.Y + 200

    local animContainer = FNAF2.loadAsset(FNAF2.ANIM_ID)
    local list = animContainer and FNAF2.splitAnims(animContainer) or {}
    if #list == 0 then
        notify("FNAF 2", "Não consegui carregar os animatrônicos (ID " .. FNAF2.ANIM_ID .. "). O mapa vai abrir sem eles.")
    else
        local n = #list
        while #list < FNAF2.MIN_ANIMS do
            local c = list[(#list % n) + 1]:Clone()
            table.insert(list, c)
        end
        for i, a in ipairs(list) do
            -- acha a peça-raiz do rig (Motor6D): só ela fica travada, o resto solto pra animação mexer
            local part1s, root = {}, nil
            for _, d in ipairs(a:GetDescendants()) do
                if d:IsA("Motor6D") and d.Part1 then part1s[d.Part1] = true end
            end
            for _, d in ipairs(a:GetDescendants()) do
                if d:IsA("Motor6D") and d.Part0 and not part1s[d.Part0] then root = d.Part0 break end
            end
            for _, d in ipairs(a:GetDescendants()) do
                if d:IsA("BasePart") then
                    d.Anchored = (root == nil) or (d == root)
                    d.CanCollide = false
                elseif d:IsA("LuaSourceContainer") then
                    pcall(function() d:Destroy() end)
                end
            end
            a.Parent = folder
            -- peças fora do rig ficam travadas (senão caem no vazio e o Freddy "some")
            if root then
                local conn = { [root] = true }
                for _, cp in ipairs(root:GetConnectedParts(true)) do conn[cp] = true end
                for _, d in ipairs(a:GetDescendants()) do
                    if d:IsA("BasePart") and not conn[d] then d.Anchored = true end
                end
            end
            pcall(function()
                local hum0 = a:FindFirstChildWhichIsA("Humanoid", true)
                if hum0 then
                    hum0.BreakJointsOnDeath = false
                    hum0.RequiresNeck = false
                    hum0.MaxHealth = 1e9
                    hum0.Health = 1e9
                    hum0.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                end
            end)
            -- normaliza o tamanho (se vier minúsculo ou gigante)
            pcall(function()
                local _, sz0 = a:GetBoundingBox()
                if sz0.Y < 3 or sz0.Y > 14 then a:ScaleTo(a:GetScale() * 7 / math.max(sz0.Y, 0.05)) end
            end)
            local animator
            pcall(function()
                local hum = a:FindFirstChildWhichIsA("Humanoid", true)
                local holder = hum or a:FindFirstChildWhichIsA("AnimationController", true)
                if not holder then
                    holder = Instance.new("AnimationController")
                    holder.Parent = a
                end
                animator = holder:FindFirstChildOfClass("Animator")
                if not animator then
                    animator = Instance.new("Animator")
                    animator.Parent = holder
                end
            end)
            -- animação de andar: carregada no Animator do Freddy (Looped + Priority Movement)
            local walk
            pcall(function()
                local an = Instance.new("Animation")
                an.AnimationId = FNAF2.WALK_ANIM
                local ok1, tr = pcall(function() return animator:LoadAnimation(an) end)
                if ok1 and tr then
                    walk = tr
                else
                    local hum = a:FindFirstChildWhichIsA("Humanoid", true)
                    if hum then pcall(function() walk = hum:LoadAnimation(an) end) end
                end
                if walk then
                    walk.Looped = true
                    walk.Priority = Enum.AnimationPriority.Movement
                end
            end)
            local acf, asz = a:GetBoundingBox()
            if root then a.PrimaryPart = root end
            if not a.PrimaryPart then a.PrimaryPart = a:FindFirstChildWhichIsA("BasePart", true) end
            pcall(function()
                local nParts = 0
                for _, d in ipairs(a:GetDescendants()) do if d:IsA("BasePart") then nParts += 1 end end
                notify("FNAF 2", string.format("Freddy carregado: %d peças, altura %.1f", nParts, asz.Y))
                if a.PrimaryPart then
                    local pl = Instance.new("PointLight")
                    pl.Range, pl.Brightness, pl.Color = 18, 2, Color3.fromRGB(255, 230, 200)
                    pl.Parent = a.PrimaryPart
                end
                if FNAF2.HIGHLIGHT then
                    local hl = Instance.new("Highlight")
                    hl.FillTransparency, hl.OutlineTransparency = 1, 0.2
                    hl.OutlineColor = Color3.fromRGB(255, 60, 60)
                    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    hl.Parent = a
                end
            end)
            local hOff = a:GetPivot().Position.Y - (acf.Position.Y - asz.Y / 2)   -- distância do pivô até o pé

            -- posição FIXA e calma do Freddy (FNAF2.HOME). Mais de um animatrônico: lado a lado
            local hx, hz = FNAF2.HOME.X + (i - 1) * 6, FNAF2.HOME.Z
            local gres = workspace:Raycast(Vector3.new(hx, FNAF2.HOME.Y + 8, hz), Vector3.new(0, -40, 0), rp)
            local placed = Vector3.new(hx, (gres and gres.Position.Y or (FNAF2.HOME.Y - 3)) + hOff, hz)
            a:PivotTo(CFrame.lookAt(placed, Vector3.new(spawnCF.X, placed.Y, spawnCF.Z)))
            a.Parent = folder
            local entry = { model = a, hOff = hOff, home = placed, animator = animator, walk = walk, height = asz.Y,
                radius = math.max(2.5, math.min(asz.X, asz.Z) * 0.35) }
            table.insert(S.anims, entry)
            task.spawn(function()
                local t0 = tick()
                while walk and walk.Length == 0 and tick() - t0 < 4 do task.wait(0.1) end
                if not walk or walk.Length == 0 then
                    entry.walkFailed = true
                    if not S.walkWarned then
                        S.walkWarned = true
                        notify("FNAF 2", "A animação de andar não carregou (ID bloqueado?). Usando animação por código.")
                    end
                end
            end)
        end
    end

    -- ===== ambiente escuro =====
    FNAF2.saved = {}
    for _, k in ipairs({ "ClockTime", "Brightness", "Ambient", "OutdoorAmbient" }) do
        pcall(function() FNAF2.saved[k] = Lighting[k] end)
    end
    pcall(function()
        Lighting.ClockTime = 0
        Lighting.Brightness = 0.6
        Lighting.Ambient = Color3.fromRGB(65, 65, 75)
        Lighting.OutdoorAmbient = Color3.fromRGB(65, 65, 75)
    end)

    -- ===== tela preta -> teleporta (você + alvo) -> clareia =====
    pcall(WORLD.fade, true, 0.8)
    if FNAF2.token ~= myToken then pcall(WORLD.fade, false, 0.3) return end
    local chr = LocalPlayer.Character
    local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.Anchored = true
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = spawnCF
        task.wait(0.3)
        hrp.Anchored = false
    end
    if partnerName and partnerName ~= "" then
        local partner = Players:FindFirstChild(partnerName)
        if partner and partner.Character and partner.Character:FindFirstChild("HumanoidRootPart") then
            partner.Character.HumanoidRootPart.CFrame = spawnCF + Vector3.new(4, 0, 4)
        end
    end
    task.wait(0.6)
    pcall(WORLD.fade, false, 1)

    -- ===== HUD + câmeras nos cantos + relógio =====
    S.cams = FNAF2.buildCams(S, model, spawnCF)
    FNAF2.buildHUD(S)
    FNAF2.runClock(S, myToken)
    FNAF2.runDirector(S, myToken)

    -- ===== perseguição com PATHFINDING: contorna paredes, não atravessa =====
    local PathfindingService = game:GetService("PathfindingService")
    local wallRp = RaycastParams.new()
    wallRp.FilterType = Enum.RaycastFilterType.Include
    wallRp.FilterDescendantsInstances = { model }
    wallRp.RespectCanCollide = true
    S.hbConn = RunService.Heartbeat:Connect(function(dt)
        if FNAF2.token ~= myToken then return end
        local now = tick()
        if not S.chasing or S.catching then
            for _, a in ipairs(S.anims) do FNAF2.setWalk(a, false, now) end   -- parado = animação para
            return
        end
        local targets = {}
        local myChar = LocalPlayer.Character
        local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
        if myHrp then table.insert(targets, { hrp = myHrp, me = true }) end
        if partnerName and partnerName ~= "" then
            local p = Players:FindFirstChild(partnerName)
            local ph = p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
            if ph and p ~= LocalPlayer then table.insert(targets, { hrp = ph, me = false, name = partnerName }) end
        end
        if #targets == 0 then return end
        local spd = FNAF2.SPEED * (1 + 0.12 * math.max(0, (S.hour or 0) - FNAF2.CHASE_HOUR))   -- fica mais rápido a cada hora

        for _, a in ipairs(S.anims) do
            local m = a.model
            if m and m.Parent then
                local pos = m:GetPivot().Position
                local best, bestD
                for _, t in ipairs(targets) do
                    local d = (Vector3.new(t.hrp.Position.X, 0, t.hrp.Position.Z) - Vector3.new(pos.X, 0, pos.Z)).Magnitude
                    if not bestD or d < bestD then best, bestD = t, d end
                end
                if best then
                    if bestD <= FNAF2.CATCH then
                        -- pegou VOCÊ ou o ALVO -> jumpscare (se foi você, você morre)
                        FNAF2.setWalk(a, false, now)
                        FNAF2.catch(S, a, best, myToken, spawnCF)
                        break
                    else
                        -- caminho até o alvo (recalcula a cada ~1s)
                        local tpos = best.hrp.Position
                        if not a.busy and now >= (a.nextPath or 0) then
                            a.busy = true
                            local foot = pos - Vector3.new(0, a.hOff, 0)
                            local goal = tpos - Vector3.new(0, 3, 0)
                            task.spawn(function()
                                pcall(function()
                                    local path = PathfindingService:CreatePath({
                                        AgentRadius = a.radius, AgentHeight = math.max(a.height, 5), AgentCanJump = false,
                                    })
                                    path:ComputeAsync(foot, goal)
                                    if path.Status == Enum.PathStatus.Success then
                                        a.wps, a.wi = path:GetWaypoints(), 2
                                    else
                                        a.wps = nil
                                    end
                                end)
                                a.busy = false
                                a.nextPath = tick() + 1
                            end)
                        end
                        local goalPos, hasPath = tpos, false
                        if a.wps and a.wps[a.wi] then
                            goalPos, hasPath = a.wps[a.wi].Position, true
                            if (Vector3.new(goalPos.X, 0, goalPos.Z) - Vector3.new(pos.X, 0, pos.Z)).Magnitude < 3 then a.wi += 1 end
                        end
                        local dvec = Vector3.new(goalPos.X - pos.X, 0, goalPos.Z - pos.Z)
                        local moved = false
                        if dvec.Magnitude > 0.1 then
                            local dir = dvec.Unit
                            -- sem caminho: só anda reto se NÃO houver parede na frente
                            local blocked = false
                            if not hasPath then
                                local chest = pos + Vector3.new(0, math.max(a.height * 0.4, 2), 0)
                                blocked = workspace:Raycast(chest, dir * (a.radius + 3), wallRp) ~= nil
                            end
                            if not blocked then
                                local np = pos + dir * math.min(spd * dt, dvec.Magnitude)
                                -- acompanha o chão (escadas/rampas)
                                local res = workspace:Raycast(Vector3.new(np.X, np.Y + 2, np.Z), Vector3.new(0, -40, 0), S.rp)
                                local y = res and (res.Position.Y + a.hOff) or np.Y
                                local newPos = Vector3.new(np.X, y, np.Z)
                                m:PivotTo(CFrame.lookAt(newPos, Vector3.new(goalPos.X, y, goalPos.Z)))
                                moved = true
                            else
                                a.nextPath = 0   -- bateu na parede: pede caminho novo já
                            end
                        end
                        FNAF2.setWalk(a, moved, now, spd / FNAF2.SPEED)
                    end
                end
            end
        end
    end)

    -- se morrer e renascer, volta pro mapa
    S.charConn = LocalPlayer.CharacterAdded:Connect(function(c)
        local h = c:WaitForChild("HumanoidRootPart", 10)
        if h and FNAF2.token == myToken then
            task.wait(0.5)
            h.AssemblyLinearVelocity = Vector3.zero
            h.CFrame = spawnCF
        end
    end)
    notify("FNAF 2", "Pronto! Você está no FNAF 2. O Freddy está calmo no lugar dele; olhe as câmeras.")
    return true
end

-- ================== MUNDOS: ENTRAR JUNTO / SAIR COM TELA PRETA E VOLTAR ONDE ESTAVA ==================
-- Comandos (minúsculo): ;backrooms nome | ;poolrooms nome | ;level188 nome | ;salabranca nome
--                       ;ilhadoblox nome | ;brainrot nome     (você entra junto, sem digitar seu nome)
-- Sair: ;unbackrooms [nome] ... (sem nome = todos). A tela fica preta e o personagem volta pro ponto de antes.
WORLD = { returnCF = nil, busy = false, stamp = {} }

WORLD.CMD = {
    backrooms = "BACKROOMS", poolrooms = "POOLROOMS", level188 = "LEVEL188",
    salabranca = "SALABRANCA", ilhablox = "ILHABLOX", ilhadoblox = "ILHABLOX", brainrot = "BRAINROT",
    meepcity4 = "MEEPCITY", meepcity = "MEEPCITY",
    fnaf2 = "FNAF2", fnaf = "FNAF2",
}
WORLD.NAME = {
    BACKROOMS = "backrooms", POOLROOMS = "poolrooms", LEVEL188 = "level188",
    SALABRANCA = "salabranca", ILHABLOX = "ilhadoblox", BRAINROT = "brainrot", MEEPCITY = "meepcity4",
    FNAF2 = "fnaf2",
}
WORLD.ALIAS = {}
for cmdName, w in pairs(WORLD.CMD) do
    WORLD.ALIAS[cmdName] = { w = w, kind = "spawn" }
    WORLD.ALIAS["un" .. cmdName] = { w = w, kind = "clear" }
end

WORLD.CLEARERS = {
    BACKROOMS  = function() if workspace:FindFirstChild("Backrooms_Level0") then clearBackrooms() end end,
    POOLROOMS  = function() POOL.clear(true) end,
    LEVEL188   = function() LEVEL188.clear(true) end,
    SALABRANCA = function() SALABRANCA.clear(true) end,
    ILHABLOX   = function() ILHABLOX.clear(true) end,
    BRAINROT   = function() BRAIN.clear(true) end,
    MEEPCITY   = function() MEEP.clear(true) end,
    FNAF2      = function() FNAF2.clear(true) end,
}

-- escreve uma linha só pra você no chat
function WORLD.localChat(text)
    pcall(function()
        local tc = TextChatService:FindFirstChild("TextChannels")
        local ch = tc and tc:FindFirstChild("RBXGeneral")
        if ch and TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            ch:DisplaySystemMessage(text)
        else
            StarterGui:SetCore("ChatMakeSystemMessage", { Text = text })
        end
    end)
end

function WORLD.active()
    return POOL.S ~= nil or LEVEL188.S ~= nil or SALABRANCA.S ~= nil or ILHABLOX.S ~= nil
        or BRAIN.S ~= nil or MEEP.S ~= nil or FNAF2.S ~= nil or workspace:FindFirstChild("Backrooms_Level0") ~= nil
end

-- guarda o ponto de onde você estava (só na PRIMEIRA entrada; trocar de mundo mantém o ponto original)
function WORLD.remember()
    if WORLD.returnCF and WORLD.active() then return end
    local chr = LocalPlayer.Character
    local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
    if hrp then WORLD.returnCF = hrp.CFrame end
end

function WORLD.fade(toBlack, t)
    local TweenService = game:GetService("TweenService")
    local pg = LocalPlayer:WaitForChild("PlayerGui")
    local gui = pg:FindFirstChild("WorldExitFade")
    if not gui then
        gui = Instance.new("ScreenGui")
        gui.Name, gui.IgnoreGuiInset, gui.ResetOnSpawn, gui.DisplayOrder = "WorldExitFade", true, false, 1000
        local f = Instance.new("Frame")
        f.Name, f.Size, f.BackgroundColor3, f.BackgroundTransparency, f.BorderSizePixel = "F", UDim2.fromScale(1, 1), Color3.new(0, 0, 0), 1, 0
        f.Parent = gui
        gui.Parent = pg
    end
    local f = gui:FindFirstChild("F")
    local tw = TweenService:Create(f, TweenInfo.new(t or 0.7, Enum.EasingStyle.Quad), { BackgroundTransparency = toBlack and 0 or 1 })
    tw:Play()
    tw.Completed:Wait()
    if not toBlack then gui:Destroy() end
end

-- SAIR: tela preta -> limpa o mundo -> volta pro ponto de antes -> tela clareia
function WORLD.exit(w)
    if WORLD.busy then return end
    if not WORLD.returnCF and not WORLD.active() then
        -- nada pra sair: só garante que o mundo está limpo, sem fade
        if w and WORLD.CLEARERS[w] then pcall(WORLD.CLEARERS[w]) end
        return
    end
    WORLD.busy = true
    local ok, err = pcall(function()
        WORLD.fade(true, 0.6)
        if w and WORLD.CLEARERS[w] then
            pcall(WORLD.CLEARERS[w])
        else
            for _, fn in pairs(WORLD.CLEARERS) do pcall(fn) end
        end
        task.wait(0.3)
        local cf = WORLD.returnCF
        if not WORLD.active() then WORLD.returnCF = nil end
        local chr = LocalPlayer.Character
        local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
        if hrp and cf then
            hrp.Anchored = true
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.CFrame = cf + Vector3.new(0, 3, 0)
            task.wait(0.3)
            hrp.Anchored = false
        end
        task.wait(0.3)
        WORLD.fade(false, 0.8)
    end)
    if not ok then
        warn("[Mundo] " .. tostring(err))
        pcall(function()
            local g = LocalPlayer.PlayerGui:FindFirstChild("WorldExitFade")
            if g then g:Destroy() end
        end)
    end
    WORLD.busy = false
end

function WORLD.enter(w, partner)
    pcall(WORLD.remember)
    task.spawn(function()
        local ok, err = pcall(function()
            if w == "BACKROOMS" then
                pcall(POOL.clear, true)
                spawnBackrooms(partner)
            elseif w == "POOLROOMS" then POOL.spawn(partner)
            elseif w == "LEVEL188" then LEVEL188.spawn(partner)
            elseif w == "SALABRANCA" then SALABRANCA.spawn(partner)
            elseif w == "ILHABLOX" then ILHABLOX.spawn(partner)
            elseif w == "BRAINROT" then roubeUmBrainrot("ON")
            elseif w == "MEEPCITY" then MEEP.spawn(partner)
            elseif w == "FNAF2" then FNAF2.spawn(partner)
            end
        end)
        if not ok then warn("[Mundo] " .. tostring(err)) end
    end)
end

-- texto (nome minúsculo, começo do nome ou apelido Fantasma1lhub_xxxx) -> nome real de quem está no servidor
function WORLD.resolve(str)
    str = string.lower(str or "")
    if str == "" then return nil end
    for real, al in pairs(FantasmaTag.aliases) do
        if string.lower(al) == str and Players:FindFirstChild(real) then return real end
    end
    local pref
    for _, p in ipairs(Players:GetPlayers()) do
        local n, d = string.lower(p.Name), string.lower(p.DisplayName)
        if n == str or d == str then return p.Name end
        if not pref and (string.sub(n, 1, #str) == str or string.sub(d, 1, #str) == str) then pref = p.Name end
    end
    return pref
end

-- roda em TODO cliente quando chega o comando (kind = "spawn" | "clear")
function WORLD.handle(w, kind, senderName, targetStr)
    targetStr = string.lower(targetStr or "")
    if kind == "clear" and targetStr == "" then targetStr = "all" end
    local iAmSender = (senderName == LocalPlayer.Name)
    local isAll = (targetStr == "all" or targetStr == "todos")
    local meTarget = targetStr ~= "" and (targetStr == string.lower(LocalPlayer.Name) or targetStr == string.lower(LocalPlayer.DisplayName))
    if iAmSender then WORLD.stamp[w .. kind] = os.clock() end

    if kind == "clear" then
        if iAmSender or isAll or meTarget then WORLD.exit(w) end
        return
    end
    if iAmSender then
        -- você entra JUNTO com o alvo (sem precisar digitar seu nome)
        local partner
        if not isAll and not meTarget and targetStr ~= "" then partner = WORLD.resolve(targetStr) end
        WORLD.enter(w, partner)
    elseif isAll or meTarget then
        WORLD.enter(w, senderName)
    end
end

-- chamado pelos botões do painel (manda ;comando nome no chat; se o chat falhar, entra mesmo assim)
function WORLD.cast(w, name)
    if not IS_ADMIN or not name or name == "" then return end
    local lname = string.lower(WORLD.resolve(name) or name)
    local t0 = os.clock()
    sendNetCmd(";" .. WORLD.NAME[w] .. " " .. lname)
    task.delay(2, function()
        if (WORLD.stamp[w .. "spawn"] or 0) < t0 then WORLD.handle(w, "spawn", LocalPlayer.Name, lname) end
    end)
end

function WORLD.uncast(w)
    if not IS_ADMIN then return end
    local t0 = os.clock()
    sendNetCmd(";un" .. WORLD.NAME[w] .. " all")
    task.delay(2, function()
        if (WORLD.stamp[w .. "clear"] or 0) < t0 then WORLD.handle(w, "clear", LocalPlayer.Name, "all") end
    end)
end

-- ================== RECEPTOR ==================
function executeActionLocally(action, senderName, extraArg)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if action == "KILL" and hum then hum.Health = 0
    elseif action == "KICK" then
        -- kick SEM motivo (funciona em qualquer um que seja o alvo, inclusive em você mesmo, pra dar pra testar)
        LocalPlayer:Kick("Expulso pelo Fantasma1l Hub.")
    elseif action == "KICKR" then
        -- kick COM motivo (o texto vem em extraArg) - funciona em qualquer um que seja o alvo, inclusive em você mesmo
        local why = (extraArg and extraArg ~= "") and extraArg or "Expulso pelo Fantasma1l Hub."
        LocalPlayer:Kick(why)
    elseif action == "KILLPLUS" then
        -- kill forte: tira ForceField, arremessa pro alto e quebra o corpo
        if senderName ~= LocalPlayer.Name and char and hum then
            for _, c in ipairs(char:GetChildren()) do
                if c:IsA("ForceField") then c:Destroy() end
            end
            if hrp then hrp.AssemblyLinearVelocity = Vector3.new(0, 250, 0) end
            pcall(function() char:BreakJoints() end)
            hum.Health = 0
        end
    elseif action == "FLING" then
        -- arremessa o alvo longe e mata (funciona em qualquer um que seja o alvo, inclusive em quem mandou, pra dar pra testar)
        if hrp and hum then
            task.spawn(function()
                pcall(function()
                    for _, c in ipairs(char:GetChildren()) do
                        if c:IsA("ForceField") then c:Destroy() end
                    end
                    hrp.Anchored = false
                    local dir = Vector3.new(math.random() - 0.5, 0.6, math.random() - 0.5).Unit
                    for _ = 1, 8 do
                        hrp.AssemblyLinearVelocity = dir * 5000
                        hrp.AssemblyAngularVelocity = Vector3.new(0, 9999, 0)
                        task.wait()
                    end
                    hum.Health = 0
                end)
            end)
        end
    elseif action == "FLOAT" then pcall(HUBCFG.setFloat, true)
    elseif action == "UNFLOAT" then pcall(HUBCFG.setFloat, false)
    elseif action == "LOOPKILL" then
        if senderName ~= LocalPlayer.Name then HUBCFG.setLoopKill(true) end
    elseif action == "UNLOOPKILL" then HUBCFG.setLoopKill(false)
    elseif action == "REJOIN" then
        if senderName ~= LocalPlayer.Name then task.spawn(HUBCFG.rejoin) end
    elseif action == "FREEZE" and hrp and hum then hrp.Anchored, hum.WalkSpeed, hum.JumpPower = true, 0, 0
    elseif action == "UNFREEZE" and hrp and hum then hrp.Anchored, hum.WalkSpeed, hum.JumpPower = false, 16, 50
    elseif action == "CRASH" then while true do end
    elseif BROADCAST_ACTIONS[action] then
        runBroadcast(action, senderName, extraArg or LocalPlayer.Name)
    elseif action == "TP_TO_POS" and hrp and senderName then
        local sp = Players:FindFirstChild(senderName)
        if sp and sp.Character and sp.Character:FindFirstChild("HumanoidRootPart") then
            hrp.CFrame = sp.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
        end
    elseif action == "TP_ME" and hrp and senderName then
        local sp = Players:FindFirstChild(senderName)
        if sp and sp.Character and sp.Character:FindFirstChild("HumanoidRootPart") then
            sp.Character.HumanoidRootPart.CFrame = hrp.CFrame * CFrame.new(0, 0, -3)
        end
    elseif action == "VISIBLE" and char then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.Transparency = 0 p.LocalTransparencyModifier = 0 end
        end
    elseif action == "CHAT_AS" and extraArg then sendNetCmd(extraArg)
    elseif action == "COOLKID_EFFECT" then
        task.spawn(function() pcall(executeCoolkidEffect) end)
    elseif action == "COOLKID_OFF" then
        pcall(COOLKIDFX.clear)
    elseif action == "BACKROOMS_SPAWN" then
        pcall(WORLD.remember)
        task.spawn(function() pcall(POOL.clear, true) pcall(function() spawnBackrooms(extraArg) end) end)
    elseif action == "POOLROOMS_SPAWN" then
        pcall(WORLD.remember)
        task.spawn(function() pcall(function() POOL.spawn(extraArg) end) end)
    elseif action == "POOLROOMS_CLEAR" then
        task.spawn(function() WORLD.exit("POOLROOMS") end)
    elseif action == "BACKROOMS_CLEAR" then task.spawn(function() WORLD.exit("BACKROOMS") end)
    elseif action == "LEVEL188_SPAWN" then
        pcall(WORLD.remember)
        task.spawn(function() pcall(function() LEVEL188.spawn(extraArg) end) end)
    elseif action == "LEVEL188_CLEAR" then
        task.spawn(function() WORLD.exit("LEVEL188") end)
    elseif action == "SALABRANCA_SPAWN" then
        pcall(WORLD.remember)
        task.spawn(function() pcall(function() SALABRANCA.spawn(extraArg) end) end)
    elseif action == "SALABRANCA_CLEAR" then
        task.spawn(function() WORLD.exit("SALABRANCA") end)
    elseif action == "ILHABLOX_SPAWN" then
        pcall(WORLD.remember)
        task.spawn(function() pcall(function() ILHABLOX.spawn(extraArg) end) end)
    elseif action == "ILHABLOX_CLEAR" then
        task.spawn(function() WORLD.exit("ILHABLOX") end)
    elseif action == "LIFEFORM_SPAWN" then
        task.spawn(function()
            local folder = workspace:FindFirstChild("Backrooms_Level0")
            if not folder then
                pcall(function() spawnBackrooms(extraArg) end)
                task.wait(3)
                folder = workspace:FindFirstChild("Backrooms_Level0")
            end
            if folder then
                local targetP = Players:FindFirstChild(extraArg or selectedPlayerName) or LocalPlayer
                local chr = targetP.Character
                local hrp2 = chr and chr:FindFirstChild("HumanoidRootPart")
                local pos = hrp2 and (hrp2.Position + Vector3.new(30, 0, 30)) or Vector3.new(30, 203, 30)
                pcall(function() spawnLifeform(pos, folder, targetP.Name) end)
            end
        end)
    elseif action == "LIFEFORM_CLEAR" then
        task.spawn(function() pcall(clearLifeform) end)
    elseif action == "BRAINROT_SPAWN" then
        pcall(WORLD.remember)
        task.spawn(function() pcall(roubeUmBrainrot, "ON") end)
    elseif action == "BRAINROT_CLEAR" then
        task.spawn(function() WORLD.exit("BRAINROT") end)
    elseif action == "FNAF2_SCARE" then
        task.spawn(function() FNAF2.scareMe() end)
    -- >>> FLASH & AURA (REDE) <<<
    elseif FXNET.actions[action] then
        FXNET.run(action, extraArg)
    elseif action == "KAMUI" then
        task.spawn(function()
            local pg = LocalPlayer:WaitForChild("PlayerGui")
            local sg = Instance.new("ScreenGui", pg)
            sg.Name, sg.IgnoreGuiInset, sg.ResetOnSpawn = "KamuiEffect", true, false
            local img = Instance.new("ImageLabel", sg)
            img.Size, img.AnchorPoint, img.Position = UDim2.new(0, 320, 0, 320), Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 0)
            img.BackgroundTransparency, img.Image, img.ScaleType = 1, resolveImage(KAMUI_IMG), Enum.ScaleType.Fit
            local s = Instance.new("Sound", workspace)
            s.SoundId, s.Volume = KAMUI_SND, 6
            s:Play()
            local start = tick()
            local conn
            conn = RunService.RenderStepped:Connect(function()
                if tick() - start < 3.5 then img.Rotation = (tick() - start) * 350
                else conn:Disconnect() end
            end)
            task.wait(3.5)
            if sg then sg:Destroy() end
            if s then s:Destroy() end
            if not kamuiEnabled then toggleKamuiDimensionLocal(true)
            else
                local pf = workspace:FindFirstChild("KamuiDimensionBox") and workspace.KamuiDimensionBox:FindFirstChild("KamuiTargetPlatform")
                if hrp and pf then hrp.CFrame = pf.CFrame + Vector3.new(0, 6, 0) end
            end
        end)
    elseif action == "SUKUNA_DOMAIN" and senderName then
        task.spawn(function() pcall(runSukunaDomain, senderName) end)
    elseif action == "TACO_RAIN" then
        task.spawn(function() pcall(TACOFX.rain) end)
    elseif action == "TACO_OFF" then
        pcall(TACOFX.clear)
    elseif action:find("JUMPSCARE_") then
        local data = JUMPS[action] or JUMPS["JUMPSCARE_1"]
        task.spawn(function()
            local pg = LocalPlayer:WaitForChild("PlayerGui")
            local old = pg:FindFirstChild("Screamer")
            if old then old:Destroy() end
            local ng = Instance.new("ScreenGui", pg)
            ng.Name, ng.IgnoreGuiInset, ng.ResetOnSpawn, ng.DisplayOrder = "Screamer", true, false, 1000
            -- fundo preto cobrindo 100% da tela (garante que não sobra brecha nenhuma mesmo com o tremor)
            local bg = Instance.new("Frame", ng)
            bg.Size, bg.BorderSizePixel = UDim2.new(1, 0, 1, 0), 0
            bg.BackgroundColor3, bg.ZIndex = Color3.new(0, 0, 0), 1
            local im = Instance.new("ImageLabel", ng)
            im.AnchorPoint = Vector2.new(0.5, 0.5)
            im.Position = UDim2.new(0.5, 0, 0.5, 0)
            im.Size = UDim2.new(1.2, 0, 1.2, 0)   -- maior que a tela: o tremor nunca mostra o jogo atrás
            im.BackgroundTransparency, im.ZIndex = 1, 2
            im.Image, im.ScaleType = resolveImage(data.Img), Enum.ScaleType.Crop
            local s = Instance.new("Sound", ng)
            s.SoundId, s.Volume = data.Snd, 10
            s:Play()
            local st = tick()
            while tick() - st < 2.5 do
                if not im.Parent then break end
                im.Position = UDim2.new(0.5, math.random(-25,25), 0.5, math.random(-25,25))
                im.Rotation = math.random(-3,3)
                task.wait(0.04)
            end
            task.wait(0.3)
            ng:Destroy()
        end)
    end
end

-- ================== TLPORTSER (PUXAR USUÁRIO DO HUB DE OUTRO SERVER) ==================
-- Roblox não deixa um servidor falar com outro, então a "ponte" é um arquivo no SEU GitHub:
--   tlportser.json  (mesma pasta do hub2.lua). Todo cliente com o hub lê esse arquivo a cada
--   TLPORTSER_POLL segundos e, se o comando for pra ele, teleporta pro seu servidor.
TLPORTSER_URL         = "https://raw.githubusercontent.com/feijaocomfarinha869-collab/Fantasma1l-hub/refs/heads/main/tlportser.json"
TLPORTSER_REPO        = "feijaocomfarinha869-collab/Fantasma1l-hub"   -- usuario/repositorio
TLPORTSER_BRANCH      = "main"
TLPORTSER_ARQUIVO     = "tlportser.json"
TLPORTSER_TOKEN       = nil   -- NÃO cole o token aqui; salve no arquivo fantasma_tlportser_token.txt (pasta workspace do executor)
TLPORTSER_POLL        = 15    -- segundos entre cada checagem do arquivo
TLPORTSER_VALIDADE    = 600   -- um comando só vale por 10 min (não puxa ninguém com comando velho)
HUB_ACEITAR_TLPORTSER = true  -- false = você não aceita ser puxado por ninguém

function TLPORTSER_MATCH(alvo)
    alvo = string.lower(tostring(alvo or ""))
    if alvo == "" then return false end
    if alvo == "all" or alvo == "todos" then return true end
    local n, dn = string.lower(LocalPlayer.Name), string.lower(LocalPlayer.DisplayName)
    return n == alvo or dn == alvo
end

-- base64 simples (a API do GitHub exige o conteúdo do arquivo em base64)
function TLPORTSER_B64(data)
    local B = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local out = {}
    for i = 1, #data, 3 do
        local a, b, c = string.byte(data, i, i + 2)
        local n = a * 65536 + (b or 0) * 256 + (c or 0)
        local i1, i2, i3, i4 = math.floor(n / 262144) % 64, math.floor(n / 4096) % 64, math.floor(n / 64) % 64, n % 64
        out[#out + 1] = B:sub(i1 + 1, i1 + 1) .. B:sub(i2 + 1, i2 + 1)
            .. (b and B:sub(i3 + 1, i3 + 1) or "=") .. (c and B:sub(i4 + 1, i4 + 1) or "=")
    end
    return table.concat(out)
end

-- grava o tlportser.json no GitHub sozinho (precisa do token + executor com request/http_request)
function TLPORTSER_PUBLICAR(json)
    local req = (syn and syn.request) or http_request or request or (http and http.request)
    if not req then return false, "executor sem request" end
    local token = TLPORTSER_TOKEN
    if (not token or token == "") and readfile then
        local okR, t = pcall(readfile, "fantasma_tlportser_token.txt")
        if okR and type(t) == "string" then token = (t:gsub("%s+", "")) end
    end
    if not token or token == "" then return false, "sem token" end
    local HttpService = game:GetService("HttpService")
    local api = "https://api.github.com/repos/" .. TLPORTSER_REPO .. "/contents/" .. TLPORTSER_ARQUIVO
    local headers = {
        ["Authorization"] = "Bearer " .. token,
        ["Accept"] = "application/vnd.github+json",
        ["User-Agent"] = "FantasmaHub",
        ["Content-Type"] = "application/json",
    }
    local sha
    local okG, resG = pcall(req, { Url = api .. "?ref=" .. TLPORTSER_BRANCH, Method = "GET", Headers = headers })
    if okG and resG and resG.StatusCode == 200 then
        local okJ, j = pcall(function() return HttpService:JSONDecode(resG.Body) end)
        if okJ and type(j) == "table" then sha = j.sha end
    end
    local body = { message = "tlportser", content = TLPORTSER_B64(json), branch = TLPORTSER_BRANCH }
    if sha then body.sha = sha end
    local okP, resP = pcall(req, { Url = api, Method = "PUT", Headers = headers, Body = HttpService:JSONEncode(body) })
    if okP and resP and (resP.StatusCode == 200 or resP.StatusCode == 201) then return true end
    return false, "GitHub respondeu " .. tostring(okP and resP and resP.StatusCode or "erro")
end

-- ADMIN: gera o comando pra puxar `alvo` (nome do jogador ou "ALL") pro servidor onde você está agora
function tlportser(alvo)
    if not IS_ADMIN then return false end
    if type(alvo) ~= "string" or alvo == "" then
        notify("tlportser", "Use: tlportser(\"NomeDoJogador\")  ou  ;tlportser NomeDoJogador")
        return false
    end
    local low = string.lower(alvo)
    if low ~= "all" and low ~= "todos" then
        for _, p in ipairs(Players:GetPlayers()) do
            if string.lower(p.Name) == low or string.lower(p.DisplayName) == low then
                notify("tlportser", p.Name .. " já está no seu servidor.")
                return false
            end
        end
    end
    local json = game:GetService("HttpService"):JSONEncode({
        id = tostring(os.time()) .. "-" .. tostring(math.random(1000, 9999)),
        ts = os.time(),
        alvo = alvo,
        placeId = game.PlaceId,
        jobId = game.JobId,
    })
    notify("tlportser", "Enviando comando pro GitHub...")
    task.spawn(function()
        local ok, why = TLPORTSER_PUBLICAR(json)
        if ok then
            notify("tlportser", "Comando enviado! O alvo é puxado em instantes.")
        else
            local copiou = pcall(function() setclipboard(json) end)
            print("[tlportser] conteúdo do tlportser.json:\n" .. json)
            notify("tlportser", "Envio automático falhou (" .. tostring(why) .. "). "
                .. (copiou and "JSON copiado: cole no GitHub." or "Veja o F9 (console)."))
        end
    end)
    return true
end
_G.tlportser = tlportser
-- ┌──────────────────────────────────────────────────────────────────────────────┐
-- │ tlportser(alvo)  — O QUE ELA FAZ                                              │
-- │  Puxa um usuário do hub que está em OUTRO servidor para o SEU servidor.       │
-- │  1) Você chama tlportser("Nome") (ou digita ;tlportser Nome / ;tlportser all).│
-- │  2) Ela monta um comando com o SEU servidor atual (placeId + jobId) e grava   │
-- │     sozinha o tlportser.json no seu GitHub (precisa do token, ver abaixo).    │
-- │  3) O hub do alvo (em qualquer servidor) lê o arquivo em segundos e teleporta │
-- │     ele pro seu servidor com TeleportToPlaceInstance, sem ele clicar em nada. │
-- │  - alvo = nome ou apelido exato do jogador, ou "ALL" pra puxar todos.         │
-- │  - Só ADMIN usa. Se o alvo já está no seu servidor, avisa.                    │
-- │  - Comando vale 10 min, não repete, e ignora quem já está no mesmo servidor.  │
-- │  - O alvo pode recusar com HUB_ACEITAR_TLPORTSER = false.                     │
-- │  - TOKEN: crie um token fine-grained do GitHub só pro repositório do hub, com │
-- │    permissão "Contents: Read and write", e salve no arquivo                   │
-- │    fantasma_tlportser_token.txt (pasta workspace do executor).                │
-- │  - Sem token ou sem request no executor: copia o JSON pra você colar à mão.   │
-- └──────────────────────────────────────────────────────────────────────────────┘

-- receptor: roda em TODO cliente com o hub
task.spawn(function()
    local HttpService = game:GetService("HttpService")
    local TeleportService = game:GetService("TeleportService")
    local visto = {}
    local primeira = true
    while true do
        task.wait(primeira and 3 or TLPORTSER_POLL)
        primeira = false
        if HUB_ACEITAR_TLPORTSER ~= false then
            local ok, cmd = pcall(function()
                return HttpService:JSONDecode(game:HttpGet(TLPORTSER_URL .. "?t=" .. tostring(os.time())))
            end)
            if ok and type(cmd) == "table" and cmd.id and not visto[cmd.id] then
                visto[cmd.id] = true
                local fresco = tonumber(cmd.ts) and (os.time() - tonumber(cmd.ts)) <= TLPORTSER_VALIDADE
                if fresco and TLPORTSER_MATCH(cmd.alvo) and cmd.jobId and cmd.jobId ~= game.JobId then
                    notify("Hub", "Você está sendo puxado para outro servidor...")
                    task.wait(1.5)
                    local pid = tonumber(cmd.placeId) or game.PlaceId
                    local ok2 = pcall(function()
                        TeleportService:TeleportToPlaceInstance(pid, cmd.jobId, LocalPlayer)
                    end)
                    if not ok2 then notify("Hub", "Não consegui entrar no servidor (cheio ou fechado).") end
                end
            end
        end
    end
end)


-- ================== DENÚNCIA / BAN ==================
-- denúncia vai pro discord, só o dono vê os botões de ban. lista fica no hub_banidos.json (github)
HUBMOD = {
    WEBHOOK   = "https://discord.com/api/webhooks/1576296240507785218/zSKymNes1vSIiZ-k4InUM59sgEhuLYYH0g_bd5vv95zY5xHvwbDRXyns9kQJdRUqfZBX",
    OWNER_DISCORD_ID = "1504979957632204900",   -- recebe a menção (@) no Discord a cada denúncia
    BAN_FILE  = "hub_banidos.json",
    BAN_URL   = "https://raw.githubusercontent.com/feijaocomfarinha869-collab/Fantasma1l-hub/refs/heads/main/hub_banidos.json",
    POLL      = 30,
    KICK_MSG  = "Você foi banido do Fantasma1l Hub e não poderá mais usar o hub.",
    banned    = {},          -- [nome em minúsculo] = true
    bannedIds = {},          -- [UserId] = true
    lastReport = 0,
}

function HUBMOD.isOwnerName(name)
    if not name then return false end
    local l = string.lower(tostring(name))
    for n, d in pairs(WHITELIST) do
        if d.Role == "DONO" and string.lower(n) == l then return true end
    end
    return false
end
HUBMOD.IS_OWNER = HUBMOD.isOwnerName(LocalPlayer.Name)

function HUBMOD.req()
    return (syn and syn.request) or http_request or request or (http and http.request)
end

function HUBMOD.clean(t, max)
    t = tostring(t or ""):gsub("[%c]", " "):gsub("@", "@\u{200B}"):gsub("`", "'")
    if #t > (max or 200) then t = t:sub(1, max or 200) end
    return t
end

function HUBMOD.kickIfBanned()
    if HUBMOD.IS_OWNER then return end
    if HUBMOD.banned[string.lower(LocalPlayer.Name)] or HUBMOD.bannedIds[LocalPlayer.UserId] then
        LocalPlayer:Kick(HUBMOD.KICK_MSG)
    end
end

function HUBMOD.fetch()
    local HttpService = game:GetService("HttpService")
    -- banidos do painel html
    local fbOk = false
    if HUBTRACK and tostring(HUBTRACK.DB_URL or "") ~= "" then
        local fb = tostring(HUBTRACK.DB_URL):gsub("/+$", "")
        local okF, fd = pcall(function()
            return HttpService:JSONDecode(game:HttpGet(fb .. "/banidos.json?t=" .. tostring(os.time())))
        end)
        if okF and type(fd) == "table" then
            fbOk = true
            for k, v in pairs(fd) do
                HUBMOD.banned[string.lower(tostring(type(v) == "table" and v.nome or k))] = true
                if type(v) == "table" and tonumber(v.id) and tonumber(v.id) > 0 then HUBMOD.bannedIds[tonumber(v.id)] = true end
            end
        elseif okF then
            fbOk = true
        end
    end
    local ok, data = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(HUBMOD.BAN_URL .. "?t=" .. tostring(os.time())))
    end)
    if not ok or type(data) ~= "table" then return fbOk end
    for _, n in ipairs(data.names or {}) do HUBMOD.banned[string.lower(tostring(n))] = true end
    for _, i in ipairs(data.ids or {}) do if tonumber(i) then HUBMOD.bannedIds[tonumber(i)] = true end end
    return true
end

-- salva a lista no github (precisa do token)
function HUBMOD.publish()
    local req = HUBMOD.req()
    if not req then return false, "executor sem request" end
    local token = TLPORTSER_TOKEN
    if (not token or token == "") and readfile then
        local okR, t = pcall(readfile, "fantasma_tlportser_token.txt")
        if okR and type(t) == "string" then token = (t:gsub("%s+", "")) end
    end
    if not token or token == "" then return false, "sem token do GitHub" end
    local HttpService = game:GetService("HttpService")
    local names, ids = {}, {}
    for n in pairs(HUBMOD.banned) do names[#names + 1] = n end
    for i in pairs(HUBMOD.bannedIds) do ids[#ids + 1] = i end
    table.sort(names) table.sort(ids)
    local json = HttpService:JSONEncode({ names = names, ids = ids })
    local api = "https://api.github.com/repos/" .. TLPORTSER_REPO .. "/contents/" .. HUBMOD.BAN_FILE
    local headers = {
        ["Authorization"] = "Bearer " .. token,
        ["Accept"] = "application/vnd.github+json",
        ["User-Agent"] = "FantasmaHub",
        ["Content-Type"] = "application/json",
    }
    local sha
    local okG, resG = pcall(req, { Url = api .. "?ref=" .. TLPORTSER_BRANCH, Method = "GET", Headers = headers })
    if okG and resG and resG.StatusCode == 200 then
        local okJ, j = pcall(function() return HttpService:JSONDecode(resG.Body) end)
        if okJ and type(j) == "table" then sha = j.sha end
    end
    local body = { message = "banlist", content = TLPORTSER_B64(json), branch = TLPORTSER_BRANCH }
    if sha then body.sha = sha end
    local okP, resP = pcall(req, { Url = api, Method = "PUT", Headers = headers, Body = HttpService:JSONEncode(body) })
    if okP and resP and (resP.StatusCode == 200 or resP.StatusCode == 201) then return true end
    return false, "GitHub respondeu " .. tostring(okP and resP and resP.StatusCode or "erro")
end

-- bane: kick na hora e salva a lista
function HUBMOD.ban(name)
    if not HUBMOD.IS_OWNER then return end
    name = tostring(name or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" then notify("Ban", "Selecione um jogador.") return end
    local low = string.lower(name)
    if HUBMOD.isOwnerName(name) or low == string.lower(LocalPlayer.Name) then
        notify("Ban", "Não dá pra banir o dono.") return
    end
    HUBMOD.banned[low] = true
    local p = Players:FindFirstChild(name)
    if p then HUBMOD.bannedIds[p.UserId] = true end
    sendNetCmd(";HUBBAN " .. low)
    notify("Ban", name .. " banido do hub. Salvando a lista...")
    task.spawn(function()
        local ok, why = HUBMOD.publish()
        notify("Ban", ok and "Lista de banidos salva no GitHub." or ("Banido só neste momento (" .. tostring(why) .. ")."))
    end)
end

function HUBMOD.unban(name)
    if not HUBMOD.IS_OWNER then return end
    name = tostring(name or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" then notify("Desbanir", "Digite o nome de quem vai ser desbanido.") return end
    local low = string.lower(name)
    HUBMOD.banned[low] = nil
    local p = Players:FindFirstChild(name)
    if p then HUBMOD.bannedIds[p.UserId] = nil end
    sendNetCmd(";HUBUNBAN " .. low)
    notify("Desbanir", name .. " desbanido. Salvando a lista...")
    task.spawn(function()
        local ok, why = HUBMOD.publish()
        notify("Desbanir", ok and "Lista de banidos salva no GitHub." or ("Não consegui salvar (" .. tostring(why) .. ")."))
    end)
end

-- ;HUBBAN / ;HUBUNBAN, só vale se vier do dono
function HUBMOD.onNet(action, senderName, target)
    if not target or not HUBMOD.isOwnerName(senderName) then return end
    local low = string.lower(target)
    if action == "HUBBAN" then
        HUBMOD.banned[low] = true
        HUBMOD.kickIfBanned()
    else
        HUBMOD.banned[low] = nil
    end
end

-- denúncia pro discord
function HUBMOD.report(targetName, reason, extra)
    if os.clock() - HUBMOD.lastReport < 60 then
        notify("Denúncia", "Espere " .. math.ceil(60 - (os.clock() - HUBMOD.lastReport)) .. "s pra enviar outra.") return
    end
    targetName = tostring(targetName or "")
    if targetName == "" then notify("Denúncia", "Selecione o alvo da denúncia.") return end
    local motivo = reason
    if reason == "Outros" then
        extra = tostring(extra or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if extra == "" then notify("Denúncia", "Escreva o motivo no campo 'Outros'.") return end
        motivo = "Outros: " .. extra
    end
    HUBMOD.lastReport = os.clock()
    task.spawn(function()
        local HttpService = game:GetService("HttpService")
        local req = HUBMOD.req()
        if not req then notify("Denúncia", "Seu executor não tem request/http_request.") HUBMOD.lastReport = 0 return end
        local uid
        local tp = Players:FindFirstChild(targetName)
        if tp then uid = tp.UserId else pcall(function() uid = Players:GetUserIdFromNameAsync(targetName) end) end
        local img
        if uid then
            pcall(function()
                local r = HttpService:JSONDecode(game:HttpGet(
                    "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=" .. uid .. "&size=150x150&format=Png"))
                img = r and r.data and r.data[1] and r.data[1].imageUrl
            end)
        end
        local embed = {
            title = "🚨 Nova denúncia",
            color = 15158332,
            fields = {
                { name = "Jogador denunciado", value = "`" .. HUBMOD.clean(targetName, 50) .. "`" .. (uid and (" (ID " .. uid .. ")") or ""), inline = true },
                { name = "Denunciado por", value = "`" .. HUBMOD.clean(LocalPlayer.Name, 50) .. "`", inline = true },
                { name = "Motivo da denúncia", value = HUBMOD.clean(motivo, 300), inline = false },
            },
            footer = { text = "Fantasma1l Hub" },
            timestamp = DateTime.now():ToIsoDate(),
        }
        if img then embed.thumbnail = { url = img } end
        local payload = {
            username = "Denúncias - Fantasma1l Hub",
            content = "<@" .. HUBMOD.OWNER_DISCORD_ID .. ">",
            allowed_mentions = { users = { HUBMOD.OWNER_DISCORD_ID } },
            embeds = { embed },
        }
        if HUBTRACK and tostring(HUBTRACK.DB_URL or "") ~= "" then
            local fb = tostring(HUBTRACK.DB_URL):gsub("/+$", "")
            pcall(req, { Url = fb .. "/denuncias.json", Method = "POST",
                Headers = { ["Content-Type"] = "application/json" },
                Body = HttpService:JSONEncode({
                    alvo = targetName, alvoId = uid or 0, por = LocalPlayer.Name,
                    motivo = HUBMOD.clean(motivo, 300), jogo = game.PlaceId,
                    ts = { [".sv"] = "timestamp" },
                }) })
        end
        local ok, res = pcall(req, {
            Url = HUBMOD.WEBHOOK, Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode(payload),
        })
        local code = ok and res and res.StatusCode
        if code == 200 or code == 204 then
            notify("Denúncia", "Denúncia enviada!")
        else
            HUBMOD.lastReport = 0
            notify("Denúncia", "Falhou ao enviar (" .. tostring(code or "erro") .. ").")
        end
    end)
end

-- confere os banidos de tempos em tempos
task.spawn(function()
    task.wait(2)
    while true do
        if HUBMOD.fetch() then HUBMOD.kickIfBanned() end
        task.wait(HUBMOD.POLL)
    end
end)


-- ================== REGISTRO DE USO ==================
-- manda nick/jogo pro firebase, o painel html lê daí. sem DB_URL fica desligado
HUBTRACK = {
    DB_URL = "https://fantasma1l-hub-default-rtdb.firebaseio.com",
    BEAT   = 60,
}

task.spawn(function()
    local base = tostring(HUBTRACK.DB_URL or ""):gsub("/+$", "")
    if base == "" then return end
    local req = HUBMOD.req()
    if not req then return end
    local HttpService = game:GetService("HttpService")
    local url = base .. "/usuarios/" .. tostring(LocalPlayer.UserId) .. ".json"
    local function send(method, tbl)
        pcall(req, { Url = url, Method = method, Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode(tbl) })
    end
    local gname = "?"
    pcall(function() gname = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name end)
    local data = {
        id = LocalPlayer.UserId, nome = LocalPlayer.Name, display = LocalPlayer.DisplayName,
        cargo = MY_ROLE, jogo = gname, placeId = game.PlaceId,
        execucoes = { [".sv"] = { increment = 1 } },
        visto = { [".sv"] = "timestamp" },
    }
    -- primeira vez só se ainda não tiver
    local okG, resG = pcall(req, { Url = base .. "/usuarios/" .. tostring(LocalPlayer.UserId) .. "/primeira.json", Method = "GET" })
    if okG and resG and tostring(resG.Body):match("^%s*null%s*$") then data.primeira = { [".sv"] = "timestamp" } end
    send("PATCH", data)
    notify("Hub", "O uso do hub é registrado (nick, jogo e horário).")
    while true do
        task.wait(HUBTRACK.BEAT)
        send("PATCH", { visto = { [".sv"] = "timestamp" }, jogo = gname })
    end
end)

-- ================== REDE (PREFIXO ;) ==================
local recentNet = {}
local function isMe(t)
    if not t then return false end
    local l = string.lower(t)
    return l == string.lower(LocalPlayer.Name) or l == string.lower(LocalPlayer.DisplayName)
end

-- controlar o player: eu leio meu teclado e mando pro alvo, o alvo que anda sozinho
CTRLPLAYER = { x = 0, f = 0, conn = nil }

function CTRLPLAYER.aplicar(alvo, dados)
    if string.lower(LocalPlayer.Name) ~= string.lower(alvo or "") then return end
    local x, f, pulo = dados:match("^(%-?%d)_(%-?%d)_(%d)$")
    if not x then return end
    CTRLPLAYER.x, CTRLPLAYER.f = tonumber(x), tonumber(f)
    if pulo == "1" then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Jump = true end
    end
    if CTRLPLAYER.conn then return end
    CTRLPLAYER.conn = RunService.Heartbeat:Connect(function()
        local chr = LocalPlayer.Character
        local hum = chr and chr:FindFirstChildOfClass("Humanoid")
        local root = chr and chr:FindFirstChild("HumanoidRootPart")
        if not hum or not root then return end
        if CTRLPLAYER.x == 0 and CTRLPLAYER.f == 0 then
            hum:Move(Vector3.zero, false)
            return
        end
        local cam = workspace.CurrentCamera
        local olhar = (cam and cam.CFrame.LookVector) or root.CFrame.LookVector
        olhar = Vector3.new(olhar.X, 0, olhar.Z)
        olhar = olhar.Magnitude > 0 and olhar.Unit or Vector3.new(0, 0, -1)
        local lado = Vector3.new(olhar.Z, 0, -olhar.X)
        local dir = olhar * CTRLPLAYER.f + lado * CTRLPLAYER.x
        hum:Move(dir.Magnitude > 0 and dir.Unit or Vector3.zero, false)
    end)
end

-- admin: fica escutando WASD + espaço e repassa pro alvo
CTRLADM = { ativo = false, alvo = nil, conn = nil, ws = nil }

function CTRLADM.ligar(alvo)
    if CTRLADM.ativo then CTRLADM.desligar() end
    CTRLADM.ativo, CTRLADM.alvo = true, alvo
    local UIS = game:GetService("UserInputService")
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then CTRLADM.ws = hum.WalkSpeed hum.WalkSpeed = 0 end   -- trava eu, só o alvo anda
    local enviado = ""
    CTRLADM.conn = RunService.Heartbeat:Connect(function()
        local w = UIS:IsKeyDown(Enum.KeyCode.W)
        local sKey = UIS:IsKeyDown(Enum.KeyCode.S)
        local a = UIS:IsKeyDown(Enum.KeyCode.A)
        local d = UIS:IsKeyDown(Enum.KeyCode.D)
        local pulo = UIS:IsKeyDown(Enum.KeyCode.Space)
        local x = (d and 1 or 0) - (a and 1 or 0)
        local f = (w and 1 or 0) - (sKey and 1 or 0)
        local msg = x .. "_" .. f .. "_" .. (pulo and 1 or 0)
        if msg ~= enviado or pulo then
            enviado = msg
            sendNetCmd(";CTRLPLAYER " .. CTRLADM.alvo .. " " .. msg)
        end
    end)
end

function CTRLADM.desligar()
    CTRLADM.ativo = false
    if CTRLADM.conn then CTRLADM.conn:Disconnect() CTRLADM.conn = nil end
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum and CTRLADM.ws then hum.WalkSpeed = CTRLADM.ws end
    if CTRLADM.alvo then pcall(sendNetCmd, ";CTRLPLAYER " .. CTRLADM.alvo .. " 0_0_0") end
    CTRLADM.alvo = nil
end

function processNetMessage(msg, senderName)
    if not msg then return end
    do
        local now = os.clock()
        local key = tostring(senderName) .. ":" .. msg
        if recentNet[key] and now - recentNet[key] < 1.5 then return end
        recentNet[key] = now
        for k, t in pairs(recentNet) do
            if now - t > 5 then recentNet[k] = nil end
        end
    end
    local body
    if msg:sub(1, 1) == ";" then
        body = msg:sub(2)
    elseif string.lower(msg:sub(1, 5)) == "fhub " then
        body = msg:sub(6)
    else
        return
    end
    local parts = string.split(body, " ")
    if #parts < 1 or parts[1] == "" then return end

    local action = string.upper(parts[1])
    local target = parts[2]
    local extraArg = parts[3] and table.concat(parts, " ", 3) or nil

    if action == "PING" then
        if senderName and senderName ~= LocalPlayer.Name then
            activeScriptUsers[senderName] = true
            FantasmaTag.refreshByName(senderName)
        end
        FantasmaTag.announce()
    elseif action == "PONG" and target then
        -- só vale se quem mandou é mesmo o jogador citado (evita forjar)
        if senderName == target and target ~= LocalPlayer.Name then
            activeScriptUsers[target] = true
            local peer = FantasmaTag.peers[target] or {}
            FantasmaTag.peers[target] = peer
            for _, part in ipairs(parts) do
                local c = part:match("^COL_(%d+)$")
                if c then peer.color = tonumber(c) end
                local t = part:match("^TAG_(%d)$")
                if t then peer.off = (t == "0") end
            end
            FantasmaTag.refreshByName(target)
        end
    end

    -- comandos digitados por mim mesmo (admin)
    if senderName == LocalPlayer.Name and IS_ADMIN then
        if action == "VERIFICAR" or action == "VERIFY" then
            task.spawn(FantasmaTag.verify)
            return
        elseif action == "TAG" then
            local v = string.lower(target or "")
            FantasmaTag.setEnabled(not (v == "off" or v == "0" or v == "desligar"))
            return
        elseif action == "TAGCOR" then
            FantasmaTag.setColor(tonumber(target) or 1)
            return
        elseif action == "TLPORTSER" then
            tlportser(target)
            return
        end
    end

    if action ~= "PING" and action ~= "PONG" then
        if REQUIRE_WHITELIST and senderName ~= LocalPlayer.Name and not WHITELIST[senderName] then return end
    end

    if action == "HUBBAN" or action == "HUBUNBAN" then
        HUBMOD.onNet(action, senderName, target)
        return
    end

    if action == "CTRLPLAYER" and target and extraArg then
        CTRLPLAYER.aplicar(target, extraArg)
        return
    end

    -- >>> COMANDOS CURTOS DOS MUNDOS: ;backrooms nome | ;unbackrooms [nome] | ;poolrooms | ;level188 | ;salabranca | ;ilhadoblox | ;brainrot
    local wa = WORLD.ALIAS[string.lower(parts[1])]
    if wa then
        local targetStr = table.concat(parts, " ", 2)
        targetStr = string.lower((targetStr:gsub("^%s+", "")))
        targetStr = (targetStr:gsub("%s+$", ""))
        if senderName == LocalPlayer.Name then
            if not IS_ADMIN then return end
            if targetStr ~= "" and targetStr ~= "all" and targetStr ~= "todos" then
                local real = WORLD.resolve(targetStr)
                if not real then
                    notify("ADM", "Jogador não encontrado: " .. targetStr)
                    return
                end
                if string.lower(real) ~= targetStr then
                    -- apelido (Fantasma1lhub_xxxx) ou começo do nome: reenvia com o nome completo em minúsculo
                    sendNetCmd(";" .. string.lower(parts[1]) .. " " .. string.lower(real))
                    return
                end
            end
        end
        WORLD.handle(wa.w, wa.kind, senderName, targetStr)
        return
    end

    if FXNET.actions[action] then
        if target then
            task.spawn(function() pcall(executeActionLocally, action, senderName, target) end)
        end
        return
    end

    if BROADCAST_ACTIONS[action] then
        if target then
            task.spawn(function() pcall(runBroadcast, action, senderName, target) end)
        end
        return
    end

    -- >>> EXPANSÃO DE DOMÍNIO DO GOJO: todos com o script veem a cena <<<
    if action == "GOJO_CANCEL" then
        GOJO.cancel()
        return
    end

    if action == "GOJO_DOMAIN" then
        if target and senderName ~= LocalPlayer.Name then
            task.spawn(function() pcall(GOJO.run, senderName, target) end)
        end
        return
    end

    -- >>> NOLI: todo cliente com o script vê o monstro <<<
    if action == "NOLI_SPAWN" then
        if target and senderName ~= LocalPlayer.Name then
            task.spawn(function() pcall(NOLI.run, senderName, target) end)
        end
        return
    end
    if action == "NOLI_CLEAR" then
        NOLI.clearLocal(true)
        return
    end
    if action == "NOLI_FEINT" then
        NOLI.feintLocal()
        return
    end

    if action == "KAMUI" or action == "COOLKID_EFFECT" or action == "COOLKID_OFF" then
        if target == "ALL" or target == LocalPlayer.Name or senderName == LocalPlayer.Name or target == selectedPlayerName then
            task.spawn(function() pcall(function() executeActionLocally(action, senderName, target or extraArg) end) end)
        end
    else
        if target and (string.upper(target) == "ALL" or isMe(target)) then
            task.spawn(function() pcall(function() executeActionLocally(action, senderName, extraArg) end) end)
        end
    end
end

for _, p in pairs(Players:GetPlayers()) do
    p.Chatted:Connect(function(msg) processNetMessage(msg, p.Name) end)
end
Players.PlayerAdded:Connect(function(p)
    p.Chatted:Connect(function(msg) processNetMessage(msg, p.Name) end)
end)

task.spawn(function()
    pcall(function()
        if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            local tc = TextChatService:WaitForChild("TextChannels", 3)
            if tc then
                local g = tc:WaitForChild("RBXGeneral", 3)
                if g then
                    g.MessageReceived:Connect(function(tcm)
                        if tcm.TextSource then
                            local s = Players:GetPlayerByUserId(tcm.TextSource.UserId)
                            if s then processNetMessage(tcm.Text, s.Name) end
                        end
                    end)
                end
            end
        end
    end)
    task.wait(1)
    FantasmaTag.announce(true)
    sendNetCmd(";PING ALL")
end)

-- ================== ADM HUB ==================
if IS_ADMIN then

local function spawnSkyline(targetName)
    local tp = Players:FindFirstChild(targetName)
    if not tp or not tp.Character then notify("ADM", "Alvo inválido!") return end
    local th = tp.Character:FindFirstChild("HumanoidRootPart")
    if not th then return end
    task.spawn(function()
        notify("ADM", "Skyline → " .. targetName)
        local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. SKYLINE_MODEL_ID) end)
        if not (ok and objs and #objs > 0) then return end
        local car = objs[1]
        if not car:IsA("Model") then
            local m = Instance.new("Model")
            for _, o in ipairs(objs) do o.Parent = m end
            car = m
        end
        if not car.PrimaryPart then car.PrimaryPart = car:FindFirstChildWhichIsA("BasePart", true) end
        car.Parent = workspace
        pcall(function() car:ScaleTo(0.35) end)
        for _, p in ipairs(car:GetDescendants()) do
            if p:IsA("BasePart") then p.Anchored, p.CanCollide = true, false end
        end
        local sp = th.Position + th.CFrame.LookVector * 45
        local rp = RaycastParams.new()
        rp.FilterType, rp.FilterDescendantsInstances = Enum.RaycastFilterType.Exclude, {car, tp.Character}
        local rr = workspace:Raycast(sp + Vector3.new(0, 50, 0), Vector3.new(0, -100, 0), rp)
        local gy = rr and rr.Position.Y or sp.Y
        local bcf, bs = car:GetBoundingBox()
        local bo = car:GetPivot().Position.Y - (bcf.Position.Y - bs.Y / 2)
        local tcf = CFrame.new(sp.X, gy + bo, sp.Z) * CFrame.lookAt(sp, th.Position).Rotation
        local scf = tcf * CFrame.new(0, -10, 0)
        car:PivotTo(scf)
        for i = 1, 35 do
            car:PivotTo(scf:Lerp(tcf, (i / 35) ^ 2 * (3 - 2 * (i / 35))))
            task.wait(0.015)
        end
        car:PivotTo(tcf)
        task.wait(0.15)
        local st, dur, hit = tick(), 10, false
        while tick() - st < dur and car and car.Parent do
            if tp and tp.Character then
                local cth = tp.Character:FindFirstChild("HumanoidRootPart")
                local ch = tp.Character:FindFirstChildOfClass("Humanoid")
                if cth then
                    local ccf = car:GetPivot()
                    local cr = workspace:Raycast(cth.Position + Vector3.new(0,20,0), Vector3.new(0,-40,0), rp)
                    local cgy = cr and cr.Position.Y or cth.Position.Y
                    local tpos = Vector3.new(cth.Position.X, cgy + bo, cth.Position.Z)
                    local d = tpos - ccf.Position
                    if d.Magnitude > 2 then car:PivotTo(CFrame.new(ccf.Position + d.Unit * 3.75, tpos)) end
                    if (ccf.Position - cth.Position).Magnitude <= 7 and not hit then
                        hit = true
                        if ch then ch.Health = 0 end
                        Instance.new("Explosion", workspace).Position = cth.Position
                    end
                end
            else break end
            task.wait(0.03)
        end
        task.wait(0.4)
        if car then car:Destroy() end
    end)
end

-- ================== HD PAINEL (modelo 857927023 - só aparece pra você) ==================
HDPAINEL = { model = nil }

function HDPAINEL.spawn()
    if HDPAINEL.model then pcall(function() HDPAINEL.model:Destroy() end) HDPAINEL.model = nil end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then notify("HD Painel", "Personagem não encontrado.") return end

    task.spawn(function()
        local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. HDPAINEL_MODEL_ID) end)
        if not (ok and objs and #objs > 0) then
            ok, objs = pcall(function()
                local m = game:GetService("InsertService"):LoadAsset(tonumber(HDPAINEL_MODEL_ID))
                return m:GetChildren()
            end)
        end
        if not (ok and objs and #objs > 0) then
            notify("HD Painel", "Não consegui carregar o modelo " .. HDPAINEL_MODEL_ID .. ".")
            return
        end

        local panel = objs[1]
        if not panel:IsA("Model") then
            local m = Instance.new("Model")
            for _, o in ipairs(objs) do o.Parent = m end
            panel = m
        end
        panel.Name = "HDPainel"
        if not panel.PrimaryPart then panel.PrimaryPart = panel:FindFirstChildWhichIsA("BasePart", true) end
        for _, p in ipairs(panel:GetDescendants()) do
            if p:IsA("BasePart") then p.Anchored = true end
        end

        panel.Parent = workspace
        -- aparece bem na sua frente, na sua altura
        local cf = hrp.CFrame * CFrame.new(0, 0, -10)
        pcall(function() panel:PivotTo(cf) end)

        HDPAINEL.model = panel
        notify("HD Painel", "Colocado na sua frente.")
    end)
end

function HDPAINEL.clear()
    if HDPAINEL.model then
        pcall(function() HDPAINEL.model:Destroy() end)
        HDPAINEL.model = nil
        notify("HD Painel", "Removido.")
    end
end

-- (função Aura removida)

-- ================== GOJO: BOLAS VERMELHA + AZUL (visual, sem dano) ==================
FantasmaGojoBall = {
    ANIM    = "rbxassetid://106255828844338",
    ANIM_ID = 106255828844338,
    RED_ID  = 6685365462,
    BLUE_ID = 14819624358,
    BALL_ID = "14819645681",
    clickBusy = false,
}

-- toca a animação na hora (sem esperar rede) e, em segundo plano, tenta fixá-la pelo
-- mesmo método do Goner/Coolkid (Wear), para o Brookhaven não sobrescrever a animação
function FantasmaGojoBall.clickAnim(char)
    safePlayAnimation(char, FantasmaGojoBall.ANIM)
    if FantasmaGojoBall.clickBusy or not (FantasmaGoner and FantasmaGoner.getWear and FantasmaGoner.getWear()) then return end
    FantasmaGojoBall.clickBusy = true
    task.spawn(function()
        local set = FantasmaGoner.appliedSet(char)
        if not set[FantasmaGojoBall.ANIM_ID] then
            FantasmaGoner.wearId(FantasmaGojoBall.ANIM_ID)
            task.wait(FantasmaGoner.WEAR_GAP)
        end
        FantasmaGojoBall.clickBusy = false
    end)
end

-- carrega um asset pequeno (bola) e deixa com o diâmetro pedido
function FantasmaGojoBall.loadBall(id, size)
    local objs = FantasmaGoner.load(id)
    if not objs then return nil end
    local m = Instance.new("Model")
    for _, o in ipairs(objs) do o.Parent = m end
    for _, d in ipairs(m:GetDescendants()) do
        if d:IsA("BasePart") then d.Anchored, d.CanCollide, d.CanQuery, d.CanTouch = true, false, false, false end
    end
    if not m.PrimaryPart then m.PrimaryPart = m:FindFirstChildWhichIsA("BasePart", true) end
    if m.PrimaryPart then
        local _, bs = m:GetBoundingBox()
        local maxDim = math.max(bs.X, bs.Y, bs.Z)
        if maxDim > 0 then pcall(function() m:ScaleTo(size / maxDim) end) end
    end
    return m
end

-- ================== GONER PLAYER ==================
FantasmaGoner = {
    CLOTHES    = {17812417356, 17770317484, 17822722698, 17822749561, 17772174303, 17771175724, 10089869281},
    GONER_ANIM = "rbxassetid://71611618090433",
    CLICK_ANIM = "rbxassetid://118273721275238",   -- animação ao clicar com o machado
    CLICK_ID   = 118273721275238,
    ANIM_ID    = 97005849733115,                   -- animação do goner parado (idle)
    WALK_ID    = 118801578983397,                  -- animação do goner andando
    AXE_ID     = 14054756735,
    ICON       = "rbxassetid://130540399630094",
    SWING_ONLY = true,   -- true: só transforma se acertar durante o golpe (clique). false: qualquer encostada
    SWING_TIME = 1.0,
    TURN_DELAY = 3,      -- tempo da animação antes de virar goner
    hit = {},
}

FantasmaGoner.specs = setmetatable({}, { __mode = "k" })
FantasmaGoner.retired = setmetatable({}, { __mode = "k" })

function FantasmaGoner.getSpec(char)
    local sp = FantasmaGoner.specs[char]
    if not sp then
        sp = { items = {}, worn = {} }   -- items[id] = lista de instâncias que esse ID colocou
        FantasmaGoner.specs[char] = sp
    end
    return sp
end

-- ====== APRENDER COMO O BROOKHAVEN EQUIPA (captura o remote do próprio menu) ======
FantasmaGoner.armed = false          -- false | "wear" | "anim"
FantasmaGoner.templates = {}

function FantasmaGoner.findId(args)
    for i, v in ipairs(args) do
        if type(v) == "number" and v >= 1e6 and v % 1 == 0 then return { i }, v end
        if type(v) == "string" and #v >= 7 and v:match("^%d+$") then return { i }, v end
        if type(v) == "table" then
            for k, x in pairs(v) do
                if type(x) == "number" and x >= 1e6 and x % 1 == 0 then return { i, k }, x end
                if type(x) == "string" and #x >= 7 and x:match("^%d+$") then return { i, k }, x end
            end
        end
    end
end

FantasmaGoner.hookOK = pcall(function()
    local old
    old = hookmetamethod(game, "__namecall", (newcclosure or function(f) return f end)(function(self, ...)
        if FantasmaGoner.armed then
            local m = getnamecallmethod()
            if (m == "FireServer" or m == "InvokeServer") and not checkcaller() then
                local cn = typeof(self) == "Instance" and self.ClassName or ""
                if cn == "RemoteEvent" or cn == "RemoteFunction" then
                    local nm = string.lower(self.Name)
                    if not (nm:find("chat") or nm:find("say") or nm:find("message")) then
                        local args = { ... }
                        local path, val = FantasmaGoner.findId(args)
                        if path then
                            FantasmaGoner.templates[FantasmaGoner.armed] = { remote = self, method = m, args = args, path = path, vtype = type(val) }
                            FantasmaGoner.armed = false
                        end
                    end
                end
            end
        end
        return old(self, ...)
    end))
end)

-- dispara o remote aprendido trocando só o ID
function FantasmaGoner.fireTemplate(kind, id)
    local t = FantasmaGoner.templates[kind]
    if not t or not t.remote or not t.remote.Parent then return false end
    local args = {}
    for i, v in ipairs(t.args) do
        if type(v) == "table" then
            local c = {}
            for k, x in pairs(v) do c[k] = x end
            args[i] = c
        else
            args[i] = v
        end
    end
    local val = (t.vtype == "string") and tostring(id) or id
    if #t.path == 1 then args[t.path[1]] = val else args[t.path[1]][t.path[2]] = val end
    local n = table.maxn(args)
    pcall(function()
        if t.method == "FireServer" then t.remote:FireServer(table.unpack(args, 1, n))
        else task.spawn(function() pcall(function() t.remote:InvokeServer(table.unpack(args, 1, n)) end) end) end
    end)
    return true
end

-- carrega um asset (GetObjects, com fallback InsertService)
function FantasmaGoner.load(id)
    for attempt = 1, 3 do
        local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. id) end)
        if ok and objs and #objs > 0 then return objs end
        local ok2, model = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
        if ok2 and model then return { model } end
        task.wait(0.4)
    end
    return nil
end

function FantasmaGoner.retire(inst)
    FantasmaGoner.retired[inst] = true
    pcall(function() inst:Destroy() end)
end

function FantasmaGoner.meshOf(acc)
    local h = acc:FindFirstChild("Handle")
    if not h then return "" end
    if h:IsA("MeshPart") and h.MeshId ~= "" then return h.MeshId end
    local sm = h:FindFirstChildOfClass("SpecialMesh")
    return sm and sm.MeshId or ""
end

-- aplica UM ID localmente. Cada item é rastreado pelo ID (sem comparar aparência,
-- então acessórios parecidos como as duas asas NÃO são tratados como repetidos).
-- retorna -1 se não carregou
function FantasmaGoner.applyId(char, id)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return 0 end
    local objs = FantasmaGoner.load(id)
    if not objs then return -1 end
    local spec = FantasmaGoner.getSpec(char)

    -- remove o que ESTE id colocou antes (reaplicar nunca duplica)
    for _, inst in ipairs(spec.items[id] or {}) do
        if inst.Parent then FantasmaGoner.retire(inst) end
    end
    local mine = {}
    spec.items[id] = mine

    local list = {}
    for _, o in ipairs(objs) do
        table.insert(list, o)
        for _, d in ipairs(o:GetDescendants()) do table.insert(list, d) end
    end

    local accs = {}
    for _, o in ipairs(list) do
        if o:IsA("Shirt") or o:IsA("Pants") or o:IsA("ShirtGraphic") or o:IsA("BodyColors") then
            for _, old in ipairs(char:GetChildren()) do
                if old.ClassName == o.ClassName then FantasmaGoner.retire(old) end
            end
            local c = o:Clone()
            c:SetAttribute("GonerLocal", true)
            c.Parent = char
            table.insert(mine, c)
        elseif o:IsA("Accessory") then
            local c = o:Clone()
            c:SetAttribute("GonerLocal", true)
            -- já existe igual desenhado pelo servidor? então não duplica
            local dup = false
            local mesh = FantasmaGoner.meshOf(c)
            if mesh ~= "" then
                for _, ex in ipairs(char:GetChildren()) do
                    if ex:IsA("Accessory") and not ex:GetAttribute("GonerLocal") and FantasmaGoner.meshOf(ex) == mesh then
                        dup = true break
                    end
                end
            end
            local ok = (not dup) and pcall(function() hum:AddAccessory(c) end)
            if ok and c.Parent == char then
                table.insert(mine, c)
                table.insert(accs, c)
            else
                pcall(function() c:Destroy() end)
            end
        elseif o:IsA("Decal") and o.Name == "face" and char:FindFirstChild("Head") then
            local f = char.Head:FindFirstChild("face")
            if f then f:Destroy() end
            o:Clone().Parent = char.Head
        end
    end

    -- acessório que não prendeu no corpo cai no chão: apaga
    if #accs > 0 then
        task.wait(0.4)
        for i = #mine, 1, -1 do
            local inst = mine[i]
            if inst:IsA("Accessory") then
                local h = inst:FindFirstChild("Handle")
                local welded = h and (h:FindFirstChildWhichIsA("Weld") or h:FindFirstChildWhichIsA("WeldConstraint")
                    or h:FindFirstChildWhichIsA("Motor6D"))
                if not welded then
                    FantasmaGoner.retire(inst)
                    table.remove(mine, i)
                end
            end
        end
    end
    return #mine
end

-- repõe só o que sumiu (por ID); o que já está no personagem não é mexido
function FantasmaGoner.ensure(char)
    local spec = FantasmaGoner.specs[char]
    if not spec or not char or not char.Parent then return end
    local rebuild = {}
    for id, list in pairs(spec.items) do
        for i = #list, 1, -1 do
            if FantasmaGoner.retired[list[i]] then table.remove(list, i) end
        end
        for _, inst in ipairs(list) do
            if inst.Parent ~= char then rebuild[id] = true break end
        end
    end
    for id in pairs(rebuild) do
        FantasmaGoner.applyId(char, id)
        task.wait(0.1)
    end
end

function FantasmaGoner.startWatcher()
    if FantasmaGoner.watcher then return end
    FantasmaGoner.watcher = true
    task.spawn(function()
        while true do
            task.wait(1.5)
            for char in pairs(FantasmaGoner.specs) do
                if char and char.Parent then pcall(FantasmaGoner.ensure, char) end
            end
        end
    end)
end

-- aplica todos os IDs localmente, um de cada vez (usado no alvo do machado)
function FantasmaGoner.applyLocal(char)
    if not char then return end
    local failed = {}
    for _, id in ipairs(FantasmaGoner.CLOTHES) do
        if FantasmaGoner.applyId(char, id) == -1 then table.insert(failed, id) end
        task.wait(0.15)
    end
    FantasmaGoner.startWatcher()
    if #failed > 0 then notify("Goner", "Falhou carregar: " .. table.concat(failed, ", ")) end
end

-- ===== MÉTODO CERTO DO BROOKHAVEN (visto em scripts da comunidade) =====
-- ReplicatedStorage.Remotes.Wear:InvokeServer(assetId)  -> UM item por chamada (roupa, acessório,
-- rosto e até animação). Chamar rápido demais é ignorado pelo servidor (tem cooldown), então
-- é uma chamada por vez, esperando a resposta, com pausa entre elas.
FantasmaGoner.WEAR_GAP = 1.3
-- opcional: se algum ID for parte do corpo, preencha {torso, bracoDir, bracoEsq, pernaDir, pernaEsq, cabeca} (0 = nenhum)
FantasmaGoner.BODY = nil

function FantasmaGoner.getWear()
    local RS = game:GetService("ReplicatedStorage")
    local holder = RS:FindFirstChild("Remotes") or RS:WaitForChild("Remotes", 5)
    if not holder then return nil end
    return holder:FindFirstChild("Wear") or holder:WaitForChild("Wear", 5)
end

-- uma chamada de Wear que espera o servidor responder (máx 8s)
function FantasmaGoner.wearId(id)
    local r = FantasmaGoner.getWear()
    if not r then return false end
    local done, ok = false, false
    task.spawn(function()
        ok = pcall(function()
            if r:IsA("RemoteFunction") then return r:InvokeServer(id) else r:FireServer(id) end
        end)
        done = true
    end)
    local t0 = os.clock()
    while not done and os.clock() - t0 < 8 do task.wait(0.1) end
    return ok
end

-- conjunto de IDs que o personagem JÁ está usando (evita chamar Wear de novo e desequipar)
function FantasmaGoner.appliedSet(char)
    local set = {}
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return set end
    local ok, d = pcall(function() return hum:GetAppliedDescription() end)
    if not ok or not d then return set end
    local function add(v) v = tonumber(v) if v and v > 0 then set[v] = true end end
    for _, prop in ipairs({ "Shirt", "Pants", "GraphicTShirt", "Face", "Head", "Torso", "LeftArm", "RightArm",
        "LeftLeg", "RightLeg", "IdleAnimation", "RunAnimation", "WalkAnimation", "JumpAnimation",
        "FallAnimation", "ClimbAnimation", "SwimAnimation" }) do
        pcall(function() add(d[prop]) end)
    end
    for _, prop in ipairs({ "HatAccessory", "HairAccessory", "FaceAccessory", "NeckAccessory",
        "ShouldersAccessory", "FrontAccessory", "BackAccessory", "WaistAccessory" }) do
        pcall(function() for part in tostring(d[prop]):gmatch("%d+") do add(part) end end)
    end
    pcall(function() for _, a in ipairs(d:GetAccessories(true)) do add(a.AssetId) end end)
    return set
end

-- equipa as 6 roupas pelo Brookhaven, uma por vez, sem repetir (repetir desequipa)
function FantasmaGoner.wear(char)
    char = char or LocalPlayer.Character
    if not char then return end
    local spec = FantasmaGoner.getSpec(char)
    if spec.wornDone then return end
    spec.wornDone = true
    if not FantasmaGoner.getWear() then
        notify("Goner", "Remote Wear do Brookhaven não encontrado. Aplicando direto no boneco.")
        FantasmaGoner.applyLocal(char)
        FantasmaGoner.startWatcher()
        return
    end
    if FantasmaGoner.BODY then
        local holder = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
        local cb = holder and holder:FindFirstChild("ChangeCharacterBody")
        local b = FantasmaGoner.BODY
        if cb then
            pcall(function() cb:InvokeServer({ b[1] or 0, b[2] or 0, b[3] or 0, b[4] or 0, b[5] or 0, b[6] or 0 }) end)
            task.wait(FantasmaGoner.WEAR_GAP)
        end
    end
    local have = FantasmaGoner.appliedSet(char)
    for i, id in ipairs(FantasmaGoner.CLOTHES) do
        if not have[id] then
            FantasmaGoner.wearId(id)
            task.wait(FantasmaGoner.WEAR_GAP)
        end
    end
end

-- transforma o PRÓPRIO jogador em goner (usado pelo comando de rede)
-- chama um remote (RemoteEvent ou RemoteFunction) sem travar
function FantasmaGoner.callRemote(r, ...)
    local args = { ... }
    local n = select("#", ...)
    local done = false
    task.spawn(function()
        pcall(function()
            if r:IsA("RemoteFunction") then r:InvokeServer(table.unpack(args, 1, n))
            else r:FireServer(table.unpack(args, 1, n)) end
        end)
        done = true
    end)
    local t0 = os.clock()
    while not done and os.clock() - t0 < 6 do task.wait(0.1) end
end

function FantasmaGoner.remote(name)
    local holder = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
    return holder and holder:FindFirstChild(name)
end

-- IDs dos cabelos que o personagem está usando (fora os itens do goner)
function FantasmaGoner.hairIds(char)
    local ids = {}
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return ids end
    local ok, d = pcall(function() return hum:GetAppliedDescription() end)
    if not ok or not d then return ids end
    local skip = { [FantasmaGoner.AXE_ID] = true, [FantasmaGoner.ANIM_ID] = true, [FantasmaGoner.CLICK_ID] = true, [FantasmaGoner.WALK_ID] = true }
    for _, id in ipairs(FantasmaGoner.CLOTHES) do skip[id] = true end
    local seen = {}
    local function add(v)
        v = tonumber(v)
        if v and v > 0 and not skip[v] and not seen[v] then seen[v] = true table.insert(ids, v) end
    end
    pcall(function()
        for _, a in ipairs(d:GetAccessories(true)) do
            if a.AccessoryType == Enum.AccessoryType.Hair then add(a.AssetId) end
        end
    end)
    pcall(function() for part in tostring(d.HairAccessory):gmatch("%d+") do add(part) end end)
    return ids
end

-- tira o cabelo no Brookhaven: Wear num item já equipado desequipa (um por vez, com pausa)
function FantasmaGoner.removeHair(char)
    char = char or LocalPlayer.Character
    if not char or not FantasmaGoner.getWear() then return end
    for _, id in ipairs(FantasmaGoner.hairIds(char)) do
        FantasmaGoner.wearId(id)
        task.wait(FantasmaGoner.WEAR_GAP)
    end
end

-- tira a camisa que o personagem está usando (Wear num item equipado desequipa)
function FantasmaGoner.removeShirt(char)
    char = char or LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum or not FantasmaGoner.getWear() then return end
    local ok, d = pcall(function() return hum:GetAppliedDescription() end)
    if not ok or not d then return end
    local skip = {}
    for _, id in ipairs(FantasmaGoner.CLOTHES) do skip[id] = true end
    for _, prop in ipairs({ "Shirt", "GraphicTShirt" }) do
        local id
        pcall(function() id = tonumber(d[prop]) end)
        if id and id > 0 and not skip[id] then
            FantasmaGoner.wearId(id)
            task.wait(FantasmaGoner.WEAR_GAP)
        end
    end
end

function FantasmaGoner.isBlack(char)
    local bc = char and char:FindFirstChildOfClass("BodyColors")
    if not bc then return false end
    local b = BrickColor.new("Black")
    return bc.HeadColor == b and bc.TorsoColor == b and bc.LeftArmColor == b
        and bc.RightArmColor == b and bc.LeftLegColor == b and bc.RightLegColor == b
end

-- pinta de preto só visualmente (usado em quem não tem o hub / se o remote falhar)
function FantasmaGoner.paintLocal(char)
    if not char then return end
    local b = BrickColor.new("Black")
    local bc = char:FindFirstChildOfClass("BodyColors")
    if not bc then bc = Instance.new("BodyColors") bc.Parent = char end
    bc.HeadColor = b bc.TorsoColor = b bc.LeftArmColor = b
    bc.RightArmColor = b bc.LeftLegColor = b bc.RightLegColor = b
    for _, part in ipairs(char:GetChildren()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.BrickColor = b end
    end
end

-- cor da pele preta no Brookhaven: Remotes.ChangeBodyColor
function FantasmaGoner.paintBlack(char)
    char = char or LocalPlayer.Character
    if not char or FantasmaGoner.isBlack(char) then return end
    local r = FantasmaGoner.remote("ChangeBodyColor")
    if not r then FantasmaGoner.paintLocal(char) return end
    FantasmaGoner.callRemote(r, "Black")
    task.wait(1.2)
    if not FantasmaGoner.isBlack(char) then
        FantasmaGoner.callRemote(r, { BrickColor.new("Black") })
        task.wait(1.2)
    end
    if not FantasmaGoner.isBlack(char) then FantasmaGoner.paintLocal(char) end
end

-- sem cabelo + pele preta, no servidor do Brookhaven
function FantasmaGoner.styleSelf(char)
    FantasmaGoner.removeHair(char)
    FantasmaGoner.removeShirt(char)
    FantasmaGoner.paintBlack(char)
end

-- mesmo visual, só na sua tela (para o alvo que não usa o hub)
function FantasmaGoner.styleLocal(char)
    if not char then return end
    for _, o in ipairs(char:GetChildren()) do
        if o:IsA("Accessory") and o.AccessoryType == Enum.AccessoryType.Hair then o:Destroy() end
    end
    FantasmaGoner.paintLocal(char)
end

-- transformação completa do PRÓPRIO jogador pelo Brookhaven
function FantasmaGoner.goner(char)
    char = char or LocalPlayer.Character
    if not char then return end
    FantasmaGoner.wear(char)
    FantasmaGoner.styleSelf(char)
    FantasmaGoner.equipAnim(char)
end

-- clique com o machado: anima na hora e também equipa a animação pelo Wear (depois volta ao goner parado)
FantasmaGoner.clickBusy = false
function FantasmaGoner.clickAnim()
    local char = LocalPlayer.Character
    if not char then return end
    safePlayAnimation(char, FantasmaGoner.CLICK_ANIM)
    if FantasmaGoner.clickBusy or not FantasmaGoner.getWear() then return end
    FantasmaGoner.clickBusy = true
    task.spawn(function()
        local click, idle = FantasmaGoner.CLICK_ID, FantasmaGoner.ANIM_ID
        if not FantasmaGoner.appliedSet(char)[click] then
            FantasmaGoner.wearId(click)
            task.wait(FantasmaGoner.SWING_TIME + 0.5)
        end
        local set = FantasmaGoner.appliedSet(char)
        if set[click] then
            FantasmaGoner.wearId(click)          -- desequipa a animação do clique
            task.wait(FantasmaGoner.WEAR_GAP)
            set = FantasmaGoner.appliedSet(char)
        end
        for _, id in ipairs({ idle, FantasmaGoner.WALK_ID }) do   -- volta parado + andando do goner
            if not set[id] then
                FantasmaGoner.wearId(id)
                task.wait(FantasmaGoner.WEAR_GAP)
            end
        end
        FantasmaGoner.clickBusy = false
    end)
end

function FantasmaGoner.turnSelf()
    local char = LocalPlayer.Character
    if not char then return end
    local track = safePlayAnimation(char, FantasmaGoner.GONER_ANIM)
    task.wait(FantasmaGoner.TURN_DELAY)
    if track then pcall(function() track:Stop() end) end
    FantasmaGoner.goner(char)
end

-- transforma outro jogador (animação -> volta ao normal -> goner)
function FantasmaGoner.turnOther(plr)
    local char = plr and plr.Character
    if not char then return end
    local now = os.clock()
    if FantasmaGoner.hit[plr] and now - FantasmaGoner.hit[plr] < 6 then return end
    FantasmaGoner.hit[plr] = now
    sendNetCmd(";GONER_TURN " .. plr.Name)           -- quem usa o hub aplica no próprio client
    local track = safePlayAnimation(char, FantasmaGoner.GONER_ANIM)
    task.wait(FantasmaGoner.TURN_DELAY)
    if track then pcall(function() track:Stop() end) end
    FantasmaGoner.applyLocal(char)
    FantasmaGoner.styleLocal(char)
    notify("Goner", plr.Name .. " virou goner!")
end

-- espera o usuário tocar em algo no menu do Brookhaven para aprender o remote
function FantasmaGoner.learn(kind, msg)
    if FantasmaGoner.templates[kind] or not FantasmaGoner.hookOK then return FantasmaGoner.templates[kind] ~= nil end
    FantasmaGoner.armed = kind
    notify("Goner", msg)
    local t0 = os.clock()
    while not FantasmaGoner.templates[kind] and os.clock() - t0 < 120 do task.wait(0.25) end
    FantasmaGoner.armed = false
    if FantasmaGoner.templates[kind] then
        notify("Goner", "Aprendi! Continuando...")
        task.wait(1.5)
        return true
    end
    notify("Goner", "Tempo esgotado.")
    return false
end

-- equipa a animação do goner pelo Brookhaven (uma vez por personagem)
function FantasmaGoner.equipAnim(char)
    char = char or LocalPlayer.Character
    if not char then return end
    local spec = FantasmaGoner.getSpec(char)
    if spec.animDone then return end
    spec.animDone = true
    -- a animação também é equipada pelo Wear (o Brookhaven trata como item de animação)
    if FantasmaGoner.getWear() then
        local set = FantasmaGoner.appliedSet(char)
        for _, id in ipairs({ FantasmaGoner.ANIM_ID, FantasmaGoner.WALK_ID }) do
            if not set[id] then
                FantasmaGoner.wearId(id)
                task.wait(FantasmaGoner.WEAR_GAP)
            end
        end
        return
    end
    -- sem remote: toca a animação do goner em loop no próprio personagem
    local hum = char:FindFirstChildOfClass("Humanoid")
    local animator = hum and (hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator", 3))
    if not animator then return end
    local a = Instance.new("Animation")
    a.AnimationId = "rbxassetid://" .. FantasmaGoner.ANIM_ID
    local ok, track = pcall(function() return animator:LoadAnimation(a) end)
    if ok and track then
        track.Priority = Enum.AnimationPriority.Movement
        track.Looped = true
        track:Play()
        spec.animTrack = track
    end
end

-- liga clique + encostar em um tool (parts = peças que detectam o encontro)
function FantasmaGoner.setupTool(tool, parts)
    local swingUntil = 0
    tool.Activated:Connect(function()
        swingUntil = os.clock() + FantasmaGoner.SWING_TIME
        FantasmaGoner.clickAnim()
    end)
    local function onTouch(part)
        if FantasmaGoner.SWING_ONLY and os.clock() > swingUntil then return end
        local model = part:FindFirstAncestorOfClass("Model")
        local plr = model and Players:GetPlayerFromCharacter(model)
        if plr and plr ~= LocalPlayer then task.spawn(FantasmaGoner.turnOther, plr) end
    end
    for _, root in ipairs(parts) do
        if root:IsA("BasePart") then root.Touched:Connect(onTouch) end
        for _, p in ipairs(root:GetDescendants()) do
            if p:IsA("BasePart") then p.Touched:Connect(onTouch) end
        end
        root.DescendantAdded:Connect(function(p)
            if p:IsA("BasePart") then p.Touched:Connect(onTouch) end
        end)
    end
end

-- monta um Tool COM Handle a partir do asset (para o machado aparecer na mão ao equipar)
function FantasmaGoner.buildToolFromAsset()
    local objs = FantasmaGoner.load(FantasmaGoner.AXE_ID)
    if not objs then return nil end
    local root = objs[1]
    if root:IsA("Tool") then return root end
    local tool = Instance.new("Tool")
    tool.RequiresHandle = true
    tool.CanBeDropped = false
    local source = root:IsA("Accessory") and root:FindFirstChild("Handle") or nil
    if not source then
        if root:IsA("BasePart") then source = root
        else
            local best, size = nil, -1
            for _, d in ipairs(root:GetDescendants()) do
                if d:IsA("BasePart") and d.Size.Magnitude > size then best, size = d, d.Size.Magnitude end
            end
            source = best
        end
    end
    if not source then return nil end
    local container = root:Clone()
    local handle
    if container:IsA("Accessory") then handle = container:FindFirstChild("Handle")
    elseif container:IsA("BasePart") then handle = container
    else
        for _, d in ipairs(container:GetDescendants()) do
            if d:IsA("BasePart") and d.Size == source.Size and d.Name == source.Name then handle = d break end
        end
    end
    if not handle then return nil end
    for _, d in ipairs(container:GetDescendants()) do
        if d:IsA("BasePart") then
            d.Anchored = false d.CanCollide = false
            if d ~= handle then
                local w = Instance.new("WeldConstraint")
                w.Part0 = handle w.Part1 = d w.Parent = d
            end
        end
    end
    handle.Name = "Handle"
    handle.Anchored = false
    handle.CanCollide = false
    handle.Parent = tool
    if container ~= handle then
        for _, c in ipairs(container:GetChildren()) do
            if c ~= handle and not c:IsA("Attachment") then c.Parent = tool end
        end
    end
    return tool
end

function FantasmaGoner.giveAxe()
    local char = LocalPlayer.Character
    if not char then return end
    local backpack = LocalPlayer:FindFirstChild("Backpack") or char
    for _, holder in ipairs({ backpack, char }) do
        local old = holder:FindFirstChild("Machado Goner")
        if old then old:Destroy() end
    end
    local okIcon, img = pcall(resolveImage, FantasmaGoner.ICON)
    local icon = (okIcon and img) or FantasmaGoner.ICON

    -- 1) machado equipado pelo Brookhaven (Wear), como as roupas
    if FantasmaGoner.getWear() then
        local before = {}
        for _, h in ipairs({ backpack, char }) do
            for _, o in ipairs(h:GetChildren()) do before[o] = true end
        end
        if not FantasmaGoner.appliedSet(char)[FantasmaGoner.AXE_ID] then
            FantasmaGoner.wearId(FantasmaGoner.AXE_ID)
            task.wait(FantasmaGoner.WEAR_GAP + 0.7)
        end
        -- veio um Tool?
        for _, h in ipairs({ backpack, char }) do
            for _, o in ipairs(h:GetChildren()) do
                if not before[o] and o:IsA("Tool") then
                    o.Name = "Machado Goner"
                    o.TextureId = icon
                    FantasmaGoner.setupTool(o, { o })
                    return
                end
            end
        end
        -- veio como acessório: acha pelo formato e liga ao tool (mostra ao equipar, some ao desequipar)
        local axeAcc
        local objs = FantasmaGoner.load(FantasmaGoner.AXE_ID)
        local want = ""
        if objs then
            for _, o in ipairs(objs) do
                local acc = o:IsA("Accessory") and o or o:FindFirstChildWhichIsA("Accessory", true)
                if acc then want = FantasmaGoner.meshOf(acc) break end
            end
        end
        for _, o in ipairs(char:GetChildren()) do
            if o:IsA("Accessory") and ((want ~= "" and FantasmaGoner.meshOf(o) == want)
                or (not before[o] and want == "")) then
                axeAcc = o break
            end
        end
        if axeAcc then
            local tool = Instance.new("Tool")
            tool.Name = "Machado Goner"
            tool.ToolTip = "Machado Goner"
            tool.RequiresHandle = false
            tool.CanBeDropped = false
            tool.TextureId = icon
            local function show(v)
                for _, d in ipairs(axeAcc:GetDescendants()) do
                    if d:IsA("BasePart") then d.LocalTransparencyModifier = v and 0 or 1 end
                end
            end
            show(false)
            tool.Equipped:Connect(function() show(true) end)
            tool.Unequipped:Connect(function() show(false) end)
            FantasmaGoner.setupTool(tool, { axeAcc })
            tool.Parent = backpack
            return
        end
    end

    -- 2) fallback: monta o tool localmente (aparece na mão ao equipar, some ao desequipar)
    local tool = FantasmaGoner.buildToolFromAsset()
    if not tool then
        tool = Instance.new("Tool")
        tool.RequiresHandle = false
        notify("Goner", "Não consegui carregar o modelo do machado.")
    end
    tool.Name = "Machado Goner"
    tool.ToolTip = "Machado Goner"
    tool.CanBeDropped = false
    tool.TextureId = icon
    FantasmaGoner.setupTool(tool, { tool })
    tool.Parent = backpack
end

function FantasmaGoner.activate()
    if not FantasmaGoner.respawnConn then
        FantasmaGoner.respawnConn = LocalPlayer.CharacterAdded:Connect(function(c)
            if not FantasmaGoner.keep then return end
            task.wait(3)
            FantasmaGoner.goner(c)
            FantasmaGoner.giveAxe()
        end)
    end
    FantasmaGoner.keep = true
    task.spawn(function()
        if FantasmaGoner.forceLearn then
            FantasmaGoner.forceLearn = false
            FantasmaGoner.learn("wear", "1/2: abra o menu de ROUPA do Brookhaven e toque em QUALQUER item 1 vez.")
            FantasmaGoner.learn("anim", "2/2: agora abra o menu de ANIMAÇÃO do Brookhaven e toque em QUALQUER animação 1 vez.")
        end
        FantasmaGoner.goner(LocalPlayer.Character)
        FantasmaGoner.giveAxe()
        notify("Goner", "Gonerplayer ativado! Roupa + sem cabelo + pele preta + animação + Machado Goner.")
    end)
end


-- ================== COOLKID EFFECT PLAYER (roupa + martelo, igual goner) ==================
FantasmaCoolkid = {
    CLOTHES    = {87560241153484, 129138676667607, 122172916928401, 82466679852006, 123703043118660, 12289720586},
    IDLE_ANIM  = "rbxassetid://135586253433745",
    IDLE_ID    = 135586253433745,
    WALK_ANIM  = "rbxassetid://103108206614856",
    WALK_ID    = 103108206614856,
    HAMMER_ID  = 82707077257631,
    ICON       = "rbxassetid://82707077257631",
    SWING_ONLY = true,
    SWING_TIME = 1.0,
    hit = {},
}

function FantasmaCoolkid.getSpec(char)
    local sp = FantasmaGoner.specs[char]  -- reaproveita o mesmo rastreador de instâncias do goner
    if not sp then
        sp = { items = {}, worn = {} }
        FantasmaGoner.specs[char] = sp
    end
    return sp
end

-- equipa as roupas + animações pelo Wear, igual ao goner (um ID por vez, sem repetir)
function FantasmaCoolkid.wear(char)
    char = char or LocalPlayer.Character
    if not char then return end
    local spec = FantasmaCoolkid.getSpec(char)
    if spec.coolkidDone then return end
    spec.coolkidDone = true
    if not FantasmaGoner.getWear() then
        for _, id in ipairs(FantasmaCoolkid.CLOTHES) do
            FantasmaGoner.applyId(char, id)
            task.wait(0.15)
        end
        FantasmaGoner.startWatcher()
        return
    end
    local have = FantasmaGoner.appliedSet(char)
    for _, id in ipairs(FantasmaCoolkid.CLOTHES) do
        if not have[id] then
            FantasmaGoner.wearId(id)
            task.wait(FantasmaGoner.WEAR_GAP)
        end
    end
end

FantasmaCoolkid.clickBusy = false
function FantasmaCoolkid.clickAnim()
    local char = LocalPlayer.Character
    if not char then return end
    safePlayAnimation(char, FantasmaCoolkid.WALK_ANIM)   -- toca na hora, sem esperar rede
    if FantasmaCoolkid.clickBusy or not FantasmaGoner.getWear() then return end
    FantasmaCoolkid.clickBusy = true
    task.spawn(function()
        local set = FantasmaGoner.appliedSet(char)
        if not set[FantasmaCoolkid.WALK_ID] then
            FantasmaGoner.wearId(FantasmaCoolkid.WALK_ID)
            task.wait(FantasmaGoner.WEAR_GAP)
        end
        FantasmaCoolkid.clickBusy = false
    end)
end

function FantasmaCoolkid.equipAnim(char)
    char = char or LocalPlayer.Character
    if not char then return end
    local spec = FantasmaCoolkid.getSpec(char)
    if spec.coolkidAnimDone then return end
    spec.coolkidAnimDone = true
    if FantasmaGoner.getWear() then
        local set = FantasmaGoner.appliedSet(char)
        for _, id in ipairs({ FantasmaCoolkid.IDLE_ID, FantasmaCoolkid.WALK_ID }) do
            if not set[id] then
                FantasmaGoner.wearId(id)
                task.wait(FantasmaGoner.WEAR_GAP)
            end
        end
        return
    end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local animator = hum and (hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator", 3))
    if not animator then return end
    local a = Instance.new("Animation")
    a.AnimationId = FantasmaCoolkid.IDLE_ANIM
    local ok, track = pcall(function() return animator:LoadAnimation(a) end)
    if ok and track then
        track.Priority = Enum.AnimationPriority.Movement
        track.Looped = true
        track:Play()
        spec.coolkidTrack = track
    end
end


function FantasmaCoolkid.isRed(char)
    local bc = char and char:FindFirstChildOfClass("BodyColors")
    if not bc then return false end
    local b = BrickColor.new("Really red")
    return bc.HeadColor == b and bc.TorsoColor == b and bc.LeftArmColor == b
        and bc.RightArmColor == b and bc.LeftLegColor == b and bc.RightLegColor == b
end

function FantasmaCoolkid.paintRedLocal(char)
    if not char then return end
    local b = BrickColor.new("Really red")
    local bc = char:FindFirstChildOfClass("BodyColors")
    if not bc then bc = Instance.new("BodyColors") bc.Parent = char end
    bc.HeadColor = b bc.TorsoColor = b bc.LeftArmColor = b
    bc.RightArmColor = b bc.LeftLegColor = b bc.RightLegColor = b
    for _, part in ipairs(char:GetChildren()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.BrickColor = b end
    end
end

-- cor da pele vermelha no Brookhaven: mesmo remote do goner (Remotes.ChangeBodyColor)
function FantasmaCoolkid.paintRed(char)
    char = char or LocalPlayer.Character
    if not char or FantasmaCoolkid.isRed(char) then return end
    local r = FantasmaGoner.remote("ChangeBodyColor")
    if not r then FantasmaCoolkid.paintRedLocal(char) return end
    FantasmaGoner.callRemote(r, "Really red")
    task.wait(1.2)
    if not FantasmaCoolkid.isRed(char) then
        FantasmaGoner.callRemote(r, { BrickColor.new("Really red") })
        task.wait(1.2)
    end
    if not FantasmaCoolkid.isRed(char) then FantasmaCoolkid.paintRedLocal(char) end
end

-- transformação completa de um personagem pelo Brookhaven
function FantasmaCoolkid.apply(char)
    char = char or LocalPlayer.Character
    if not char then return end
    FantasmaCoolkid.wear(char)
    FantasmaCoolkid.paintRed(char)
    FantasmaCoolkid.equipAnim(char)
end

function FantasmaCoolkid.turnSelf()
    FantasmaCoolkid.apply(LocalPlayer.Character)
end

function FantasmaCoolkid.turnOther(plr)
    local char = plr and plr.Character
    if not char then return end
    local now = os.clock()
    if FantasmaCoolkid.hit[plr] and now - FantasmaCoolkid.hit[plr] < 6 then return end
    FantasmaCoolkid.hit[plr] = now
    sendNetCmd(";COOLKIDP_TURN " .. plr.Name)
    for _, id in ipairs(FantasmaCoolkid.CLOTHES) do
        FantasmaGoner.applyId(char, id)
        task.wait(0.1)
    end
    for _, o in ipairs(char:GetChildren()) do
        if o:IsA("Accessory") and o.AccessoryType == Enum.AccessoryType.Hair then o:Destroy() end
    end
    FantasmaCoolkid.paintRedLocal(char)
    local hum = char:FindFirstChildOfClass("Humanoid")
    local animator = hum and hum:FindFirstChildOfClass("Animator")
    if animator then
        local a = Instance.new("Animation")
        a.AnimationId = FantasmaCoolkid.IDLE_ANIM
        local ok, track = pcall(function() return animator:LoadAnimation(a) end)
        if ok and track then track.Looped = true track:Play() end
    end
    notify("Coolkid", plr.Name .. " foi transformado!")
end

-- martelo: clique toca animação de golpe, encostar transforma o outro jogador (sem dano)
function FantasmaCoolkid.giveHammer()
    local char = LocalPlayer.Character
    if not char then return end
    local backpack = LocalPlayer:FindFirstChild("Backpack") or char
    for _, holder in ipairs({ backpack, char }) do
        local old = holder:FindFirstChild("Martelo Coolkid")
        if old then old:Destroy() end
    end
    local okIcon, img = pcall(resolveImage, FantasmaCoolkid.ICON)
    local icon = (okIcon and img) or FantasmaCoolkid.ICON

    local tool
    local objs = FantasmaGoner.load(FantasmaCoolkid.HAMMER_ID)
    if objs and objs[1] then
        if objs[1]:IsA("Tool") then
            tool = objs[1]
        else
            -- monta um Tool com Handle a partir do modelo (mesma técnica do machado do goner)
            local root = objs[1]
            local source = root:IsA("BasePart") and root or root:FindFirstChildWhichIsA("BasePart", true)
            if source then
                tool = Instance.new("Tool")
                tool.RequiresHandle = true
                local container = root:Clone()
                local handle = container:IsA("BasePart") and container or container:FindFirstChildWhichIsA("BasePart", true)
                if handle then
                    for _, d in ipairs(container:GetDescendants()) do
                        if d:IsA("BasePart") then
                            d.Anchored, d.CanCollide = false, false
                            if d ~= handle then
                                local w = Instance.new("WeldConstraint")
                                w.Part0, w.Part1, w.Parent = handle, d, d
                            end
                        end
                    end
                    handle.Name = "Handle"
                    handle.Anchored, handle.CanCollide = false, false
                    handle.Parent = tool
                    if container ~= handle then
                        for _, c in ipairs(container:GetChildren()) do
                            if c ~= handle and not c:IsA("Attachment") then c.Parent = tool end
                        end
                    end
                end
            end
        end
    end
    if not tool then
        tool = Instance.new("Tool")
        tool.RequiresHandle = false
        notify("Coolkid", "Não consegui carregar o modelo do martelo.")
    end
    tool.Name = "Martelo Coolkid"
    tool.ToolTip = "Martelo Coolkid"
    tool.CanBeDropped = false
    tool.TextureId = icon

    local swingUntil = 0
    tool.Activated:Connect(function()
        swingUntil = os.clock() + FantasmaCoolkid.SWING_TIME
        FantasmaCoolkid.clickAnim()   -- instantâneo: toca a animação no clique, sem esperar nada
    end)
    local function onTouch(part)
        if FantasmaCoolkid.SWING_ONLY and os.clock() > swingUntil then return end
        local model = part:FindFirstAncestorOfClass("Model")
        local plr = model and Players:GetPlayerFromCharacter(model)
        if plr and plr ~= LocalPlayer then task.spawn(FantasmaCoolkid.turnOther, plr) end
    end
    for _, p in ipairs(tool:GetDescendants()) do
        if p:IsA("BasePart") then p.Touched:Connect(onTouch) end
    end
    tool.DescendantAdded:Connect(function(p)
        if p:IsA("BasePart") then p.Touched:Connect(onTouch) end
    end)
    tool.Parent = backpack
end

function FantasmaCoolkid.activate()
    task.spawn(function()
        FantasmaCoolkid.apply(LocalPlayer.Character)
        FantasmaCoolkid.giveHammer()
        notify("Coolkid", "Coolkid Effect Player ativado!")
    end)
end

function FantasmaGoner.relearn()
    FantasmaGoner.templates = {}
    FantasmaGoner.forceLearn = true
    local ch = LocalPlayer.Character
    if ch and FantasmaGoner.specs[ch] then FantasmaGoner.specs[ch].wornDone = false FantasmaGoner.specs[ch].animDone = false end
    FantasmaGoner.activate()
end

-- ================== MONSTRO: NOLI (modelo 140625681515398) ==================
-- Poderes: Stab (ataque básico), Nova (projétil Void Star), Void Rush (investida),
-- Observant (aviso antes de chegar) e Alucinações (efeito só na tela de quem é perseguido).
NOLI = { busy = false, cancelFlag = false, cdEnd = 0, token = 0, S = nil,
    MODEL_ID  = "140625681515398",                              -- modelo do Noli
    JUMP_IDS  = { "110927500079647", "85842282862173" },        -- jumpscares (aparecem com glitch na tela do alvo)
    LOAD_BG   = "117917201966243",                              -- fundo da tela de carregamento
    -- Temas de perseguição (tocam em sequência pra quem está sendo perseguido e pra quem invocou)
    CHASE_THEMES = {
        "109558868684723",   -- Dignity (Noli Skin Chase Theme)
        "127672367782566",   -- This Thing of Darkness (Noli)
        "113714328522660",   -- New Noli Chase Theme
        "86791661269539",    -- Noli Song (Forsaken)
    },
    -- Hitsound (toca quando ele acerta o Stab / a Nova explode)
    HIT_SOUND = "136359184618580",   -- What the Boom
    -- Falas do Noli (saem dele, de vez em quando)
    VOICES = {
        "93497904418284",    -- "OH, MY STOMACH HURTS!"
        "86771275626153",    -- "ARE YOU KIDDING?"
        "76010660262817",    -- Noli Voiceline (Geral)
    } }

do
    local TweenService = game:GetService("TweenService")
    local Debris       = game:GetService("Debris")

    local COOLDOWN    = 15     -- recarga (s) depois que o Noli vai embora
    local DURATION    = 40     -- tempo que ele persegue (s)
    local SPEED       = 15     -- velocidade normal de aproximação
    local MELEE_RANGE = 9      -- distância do Stab
    local NOVA_RANGE  = 70     -- distância máxima da Nova (Void Star)
    local RUSH_DIST   = 45     -- distância a partir da qual ele faz o Void Rush (corrida, NÃO é teleporte)
    local RUSH_SPEED  = 55     -- studs/s durante o Void Rush (corrida rápida no chão, não um "pulo" instantâneo)
    local STAB_CD, NOVA_CD, RUSH_CD = 1.4, 6, 7
    -- Observant = o ÚNICO teleporte real do Noli, e tem recarga de verdade (como no Forsaken):
    local OBSERVANT_INITIAL_CD = 25   -- recarga logo no início (a entrada já conta como o 1º uso)
    local OBSERVANT_CD         = 30   -- recarga normal depois de cada teleporte real
    local OBSERVANT_FEINT_CD   = 15   -- recarga reduzida se ele fingiu antes (finta)
    local OBSERVANT_DIST       = 90   -- só teleporta de verdade se o alvo estiver bem longe (tipo "sumiu")
    local TELEGRAPH_TIME       = 1.1  -- aviso no chão antes do teleporte

    local PURPLE = Color3.fromRGB(168, 85, 247)
    local DARK   = Color3.fromRGB(18, 8, 28)
    local VOIDW  = Color3.new(1, 1, 1)

    local function fetchObjects(id)
        for _, url in ipairs({ "rbxassetid://" .. id, "http://www.roblox.com/asset/?id=" .. id }) do
            local ok, objs = pcall(function() return game:GetObjects(url) end)
            if ok and objs and #objs > 0 then return objs end
        end
        local ok2, mdl = pcall(function() return game:GetService("InsertService"):LoadAsset(tonumber(id)) end)
        if ok2 and mdl then
            local kids = mdl:GetChildren()
            if #kids > 0 then return kids end
        end
        return nil
    end

    local cache
    local function loadNoliTemplate()
        if cache ~= nil then return cache or nil end
        local objs = fetchObjects(NOLI.MODEL_ID)
        local tpl
        if objs then
            local m = Instance.new("Model")
            for _, o in ipairs(objs) do o.Parent = m end
            for _, d in ipairs(m:GetDescendants()) do
                if d:IsA("LuaSourceContainer") or d:IsA("ProximityPrompt") then pcall(function() d:Destroy() end) end
            end
            for _, d in ipairs(m:GetDescendants()) do
                if d:IsA("BasePart") then tpl = m break end
            end
        end
        cache = tpl or false
        if not tpl then notify("Noli", "Não consegui carregar o modelo (ID " .. NOLI.MODEL_ID .. ").") end
        return tpl
    end

    -- acha o chão abaixo de um ponto (pra ele andar/teleportar grudado no chão, não flutuando)
    local groundRP = RaycastParams.new()   -- reaproveitado (criar um novo por frame pesa no GC e trava o jogo)
    groundRP.FilterType = Enum.RaycastFilterType.Exclude
    local function groundY(pos, ignoreFolder, fallbackY)
        groundRP.FilterDescendantsInstances = { ignoreFolder }
        local res = workspace:Raycast(pos + Vector3.new(0, 6, 0), Vector3.new(0, -60, 0), groundRP)
        if res then return res.Position.Y end
        return fallbackY
    end

    -- aviso roxo/branco no chão antes dele chegar (Observant)
    local function warningMark(pos, parent)
        local p = Instance.new("Part")
        p.Shape, p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch = Enum.PartType.Cylinder, true, false, false, false
        p.Material, p.Color, p.Transparency = Enum.Material.Neon, PURPLE, 0.25
        p.Size = Vector3.new(0.2, 1, 1)
        p.CFrame = CFrame.new(pos) * CFrame.Angles(0, 0, math.rad(90))
        p.Parent = parent
        local l = Instance.new("PointLight", p)
        l.Color, l.Range, l.Brightness = PURPLE, 14, 3
        TweenService:Create(p, TweenInfo.new(1.1, Enum.EasingStyle.Quad), { Size = Vector3.new(0.2, 22, 22), Transparency = 1 }):Play()
        Debris:AddItem(p, 1.3)
    end

    -- rastro roxo/preto do Void Rush
    local function rushTrail(model)
        local root = model.PrimaryPart
        if not root then return end
        local a0 = Instance.new("Attachment", root)
        local tr = Instance.new("Trail")
        tr.Attachment0, tr.Attachment1 = a0, a0
        tr.Lifetime, tr.MinLength = 0.35, 0
        tr.Color = ColorSequence.new(PURPLE, DARK)
        tr.Transparency = NumberSequence.new(0.2, 1)
        tr.WidthScale = NumberSequence.new(1, 0)
        tr.Parent = root
    end

    -- tentáculo de sombra (Stab)
    local function stabFX(origin, target)
        local dist = (target - origin).Magnitude
        if dist < 0.3 then return end
        local p = Instance.new("Part")
        p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch = true, false, false, false
        p.Material, p.Color, p.Transparency = Enum.Material.Neon, Color3.fromRGB(60, 10, 90), 0.1
        p.Size = Vector3.new(0.6, 0.6, 0.2)
        p.CFrame = CFrame.lookAt(origin, target)
        p.Parent = workspace
        local goal = p.CFrame * CFrame.new(0, 0, -dist)
        TweenService:Create(p, TweenInfo.new(0.12, Enum.EasingStyle.Quad), { Size = Vector3.new(0.6, 0.6, dist), CFrame = goal }):Play()
        task.delay(0.16, function()
            local okt, t = pcall(function() return TweenService:Create(p, TweenInfo.new(0.15), { Transparency = 1 }) end)
            if okt then t:Play() end
        end)
        Debris:AddItem(p, 0.4)
    end

    -- Void Star arremessada + onda de choque (Nova)
    local function novaFX(origin, dest)
        local star = Instance.new("Part")
        star.Shape, star.Anchored, star.CanCollide, star.CanQuery, star.CanTouch = Enum.PartType.Ball, true, false, false, false
        star.Material, star.Color, star.Size = Enum.Material.Neon, VOIDW, Vector3.new(1.4, 1.4, 1.4)
        star.CFrame = CFrame.new(origin)
        star.Parent = workspace
        local l = Instance.new("PointLight", star)
        l.Color, l.Range, l.Brightness = PURPLE, 18, 4
        local trw = TweenService:Create(star, TweenInfo.new(0.55, Enum.EasingStyle.Linear), { CFrame = CFrame.new(dest) })
        trw:Play()
        trw.Completed:Connect(function()
            pcall(function() star:Destroy() end)
            for _, cfg in ipairs({
                { VOIDW, 0.1, 10 },
                { PURPLE, 0.3, 16 },
            }) do
                local ball = Instance.new("Part")
                ball.Shape, ball.Anchored, ball.CanCollide, ball.CanQuery, ball.CanTouch = Enum.PartType.Ball, true, false, false, false
                ball.Material, ball.Color, ball.Transparency = Enum.Material.Neon, cfg[1], cfg[2]
                ball.Size, ball.CFrame = Vector3.new(1, 1, 1), CFrame.new(dest)
                ball.Parent = workspace
                TweenService:Create(ball, TweenInfo.new(0.4, Enum.EasingStyle.Quad), { Size = Vector3.new(1, 1, 1) * cfg[3], Transparency = 1 }):Play()
                Debris:AddItem(ball, 0.5)
            end
        end)
    end

    -- Alucinações: só na tela de quem está sendo perseguido
    local function startHallucinations(S)
        local pg = LocalPlayer:WaitForChild("PlayerGui")
        local old = pg:FindFirstChild("NoliHallucination")
        if old then old:Destroy() end
        local gui = Instance.new("ScreenGui")
        gui.Name, gui.IgnoreGuiInset, gui.ResetOnSpawn, gui.DisplayOrder = "NoliHallucination", true, false, 500
        local tint = Instance.new("Frame", gui)
        tint.Size, tint.BackgroundColor3, tint.BorderSizePixel = UDim2.new(1, 0, 1, 0), Color3.fromRGB(40, 0, 60), 0
        tint.BackgroundTransparency = 0.9
        local clockLbl = Instance.new("TextLabel", gui)
        clockLbl.AnchorPoint, clockLbl.Position = Vector2.new(1, 0), UDim2.new(1, -16, 0, 12)
        clockLbl.Size, clockLbl.BackgroundTransparency = UDim2.new(0, 140, 0, 32), 1
        clockLbl.Font, clockLbl.TextSize, clockLbl.TextColor3 = Enum.Font.Code, 22, PURPLE
        clockLbl.TextXAlignment, clockLbl.Text = Enum.TextXAlignment.Right, "00:00"
        local clones = {}
        for i = 1, 3 do
            local c = Instance.new("Frame", gui)
            c.Size = UDim2.new(0, 46, 0, 120)
            c.BackgroundColor3, c.BackgroundTransparency = DARK, 1
            local strk = Instance.new("UIStroke", c)
            strk.Color, strk.Thickness, strk.Transparency = PURPLE, 2, 0.3
            clones[i] = c
        end
        gui.Parent = pg
        S.hallucGui = gui
        local hallucAcc = 0
        S.hallucConn = RunService.Heartbeat:Connect(function(dt)
            hallucAcc = hallucAcc + dt
            if hallucAcc < 0.05 then return end   -- ~20x/s: suave o bastante e bem mais leve que todo frame
            hallucAcc = 0
            tint.BackgroundTransparency = (math.random() < 0.06) and (0.75 + math.random() * 0.2) or 0.94
            if math.random() < 0.03 then
                clockLbl.Text = string.format("%02d:%02d", math.random(0, 99), math.random(0, 99))
                clockLbl.TextColor3 = (math.random() < 0.5) and PURPLE or Color3.new(1, 1, 1)
            end
            for _, c in ipairs(clones) do
                if math.random() < 0.015 then
                    c.Position = UDim2.new(math.random(), math.random(-40, 40), math.random(), math.random(-40, 40))
                    c.BackgroundTransparency = 0
                    task.delay(0.12 + math.random() * 0.2, function() if c.Parent then c.BackgroundTransparency = 1 end end)
                end
            end
        end)
    end

    local function stopHallucinations(S)
        if S.hallucConn then pcall(function() S.hallucConn:Disconnect() end) S.hallucConn = nil end
        if S.hallucGui then pcall(function() S.hallucGui:Destroy() end) S.hallucGui = nil end
    end


    local LOADING_TIME = 4.5   -- tempo mínimo da tela de carregamento (s)
    local JUMP_MIN, JUMP_MAX = 8, 16   -- intervalo (s) entre jumpscares aleatórios na tela do alvo
    local JUMP_STAB_CHANCE = 0.2       -- chance de dar jumpscare junto com um Stab

    local SoundService    = game:GetService("SoundService")
    local ContentProvider = game:GetService("ContentProvider")

    -- som 3D que sai de uma peça (o Noli, ou o alvo) e se apaga sozinho
    local function playAt(parent, id, vol, maxDist)
        if not parent or not parent.Parent then return end
        local sd = Instance.new("Sound")
        sd.SoundId, sd.Volume, sd.RollOffMaxDistance = "rbxassetid://" .. id, vol or 1, maxDist or 90
        sd.Parent = parent
        sd.Ended:Connect(function() pcall(function() sd:Destroy() end) end)
        sd:Play()
        Debris:AddItem(sd, 15)
    end

    -- imagem (resolve Decal -> textura quando precisa)
    local function imgOf(id)
        local ok, r = pcall(resolveImage, id)
        if ok and r and r ~= "" then return r end
        return "rbxassetid://" .. tostring(id)
    end

    -- TELA DE CARREGAMENTO: fundo com imagem + barra bonita embaixo. Mostra o progresso real (pré-carga) e um tempo mínimo.
    local function loadingScreen(S, myToken, steps, minTime)
        local pg = LocalPlayer:WaitForChild("PlayerGui")
        local old = pg:FindFirstChild("NoliLoading")
        if old then old:Destroy() end
        local gui = Instance.new("ScreenGui")
        gui.Name, gui.IgnoreGuiInset, gui.ResetOnSpawn, gui.DisplayOrder = "NoliLoading", true, false, 2000
        local root = Instance.new("CanvasGroup", gui)
        root.Size, root.BackgroundColor3, root.BorderSizePixel, root.GroupTransparency = UDim2.new(1, 0, 1, 0), Color3.new(0, 0, 0), 0, 1
        local bg = Instance.new("ImageLabel", root)
        bg.Size, bg.BackgroundTransparency, bg.ScaleType = UDim2.new(1, 0, 1, 0), 1, Enum.ScaleType.Crop
        local dim = Instance.new("Frame", root)
        dim.Size, dim.BackgroundColor3, dim.BackgroundTransparency, dim.BorderSizePixel = UDim2.new(1, 0, 1, 0), Color3.new(0, 0, 0), 0.5, 0
        local shade = Instance.new("Frame", root)
        shade.AnchorPoint, shade.Position, shade.Size = Vector2.new(0, 1), UDim2.new(0, 0, 1, 0), UDim2.new(1, 0, 0.38, 0)
        shade.BackgroundColor3, shade.BorderSizePixel = Color3.new(0, 0, 0), 0
        local sg = Instance.new("UIGradient", shade)
        sg.Rotation = 90
        sg.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.1) })

        local title = Instance.new("TextLabel", root)
        title.AnchorPoint, title.Position, title.Size = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.4, 0), UDim2.new(0.9, 0, 0, 90)
        title.BackgroundTransparency, title.Font, title.TextSize = 1, Enum.Font.GothamBlack, 78
        title.TextColor3, title.Text = Color3.new(1, 1, 1), "NOLI"
        local ts = Instance.new("UIStroke", title)
        ts.Color, ts.Thickness = PURPLE, 3
        local sub = Instance.new("TextLabel", root)
        sub.AnchorPoint, sub.Position, sub.Size = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 0), UDim2.new(0.9, 0, 0, 30)
        sub.BackgroundTransparency, sub.Font, sub.TextSize = 1, Enum.Font.GothamMedium, 20
        sub.TextColor3, sub.Text = Color3.fromRGB(210, 180, 255), "Algo está se aproximando..."

        local label = Instance.new("TextLabel", root)
        label.AnchorPoint, label.Position, label.Size = Vector2.new(0, 1), UDim2.new(0.2, 0, 0.915, 0), UDim2.new(0.4, 0, 0, 24)
        label.BackgroundTransparency, label.Font, label.TextSize = 1, Enum.Font.GothamBold, 16
        label.TextColor3, label.TextXAlignment, label.Text = Color3.new(1, 1, 1), Enum.TextXAlignment.Left, "Carregando..."
        local pct = Instance.new("TextLabel", root)
        pct.AnchorPoint, pct.Position, pct.Size = Vector2.new(1, 1), UDim2.new(0.8, 0, 0.915, 0), UDim2.new(0.2, 0, 0, 24)
        pct.BackgroundTransparency, pct.Font, pct.TextSize = 1, Enum.Font.GothamBold, 16
        pct.TextColor3, pct.TextXAlignment, pct.Text = PURPLE, Enum.TextXAlignment.Right, "0%"

        local barBg = Instance.new("Frame", root)
        barBg.AnchorPoint, barBg.Position, barBg.Size = Vector2.new(0.5, 1), UDim2.new(0.5, 0, 0.95, 0), UDim2.new(0.6, 0, 0, 20)
        barBg.BackgroundColor3, barBg.BorderSizePixel = Color3.fromRGB(16, 6, 28), 0
        Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)
        local bs = Instance.new("UIStroke", barBg)
        bs.Color, bs.Thickness = PURPLE, 2
        local fill = Instance.new("Frame", barBg)
        fill.Size, fill.BorderSizePixel = UDim2.new(0, 0, 1, 0), 0
        fill.BackgroundColor3 = Color3.new(1, 1, 1)
        Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
        local fg = Instance.new("UIGradient", fill)
        fg.Color = ColorSequence.new(Color3.fromRGB(110, 40, 200), Color3.fromRGB(235, 210, 255))

        gui.Parent = pg
        S.loadGui = gui
        TweenService:Create(root, TweenInfo.new(0.35), { GroupTransparency = 0 }):Play()
        task.spawn(function()
            local im = imgOf(NOLI.LOAD_BG)
            if bg.Parent then bg.Image = im end
        end)

        local done, total = 0, #steps
        for _, fn in ipairs(steps) do
            task.spawn(function() pcall(fn) done = done + 1 end)
        end
        local t0, shown = os.clock(), 0
        while NOLI.token == myToken do
            local el = os.clock() - t0
            local real = (total > 0) and (done / total) or 1
            local goal = math.min(real, math.clamp(el / minTime, 0, 1))
            if el > minTime + 10 then goal = 1 end   -- trava de segurança: nunca prende pra sempre
            local dt = RunService.Heartbeat:Wait()
            shown = shown + (goal - shown) * math.min(1, dt * 6)
            fill.Size = UDim2.new(shown, 0, 1, 0)
            pct.Text = string.format("%d%%", math.floor(shown * 100 + 0.5))
            if goal >= 1 and shown > 0.995 then break end
        end
        if NOLI.token == myToken then
            fill.Size, pct.Text, label.Text = UDim2.new(1, 0, 1, 0), "100%", "Pronto!"
            task.wait(0.3)
            TweenService:Create(root, TweenInfo.new(0.45), { GroupTransparency = 1 }):Play()
            task.wait(0.5)
        end
        pcall(function() gui:Destroy() end)
        S.loadGui = nil
    end

    -- JUMPSCARE com GLITCH na tela do alvo: a imagem some e volta várias vezes e não fica parada
    local function jumpscareGlitch(S)
        if not S.jumpImgs or #S.jumpImgs == 0 then return end
        if os.clock() - (S.lastJump or 0) < 2.5 then return end
        S.lastJump = os.clock()
        local pg = LocalPlayer:WaitForChild("PlayerGui")
        local old = pg:FindFirstChild("NoliJumpscare")
        if old then old:Destroy() end
        local gui = Instance.new("ScreenGui")
        gui.Name, gui.IgnoreGuiInset, gui.ResetOnSpawn, gui.DisplayOrder = "NoliJumpscare", true, false, 1500
        local bgf = Instance.new("Frame", gui)
        bgf.Size, bgf.BackgroundColor3, bgf.BorderSizePixel, bgf.BackgroundTransparency = UDim2.new(1, 0, 1, 0), Color3.new(0, 0, 0), 0, 0.2
        local im = Instance.new("ImageLabel", gui)
        im.AnchorPoint, im.Position, im.Size = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 0), UDim2.new(1.1, 0, 1.1, 0)
        im.BackgroundTransparency, im.ScaleType = 1, Enum.ScaleType.Crop
        im.Image = S.jumpImgs[math.random(1, #S.jumpImgs)]
        gui.Parent = pg
        S.jumpGui = gui
        task.spawn(function()
            local tints = { Color3.new(1, 1, 1), Color3.fromRGB(255, 130, 255), Color3.fromRGB(255, 70, 70), Color3.fromRGB(140, 255, 255) }
            for _ = 1, math.random(12, 18) do
                if not gui.Parent then return end
                local on = math.random() < 0.6
                gui.Enabled = on
                if on then
                    local sc = 1.05 + math.random() * 0.25
                    im.Size = UDim2.new(sc, 0, sc, 0)
                    im.Position = UDim2.new(0.5, math.random(-35, 35), 0.5, math.random(-35, 35))
                    im.Rotation = math.random(-4, 4)
                    im.ImageColor3 = tints[math.random(1, #tints)]
                    if #S.jumpImgs > 1 and math.random() < 0.3 then im.Image = S.jumpImgs[math.random(1, #S.jumpImgs)] end
                end
                task.wait(0.03 + math.random() * 0.09)
            end
            pcall(function() gui:Destroy() end)
            if S.jumpGui == gui then S.jumpGui = nil end
        end)
    end

    function NOLI.cooldownLeft()
        return math.max(NOLI.cdEnd - os.clock(), 0)
    end

    -- limpa o Noli no cliente atual (roda em todo mundo com o script)
    function NOLI.clearLocal(silent)
        NOLI.token = NOLI.token + 1
        local S = NOLI.S
        NOLI.S, NOLI.busy = nil, false
        if S then
            if S.conn then pcall(function() S.conn:Disconnect() end) end
            stopHallucinations(S)
            for _, k in ipairs({ "loadGui", "jumpGui", "theme" }) do
                if S[k] then pcall(function() S[k]:Destroy() end) S[k] = nil end
            end
            if S.folder then pcall(function() S.folder:Destroy() end) end
        end
        if S and not silent then notify("Noli", "O Noli foi embora.") end
    end

    function NOLI.cancelAll()
        NOLI.clearLocal(true)
        sendNetCmd(";NOLI_CLEAR ALL")
    end

    -- ADMIN: manda o Noli perseguir `target`
    function NOLI.cast(target)
        if not target or target == "" then return false end
        if NOLI.busy then notify("Noli", "O Noli já está ativo.") return false end
        local left = NOLI.cooldownLeft()
        if left > 0 then notify("Noli", "Em recarga: " .. math.ceil(left) .. "s") return false end
        task.spawn(function() pcall(NOLI.run, LocalPlayer.Name, target) end)
        sendNetCmd(";NOLI_SPAWN " .. target)
        return true
    end

    -- roda em TODO cliente com o hub (admin direto + os outros via rede)
    function NOLI.run(senderName, targetName)
        -- trava ANTES de qualquer espera (evita 2 Nolis quando duas chamadas chegam quase juntas)
        if NOLI.busy then return end
        NOLI.busy = true
        NOLI.cancelFlag, NOLI.token = false, NOLI.token + 1
        local myToken = NOLI.token
        local targetPlr = Players:FindFirstChild(targetName)
        if not targetPlr then NOLI.clearLocal(true) return end
        local tChar = targetPlr.Character or targetPlr.CharacterAdded:Wait()
        local tHrp = tChar:WaitForChild("HumanoidRootPart", 5)
        local tHum = tChar:FindFirstChildOfClass("Humanoid")
        if not tHrp or not tHum then NOLI.clearLocal(true) return end
        if NOLI.token ~= myToken then return end

        -- limpa qualquer Noli esquecido de uma corrida antiga, se sobrou algum
        for _, f in ipairs(workspace:GetChildren()) do
            if f.Name:sub(1, 5) == "NOLI_" then pcall(function() f:Destroy() end) end
        end

        local iAmTarget = (LocalPlayer.Name == targetName)
        local hearing = iAmTarget or senderName == LocalPlayer.Name   -- quem vê a tela de carregamento / ouve o som

        local folder = Instance.new("Folder")
        folder.Name = "NOLI_" .. myToken
        folder.Parent = workspace
        local S = { folder = folder, tHrp = tHrp, feinted = false, jumpImgs = {} }
        NOLI.S = S

        -- ===== CARREGAMENTO (barra) + pré-carga do modelo, jumpscares e som/animação extra =====
        local tpl
        local steps = {
            function() tpl = loadNoliTemplate() end,
            function() for _, id in ipairs(NOLI.JUMP_IDS) do table.insert(S.jumpImgs, imgOf(id)) end end,
            function()
                local objs = {}
                local function add(id)
                    local sd = Instance.new("Sound")
                    sd.SoundId = "rbxassetid://" .. id
                    table.insert(objs, sd)
                end
                for _, id in ipairs(NOLI.CHASE_THEMES) do add(id) end
                add(NOLI.HIT_SOUND)
                for _, id in ipairs(NOLI.VOICES) do add(id) end
                local fin = false
                task.spawn(function() pcall(function() ContentProvider:PreloadAsync(objs) end) fin = true end)
                local t0 = os.clock()
                while not fin and os.clock() - t0 < 6 do task.wait(0.1) end   -- no máximo 6s, nunca prende
                for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
            end,
        }
        if hearing then
            loadingScreen(S, myToken, steps, LOADING_TIME)
        else
            local done = 0
            for _, fn in ipairs(steps) do task.spawn(function() pcall(fn) done = done + 1 end) end
            local t0 = os.clock()
            while (done < #steps or os.clock() - t0 < LOADING_TIME) and os.clock() - t0 < LOADING_TIME + 10 do
                task.wait(0.1)
                if NOLI.token ~= myToken then return end
            end
        end
        if NOLI.token ~= myToken then return end
        if iAmTarget then startHallucinations(S) end

        -- ===== ENTRADA = o 1º uso do Observant (teleporte real): aviso no chão, depois ele aparece =====
        local behind = -tHrp.CFrame.LookVector
        local groundNear = groundY(tHrp.Position + behind * 28, folder, tHrp.Position.Y - 3)
        local curPos = Vector3.new(tHrp.Position.X + behind.X * 28, groundNear, tHrp.Position.Z + behind.Z * 28)
        warningMark(tHrp.Position, folder)
        task.wait(TELEGRAPH_TIME)
        if NOLI.token ~= myToken then return end
        S.nextObservant = os.clock() + OBSERVANT_INITIAL_CD

        local model = Instance.new("Model")
        model.Name = "Noli"
        local root = Instance.new("Part")
        root.Name, root.Size, root.Transparency = "Root", Vector3.new(2, 2, 2), 1
        root.Anchored, root.CanCollide, root.CanTouch = true, false, false
        root.Parent = model
        model.PrimaryPart = root
        local hOff, cloneRef = 0, nil
        if tpl then
            local clone = tpl:Clone()
            for _, d in ipairs(clone:GetDescendants()) do
                if d:IsA("BasePart") then d.Anchored, d.CanCollide = true, false end
            end
            clone.Parent = model
            local cf, size = clone:GetBoundingBox()
            root.CFrame = CFrame.new(cf.Position.X, cf.Position.Y - size.Y / 2, cf.Position.Z)
            hOff = size.Y / 2
            cloneRef = clone
        else
            root.Transparency, root.Size, root.Color, root.Material = 0.2, Vector3.new(3, 7, 3), Color3.fromRGB(20, 5, 35), Enum.Material.Neon
            hOff = 3.5
        end
        local function draw(lookTarget)
            model:PivotTo(CFrame.lookAt(curPos + Vector3.new(0, hOff, 0), lookTarget + Vector3.new(0, hOff, 0)))
        end
        draw(tHrp.Position)
        model.Parent = folder
        rushTrail(model)

        -- TEMAS DE PERSEGUIÇÃO: tocam em sequência (só pra quem foi atacado e pra quem invocou)
        if hearing and #NOLI.CHASE_THEMES > 0 then
            local order = {}
            for _, id in ipairs(NOLI.CHASE_THEMES) do table.insert(order, id) end
            for i = #order, 2, -1 do local j = math.random(1, i) order[i], order[j] = order[j], order[i] end
            local idx, fails = 0, 0
            local function nextTheme()
                if NOLI.token ~= myToken or fails >= #order then return end
                idx = idx % #order + 1
                local th = Instance.new("Sound")
                th.SoundId, th.Volume = "rbxassetid://" .. order[idx], 0.7
                th.Parent = SoundService
                S.theme = th
                local started = os.clock()
                th.Ended:Connect(function()
                    pcall(function() th:Destroy() end)
                    if os.clock() - started < 1 then fails = fails + 1 end   -- terminou na hora = som que não carregou
                    task.delay(0.5, nextTheme)
                end)
                th:Play()
            end
            nextTheme()
        end
        -- FALAS do Noli: uma ao chegar e outras de vez em quando
        task.spawn(function()
            task.wait(2)
            while NOLI.token == myToken and #NOLI.VOICES > 0 do
                playAt(root, NOLI.VOICES[math.random(1, #NOLI.VOICES)], 1.4, 120)
                task.wait(10 + math.random() * 10)
            end
        end)

        local rushUntil, nextStab, nextNova = 0, 0, os.clock() + 2
        local telegraphing = false
        local startT = os.clock()
        S.conn = RunService.Heartbeat:Connect(function(dt)
            if NOLI.token ~= myToken then return end
            if os.clock() - startT > DURATION then NOLI.clearLocal() return end
            if not tChar.Parent or tHum.Health <= 0 or not tHrp.Parent then NOLI.clearLocal() return end
            if telegraphing then return end

            local dist = (Vector3.new(tHrp.Position.X, curPos.Y, tHrp.Position.Z) - curPos).Magnitude
            local now = os.clock()

            if now < rushUntil then
                -- Void Rush: CORRIDA rápida (não teleporte), sempre grudado no chão
                local dir = Vector3.new(tHrp.Position.X - curPos.X, 0, tHrp.Position.Z - curPos.Z)
                if dir.Magnitude > 0.1 then
                    dir = dir.Unit
                    local nx, nz = curPos.X + dir.X * RUSH_SPEED * dt, curPos.Z + dir.Z * RUSH_SPEED * dt
                    curPos = Vector3.new(nx, groundY(Vector3.new(nx, curPos.Y, nz), folder, curPos.Y), nz)
                    draw(tHrp.Position)
                end
            elseif dist > OBSERVANT_DIST and now >= (S.nextObservant or 0) then
                -- OBSERVANT: o único teleporte real, com a recarga de verdade (telegrafa antes de chegar)
                telegraphing = true
                warningMark(tHrp.Position, folder)
                task.delay(TELEGRAPH_TIME, function()
                    if NOLI.token ~= myToken then return end
                    local b2 = -tHrp.CFrame.LookVector
                    local gy = groundY(tHrp.Position + b2 * (MELEE_RANGE + 6), folder, tHrp.Position.Y - 3)
                    curPos = Vector3.new(tHrp.Position.X + b2.X * (MELEE_RANGE + 6), gy, tHrp.Position.Z + b2.Z * (MELEE_RANGE + 6))
                    draw(tHrp.Position)
                    S.nextObservant = os.clock() + (S.feinted and OBSERVANT_FEINT_CD or OBSERVANT_CD)
                    S.feinted = false
                    telegraphing = false
                end)
            elseif dist > RUSH_DIST and now >= (S.nextRush or 0) then
                rushUntil, S.nextRush = now + 1.1, now + RUSH_CD
            elseif dist <= MELEE_RANGE then
                if now >= nextStab then
                    nextStab = now + STAB_CD
                    stabFX(curPos + Vector3.new(0, hOff, 0), tHrp.Position)
                    playAt(tHrp, NOLI.HIT_SOUND, 2, 80)
                    if iAmTarget then
                        pcall(function() tHum:TakeDamage(18) end)
                        if math.random() < JUMP_STAB_CHANCE then jumpscareGlitch(S) end
                    end
                end
            else
                local dir = Vector3.new(tHrp.Position.X - curPos.X, 0, tHrp.Position.Z - curPos.Z)
                if dir.Magnitude > 0.1 then
                    dir = dir.Unit
                    local nx, nz = curPos.X + dir.X * SPEED * dt, curPos.Z + dir.Z * SPEED * dt
                    curPos = Vector3.new(nx, groundY(Vector3.new(nx, curPos.Y, nz), folder, curPos.Y), nz)
                    draw(tHrp.Position)
                end
                if dist <= NOVA_RANGE and now >= nextNova then
                    nextNova = now + NOVA_CD
                    local from = curPos + Vector3.new(0, hOff + 1, 0)
                    novaFX(from, tHrp.Position + Vector3.new(0, 2, 0))
                    task.delay(0.55, function()
                        if NOLI.token == myToken then playAt(tHrp, NOLI.HIT_SOUND, 2.5, 100) end
                    end)
                    if iAmTarget then
                        task.delay(0.55, function()
                            if NOLI.token == myToken then pcall(function() tHum:TakeDamage(22) end) end
                        end)
                    end
                end
            end
        end)

        -- jumpscares aleatórios (com glitch) na tela do alvo
        if iAmTarget then
            task.spawn(function()
                while NOLI.token == myToken do
                    task.wait(JUMP_MIN + math.random() * (JUMP_MAX - JUMP_MIN))
                    if NOLI.token ~= myToken then break end
                    jumpscareGlitch(S)
                end
            end)
        end

        task.delay(DURATION + 1, function()
            if NOLI.token == myToken then NOLI.clearLocal() end
        end)
        if senderName == LocalPlayer.Name then NOLI.cdEnd = os.clock() + COOLDOWN + DURATION end
    end

    -- FINTA: mostra o aviso do Observant sem teleportar de verdade. Se o próximo teleporte vier logo
    -- depois de uma finta, a recarga dele fica mais curta (15s), igual no Forsaken.
    function NOLI.feintLocal()
        local S = NOLI.S
        if not S or not S.tHrp then return end
        warningMark(S.tHrp.Position, S.folder)
        S.feinted = true
    end

    function NOLI.feint()
        if not NOLI.busy then notify("Noli", "O Noli não está ativo.") return end
        task.spawn(NOLI.feintLocal)
        sendNetCmd(";NOLI_FEINT ALL")
    end
end

local function triggerCommand(action, target, extraArg)
    if not target or target == "" then return end
    if action == "GOJO_DOMAIN" then
        GOJO.cast(target)
        return
    elseif action == "NOLI_SPAWN" then
        NOLI.cast(target)
        return
    elseif action == "NOLI_CLEAR" then
        NOLI.cancelAll()
        return
    elseif action == "NOLI_FEINT" then
        NOLI.feint()
        return
    elseif BROADCAST_ACTIONS[action] then
        task.spawn(function() pcall(runBroadcast, action, LocalPlayer.Name, target) end)
    elseif target == LocalPlayer.Name or target == "ALL" then
        executeActionLocally(action, LocalPlayer.Name, extraArg)
    end
    local cmd = ";" .. action .. " " .. target
    if extraArg then cmd = cmd .. " " .. extraArg end
    sendNetCmd(cmd)
    notify("ADM", action .. " → " .. target)
end

local function getPlayerNames()
    local n = {}
    for _, p in pairs(Players:GetPlayers()) do table.insert(n, p.Name) end
    return n
end

local ok, WindUI = pcall(function()
    return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
end)
if not ok or not WindUI then
    notify("Erro", "Falha ao carregar WindUI.")
else
    local HUB_NAME   = "Fantasma1l hub"
    local HUB_VER    = "FANTASMA1L HUB | Administrator Version | V1.29"
    local HUB_AUTHOR = "By Fantasma1l / renegado6661l"
    local HUB_ICON   = "rbxassetid://96158245519599"   -- imagem no lugar do fantasma

    -- chama método do WindUI tentando as duas assinaturas (obj:método e obj.método)
    local function try(obj, name, ...)
        local f = obj and obj[name]
        if type(f) ~= "function" then return false end
        local args = table.pack(...)
        if pcall(f, obj, table.unpack(args, 1, args.n)) then return true end
        return (pcall(f, table.unpack(args, 1, args.n)))
    end

    -- ================== TEMAS EM DEGRADÊ (com sombra) ==================
    local BLACK = Color3.new(0, 0, 0)
    local function addTheme(id, c1, c2, accent, light)
        local bg = c1
        pcall(function()
            if WindUI.Gradient then
                bg = WindUI:Gradient({
                    ["0"]   = { Color = c1, Transparency = 0 },
                    ["100"] = { Color = c2, Transparency = 0 },
                }, { Rotation = 35 })
            end
        end)
        local text = light and Color3.fromRGB(20, 20, 24) or Color3.fromRGB(255, 255, 255)
        pcall(function()
            WindUI:AddTheme({
                Name        = id,
                Accent      = accent,
                Dialog      = c2:Lerp(BLACK, 0.3),
                Outline     = accent,
                Text        = text,
                Placeholder = text:Lerp(c2, 0.5),
                Background  = bg,
                Button      = c1:Lerp(BLACK, 0.2),
                Icon        = accent,
            })
        end)
    end

    local function shaded(base) return base:Lerp(BLACK, 0.3), base:Lerp(BLACK, 0.8) end

    local THEME_LIST = {
        { "Padrão (atual)", "Dark" },
    }
    local function solid(label, base)
        local c1, c2 = shaded(base)
        addTheme("F1L_" .. label, c1, c2, base)
        table.insert(THEME_LIST, { label, "F1L_" .. label })
    end
    solid("Azul",     Color3.fromRGB(40, 110, 255))
    solid("Vermelho", Color3.fromRGB(230, 30, 40))
    solid("Laranja",  Color3.fromRGB(255, 130, 20))
    solid("Roxo",     Color3.fromRGB(150, 60, 230))
    solid("Amarelo",  Color3.fromRGB(250, 200, 20))
    solid("Verde",    Color3.fromRGB(40, 200, 90))
    solid("Cinza",    Color3.fromRGB(130, 135, 145))
    addTheme("F1L_Branco", Color3.fromRGB(245, 245, 248), Color3.fromRGB(170, 175, 185), Color3.fromRGB(60, 60, 70), true)
    table.insert(THEME_LIST, { "Branco", "F1L_Branco" })
    addTheme("F1L_Preto", Color3.fromRGB(22, 22, 26), Color3.fromRGB(4, 4, 6), Color3.fromRGB(200, 200, 205))
    table.insert(THEME_LIST, { "Preto", "F1L_Preto" })
    addTheme("F1L_BrancoAzul", Color3.fromRGB(245, 245, 250), Color3.fromRGB(50, 110, 240), Color3.fromRGB(40, 90, 220), true)
    table.insert(THEME_LIST, { "Branco e Azul", "F1L_BrancoAzul" })
    addTheme("F1L_LilasVerde", Color3.fromRGB(176, 132, 235), Color3.fromRGB(40, 170, 110), Color3.fromRGB(130, 80, 220))
    table.insert(THEME_LIST, { "Lilás e Verde", "F1L_LilasVerde" })
    addTheme("F1L_PretoLilas", Color3.fromRGB(10, 10, 14), Color3.fromRGB(130, 80, 210), Color3.fromRGB(160, 110, 240))
    table.insert(THEME_LIST, { "Preto e Lilás", "F1L_PretoLilas" })

    local THEME_NAMES, THEME_IDS = {}, {}
    for _, t in ipairs(THEME_LIST) do
        table.insert(THEME_NAMES, t[1])
        THEME_IDS[t[1]] = t[2]
    end

    -- ================== JANELA ==================
    local Window = WindUI:CreateWindow({
        Title        = HUB_NAME .. " | " .. HUB_VER,
        Author       = HUB_AUTHOR,
        Icon         = HUB_ICON,
        Theme        = "Dark",
        Transparent  = true,
        Size         = UDim2.fromOffset(620, 400),
        SideBarWidth = 160,
        HasOutline   = false,
        Resizable    = true,
        ScrollBarEnabled = true,
    })

    -- Botão flutuante minimizado: pílula com borda azul → rosa
    pcall(function()
        Window:EditOpenButton({
            Title           = HUB_NAME .. " | Administrador",
            Icon            = HUB_ICON,
            CornerRadius    = UDim.new(1, 0),
            StrokeThickness = 3,
            Color           = ColorSequence.new(
                Color3.fromHex("3B82F6"),
                Color3.fromHex("FF2DAA")
            ),
            OnlyMobile      = false,
            Enabled         = true,
            Draggable       = true,
        })
    end)


    -- ícone da janela balançando
    task.spawn(function()
        task.wait(0.6)
        local main = Window.UIElements and Window.UIElements.Main
        if not main then return end
        for _, d in ipairs(main:GetDescendants()) do
            if d:IsA("ImageLabel") and string.find(tostring(d.Image), "96158245519599", 1, true) then
                d.Rotation = -8
                game:GetService("TweenService"):Create(d,
                    TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
                    { Rotation = 8 }):Play()
                break
            end
        end
    end)

    -- ================== AÇÕES ==================
    local function toggleFX(kind)
        local stateTable = (kind == "FLASH") and FXNET.flash or FXNET.aura
        local isOn = stateTable[LocalPlayer.Name] ~= nil
        FXNET.send(kind .. (isOn and "_OFF" or "_ON"), LocalPlayer.Name)
    end

    local function sair()
        if WORLD.returnCF then
            WORLD.exit()
            return
        end
        pcall(POOL.clear, true)
        pcall(roubeUmBrainrot, "OFF")
        pcall(LEVEL188.clear, true)
        pcall(SALABRANCA.clear, true)
        pcall(ILHABLOX.clear, true)
        pcall(FNAF2.clear, true)
        pcall(MEEP.clear, true)
        if workspace:FindFirstChild("Backrooms_Level0") then pcall(clearBackrooms) end
        task.wait(0.3)
        local chr = LocalPlayer.Character
        local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
        local best, bestD
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("SpawnLocation") then
                local dist = hrp and (d.Position - hrp.Position).Magnitude or 0
                if not best or dist < bestD then best, bestD = d, dist end
            end
        end
        if hrp and best then
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.CFrame = best.CFrame + Vector3.new(0, 5, 0)
        end
        notify("ADM", best and "De volta ao spawn." or "Sem SpawnLocation no mapa; use reset.")
    end

    -- ================== COMANDOS (sem Locust / Xester / Memes) ==================
    local function cmd(title, desc, cb)
        return { kind = "button", title = title, desc = desc, cb = cb }
    end
    local function exec(name, action, withExtra)
        return cmd(";" .. name, "Execute ;" .. name .. " no Jogador", function()
            triggerCommand(action, selectedPlayerName, withExtra and selectedPlayerName or nil)
        end)
    end

    local CATEGORIES = {
        {
            name = "Admin Commands", icon = "shield-check",
            section = "Admin", sectionIcon = "settings-2",
            items = {
                exec("kick",     "KICK"),
                { kind = "input", title = "Motivo do Kick", placeholder = "Digite o motivo...",
                  cb = function(t) HUBCFG.kickReason = t end },
                cmd(";kickmotivo", "Runs ;Kick PlayerName Reason", function()
                    if selectedPlayerName == LocalPlayer.Name then
                        notify("ADM", "Selecione outro jogador como alvo.")
                        return
                    end
                    local why = HUBCFG.kickReason ~= "" and HUBCFG.kickReason or nil
                    triggerCommand("KICKR", selectedPlayerName, why)
                end),
                exec("killplus",   "KILLPLUS"),
                exec("loopkill",   "LOOPKILL"),
                exec("unloopkill", "UNLOOPKILL"),
                exec("float",      "FLOAT"),
                exec("unfloat",    "UNFLOAT"),
                exec("rejoin",     "REJOIN"),
                exec("fling",      "FLING"),
                cmd(";flingall", "Fling em TODOS que usam o hub (menos você)", function()
                    triggerCommand("FLING", "ALL")
                end),
                exec("kill",     "KILL"),
                exec("freeze",   "FREEZE"),
                exec("unfreeze", "UNFREEZE"),
                exec("ice",      "ICE"),
                exec("unice",    "UNICE"),
                exec("jail",     "JAIL", true),
                exec("unjail",   "UNJAIL", true),
                exec("castigo",   "CASTIGO", true),
                exec("uncastigo", "UNCASTIGO", true),
                exec("explode",  "EXPLODE"),
                exec("crash",    "CRASH"),
                exec("bring",    "TP_TO_POS"),
                exec("goto",     "TP_ME"),
                exec("visible",  "VISIBLE"),
                cmd(";skyline",  "Atropelar o Jogador com Skyline", function() spawnSkyline(selectedPlayerName) end),
                cmd(";hdpainel",   "Colocar o HD Painel no jogo (só aparece pra você)", function() HDPAINEL.spawn() end),
                cmd(";unhdpainel", "Remover o HD Painel", function() HDPAINEL.clear() end),
                exec("kamui",    "KAMUI"),
                cmd(";backrooms",   "Backrooms (Eu e o Alvo)", function()
                    WORLD.cast("BACKROOMS", selectedPlayerName)
                end),
                cmd(";unbackrooms", "Sair das Backrooms (tela preta e volta onde estava)", function()
                    WORLD.uncast("BACKROOMS")
                end),
                cmd(";lifeform",   "The Lifeform no Alvo", function()
                    triggerCommand("LIFEFORM_SPAWN", selectedPlayerName, selectedPlayerName)
                end),
                cmd(";unlifeform", "Remover The Lifeform", function()
                    task.spawn(function() pcall(clearLifeform) end)
                    sendNetCmd(";LIFEFORM_CLEAR ALL")
                end),
                cmd(";poolrooms",   "Poolrooms (Eu e o Alvo)", function()
                    WORLD.cast("POOLROOMS", selectedPlayerName)
                end),
                cmd(";unpoolrooms", "Sair das Poolrooms (tela preta e volta onde estava)", function()
                    WORLD.uncast("POOLROOMS")
                end),
                cmd(";level188",   "Level 188 - Courtyard of Windows (Eu e o Alvo)", function()
                    WORLD.cast("LEVEL188", selectedPlayerName)
                end),
                cmd(";unlevel188", "Sair do Level 188 (tela preta e volta onde estava)", function()
                    WORLD.uncast("LEVEL188")
                end),
                cmd(";level188all", "Level 188 - Courtyard of Windows (Todos)", function() triggerCommand("LEVEL188_SPAWN", "ALL") end),
                cmd(";salabranca",    "Sala Branca (Eu e o Alvo)", function()
                    WORLD.cast("SALABRANCA", selectedPlayerName)
                end),
                cmd(";salabrancaall", "Sala Branca (Todos)", function() triggerCommand("SALABRANCA_SPAWN", "ALL") end),
                cmd(";unsalabranca",  "Sair da Sala Branca (tela preta e volta onde estava)", function()
                    WORLD.uncast("SALABRANCA")
                end),
                cmd(";ilhadoblox",    "Ilha do Blox - mapa Blox Fruits (Eu e o Alvo)", function()
                    WORLD.cast("ILHABLOX", selectedPlayerName)
                end),
                cmd(";ilhadobloxall", "Ilha do Blox (Todos)", function() triggerCommand("ILHABLOX_SPAWN", "ALL") end),
                cmd(";unilhadoblox",  "Sair da Ilha do Blox (tela preta e volta onde estava)", function()
                    WORLD.uncast("ILHABLOX")
                end),
                cmd(";meepcity4",     "MeepCity4 - teleporta só você pro mapa (modelo 16423000248)", function()
                    WORLD.handle("MEEPCITY", "spawn", LocalPlayer.Name, "")
                end),
                cmd(";unmeepcity4",   "Sair do MeepCity4 (tela preta e volta onde estava)", function()
                    task.spawn(WORLD.exit, "MEEPCITY")
                end),
                cmd(";fnaf2",   "FNAF 2 - animatrônicos perseguem você e o alvo (Eu e o Alvo)", function()
                    WORLD.cast("FNAF2", selectedPlayerName)
                end),
                cmd(";unfnaf2", "Sair do FNAF 2 (tela preta e volta onde estava)", function()
                    WORLD.uncast("FNAF2")
                end),
            },
        },
        {
            name = "Monstros", icon = "skull",
            section = "Monstros (vão atrás do alvo selecionado)", sectionIcon = "footprints",
            items = {
                cmd(";noli",   "Mandar o Noli perseguir e atacar o alvo", function()
                    NOLI.cast(selectedPlayerName)
                end),
                cmd(";unnoli", "Fazer o Noli ir embora", function()
                    NOLI.cancelAll()
                end),
                cmd(";nolifinta", "Finta (mostra o aviso sem teleportar; deixa o próximo teleporte mais rápido)", function()
                    NOLI.feint()
                end),
            },
        },
        {
            name = "Players Effect", icon = "tv",
            section = "Efeitos Especiais e Jumpscares", sectionIcon = "flame",
            items = {
                exec("jumps1", "JUMPSCARE_1"),
                exec("jumps2", "JUMPSCARE_2"),
                exec("jumps3", "JUMPSCARE_3"),
                cmd(";flash",    "Flash (ligar/desligar)", function() toggleFX("FLASH") end),
                cmd(";goldaura", "Aura Dourada (ligar/desligar)", function() toggleFX("AURA") end),
                cmd(";brainrot",      "Roube um Brainrot (Eu e Alvo)", function()
                    WORLD.cast("BRAINROT", selectedPlayerName)
                end),
                cmd(";brainrotall",   "Roube um Brainrot (Todos)", function() triggerCommand("BRAINROT_SPAWN", "ALL") end),
                cmd(";unbrainrot",    "Sair do Brainrot (tela preta e volta onde estava)", function()
                    WORLD.uncast("BRAINROT")
                end),
                cmd(";sukuna",    "Expansão de Domínio [Sukuna]", function() triggerCommand("SUKUNA_DOMAIN", "ALL") end),
                cmd(";gojodominio", "Expansão de Domínio [Gojo] no jogador MAIS PRÓXIMO", function()
                    GOJO.cast("NEAREST")
                end),
                cmd(";gojodominiosel", "Expansão de Domínio [Gojo] no alvo selecionado (pode ser você)", function()
                    GOJO.cast(selectedPlayerName)
                end),
                cmd(";gojocancel", "Cancelar a Expansão de Domínio", function()
                    GOJO.cancelAll()
                end),
                cmd(";gonerplayer", "Goner Player (roupa + Machado Goner)", function() FantasmaGoner.activate() end),
                cmd(";gonerlearn", "Modo manual: ensinar roupa/animação (só se o automático falhar)", function() FantasmaGoner.relearn() end),
                cmd(";coolkideffectplayer", "Coolkid Effect Player (roupa + Martelo)", function() FantasmaCoolkid.activate() end),
                cmd(";tacos",     "Chuva de Tacos (Server)", function() triggerCommand("TACO_RAIN", "ALL") end),
                cmd(";untacos",   "Desativar Chuva de Tacos (Server)", function() triggerCommand("TACO_OFF", "ALL") end),
            },
        },
        {
            name = "Say / Command", icon = "terminal",
            section = "Say / Command", sectionIcon = "message-square",
            items = {
                { kind = "input", title = "Texto da Mensagem", placeholder = "Digite a frase...",
                  cb = function(t) customChatText = t end },
                cmd(";say", "Say with the Target", function()
                    if customChatText ~= "" then
                        triggerCommand("CHAT_AS", selectedPlayerName, customChatText)
                    end
                end),
                cmd(";controlarplayer", "Controlar Player (WASD anda, Espaço pula)", function()
                    if CTRLADM.ativo then
                        CTRLADM.desligar()
                        notify("ADM", "Controle do player desligado.")
                        return
                    end
                    if not selectedPlayerName or selectedPlayerName == "" then
                        notify("ADM", "Selecione um alvo primeiro.")
                        return
                    end
                    CTRLADM.ligar(selectedPlayerName)
                    notify("ADM", "Controlando " .. selectedPlayerName .. ": W A S D anda, Espaço pula. Clique de novo pra soltar.")
                end),
                cmd(";view", "Controlar Visão (View)", function()
                    isControlling = not isControlling
                    local tp = Players:FindFirstChild(selectedPlayerName)
                    if isControlling and tp and tp.Character then
                        workspace.CurrentCamera.CameraSubject = tp.Character:FindFirstChildOfClass("Humanoid")
                    else
                        workspace.CurrentCamera.CameraSubject = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    end
                end),
                exec("c00lkidd", "COOLKID_EFFECT", true),
                exec("unc00lkidd", "COOLKID_OFF", true),
            },
        },
        {
            name = "Authorized", icon = "key-round",
            section = "Authorized", sectionIcon = "badge-check",
            items = {
                cmd(";verificar", "Ver quem está usando o hub", function() FantasmaTag.verify() end),
                cmd(";spawn", "Sair dos mundos (voltar ao spawn)", function() task.spawn(sair) end),
            },
        },
    }

    -- ================== CONSTRUÇÃO DAS ABAS (leve: sem aba duplicada) ==================
    local dropdowns = {}
    local built = 0

    local function addTarget(tab)
        local dd = tab:Dropdown({
            Title    = "Selecionar Alvo",
            Values   = getPlayerNames(),
            Value    = selectedPlayerName,
            Callback = function(v) selectedPlayerName = v end,
        })
        table.insert(dropdowns, dd)
        tab:Button({
            Title = "Atualizar lista",
            Desc  = "Atualiza a lista de Selecionar Alvo com quem está no servidor agora",
            Icon  = "refresh-cw",
            Callback = function()
                local names = getPlayerNames()
                for _, d in ipairs(dropdowns) do
                    pcall(function()
                        if d.Refresh then d:Refresh(names)
                        elseif d.SetValues then d:SetValues(names) end
                    end)
                end
                local still = false
                for _, n in ipairs(names) do
                    if n == selectedPlayerName then still = true break end
                end
                if not still then selectedPlayerName = LocalPlayer.Name end
                notify("ADM", "Lista atualizada (" .. #names .. " jogadores).")
            end,
        })
    end

    local function addItem(tab, item)
        if item.kind == "input" then
            tab:Input({ Title = item.title, Placeholder = item.placeholder, Callback = item.cb })
        else
            tab:Button({ Title = item.title, Desc = item.desc, Icon = "mouse-pointer-click", Callback = item.cb })
        end
        built += 1
        if built % 8 == 0 then task.wait() end   -- não congela a tela ao montar o painel
    end

    for _, cat in ipairs(CATEGORIES) do
        local tab = Window:Tab({ Title = cat.name, Icon = cat.icon })
        if cat.name ~= "Authorized" then addTarget(tab) end
        tab:Section({ Title = cat.section, Icon = cat.sectionIcon })
        for _, item in ipairs(cat.items) do addItem(tab, item) end
    end

    -- ================== ABA MAPAS (ícones de mapa) ==================
    local TabMapas = Window:Tab({ Title = "Mapas", Icon = "map" })
    addTarget(TabMapas)
    TabMapas:Section({ Title = "Mapas (você e o alvo entram juntos)", Icon = "compass" })

    local lastMap = "BACKROOMS"
    local MAPAS = {
        { "Backrooms",     "door-open",  "BACKROOMS",  "Backrooms Level 0" },
        { "Poolrooms",     "waves",      "POOLROOMS",  "Poolrooms" },
        { "Brainrot",      "brain",      "BRAINROT",   "Roube um Brainrot" },
        { "Ilha do Blox",  "tree-palm",  "ILHABLOX",   "Ilha do Blox (Blox Fruits)" },
        { "Level 188",     "building-2", "LEVEL188",   "Level 188 - Courtyard of Windows" },
        { "MeepCity 4",    "house",      "MEEPCITY",   "MeepCity 4" },
        { "FNAF 2",        "ghost",      "FNAF2",      "FNAF 2 - animatrônicos perseguem você e o alvo" },
    }
    for _, mp in ipairs(MAPAS) do
        TabMapas:Button({
            Title = mp[1],
            Desc  = mp[4] .. " (Eu e o Alvo)",
            Icon  = mp[2],
            Callback = function()
                lastMap = mp[3]
                WORLD.cast(mp[3], selectedPlayerName)
            end,
        })
    end

    TabMapas:Section({ Title = "Sair", Icon = "log-out" })
    TabMapas:Button({
        Title = "Sair do mapa atual",
        Desc  = "Tela preta e volta pro lugar onde você estava (tira você e o alvo)",
        Icon  = "door-closed",
        Callback = function() WORLD.uncast(lastMap) end,
    })
    TabMapas:Button({
        Title = "Voltar ao spawn (só eu)",
        Desc  = "Sai de qualquer mapa só pra você",
        Icon  = "undo-2",
        Callback = function() task.spawn(sair) end,
    })

    -- ================== ABA CONFIGURAÇÃO ==================
    local TabCfg = Window:Tab({ Title = "Configuração", Icon = "settings" })

    -- ---- Tag ----
    TabCfg:Section({ Title = "Tag", Icon = "tag" })
    TabCfg:Toggle({
        Title = "Tag ativada",
        Desc  = "Liga/desliga a tag (a sua e as que você vê)",
        Value = true,
        Callback = function(v) FantasmaTag.setEnabled(v) end,
    })
    TabCfg:Dropdown({
        Title  = "Cor da tag",
        Desc   = "Muda a cor da sua tag (os outros veem a cor escolhida)",
        Values = FantasmaTag.presetNames(),
        Value  = FantasmaTag.PRESETS[FantasmaTag.myColor()].name,
        Callback = function(name) FantasmaTag.setColor(FantasmaTag.indexOf(name)) end,
    })

    -- ---- Desempenho ----
    TabCfg:Section({ Title = "Desempenho", Icon = "gauge" })
    TabCfg:Dropdown({
        Title  = "Anti-lag",
        Desc   = "Reduz sombras/efeitos do mapa para não travar. Nenhuma função do hub é removida",
        Values = { "Desligado", "Leve", "Forte" },
        Value  = "Leve",
        Callback = function(v) FantasmaPerf.set(v) end,
    })
    FantasmaPerf.set("Leve")

    -- ---- Aparência: transparência do painel ----
    TabCfg:Section({ Title = "Aparência", Icon = "paintbrush" })
    local transparentOn, transparentVal = true, 0.2
    local function applyTransparency()
        pcall(function() WindUI.TransparencyValue = transparentVal end)
        try(Window, "ToggleTransparency", transparentOn)
    end
    TabCfg:Toggle({
        Title = "Painel transparente",
        Desc  = "Liga/desliga a transparência do painel",
        Value = true,
        Callback = function(v) transparentOn = v applyTransparency() end,
    })
    TabCfg:Slider({
        Title = "Transparência do painel",
        Desc  = "0 = sólido | 0.9 = bem transparente",
        Step  = 0.05,
        Value = { Min = 0, Max = 0.9, Default = 0.2 },
        Callback = function(v)
            transparentVal = tonumber(v) or 0.2
            applyTransparency()
        end,
    })

    -- ---- Cor do painel (degradê com sombra) ----
    TabCfg:Section({ Title = "Cor do painel", Icon = "palette" })
    TabCfg:Dropdown({
        Title  = "Tema / cor",
        Desc   = "Azul, vermelho, laranja, roxo, amarelo, verde, cinza, branco, preto e combinações",
        Values = THEME_NAMES,
        Value  = "Padrão (atual)",
        Callback = function(name)
            local id = THEME_IDS[name]
            if id then pcall(function() WindUI:SetTheme(id) end) end
        end,
    })

    -- ---- Fundo (imagem) ----
    TabCfg:Section({ Title = "Fundo (imagem)", Icon = "image" })
    local BG_IDS = {
        ["Gojo"] = 99188277568430,
        ["Toji"] = 99521340506230,
        ["Halloween"] = 72671289611166,
        ["Dragon"] = 123754864736277,
        ["Ilustração"] = 121502907054918,
        ["Fantasma1l hub"] = 123594325236260,
    }
    local BG_NAMES = { "Nenhum", "Fantasma1l hub", "Gojo", "Toji", "Halloween", "Dragon", "Ilustração" }
    local bgTransparency = 0.6
    local bgLabel

    -- acha o quadro principal do painel (o "corpo" da janela do WindUI)
    local function findMainFrame()
        local main
        pcall(function() main = Window.UIElements.Main end)
        if typeof(main) == "Instance" then return main end

        local roots = {}
        pcall(function() table.insert(roots, gethui()) end)
        pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
        table.insert(roots, LocalPlayer:WaitForChild("PlayerGui"))
        local best, bestArea = nil, 0
        for _, r in ipairs(roots) do
            local okc, kids = pcall(function() return r:GetChildren() end)
            if okc then
                for _, g in ipairs(kids) do
                    if g:IsA("ScreenGui") and string.find(string.lower(g.Name), "windui") then
                        for _, d in ipairs(g:GetDescendants()) do
                            if d:IsA("Frame") and d.Name == "Main" then return d end
                        end
                        for _, d in ipairs(g:GetDescendants()) do
                            if d:IsA("Frame") and d:FindFirstChildOfClass("UICorner") then
                                local area = d.AbsoluteSize.X * d.AbsoluteSize.Y
                                if d.AbsoluteSize.X < g.AbsoluteSize.X * 0.98 and area > bestArea then
                                    best, bestArea = d, area
                                end
                            end
                        end
                    end
                end
            end
        end
        return best
    end

    local function setBackground(name)
        if bgLabel then
            pcall(function() bgLabel:Destroy() end)
            bgLabel = nil
        end
        local id = BG_IDS[name]
        if not id then return end
        local host = findMainFrame()
        for _ = 1, 6 do
            if host then break end
            task.wait(0.5)
            host = findMainFrame()
        end
        if not host then
            notify("Fundo", "Não achei o painel pra colocar a imagem.")
            return
        end
        local src = resolveImage(id)   -- converte Decal -> imagem real
        local lbl = Instance.new("ImageLabel")
        lbl.Name = "F1L_Background"
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Image = src
        lbl.ImageTransparency = bgTransparency
        lbl.ScaleType = Enum.ScaleType.Crop
        lbl.ZIndex = 50            -- por cima do fundo do painel, pra sempre aparecer
        lbl.Active = false
        pcall(function() lbl.Interactable = false end)
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 16)
        corner.Parent = lbl
        lbl.Parent = host
        bgLabel = lbl
        -- plano B: se a imagem não carregar em 4s, usa a miniatura do asset
        task.delay(4, function()
            if bgLabel == lbl and lbl.Parent and not lbl.IsLoaded then
                lbl.Image = "rbxthumb://type=Asset&id=" .. tostring(id) .. "&w=420&h=420"
            end
        end)
    end

    local okBG = pcall(function()
        TabCfg:Dropdown({
            Title  = "Imagem de fundo",
            Desc   = "Fantasma1l hub, Gojo, Toji, Halloween, Dragon ou Ilustração",
            Values = BG_NAMES,
            Value  = "Nenhum",
            Callback = function(name)
                task.spawn(function() pcall(setBackground, name) end)
            end,
        })
    end)
    if not okBG then
        -- plano B: se o dropdown não aparecer, cria um botão pra cada imagem
        for _, n in ipairs(BG_NAMES) do
            pcall(function()
                TabCfg:Button({
                    Title = "Fundo: " .. n, Icon = "image",
                    Callback = function() task.spawn(function() pcall(setBackground, n) end) end,
                })
            end)
        end
    end
    TabCfg:Slider({
        Title = "Transparência da imagem",
        Desc  = "0 = imagem forte | 1 = invisível",
        Step  = 0.05,
        Value = { Min = 0, Max = 1, Default = 0.6 },
        Callback = function(v)
            bgTransparency = tonumber(v) or 0.6
            if bgLabel and bgLabel.Parent then bgLabel.ImageTransparency = bgTransparency end
        end,
    })

    TabCfg:Section({ Title = "Santuário do Sukuna", Icon = "flame" })
    TabCfg:Dropdown({
        Title  = "Direção do santuário",
        Desc   = "Se o santuário aparecer de lado ou de costas, troque aqui",
        Values = { "0°", "90°", "180°", "270°" },
        Value  = "0°",
        Callback = function(v)
            SHRINE_YAW = tonumber(tostring(v):match("%d+")) or 0
        end,
    })

    -- ---- Denúncia ----
    do
    TabCfg:Section({ Title = "Denúncia", Icon = "flag" })
    local repTarget, repReason, repExtra = nil, "Abusou do admin", ""
    do
        local firstOther
        for _, n in ipairs(getPlayerNames()) do
            if n ~= LocalPlayer.Name then firstOther = n break end
        end
        repTarget = firstOther or LocalPlayer.Name
        local repDD = TabCfg:Dropdown({
            Title  = "Selecionar alvo",
            Desc   = "Quem você quer denunciar",
            Values = getPlayerNames(),
            Value  = repTarget,
            Callback = function(v) repTarget = v end,
        })
        table.insert(dropdowns, repDD)
    end
    TabCfg:Dropdown({
        Title  = "Motivo da denúncia",
        Desc   = "O que o jogador fez",
        Values = { "Abusou do admin", "Palavrão", "Outros" },
        Value  = "Abusou do admin",
        Callback = function(v) repReason = v end,
    })
    TabCfg:Input({
        Title = "Outros (escreva o motivo)",
        Placeholder = "Só preencha se escolheu Outros...",
        Callback = function(t) repExtra = t end,
    })
    TabCfg:Button({
        Title = "Enviar denúncia",
        Desc  = "Manda a denúncia pro Discord (foto de perfil, nick e motivo)",
        Icon  = "send",
        Callback = function() HUBMOD.report(repTarget, repReason, repExtra) end,
    })

    -- ---- Moderação (só o dono vê) ----
    if HUBMOD.IS_OWNER then
        TabCfg:Section({ Title = "Moderação (só dono)", Icon = "gavel" })
        TabCfg:Button({
            Title = "Banir do hub",
            Desc  = "Bane o alvo selecionado na Denúncia: ele toma kick e não usa mais o hub",
            Icon  = "ban",
            Callback = function() HUBMOD.ban(repTarget) end,
        })
        local unbanName = ""
        TabCfg:Input({
            Title = "Nome de quem vai ser desbanido",
            Placeholder = "Nick do Roblox...",
            Callback = function(t) unbanName = t end,
        })
        TabCfg:Button({
            Title = "Desbanir do hub",
            Desc  = "Libera o nick digitado acima pra usar o hub de novo",
            Icon  = "user-check",
            Callback = function() HUBMOD.unban(unbanName) end,
        })
    end
    end -- fim Denúncia

    pcall(function() Window:SelectTab(1) end)

    -- Mantém o dropdown de alvo atualizado
    local function refreshPlayers()
        local names = getPlayerNames()
        for _, dd in ipairs(dropdowns) do
            pcall(function()
                if dd.Refresh then dd:Refresh(names)
                elseif dd.SetValues then dd:SetValues(names) end
            end)
        end
    end
    Players.PlayerAdded:Connect(refreshPlayers)
    Players.PlayerRemoving:Connect(function() task.defer(refreshPlayers) end)
end

end -- fim IS_ADMIN
