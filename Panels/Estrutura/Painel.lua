local Painel = {}

function Painel.Criar(PlayerGui, Cores)
    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")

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

    Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 10)
    local Borda = Instance.new("UIStroke", Janela)
    Borda.Name = "BordaNeon"
    Borda.Color = Cores.RoxoNeon
    Borda.Thickness = 1.5

    -- Dois pontos de luz percorrem o contorno do painel.
    local function CriarLuzBorda(Atraso)
        local Luz = Instance.new("Frame")
        Luz.Name = "LuzNeonMovel"
        Luz.Size = UDim2.fromOffset(8, 8)
        Luz.AnchorPoint = Vector2.new(0.5, 0.5)
        Luz.Position = UDim2.fromOffset(8, 8)
        Luz.BackgroundColor3 = Cores.Lavanda
        Luz.BorderSizePixel = 0
        Luz.ZIndex = 20
        Luz.Parent = Janela
        Instance.new("UICorner", Luz).CornerRadius = UDim.new(1, 0)
        local Brilho = Instance.new("UIStroke", Luz)
        Brilho.Color = Cores.RoxoNeon
        Brilho.Thickness = 2

        task.spawn(function()
            task.wait(Atraso)
            while Luz.Parent do
                local Largura, Altura = Janela.AbsoluteSize.X, Janela.AbsoluteSize.Y
                local Pontos = {
                    UDim2.fromOffset(Largura - 8, 8),
                    UDim2.fromOffset(Largura - 8, Altura - 8),
                    UDim2.fromOffset(8, Altura - 8),
                    UDim2.fromOffset(8, 8)
                }
                for _, Destino in ipairs(Pontos) do
                    if not Luz.Parent then break end
                    local Movimento = TweenService:Create(
                        Luz,
                        TweenInfo.new(1.35, Enum.EasingStyle.Linear),
                        {Position = Destino}
                    )
                    Movimento:Play()
                    Movimento.Completed:Wait()
                end
            end
        end)
    end

    CriarLuzBorda(0)
    CriarLuzBorda(1.35)

    -- Layout proporcional: sidebar, cabeçalho e conteúdo acompanham a janela.
    local function AtualizarTamanho()
        local Camera = workspace.CurrentCamera
        if not Camera then return end
        local Tela = Camera.ViewportSize
        local largura, altura

        if Tela.X > Tela.Y then
            -- Paisagem: painel compacto e centralizado.
            largura = math.min(Tela.X * 0.46, 760)
            altura = math.min(Tela.Y * 0.68, 500)
        else
            -- Retrato: usa mais largura, mas reduz bastante a altura.
            largura = Tela.X * 0.86
            altura = Tela.Y * 0.64
        end

        Janela.Size = UDim2.fromOffset(math.floor(largura), math.floor(altura))
        if Janela.AnchorPoint == Vector2.new(0.5, 0.5) then
            Janela.Position = UDim2.fromScale(0.5, 0.5)
        end
    end

    AtualizarTamanho()
    local Camera = workspace.CurrentCamera
    if Camera then
        Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
    end

    local Cabecalho = Instance.new("Frame")
    Cabecalho.Name = "Cabecalho"
    Cabecalho.Size = UDim2.new(0.77, 0, 0, 48)
    Cabecalho.Position = UDim2.new(0.23, 0, 0, 0)
    Cabecalho.BackgroundTransparency = 1
    Cabecalho.BorderSizePixel = 0
    Cabecalho.Active = true
    Cabecalho.Parent = Janela

    local Titulo = Instance.new("TextLabel")
    Titulo.Name = "Titulo"
    Titulo.Size = UDim2.new(1, -58, 1, 0)
    Titulo.Position = UDim2.fromOffset(8, 0)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "THE EMINENCE"
    Titulo.TextColor3 = Cores.Lavanda
    Titulo.TextScaled = true
    Titulo.Font = Enum.Font.GothamBold
    Titulo.Parent = Cabecalho

    local LimiteTitulo = Instance.new("UITextSizeConstraint")
    LimiteTitulo.MinTextSize = 13
    LimiteTitulo.MaxTextSize = 22
    LimiteTitulo.Parent = Titulo

    local Linha = Instance.new("Frame")
    Linha.Name = "LinhaCabecalho"
    Linha.Size = UDim2.new(1, -10, 0, 1)
    Linha.Position = UDim2.new(0, 5, 1, -1)
    Linha.BackgroundColor3 = Cores.RoxoEscuro
    Linha.BackgroundTransparency = 0.25
    Linha.BorderSizePixel = 0
    Linha.Parent = Cabecalho

    local Arrastando, EntradaAtiva, PosicaoInicial, MovimentoInicial = false, nil, nil, nil
    Cabecalho.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            Arrastando = true
            EntradaAtiva = Input
            MovimentoInicial = Input.Position
            PosicaoInicial = Janela.AbsolutePosition
            Janela.AnchorPoint = Vector2.new(0, 0)
        end
    end)

    UserInputService.InputChanged:Connect(function(Input)
        if not Arrastando or not MovimentoInicial then return end
        if Input.UserInputType ~= Enum.UserInputType.MouseMovement
        and Input.UserInputType ~= Enum.UserInputType.Touch then return end
        local Delta = Input.Position - MovimentoInicial
        local CameraAtual = workspace.CurrentCamera
        if not CameraAtual then return end
        local Tela = CameraAtual.ViewportSize
        local Tamanho = Janela.AbsoluteSize
        local X = math.clamp(PosicaoInicial.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
        local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
        Janela.Position = UDim2.fromOffset(X, Y)
    end)

    UserInputService.InputEnded:Connect(function(Input)
        if Arrastando and (Input == EntradaAtiva or Input.UserInputType == Enum.UserInputType.MouseButton1) then
            Arrastando, EntradaAtiva, MovimentoInicial, PosicaoInicial = false, nil, nil, nil
        end
    end)

    local Conteudo = Instance.new("Frame")
    Conteudo.Name = "Conteudo"
    Conteudo.Size = UDim2.new(0.75, -8, 1, -58)
    Conteudo.Position = UDim2.new(0.24, 4, 0, 52)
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