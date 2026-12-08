local Configuracoes = {}

function Configuracoes.Criar(Pagina, Cores, Janela)

    local Sistema = {}
    local Camera = workspace.CurrentCamera
    local TamanhoAtual = "Grande"

    local Titulo = Instance.new("TextLabel")
    Titulo.Name = "TituloConfiguracoes"
    Titulo.Size = UDim2.new(1, -20, 0, 40)
    Titulo.Position = UDim2.new(0, 10, 0, 5)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "CONFIGURAÇÕES"
    Titulo.TextColor3 = Cores.Lavanda
    Titulo.TextSize = 20
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextXAlignment = Enum.TextXAlignment.Left
    Titulo.Parent = Pagina

    local Lista = Instance.new("ScrollingFrame")
    Lista.Name = "ListaOpcoes"
    Lista.Size = UDim2.new(1, -20, 1, -60)
    Lista.Position = UDim2.new(0, 10, 0, 50)
    Lista.BackgroundTransparency = 1
    Lista.BorderSizePixel = 0
    Lista.ScrollBarThickness = 3
    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
    Lista.Parent = Pagina

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 10)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Lista

    local function CriarCartao(Nome, Altura, Ordem)
        local Cartao = Instance.new("Frame")
        Cartao.Name = Nome
        Cartao.Size = UDim2.new(1, -5, 0, Altura)
        Cartao.BackgroundColor3 = Cores.FundoSecundario
        Cartao.BorderSizePixel = 0
        Cartao.LayoutOrder = Ordem
        Cartao.Parent = Lista
        Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

        local Borda = Instance.new("UIStroke")
        Borda.Color = Cores.RoxoEscuro
        Borda.Thickness = 1
        Borda.Transparency = 0.45
        Borda.Parent = Cartao
        return Cartao
    end

    local CartaoTamanho = CriarCartao("TamanhoDoPainel", 112, 1)

    local NomeTamanho = Instance.new("TextLabel")
    NomeTamanho.Size = UDim2.new(1, -20, 0, 25)
    NomeTamanho.Position = UDim2.fromOffset(12, 8)
    NomeTamanho.BackgroundTransparency = 1
    NomeTamanho.Text = "Tamanho do painel"
    NomeTamanho.TextColor3 = Cores.TextoPrincipal
    NomeTamanho.TextSize = 14
    NomeTamanho.Font = Enum.Font.GothamBold
    NomeTamanho.TextXAlignment = Enum.TextXAlignment.Left
    NomeTamanho.Parent = CartaoTamanho

    local BotoesTamanho = Instance.new("Frame")
    BotoesTamanho.Size = UDim2.new(1, -20, 0, 42)
    BotoesTamanho.Position = UDim2.fromOffset(10, 54)
    BotoesTamanho.BackgroundTransparency = 1
    BotoesTamanho.Parent = CartaoTamanho

    local LinhaBotoes = Instance.new("UIListLayout")
    LinhaBotoes.FillDirection = Enum.FillDirection.Horizontal
    LinhaBotoes.HorizontalAlignment = Enum.HorizontalAlignment.Left
    LinhaBotoes.VerticalAlignment = Enum.VerticalAlignment.Center
    LinhaBotoes.Padding = UDim.new(0, 8)
    LinhaBotoes.Parent = BotoesTamanho

    local Botoes = {}

    local function AplicarTamanho(Nome)
        Camera = workspace.CurrentCamera
        if not Camera or not Janela then return end

        local Tela = Camera.ViewportSize
        local FatorLargura, FatorAltura

        if Tela.X < 800 then
            if Nome == "Grande" then
                FatorLargura, FatorAltura = 0.96, 0.82
            elseif Nome == "Médio" then
                FatorLargura, FatorAltura = 0.88, 0.74
            else
                FatorLargura, FatorAltura = 0.78, 0.66
            end
        else
            if Nome == "Grande" then
                FatorLargura, FatorAltura = math.min(0.58, 900 / Tela.X), math.min(0.70, 620 / Tela.Y)
            elseif Nome == "Médio" then
                FatorLargura, FatorAltura = 0.48, 0.58
            else
                FatorLargura, FatorAltura = 0.40, 0.48
            end
        end

        Janela.Size = UDim2.fromOffset(
            math.floor(Tela.X * FatorLargura),
            math.floor(Tela.Y * FatorAltura)
        )
        Janela.AnchorPoint = Vector2.new(0.5, 0.5)
        Janela.Position = UDim2.fromScale(0.5, 0.5)
        TamanhoAtual = Nome
    end

    local function AtualizarBotoes()
        for Nome, Botao in pairs(Botoes) do
            local Selecionado = Nome == TamanhoAtual
            Botao.BackgroundColor3 = Selecionado and Cores.RoxoNeon or Cores.FundoPainel
            Botao.TextColor3 = Cores.TextoPrincipal
        end
    end

    for _, Nome in ipairs({"Grande", "Médio", "Pequeno"}) do
        local Botao = Instance.new("TextButton")
        Botao.Name = "Tamanho" .. Nome
        Botao.Size = UDim2.new(1/3, -6, 1, 0)
        Botao.BackgroundColor3 = Nome == TamanhoAtual and Cores.RoxoNeon or Cores.FundoPainel
        Botao.Text = Nome
        Botao.TextColor3 = Cores.TextoPrincipal
        Botao.TextScaled = true
        Botao.Font = Enum.Font.GothamBold
        local LimiteTexto = Instance.new("UITextSizeConstraint")
        LimiteTexto.MinTextSize = 9
        LimiteTexto.MaxTextSize = 13
        LimiteTexto.Parent = Botao
        Botao.AutoButtonColor = true
        Botao.Parent = BotoesTamanho
        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
        Botoes[Nome] = Botao

        Botao.Activated:Connect(function()
            AplicarTamanho(Nome)
            AtualizarBotoes()
        end)
    end

    local Opcoes = {
        {Nome = "Idioma", Descricao = "Idioma da interface", Simbolo = "A"},
        {Nome = "Tema", Descricao = "Personalização visual", Simbolo = "✦"},
        {Nome = "Efeitos", Descricao = "Efeitos visuais do painel", Simbolo = "✧"}
    }

    for Ordem, Dados in ipairs(Opcoes) do
        local Cartao = CriarCartao(Dados.Nome, 65, Ordem + 1)

        local Icone = Instance.new("TextLabel")
        Icone.Size = UDim2.fromOffset(36, 36)
        Icone.Position = UDim2.new(0, 12, 0.5, -18)
        Icone.BackgroundColor3 = Cores.FundoPainel
        Icone.Text = Dados.Simbolo
        Icone.TextColor3 = Cores.RoxoNeon
        Icone.TextSize = 19
        Icone.Font = Enum.Font.GothamBold
        Icone.Parent = Cartao
        Instance.new("UICorner", Icone).CornerRadius = UDim.new(0, 8)

        local Texto = Instance.new("TextLabel")
        Texto.Size = UDim2.new(1, -85, 0, 25)
        Texto.Position = UDim2.new(0, 60, 0, 9)
        Texto.BackgroundTransparency = 1
        Texto.Text = Dados.Nome
        Texto.TextColor3 = Cores.TextoPrincipal
        Texto.TextSize = 14
        Texto.Font = Enum.Font.GothamBold
        Texto.TextXAlignment = Enum.TextXAlignment.Left
        Texto.Parent = Cartao

        local Subtexto = Instance.new("TextLabel")
        Subtexto.Size = UDim2.new(1, -85, 0, 20)
        Subtexto.Position = UDim2.new(0, 60, 0, 34)
        Subtexto.BackgroundTransparency = 1
        Subtexto.Text = Dados.Descricao
        Subtexto.TextColor3 = Cores.TextoSecundario
        Subtexto.TextSize = 11
        Subtexto.Font = Enum.Font.Gotham
        Subtexto.TextXAlignment = Enum.TextXAlignment.Left
        Subtexto.Parent = Cartao
    end

    Sistema.AplicarTamanho = AplicarTamanho
    Sistema.TamanhoAtual = function() return TamanhoAtual end

    return Sistema
end

return Configuracoes
