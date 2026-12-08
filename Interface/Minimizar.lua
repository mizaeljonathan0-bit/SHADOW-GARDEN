
local Minimizar = {}

function Minimizar.Criar(ScreenGui, Janela, Cores)

    local Sistema = {}

    local UserInputService = game:GetService("UserInputService")

    -- BOTÃO DE MINIMIZAR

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

    local BotaoCantos = Instance.new("UICorner")
    BotaoCantos.CornerRadius = UDim.new(1, 0)
    BotaoCantos.Parent = Botao

    -- BOLINHA FLUTUANTE

    local Bolinha = Instance.new("ImageButton")
    Bolinha.Name = "BotaoFlutuante"
    Bolinha.Size = UDim2.fromOffset(58, 58)
    Bolinha.Position = UDim2.new(0.5, -29, 0.5, -29)
    Bolinha.BackgroundColor3 = Cores.FundoPrincipal
    Bolinha.BorderSizePixel = 0
    Bolinha.Image = "rbxassetid://16372539870"
    Bolinha.Visible = false
    Bolinha.AutoButtonColor = false
    Bolinha.Parent = ScreenGui

    local BolinhaCantos = Instance.new("UICorner")
    BolinhaCantos.CornerRadius = UDim.new(1, 0)
    BolinhaCantos.Parent = Bolinha

    local Borda = Instance.new("UIStroke")
    Borda.Color = Cores.RoxoNeon
    Borda.Thickness = 2
    Borda.Parent = Bolinha

    -- LOGO TEMPORÁRIA

    local Logo = Instance.new("TextLabel")
    Logo.Name = "LogoTemporaria"
    Logo.Size = UDim2.new(1, 0, 1, 0)
    Logo.BackgroundTransparency = 1
    Logo.Text = "TE"
    Logo.TextColor3 = Cores.Lavanda
    Logo.TextSize = 19
    Logo.Font = Enum.Font.GothamBold
    Logo.Parent = Bolinha

    -- MINIMIZAR

    Botao.MouseButton1Click:Connect(function()
        Janela.Visible = false
        Bolinha.Visible = true
    end)

    -- SISTEMA DE ARRASTAR

    local Arrastando = false
    local FoiArrastada = false

    local EntradaAtiva = nil
    local PosicaoInicial = nil
    local MovimentoInicial = nil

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

        if not Arrastando or not MovimentoInicial then
            return
        end

        local MovimentoValido =
            Input.UserInputType == Enum.UserInputType.MouseMovement
            or Input == EntradaAtiva

        if MovimentoValido then

            local Delta = Input.Position - MovimentoInicial

            if Delta.Magnitude > 5 then
                FoiArrastada = true
            end

            local Camera = workspace.CurrentCamera
            if not Camera then return end

            local Tela = Camera.ViewportSize
            local Tamanho = Bolinha.AbsoluteSize

            local X = math.clamp(
                PosicaoInicial.X + Delta.X,
                0,
                Tela.X - Tamanho.X
            )

            local Y = math.clamp(
                PosicaoInicial.Y + Delta.Y,
                0,
                Tela.Y - Tamanho.Y
            )

            Bolinha.Position = UDim2.fromOffset(X, Y)
        end
    end)

    -- ABRIR OU FINALIZAR ARRASTO

    UserInputService.InputEnded:Connect(function(Input)

        if not Arrastando or Input ~= EntradaAtiva then
            return
        end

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
