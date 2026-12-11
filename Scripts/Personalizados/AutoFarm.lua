-- SHADOW GARDEN - AUTO FARM POR NIVEL (SEA 1)
-- Trabalha em conjunto com Scripts/Automacao/Missoes.lua.
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local Player = Players.LocalPlayer
local Missoes = require("Scripts/Automacao/Missoes")

local AutoFarm = {}
local Ativo = false

local CONFIG = {
    AlturaAcima = 3,
    DistanciaAtaque = 350,
    IntervaloLoop = 0.25,
    IntervaloAtaque = 0.18,
}

local NOMES_INIMIGOS = {
    ["Bandido"] = {"Bandit"},
    ["Macaco"] = {"Monkey"},
    ["Gorila"] = {"Gorilla"},
    ["Rei Gorila"] = {"The Gorilla King", "Gorilla King"},
    ["Pirata"] = {"Pirate"},
    ["Bruto"] = {"Brute"},
    ["Chef"] = {"Chief Petty Officer"},
    ["Bandido do Deserto"] = {"Desert Bandit"},
    ["Oficial do Deserto"] = {"Desert Officer"},
    ["Bandido da Neve"] = {"Snow Bandit"},
    ["Boneco de Neve"] = {"Snowman"},
    ["Yeti"] = {"Yeti"},
    ["Suboficial"] = {"Chief Petty Officer", "Marine"},
    ["Vice-Almirante"] = {"Vice Admiral"},
    ["Bandido do Céu"] = {"Sky Bandit"},
    ["Mestre das Trevas"] = {"Dark Master"},
    ["Prisioneiro"] = {"Prisoner"},
    ["Prisioneiro Perigoso"] = {"Dangerous Prisoner"},
    ["Seguidor"] = {"Toga Warrior"},
    ["Warden"] = {"Warden"},
    ["Cisne"] = {"Swan"},
    ["Guerreiro"] = {"Toga Warrior", "Fishman Warrior", "Military Soldier"},
    ["Gladiador"] = {"Gladiator"},
    ["Soldado"] = {"Military Soldier"},
    ["Espião"] = {"Military Spy"},
    ["General Magma"] = {"Magma Admiral"},
    ["Comando"] = {"Fishman Commando"},
    ["Senhor dos Homens-Peixe"] = {"Fishman Lord"},
    ["Guarda de Deus"] = {"God's Guard"},
    ["Shanda"] = {"Shanda"},
    ["Wysper"] = {"Wysper"},
    ["Esquadrão Real"] = {"Royal Squad"},
    ["Soldado Real"] = {"Royal Soldier"},
    ["Deus do Trovão"] = {"Thunder God"},
    ["Capitão"] = {"Galley Captain"},
    ["Cyborg"] = {"Cyborg"},
}

local function ObterRoot()
    local char = Player and Player.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function ObterHumanoid()
    local char = Player and Player.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function EncontrarInimigo(alvo)
    local root = ObterRoot()
    local pasta = workspace:FindFirstChild("Enemies")
    if not root or not pasta then return nil end

    local nomes = NOMES_INIMIGOS[alvo] or {alvo}
    local melhor, menor = nil, math.huge
    for _, mob in ipairs(pasta:GetChildren()) do
        local humanoid = mob:FindFirstChildOfClass("Humanoid")
        local mobRoot = mob:FindFirstChild("HumanoidRootPart")
        if humanoid and mobRoot and humanoid.Health > 0 then
            for _, nome in ipairs(nomes) do
                if string.find(string.lower(mob.Name), string.lower(nome), 1, true) then
                    local distancia = (mobRoot.Position - root.Position).Magnitude
                    if distancia < menor and distancia <= CONFIG.DistanciaAtaque then
                        melhor, menor = mob, distancia
                    end
                    break
                end
            end
        end
    end
    return melhor
end

local function Atacar()
    local char = Player and Player.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not humanoid then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then
        local backpack = Player:FindFirstChildOfClass("Backpack")
        tool = backpack and backpack:FindFirstChildOfClass("Tool")
        if tool then pcall(function() humanoid:EquipTool(tool) end) end
    end
    if tool then pcall(function() tool:Activate() end) end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:Button1Down(Vector2.new(0, 0))
        task.wait(0.04)
        VirtualUser:Button1Up(Vector2.new(0, 0))
    end)
end

function AutoFarm.Iniciar()
    if Ativo then return true end
    if not Player then return false end
    Ativo = true

    task.spawn(function()
        while Ativo do
            local root = ObterRoot()
            local humanoid = ObterHumanoid()
            if not root or not humanoid or humanoid.Health <= 0 then
                task.wait(0.6)
                continue
            end

            local questAtiva = Missoes.LerMissaoDoJogo()
            if not questAtiva then
                task.wait(CONFIG.IntervaloLoop)
                continue
            end

            local dados = Missoes.ObterMissaoCorreta()
            local mob = EncontrarInimigo(dados.mob)
            local mobRoot = mob and mob:FindFirstChild("HumanoidRootPart")
            local mobHumanoid = mob and mob:FindFirstChildOfClass("Humanoid")

            if mob and mobRoot and mobHumanoid and mobHumanoid.Health > 0 then
                pcall(function()
                    root.CFrame = mobRoot.CFrame * CFrame.new(0, CONFIG.AlturaAcima, 0)
                end)
                Atacar()
                task.wait(CONFIG.IntervaloAtaque)
            else
                task.wait(CONFIG.IntervaloLoop)
            end
        end
    end)
    return true
end

function AutoFarm.Parar()
    Ativo = false
end

function AutoFarm.EstaAtivo() return Ativo end

function AutoFarm.Configurar(novas)
    if type(novas) ~= "table" then return false end
    for chave, valor in pairs(novas) do
        if CONFIG[chave] ~= nil then CONFIG[chave] = valor end
    end
    return true
end

return AutoFarm
