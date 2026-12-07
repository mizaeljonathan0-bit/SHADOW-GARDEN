
local Saida = {}

local TweenService = game:GetService("TweenService")

function Saida.Executar(Janela)

    local TamanhoOriginal = Janela.Size

    local Animacao = TweenService:Create(
        Janela,
        TweenInfo.new(
            0.35,
            Enum.EasingStyle.Quint,
            Enum.EasingDirection.In
        ),
        {
            Size = UDim2.new(
                TamanhoOriginal.X.Scale,
                TamanhoOriginal.X.Offset - 30,
                TamanhoOriginal.Y.Scale,
                TamanhoOriginal.Y.Offset - 30
            ),
            BackgroundTransparency = 1
        }
    )

    Animacao:Play()

    Animacao.Completed:Connect(function()
        Janela.Visible = false
        Janela.Size = TamanhoOriginal
        Janela.BackgroundTransparency = 0
    end)

    return Animacao
end

return Saida
