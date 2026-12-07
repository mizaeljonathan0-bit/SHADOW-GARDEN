
local Botoes = {}

local TweenService = game:GetService("TweenService")

function Botoes.Aplicar(Botao, Cores)

    local Original = Botao.BackgroundColor3

    local Entrar = TweenService:Create(
        Botao,
        TweenInfo.new(0.18),
        {
            BackgroundColor3 = Cores.RoxoEscuro
        }
    )

    local Sair = TweenService:Create(
        Botao,
        TweenInfo.new(0.18),
        {
            BackgroundColor3 = Original
        }
    )

    Botao.MouseEnter:Connect(function()
        Entrar:Play()
    end)

    Botao.MouseLeave:Connect(function()
        Sair:Play()
    end)

    Botao.MouseButton1Down:Connect(function()
        Botao.Size = UDim2.new(
            Botao.Size.X.Scale,
            Botao.Size.X.Offset - 2,
            Botao.Size.Y.Scale,
            Botao.Size.Y.Offset - 2
        )
    end)

    Botao.MouseButton1Up:Connect(function()
        Botao.Size = UDim2.new(
            Botao.Size.X.Scale,
            Botao.Size.X.Offset + 2,
            Botao.Size.Y.Scale,
            Botao.Size.Y.Offset + 2
        )
    end)
end

return Botoes
