-- SHADOW GARDEN - AUTO FARM PERSONALIZADO
-- Controlado pelos métodos Iniciar() e Parar() da interface.

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")

local AutoFarm = {}
local Ativo = false
local Player = Players.LocalPlayer

local function ObterPersonagem()
    if not Player then return nil, nil, nil end
    local Personagem = Player.Character or Player.CharacterAdded:Wait()
    if not Personagem then return nil, nil, nil end
    return Personagem,
        Personagem:FindFirstChildOfClass("Humanoid"),
        Personagem:FindFirstChild("HumanoidRootPart")
end

local function EncontrarInimigo(Root)
    local Pasta = workspace:FindFirstChild("Enemies")
    if not Pasta or not Root then return nil end

    local MaisProximo, MenorDistancia = nil, math.huge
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

local function EquiparArma(Personagem, Humanoid)
    local Ferramenta = Personagem:FindFirstChildWhichIsA("Tool")
    if Ferramenta then return Ferramenta end

    local Mochila = Player and Player:FindFirstChildOfClass("Backpack")
    local Guardada = Mochila and Mochila:FindFirstChildWhichIsA("Tool")
    if Guardada and Humanoid then
        pcall(function()
            Humanoid:EquipTool(Guardada)
        end)
        task.wait(0.15)
        return Personagem:FindFirstChildWhichIsA("Tool")
    end

    return nil
end

local function Atacar(Personagem, Humanoid)
    local Ferramenta = EquiparArma(Personagem, Humanoid)

    if Ferramenta then
        local Ok = pcall(function()
            Ferramenta:Activate()
        end)
        if Ok then return true end
    end

    -- Alternativa para executores/jogos que aceitam clique virtual.
    local Ok = pcall(function()
        VirtualUser:Button1Down(Vector2.new(0, 0))
        task.wait(0.08)
        VirtualUser:Button1Up(Vector2.new(0, 0))
    end)
    return Ok
end

function AutoFarm.Iniciar()
    if Ativo then return true end
    if not Player then return false end

    Ativo = true
    task.spawn(function()
        while Ativo do
            local Personagem, Humanoid, Root = ObterPersonagem()
            if not Root or not Humanoid or Humanoid.Health <= 0 then
                task.wait(0.5)
                continue
            end

            local Mob = EncontrarInimigo(Root)
            local MobHumanoid = Mob and Mob:FindFirstChildOfClass("Humanoid")
            local MobRoot = Mob and Mob:FindFirstChild("HumanoidRootPart")

            if Mob and MobHumanoid and MobRoot and MobHumanoid.Health > 0 then
                -- Mantém o personagem próximo e virado para o NPC.
                pcall(function()
                    local PosicaoAtaque = (MobRoot.CFrame * CFrame.new(0, 0, 2.5)).Position
                    Root.CFrame = CFrame.lookAt(PosicaoAtaque, MobRoot.Position)
                end)

                -- Dá um instante para o personagem chegar antes de atacar.
                task.wait(0.2)

                while Ativo and Mob.Parent and MobHumanoid.Parent and MobHumanoid.Health > 0 do
                    local CharAtual, HumAtual, RootAtual = ObterPersonagem()
                    if not CharAtual or not HumAtual or not RootAtual or HumAtual.Health <= 0 then
                        break
                    end

                    local AtualMobRoot = Mob:FindFirstChild("HumanoidRootPart")
                    if not AtualMobRoot then break end

                    local Distancia = (RootAtual.Position - AtualMobRoot.Position).Magnitude
                    if Distancia > 5 then
                        local PosicaoAtaque = (AtualMobRoot.CFrame * CFrame.new(0, 0, 2.5)).Position
                        pcall(function()
                            RootAtual.CFrame = CFrame.lookAt(PosicaoAtaque, AtualMobRoot.Position)
                        end)
                    else
                        Atacar(CharAtual, HumAtual)
                    end

                    task.wait(0.25)
                end
            else
                task.wait(0.5)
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
