-- SHADOW GARDEN - AUTO FARM SEA 1 (BANDIT)
-- Modulo independente: Iniciar(), Parar(), EstaAtivo()
-- Nao altera bundle_final.lua. O bundle deve ser gerado pelo Bundler no Termux.

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")

local AutoFarm = {}
local Ativo = false
local Player = Players.LocalPlayer

local CONFIG = {
    NomeInimigo = "Bandit",
    NomeQuestNPC = "Adventurer",
    NomeQuest = "Bandit",
    AlturaAcima = 3,
    DistanciaAtaque = 65,
    DistanciaInteracaoQuest = 18,
    IntervaloLoop = 0.25,
    IntervaloAtaque = 0.18,
    IntervaloNovaQuest = 1.5,
}

local UltimaInteracaoQuest = 0
local UltimoAviso = 0

local function ObterPersonagem()
    if not Player then return nil end
    return Player.Character
end

local function ObterRoot()
    local Personagem = ObterPersonagem()
    return Personagem and Personagem:FindFirstChild("HumanoidRootPart")
end

local function ObterHumanoid()
    local Personagem = ObterPersonagem()
    return Personagem and Personagem:FindFirstChildOfClass("Humanoid")
end

local function QuestAtiva()
    local PlayerGui = Player and Player:FindFirstChildOfClass("PlayerGui")
    local Main = PlayerGui and PlayerGui:FindFirstChild("Main")
    local QuestFrame = Main and Main:FindFirstChild("Quest")
    if not QuestFrame or not QuestFrame.Visible then
        return false, ""
    end

    local Titulo = QuestFrame:FindFirstChild("Container")
    Titulo = Titulo and Titulo:FindFirstChild("QuestTitle")
    Titulo = Titulo and Titulo:FindFirstChild("Title")

    local Texto = Titulo and Titulo.Text or ""
    return true, Texto
end

local function EncontrarQuestNPC()
    local Root = ObterRoot()
    if not Root then return nil end

    local Melhor, Menor = nil, math.huge
    for _, Objeto in ipairs(workspace:GetDescendants()) do
        if Objeto:IsA("Model") and string.find(string.lower(Objeto.Name), string.lower(CONFIG.NomeQuestNPC), 1, true) then
            local Parte = Objeto:FindFirstChild("HumanoidRootPart") or Objeto:FindFirstChild("Head") or Objeto:FindFirstChildWhichIsA("BasePart")
            if Parte then
                local Distancia = (Parte.Position - Root.Position).Magnitude
                if Distancia < Menor then
                    Melhor, Menor = Objeto, Distancia
                end
            end
        end
    end
    return Melhor, Menor
end

local function InteragirComQuest()
    if os.clock() - UltimaInteracaoQuest < CONFIG.IntervaloNovaQuest then
        return false
    end

    local NPC, Distancia = EncontrarQuestNPC()
    local Root = ObterRoot()
    if not NPC or not Root then return false end

    local Parte = NPC:FindFirstChild("HumanoidRootPart") or NPC:FindFirstChild("Head") or NPC:FindFirstChildWhichIsA("BasePart")
    if not Parte then return false end

    if Distancia and Distancia > CONFIG.DistanciaInteracaoQuest then
        Root.CFrame = Parte.CFrame * CFrame.new(0, 0, 3)
        task.wait(0.35)
    end

    local Interagiu = false
    for _, Item in ipairs(NPC:GetDescendants()) do
        if Item:IsA("ProximityPrompt") then
            if typeof(fireproximityprompt) == "function" then
                pcall(fireproximityprompt, Item)
                Interagiu = true
                break
            else
                pcall(function()
                    Item:InputHoldBegin()
                    task.wait(Item.HoldDuration or 0.5)
                    Item:InputHoldEnd()
                end)
                Interagiu = true
                break
            end
        elseif Item:IsA("ClickDetector") and typeof(fireclickdetector) == "function" then
            pcall(fireclickdetector, Item)
            Interagiu = true
            break
        end
    end

    if not Interagiu then
        -- Alguns NPCs aceitam clique normal; tenta clicar na tela sem chamar remotes do jogo.
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:Button1Down(Vector2.new(0, 0))
            task.wait(0.08)
            VirtualUser:Button1Up(Vector2.new(0, 0))
        end)
    end

    UltimaInteracaoQuest = os.clock()
    return Interagiu
