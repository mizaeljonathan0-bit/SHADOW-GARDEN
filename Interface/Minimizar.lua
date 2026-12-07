
local Minimizar = {}

function Minimizar.Criar(ScreenGui, Janela, Cores)

    local Sistema = {}

    local Botao = Instance.new("TextButton")
    Botao.Name = "BotaoMinimizar"
    Botao.Size = UDim2.new(0, 32, 0, 32)
    Botao.Position = UDim2.new(1, -45, 0, 12)
    Botao.BackgroundColor3 = Cores.FundoSecundario
    Botao.Text = "—"
    Botao.TextColor3 = Cores.RoxoNeon
    Botao.TextSize = 20
    Botao.Font = Enum.Font.GothamBold
    Botao.Parent = Janela

    local BotaoCantos = Instance.new("UICorner")
    BotaoCantos.CornerRadius = UDim.new(1, 0)
    BotaoCantos.Parent = Botao

    local Bolinha = Instance.new("ImageButton")
    Bolinha.Name = "BotaoFlutuante"
    Bolinha.Size = UDim2.new(0, 58, 0, 58)
    Bolinha.Position = UDim2.new(0.5, -29, 0.5, -29)
    Bolinha.BackgroundColor3 = Cores.FundoPrincipal
    Bolinha.Image = ""
    Bolinha.Visible = false
    Bolinha.Parent = ScreenGui

    local BolinhaCantos = Instance.new("UICorner")
    BolinhaCantos.CornerRadius = UDim.new(1, 0)
    BolinhaCantos.Parent = Bolinha

    local Borda = Instance.new("UIStroke")
    Borda.Color = Cores.RoxoNeon
    Borda.Thickness = 2
    Borda.Parent = Bolinha

    local Logo = Instance.new("TextLabel")
    Logo.Size = UDim2.new(1, 0, 1, 0)
    Logo.BackgroundTransparency = 1
    Logo.Text = "TE"
    Logo.TextColor3 = Cores.Lavanda
    Logo.TextSize = 19
    Logo.Font = Enum.Font.GothamBold
    Logo.Parent = Bolinha

    local Arrastando = false
    local MovimentoInicial
    local PosicaoInicial

    Botao.MouseButton1Click:Connect(function()
        Janela.Visible = false
        Bolinha.Visible = true
    end)

    Bolinha.MouseButton1Click:Connect(function()
        if not Arrastando then
            Janela.Visible = true
            Bolinha.Visible = false
        end
    end)

    Bolinha.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then

            Arrastando = true
            MovimentoInicial = Input.Position
            PosicaoInicial = Bolinha.Position

            Input.Changed:Connect(function()
                if Input.UserInputState == Enum.UserInputState.End then
                    Arrastando = false
                end
            end)
        end
    end)

    Bolinha.InputChanged:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseMovement
        or Input.UserInputType == Enum.UserInputType.Touch then

            MovimentoInicial = MovimentoInicial or Input.Position
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(Input)
        if Arrastando and MovimentoInicial and PosicaoInicial then
            local Delta = Input.Position - MovimentoInicial

            Bolinha.Position = UDim2.new(
                PosicaoInicial.X.Scale,
                PosicaoInicial.X.Offset + Delta.X,
                PosicaoInicial.Y.Scale,
                PosicaoInicial.Y.Offset + Delta.Y
            )
        end
    end)

    Sistema.Bolinha = Bolinha
    Sistema.Botao = Botao

    return Sistema
end

return Minimizar
