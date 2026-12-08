-- Farmador.lua
local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local MapaDrops = require(script.Parent.MapaDrops)

local LocalPlayer = Players.LocalPlayer
local Farmador = {}

-- =========================================================
-- CONFIG
-- =========================================================
local Config = {
    VelocidadeVoo      = 80,
    DistanciaAtaque    = 10,   -- para de voar e ataca
    AlturaVoo          = 5,    -- voa a X studs acima do NPC
    TempoMaxFarm       = 45,   -- desiste depois de X segundos perseguindo
    IntervaloAtaque    = 0.3,  -- entre cada M1
    DistanciaColeta    = 15,   -- raio pra pegar drops no chão
    RaioProcuraNPC     = 500,  -- raio pra achar NPC no workspace
}

-- =========================================================
-- ESTADO DE VOO
-- =========================================================
local Voo = {
    Ativo    = false,
    BV       = nil,
    BG       = nil,
    Conexao  = nil,
    AlvoPos  = nil,
}

-- =========================================================
-- 1️⃣ VOO
-- =========================================================
function Farmador.IniciarVoo()
    if Voo.Ativo then return end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    Voo.BV = Instance.new("BodyVelocity")
    Voo.BV.MaxForce = Vector3.new(9e4, 9e4, 9e4)
    Voo.BV.Velocity = Vector3.zero
    Voo.BV.Parent   = hrp

    Voo.BG = Instance.new("BodyGyro")
    Voo.BG.MaxTorque = Vector3.new(9e4, 9e4, 9e4)
    Voo.BG.P        = 9e4
    Voo.BG.CFrame   = hrp.CFrame
    Voo.BG.Parent   = hrp

    Voo.Ativo   = true
    Voo.AlvoPos = nil

    Voo.Conexao = RunService.RenderStepped:Connect(function()
        if not Voo.Ativo or not Voo.BV or not Voo.AlvoPos then return end
        local diff = Voo.AlvoPos - hrp.Position
        Voo.BV.Velocity = diff.Unit * Config.VelocidadeVoo
        Voo.BG.CFrame   = CFrame.new(hrp.Position, Voo.AlvoPos)
    end)
end

function Farmador.PararVoo()
    Voo.Ativo   = false
    Voo.AlvoPos = nil
    if Voo.Conexao then Voo.Conexao:Disconnect() end
    if Voo.BV then Voo.BV:Destroy() end
    if Voo.BG then Voo.BG:Destroy() end
    Voo.BV, Voo.BG, Voo.Conexao = nil, nil, nil
end

function Farmador.VoarPara(Posicao)
    Voo.AlvoPos = Posicao
end

-- =========================================================
-- 2️⃣ ACHAR NPC
-- =========================================================
function Farmador.AcharNPC(NomeMaterial)
    local Prefixo = MapaDrops.ObterNPC(NomeMaterial)
    if not Prefixo then
        warn("[Farmador] Sem NPC mapeado para:", NomeMaterial)
        return nil
    end

    local PastaEnemys = workspace:FindFirstChild("Playability")
                     and workspace.Playability:FindFirstChild("Enemys")
    if not PastaEnemys then
        warn("[Farmador] workspace.Playability.Enemys não encontrada")
        return nil
    end

    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    -- Procura o NPC mais próximo VIVO que combina com o prefixo
    local MelhorNPC, MenorDist = nil, math.huge

    for _, obj in ipairs(PastaEnemys:GetChildren()) do
        if MapaDrops.CombinaNome(obj.Name, Prefixo) then
            local humanoid = obj:FindFirstChildOfClass("Humanoid")
            local hrpNPC   = obj:FindFirstChild("HumanoidRootPart")
            if humanoid and hrpNPC and humanoid.Health > 0 then
                local dist = (hrp.Position - hrpNPC.Position).Magnitude
                if dist < MenorDist and dist <= Config.RaioProcuraNPC then
                    MenorDist = dist
                    MelhorNPC = obj
                end
            end
        end
    end

    return MelhorNPC
end

-- =========================================================
-- 3️⃣ ATAQUE
-- =========================================================
local function Atacar(NPC)
    local char = LocalPlayer.Character
    if not char then return end

    -- Tenta usar uma Tool equipada (espada, bastão, etc.)
    local Tool = char:FindFirstChildWhichIsA("Tool")
    if Tool then
        pcall(function() Tool:Activate() end)
        return
    end

    -- Sem tool? Tenta achar na mochila
    local Backpack = LocalPlayer:FindFirstChild("Backpack")
    local ToolMochila = Backpack and Backpack:FindFirstChildWhichIsA("Tool")
    if ToolMochila then
        pcall(function() ToolMochila.Parent = char end)
        task.wait(0.1)
        pcall(function() ToolMochila:Activate() end)
        return
    end

    -- Fallback: tenta Remote de combate (se descobrir, ajuste aqui)
    -- local Remote = ReplicatedStorage:FindFirstChild("AttackRemote", true)
    -- if Remote then Remote:FireServer() end
end

-- =========================================================
-- 4️⃣ COLETA DE DROP
-- =========================================================
local function ColetarDrops()
    -- ⚠️ Não sabemos ainda se drop é no chão ou automático.
    -- Se no chão: procuramos partes próximas e voamos até elas.
    -- Por padrão: só ficamos parado por 0.5s (drop automático costuma ser instantâneo)
    task.wait(0.5)
end

-- =========================================================
-- 🎯 FARM COMPLETO
-- =========================================================
function Farmador.Farmar(NomeMaterial)
    local NPC = Farmador.AcharNPC(NomeMaterial)
    if not NPC then
        print("[Farmador] Nenhum NPC encontrado para:", NomeMaterial)
        return
    end

    print("[Farmador] Indo atrás de:", NPC.Name)
    Farmador.IniciarVoo()

    local inicio   = tick()
    local morreu   = false

    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")

    while tick() - inicio < Config.TempoMaxFarm do
        -- NPC sumiu / morreu?
        if not NPC.Parent then morreu = true break end
        local humanoid = NPC:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 then morreu = true break end

        local hrpNPC = NPC:FindFirstChild("HumanoidRootPart")
        if not hrpNPC then task.wait(0.1) continue end

        local dist = (hrp.Position - hrpNPC.Position).Magnitude

        if dist > Config.DistanciaAtaque then
            -- Ainda longe: voa até em cima do NPC
            Farmador.VoarPara(hrpNPC.Position + Vector3.new(0, Config.AlturaVoo, 0))
        else
            -- Perto: para de voar e ataca
            Farmador.VoarPara(hrp.Position) -- fica parado
            Atacar(NPC)
            task.wait(Config.IntervaloAtaque)
        end
    end

    Farmador.PararVoo()

    if morreu then
        print("[Farmador] NPC morto. Coletando drops...")
        ColetarDrops()
    else
        warn("[Farmador] Tempo esgotado perseguindo", NPC.Name)
    end
end

function Farmador.Parar()
    Farmador.PararVoo()
end

return Farmador
