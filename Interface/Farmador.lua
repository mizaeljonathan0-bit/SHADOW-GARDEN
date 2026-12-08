local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local TweenService      = game:GetService("TweenService") -- NOVO: Voo Suave

local MapaDrops = {
    ["Raw Metal"]    = "Marine Recruit",
    ["Hemp Rope"]    = "Marine Recruit",
    ["Canvas Scrap"] = "Marine Recruit",
    ["Pine Tar"]     = "Marine Recruit",
    ["Seashell"]     = "Marine Recruit",
}

local LocalPlayer = Players.LocalPlayer
local Farmador = {}

local Config = {
    VelocidadeVoo    = 80,
    DistanciaAtaque  = 10,
    AlturaVoo        = 5,
    TempoMaxFarm     = 45,
    IntervaloAtaque  = 0.3,
    RaioProcuraNPC   = 500,
}

local Voo = {
    Ativo   = false,
    HRP     = nil,
}

-- ===== VOO (SUAVE E ANTI-CHEAT) =====
function Farmador.IniciarVoo()
    if Voo.Ativo then return end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid.PlatformStand = true end -- Impede de cair

    Voo.Ativo = true
    Voo.HRP = hrp
end

function Farmador.PararVoo()
    Voo.Ativo = false
    Voo.HRP = nil
    local char = LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then humanoid.PlatformStand = false end
    end
end

function Farmador.VoarPara(Posicao)
    if not Voo.Ativo or not Voo.HRP then return end
    local Distancia = (Voo.HRP.Position - Posicao).Magnitude
    if Distancia < 2 then return end -- Se já está lá, não faz nada
    
    local Tempo = Distancia / Config.VelocidadeVoo
    local Tween = TweenService:Create(Voo.HRP, TweenInfo.new(Tempo, Enum.EasingStyle.Linear), {CFrame = CFrame.new(Posicao)})
    Tween:Play()
end

-- ===== ACHAR NPC =====
function Farmador.AcharNPC(NomeMaterial)
    local Prefixo = MapaDrops.ObterNPC(NomeMaterial)
    if not Prefixo then return nil end

    local PastaEnemys = workspace:FindFirstChild("Playability") and workspace.Playability:FindFirstChild("Enemys")
    if not PastaEnemys then return nil end

    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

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

-- ===== ATAQUE =====
local function Atacar()
    local char = LocalPlayer.Character
    if not char then return end
    local Tool = char:FindFirstChildWhichIsA("Tool")
    if Tool then
        pcall(function() Tool:Activate() end)
    end
end

-- ===== FARM COMPLETO =====
function Farmador.Farmar(NomeMaterial)
    local NPC = Farmador.AcharNPC(NomeMaterial)
    if not NPC then
        print("[Farmador] Nenhum NPC encontrado para:", NomeMaterial)
        return
    end

    print("[Farmador] Indo atrás de:", NPC.Name)
    Farmador.IniciarVoo()

    local inicio = tick()
    local morreu = false

    while tick() - inicio < Config.TempoMaxFarm do
        if not NPC.Parent then morreu = true break end
        local humanoid = NPC:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 then morreu = true break end

        local hrpNPC = NPC:FindFirstChild("HumanoidRootPart")
        if hrpNPC then
            local char = LocalPlayer.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local dist = (hrp.Position - hrpNPC.Position).Magnitude
                if dist > Config.DistanciaAtaque then
                    Farmador.VoarPara(hrpNPC.Position + Vector3.new(0, Config.AlturaVoo, 0))
                else
                    Atacar()
                    task.wait(Config.IntervaloAtaque)
                end
            end
        end
        task.wait(0.1)
    end

    Farmador.PararVoo()
    if morreu then
        print("[Farmador] NPC morto!")
    end
end

function Farmador.Parar()
    Farmador.PararVoo()
end

return Farmador
