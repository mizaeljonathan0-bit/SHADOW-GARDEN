--[[
    SHADOW GARDEN - SEU AUTO FARM PERSONALIZADO

    COLOQUE SEU CÓDIGO DE AUTO FARM NESTE ARQUIVO.
    Não cole o conteúdo do script fora deste módulo.

    A interface chama:
      AutoFarm.Iniciar() quando o interruptor é ligado.
      AutoFarm.Parar() quando o interruptor é desligado.

    Exemplo de estrutura:

    local AutoFarm = {}
    local Ativo = false

    function AutoFarm.Iniciar()
        Ativo = true
        -- Inicie aqui o loop do seu Auto Farm.
        return true
    end

    function AutoFarm.Parar()
        Ativo = false
        -- Encerre aqui o loop e restaure estados.
    end

    return AutoFarm

    Quando terminar, mantenha o "return AutoFarm" no final.
]]

local AutoFarm = {}

function AutoFarm.Iniciar()
    warn("[AutoFarm] Adicione seu script em Scripts/Personalizados/AutoFarm.lua")
    return false -- mantém o interruptor desligado até existir uma automação real
end

function AutoFarm.Parar()
    -- Sua rotina de parada será adicionada junto com seu script.
end

return AutoFarm
