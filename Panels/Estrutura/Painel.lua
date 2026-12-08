local Painel = {}

function Painel.Criar(PlayerGui, Cores)

    local UserInputService = game:GetService("UserInputService")

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "TheEminence"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = PlayerGui

    local Janela = Instance.new("Frame")
    Janela.Name = "JanelaPrincipal"
    Janela.AnchorPoint = Vector2.new(0.5, 0.5)
    Janela.BackgroundColor3 = Color3.fromRGB(9, 9, 13)
    Janela.BorderSizePixel = 0
    Janela.ClipsDescendants = true
    Janela.Parent = ScreenGui

    local Cantos = Instance.new("UICorner")
    Cantos.CornerRadius = UDim.new(0, 10)
    Cantos.Parent = Janela

    local Borda = Instance.new("UIStroke")
    Borda.Name = "BordaNeon"
    Borda.Color = Cores.RoxoNeon
    Borda.Thickness = 1.5
    Borda.Parent = Janela

    -- TAMANHO GRANDE PADRÃO, RESPONSIVO.

    local Camera = workspace.CurrentCamera

    local function AtualizarTamanho()
        Camera = workspace.CurrentCamera
        if not Camera then return end

        local Tela = Camera.ViewportSize
        local Largura
        local Altura

        if Tela.X < 800 then
            Largura = Tela.X * 0.94
            Altura = Tela.Y * 0.78
        else
            Largura = math.min(Tela.X * 0.519, 900)
            Altura = math.min(Tela.Y * 0.621, 600)
        end

        Janela.Size = UDim2.fromOffset(math.floor(Largura), math.floor(Altura))
        Janela.Position = UDim2.fromScale(0.5, 0.5)
    end

    AtualizarTamanho()

    if Camera then
        Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
    end

    -- CABEÇALHO

    local Cabecalho = Instance.new("Frame")
    Cabecalho.Name = "Cabecalho"
    Cabecalho.Size = UDim2.new(1, -155, 0, 50)
    Cabecalho.Position = UDim2.new(0, 155, 0, 0)
    Cabecalho.BackgroundTransparency = 1
    Cabecalho.BorderSizePixel = 0
    Cabecalho.Active = true
    Cabecalho.Parent = Janela

    local Titulo = Instance.new("TextLabel")
    Titulo.Name = "Titulo"
    Titulo.Size = UDim2.new(1, -20, 1, 0)
    Titulo.Position = UDim2.new(0, 10, 0, 0)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "THE EMINENCE"
    Titulo.TextColor3 = Cores.Lavanda
    Titulo.TextSize = 22
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextXAlignment = Enum.TextXAlignment.Center
    Titulo.Active = false
    Titulo.Parent = Cabecalho

    local Linha = Instance.new("Frame")
    Linha.Name = "LinhaCabecalho"
    Linha.Size = UDim2.new(1, -10, 0, 1)
    Linha.Position = UDim2.new(0, 5, 1, -1)
    Linha.BackgroundColor3 = Cores.RoxoEscuro
    Linha.BackgroundTransparency = 0.25
    Linha.BorderSizePixel = 0
    Linha.Active = false
    Linha.Parent = Cabecalho

    -- ARRASTAR O PAINEL PELA BARRA SUPERIOR (TOQUE E MOUSE).

    local Arrastando = false
    local EntradaAtiva
    local PosicaoInicial
    local MovimentoInicial

    Cabecalho.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            Arrastando = true
            EntradaAtiva = Input
            MovimentoInicial = Input.Position
            PosicaoInicial = Janela.AbsolutePosition
        end
    end)

    UserInputService.InputChanged:Connect(function(Input)
        if not Arrastando or not MovimentoInicial then return end

        local MovimentoValido =
            Input.UserInputType == Enum.UserInputType.MouseMovement
            or Input.UserInputType == Enum.UserInputType.Touch

        if MovimentoValido then
            local Delta = Input.Position - MovimentoInicial
            local CameraAtual = workspace.CurrentCamera
            if not CameraAtual then return end

            local Tela = CameraAtual.ViewportSize
            local Tamanho = Janela.AbsoluteSize
            local X = math.clamp(
                PosicaoInicial.X + Delta.X,
                0,
                math.max(0, Tela.X - Tamanho.X)
            )
            local Y = math.clamp(
                PosicaoInicial.Y + Delta.Y,
                0,
                math.max(0, Tela.Y - Tamanho.Y)
            )

            Janela.AnchorPoint = Vector2.new(0, 0)
            Janela.Position = UDim2.fromOffset(X, Y)
        end
    end)

    UserInputService.InputEnded:Connect(function(Input)
        if Arrastando and (
            Input == EntradaAtiva
            or Input.UserInputType == Enum.UserInputType.MouseButton1
        ) then
            Arrastando = false
            EntradaAtiva = nil
            MovimentoInicial = nil
            PosicaoInicial = nil
        end
    end)

    local Conteudo = Instance.new("Frame")
    Conteudo.Name = "Conteudo"
    Conteudo.Size = UDim2.new(1, -175, 1, -55)
    Conteudo.Position = UDim2.new(0, 165, 0, 50)
    Conteudo.BackgroundTransparency = 1
    Conteudo.BorderSizePixel = 0
    Conteudo.ClipsDescendants = true
    Conteudo.Parent = Janela

    Painel.ScreenGui = ScreenGui
    Painel.Janela = Janela
    Painel.Cabecalho = Cabecalho
    Painel.Titulo = Titulo
    Painel.Conteudo = Conteudo

    return Painel
end

return Painel