end

local function EncontrarInimigo()
    local Root = ObterRoot()
    local Pasta = workspace:FindFirstChild("Enemies")
    if not Root or not Pasta then return nil end

    local Melhor, Menor = nil, math.huge
    for _, Mob in ipairs(Pasta:GetChildren()) do
        if string.find(string.lower(Mob.Name), string.lower(CONFIG.NomeInimigo), 1, true) then
            local Humanoid = Mob:FindFirstChildOfClass("Humanoid")
            local MobRoot = Mob:FindFirstChild("HumanoidRootPart")
            if Humanoid and MobRoot and Humanoid.Health > 0 then
                local Distancia = (MobRoot.Position - Root.Position).Magnitude
                if Distancia < Menor and Distancia <= CONFIG.DistanciaAtaque then
                    Melhor, Menor = Mob, Distancia
                end
            end
        end
    end
    return Melhor
end

local function EquiparArma()
    local Personagem = ObterPersonagem()
    local Humanoid = ObterHumanoid()
    if not Personagem or not Humanoid then return end

    local Ferramenta = Personagem:FindFirstChildOfClass("Tool")
    if Ferramenta then return Ferramenta end

    local Mochila = Player:FindFirstChildOfClass("Backpack")
    if Mochila then
        Ferramenta = Mochila:FindFirstChildOfClass("Tool")
        if Ferramenta then
            pcall(function() Humanoid:EquipTool(Ferramenta) end)
            return Ferramenta
        end
    end
end

local function Atacar()
    local Ferramenta = EquiparArma()
    if Ferramenta then
        pcall(function() Ferramenta:Activate() end)
    end

    -- Entrada de clique como apoio. O servidor ainda valida alcance e dano.
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:Button1Down(Vector2.new(0, 0))
        task.wait(0.05)
        VirtualUser:Button1Up(Vector2.new(0, 0))
    end)
end

local function Avisar(Texto)
    if os.clock() - UltimoAviso > 4 then
        print("[SHADOW GARDEN AutoFarm] " .. Texto)
        UltimoAviso = os.clock()
    end
end

function AutoFarm.Iniciar()
    if Ativo then return true end
    if not Player then return false end

    Ativo = true
    task.spawn(function()
        while Ativo do
            local Root = ObterRoot()
            local Humanoid = ObterHumanoid()

            if not Root or not Humanoid or Humanoid.Health <= 0 then
                task.wait(0.6)
                continue
            end

            local TemQuest, TextoQuest = QuestAtiva()
            if not TemQuest then
                Avisar("Procurando o NPC Adventurer para aceitar Bandit Quest...")
                InteragirComQuest()
                task.wait(CONFIG.IntervaloLoop)
                continue
            end

            if TextoQuest ~= "" and not string.find(string.lower(TextoQuest), "bandit", 1, true) then
                Avisar("Outra missão está ativa; aguardando terminar antes de iniciar Bandit Quest.")
                task.wait(0.8)
                continue
            end

            local Mob = EncontrarInimigo()
            local MobHumanoid = Mob and Mob:FindFirstChildOfClass("Humanoid")
            local MobRoot = Mob and Mob:FindFirstChild("HumanoidRootPart")

            if Mob and MobHumanoid and MobRoot and MobHumanoid.Health > 0 then
                -- CFrame mantém o personagem acima do Bandit.
                pcall(function()
                    Root.CFrame = MobRoot.CFrame * CFrame.new(0, CONFIG.AlturaAcima, 0)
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

function AutoFarm.EstaAtivo()
    return Ativo
end

function AutoFarm.Configurar(Novas)
    if type(Novas) ~= "table" then return false end
    for Chave, Valor in pairs(Novas) do
        if CONFIG[Chave] ~= nil then
            CONFIG[Chave] = Valor
        end
    end
    return true
end

return AutoFarm
