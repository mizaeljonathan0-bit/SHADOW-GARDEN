local Minimizar = {}

function Minimizar.Criar(ScreenGui, Janela, Cores)

    local Sistema = {}
    local UserInputService = game:GetService("UserInputService")

    local Botao = Instance.new("TextButton")
    Botao.Name = "BotaoMinimizar"
    Botao.Size = UDim2.fromOffset(32, 32)
    Botao.Position = UDim2.new(1, -45, 0, 12)
    Botao.BackgroundColor3 = Cores.FundoSecundario
    Botao.Text = "—"
    Botao.TextColor3 = Cores.RoxoNeon
    Botao.TextSize = 20
    Botao.Font = Enum.Font.GothamBold
    Botao.AutoButtonColor = true
    Botao.Parent = Janela

    Instance.new("UICorner", Botao).CornerRadius = UDim.new(1, 0)

    -- A BOLINHA COMEÇA NO CANTO INFERIOR DIREITO, NÃO NO CENTRO.
    -- A posição não é redefinida ao minimizar/abrir o painel.

    local Bolinha = Instance.new("ImageButton")
    Bolinha.Name = "BotaoRetomarPainel"
    Bolinha.Size = UDim2.fromOffset(58, 58)
    Bolinha.AnchorPoint = Vector2.new(1, 1)
    Bolinha.Position = UDim2.new(1, -18, 1, -90)
    Bolinha.BackgroundColor3 = Cores.FundoPrincipal
    Bolinha.BorderSizePixel = 0
    Bolinha.Image = "rbxassetid://16372539870"
    Bolinha.ScaleType = Enum.ScaleType.Fit
    Bolinha.Visible = false
    Bolinha.AutoButtonColor = false
    Bolinha.Parent = ScreenGui

    Instance.new("UICorner", Bolinha).CornerRadius = UDim.new(1, 0)

    local Borda = Instance.new("UIStroke")
    Borda.Color = Cores.RoxoNeon
    Borda.Thickness = 2
    Borda.Parent = Bolinha

    Botao.Activated:Connect(function()
        Janela.Visible = false
        Bolinha.Visible = true
    end)

    local Arrastando = false
    local FoiArrastada = false
    local EntradaAtiva
    local PosicaoInicial
    local MovimentoInicial

    Bolinha.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            Arrastando = true
            FoiArrastada = false
            EntradaAtiva = Input
            MovimentoInicial = Input.Position
            PosicaoInicial = Bolinha.AbsolutePosition
        end
    end)

    UserInputService.InputChanged:Connect(function(Input)
        if not Arrastando or not MovimentoInicial then return end

        local MovimentoValido =
            Input.UserInputType == Enum.UserInputType.MouseMovement
            or Input.UserInputType == Enum.UserInputType.Touch

        if MovimentoValido then
            local Delta = Input.Position - MovimentoInicial
            if Delta.Magnitude > 5 then FoiArrastada = true end

            local Camera = workspace.CurrentCamera
            if not Camera then return end

            local Tela = Camera.ViewportSize
            local Tamanho = Bolinha.AbsoluteSize
            local X = math.clamp(PosicaoInicial.X + Delta.X, 0, Tela.X - Tamanho.X)
            local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, Tela.Y - Tamanho.Y)

            Bolinha.AnchorPoint = Vector2.new(0, 0)
            Bolinha.Position = UDim2.fromOffset(X, Y)
        end
    end)

    UserInputService.InputEnded:Connect(function(Input)
        if not Arrastando or Input ~= EntradaAtiva then return end

        Arrastando = false

        if not FoiArrastada then
            Janela.Visible = true
            Bolinha.Visible = false
        end

        EntradaAtiva = nil
        MovimentoInicial = nil
        PosicaoInicial = nil
    end)

    Sistema.Bolinha = Bolinha
    Sistema.Botao = Botao

    return Sistema
end

return Minimizar
