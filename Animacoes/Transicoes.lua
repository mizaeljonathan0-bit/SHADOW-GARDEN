
local Transicoes = {}

local TweenService = game:GetService("TweenService")

function Transicoes.Executar(PaginaAntiga, PaginaNova)

    if PaginaAntiga then
        local Saida = TweenService:Create(
            PaginaAntiga,
            TweenInfo.new(0.15),
            {
                BackgroundTransparency = 1
            }
        )

        Saida:Play()
        Saida.Completed:Wait()
        PaginaAntiga.Visible = false
    end

    if PaginaNova then
        PaginaNova.Visible = true
        PaginaNova.BackgroundTransparency = 1

        local Entrada = TweenService:Create(
            PaginaNova,
            TweenInfo.new(0.2),
            {
                BackgroundTransparency = 0
            }
        )

        Entrada:Play()
    end
end

return Transicoes
