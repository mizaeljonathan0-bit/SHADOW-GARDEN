
local Transicoes = {}

local TweenService = game:GetService("TweenService")

local Duracao = 0.22
local EmTransicao = false

function Transicoes.Executar(PaginaAntiga, PaginaNova)

    if EmTransicao then
        return
    end

    if not PaginaNova or PaginaAntiga == PaginaNova then
        return
    end

    EmTransicao = true

    local Info = TweenInfo.new(
        Duracao,
        Enum.EasingStyle.Quint,
        Enum.EasingDirection.Out
    )

    -- SAÍDA DA PÁGINA ATUAL

    if PaginaAntiga then

        local PosicaoOriginal = PaginaAntiga.Position

        local Saida = TweenService:Create(
            PaginaAntiga,
            Info,
            {
                Position = PosicaoOriginal + UDim2.fromOffset(-18, 0)
            }
        )

        Saida:Play()
        Saida.Completed:Wait()

        PaginaAntiga.Visible = false
        PaginaAntiga.Position = PosicaoOriginal
    end

    -- ENTRADA DA NOVA PÁGINA

    local PosicaoOriginal = PaginaNova.Position

    PaginaNova.Position = PosicaoOriginal + UDim2.fromOffset(18, 0)
    PaginaNova.Visible = true

    local Entrada = TweenService:Create(
        PaginaNova,
        Info,
        {
            Position = PosicaoOriginal
        }
    )

    Entrada:Play()
    Entrada.Completed:Wait()

    EmTransicao = false
end

return Transicoes
