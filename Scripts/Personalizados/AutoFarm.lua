-- SHADOW GARDEN - AUTO FARM PERSONALIZADO
-- Controlado pelos métodos Iniciar() e Parar() da interface.

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")

local AutoFarm = {}
local Ativo = false
local Player = Players.LocalPlayer

local function ObterRoot()
    if not Player then return nil end
    local Personagem = Player.Character or Player.CharacterAdded:Wait()
    return Personagem:FindFirstChild("HumanoidRootPart")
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

local function Atacar()
    pcall(function()
        VirtualUser:Button1Down(Vector2.new(0, 0))
        task.wait(0.1)
        VirtualUser:Button1Up(Vector2.new(0, 0))
    end)
end

function AutoFarm.Iniciar()
    if Ativo then return true end
    if not Player then return false end

    Ativo = true
    task.spawn(function()
        while Ativo do
            local Root = ObterRoot()
            if not Root then
                task.wait(0.5)
                continue
            end

            local Mob = EncontrarInimigo(Root)
            local Humanoid = Mob and Mob:FindFirstChildOfClass("Humanoid")
            local MobRoot = Mob and Mob:FindFirstChild("HumanoidRootPart")

            if Mob and Humanoid and MobRoot and Humanoid.Health > 0 then
                pcall(function()
                    Root.CFrame = MobRoot.CFrame * CFrame.new(0, 3, 3)
                end)

                while Ativo and Mob.Parent and Humanoid.Parent and Humanoid.Health > 0 do
                    if not ObterRoot() then break end
                    Atacar()
                    task.wait(0.2)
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
