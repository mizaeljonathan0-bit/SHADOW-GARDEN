--[[
    SHADOW GARDEN - AUTO FARM

    Este módulo é controlado pelo interruptor da aba Farm.
    Iniciar() liga a automação.
    Parar() desliga a automação.

    O código usa a pasta workspace.Enemies e VirtualUser,
    conforme o script fornecido. A disponibilidade de VirtualUser
    depende do executor e do jogo.
]]

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")

local AutoFarm = {}
local Ativo = false

local Player = Players.LocalPlayer

local function ObterPersonagem()
    if not Player then return nil, nil end

    local Personagem = Player.Character
    if not Personagem then
        local Ok, Resultado = pcall(function()
            return Player.CharacterAdded:Wait()
        end)
        if Ok then
            Personagem = Resultado
        end
    end

    if not Personagem then return nil, nil end

    local Root = Personagem:FindFirstChild("HumanoidRootPart")
    return Personagem, Root
end

local function EncontrarInimigo(Root)
    local Pasta = workspace:FindFirstChild("Enemies")
    if not Pasta or not Root then return nil end

    local MaisProximo = nil
    local MenorDistancia = math.huge

    for _, Mob in ipairs(Pasta:GetChildren()) do
        local Humanoid = Mob:FindFirstChildOfClass("Humanoid")
        local MobRoot = Mob:FindFirstChild("HumanoidRootPart")

        if Humanoid and MobRoot and Humanoid.Health > 0 then
            local Distancia = (MobRoot.Position - Root.Position).Magnitude
            if Distancia < MenorDistancia then
                MenorDistancia = Distancia
                MaisProximo = Mob
            end
        end
    end

    return MaisProximo
end

local function Atacar()
    pcall(function()
        VirtualUser:Button1Down(Vector2.new(0, 0))
        task.wait(0.1)
        VirtualUser:Button1Up(Vector2.new(0, 0))
    end)
end

function AutoFarm.Iniciar()
    if Ativo then return true end
    if not Player then
        warn("[AutoFarm] Jogador local não encontrado.")
        return false
    end

    Ativo = true

    task.spawn(function()
        while Ativo do
            local _, Root = ObterPersonagem()

            if not Root then
                task.wait(0.5)
                continue
            end

            local Mob = EncontrarInimigo(Root)
            if not Mob then
                task.wait(0.5)
                continue
            end

            local Humanoid = Mob:FindFirstChildOfClass("Humanoid")
            local MobRoot = Mob:FindFirstChild("HumanoidRootPart")

            if Humanoid and MobRoot and Humanoid.Health > 0 then
                pcall(function()
                    Root.CFrame = MobRoot.CFrame * CFrame.new(0, 3, 3)
                end)

                while Ativo and Mob.Parent and Humanoid.Parent and Humanoid.Health > 0 do
                    local _, RootAtual = ObterPersonagem()
                    if not RootAtual then break end

                    Atacar()
                    task.wait(0.2)
                end
            else
                task.wait(0.2)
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

return AutoFarm
