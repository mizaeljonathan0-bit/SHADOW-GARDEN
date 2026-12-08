local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local MapaDrops = {
    ["Raw Metal"]    = "Marine",
    ["Hemp Rope"]    = "Marine",
    ["Canvas Scrap"] = "Marine",
    ["Pine Tar"]     = "Marine",
    ["Seashell"]     = "Marine",
}
local LocalPlayer = Players.LocalPlayer

local Farmador = {}

local Config = {
    VelocidadeVoo = 80,
    DistanciaAtaque = 10,
    AlturaVoo = 5,
    TempoMaxFarm = 45,
    IntervaloAtaque = 0.3,
    RaioProcuraNPC = 500,
}

local Voo = {
    Ativo = false,
    HRP = nil,
    Tween = nil,
}

local EmExecucao = false

function Farmador.IniciarVoo()
    if Voo.Ativo then return true end

    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.PlatformStand = true
    end

    Voo.Ativo = true
    Voo.HRP = hrp
    return true
end

function Farmador.PararVoo()
    Voo.Ativo = false

    if Voo.Tween then
        Voo.Tween:Cancel()
        Voo.Tween = nil
    end

    Voo.HRP = nil

    local char = LocalPlayer.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.PlatformStand = false
    end
end

function Farmador.VoarPara(Posicao)
    if not Voo.Ativo or not Voo.HRP or not Voo.HRP.Parent then return end

    local distancia = (Voo.HRP.Position - Posicao).Magnitude
    if distancia < 2 then return end

    if Voo.Tween then
        Voo.Tween:Cancel()
    end

    local tempo = distancia / Config.VelocidadeVoo
    Voo.Tween = TweenService:Create(
        Voo.HRP,
        TweenInfo.new(tempo, Enum.EasingStyle.Linear),
        { CFrame = CFrame.new(Posicao) }
    )
    Voo.Tween:Play()
end

function Farmador.AcharNPC(NomeMaterial)
    local prefixo = MapaDrops.ObterNPC(NomeMaterial)
    if not prefixo then return nil end

    local playability = workspace:FindFirstChild("Playability")
    local pastaInimigos = playability and playability:FindFirstChild("Enemys")
    if not pastaInimigos then return nil end

    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    local melhorNPC, menorDistancia = nil, math.huge

    for _, obj in ipairs(pastaInimigos:GetChildren()) do
        if MapaDrops.CombinaNome(obj.Name, prefixo) then
            local humanoid = obj:FindFirstChildOfClass("Humanoid")
            local hrpNPC = obj:FindFirstChild("HumanoidRootPart")

            if humanoid and hrpNPC and humanoid.Health > 0 then
                local distancia = (hrp.Position - hrpNPC.Position).Magnitude
                if distancia < menorDistancia and distancia <= Config.RaioProcuraNPC then
                    menorDistancia = distancia
                    melhorNPC = obj
                end
            end
        end
    end

    return melhorNPC
end

local function Atacar()
    local char = LocalPlayer.Character
    if not char then return end

    local ferramenta = char:FindFirstChildWhichIsA("Tool")
    if ferramenta then
        pcall(function()
            ferramenta:Activate()
        end)
    end
end

function Farmador.Farmar(NomeMaterial)
    if EmExecucao then return end

    local NPC = Farmador.AcharNPC(NomeMaterial)
    if not NPC then
        warn("[Farmador] Nenhum NPC encontrado para: " .. tostring(NomeMaterial))
        return
    end

    if not Farmador.IniciarVoo() then
        warn("[Farmador] Personagem ou HumanoidRootPart não encontrado.")
        return
    end

    EmExecucao = true
    print("[Farmador] Indo atrás de: " .. NPC.Name)

    local inicio = os.clock()
    local morreu = false

    while EmExecucao and os.clock() - inicio < Config.TempoMaxFarm do
        if not NPC.Parent then
            morreu = true
            break
        end

        local humanoid = NPC:FindFirstChildOfClass("Humanoid")
        local hrpNPC = NPC:FindFirstChild("HumanoidRootPart")

        if not humanoid or humanoid.Health <= 0 then
            morreu = true
            break
        end

        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")

        if not hrp then
            break
        elseif hrpNPC then
            local distancia = (hrp.Position - hrpNPC.Position).Magnitude

            if distancia > Config.DistanciaAtaque then
                Farmador.VoarPara(hrpNPC.Position + Vector3.new(0, Config.AlturaVoo, 0))
            else
                Atacar()
                task.wait(Config.IntervaloAtaque)
            end
        end

        task.wait(0.1)
    end

    EmExecucao = false
    Farmador.PararVoo()

    if morreu then
        print("[Farmador] NPC derrotado ou removido.")
    end
end

function Farmador.Parar()
    EmExecucao = false
    Farmador.PararVoo()
end

return Farmador
