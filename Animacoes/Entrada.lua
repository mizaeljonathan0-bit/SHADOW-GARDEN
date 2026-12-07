
local Entrada = {}

local TweenService = game:GetService("TweenService")

function Entrada.Executar(Janela)

    Janela.Visible = true

    local TamanhoOriginal = Janela.Size
    local PosicaoOriginal = Janela.Position

    Janela.Size = UDim2.new(
        TamanhoOriginal.X.Scale,
        TamanhoOriginal.X.Offset - 40,
        TamanhoOriginal.Y.Scale,
        TamanhoOriginal.Y.Offset - 40
    )

    Janela.Position = UDim2.new(
        PosicaoOriginal.X.Scale,
        PosicaoOriginal.X.Offset + 20,
        PosicaoOriginal.Y.Scale,
        PosicaoOriginal.Y.Offset + 20
    )

    Janela.BackgroundTransparency = 1

    local Animacao = TweenService:Create(
        Janela,
        TweenInfo.new(
            0.45,
            Enum.EasingStyle.Quint,
            Enum.EasingDirection.Out
        ),
        {
            Size = TamanhoOriginal,
            Position = PosicaoOriginal,
            BackgroundTransparency = 0
        }
    )

    Animacao:Play()

    return Animacao
end

return Entrada
