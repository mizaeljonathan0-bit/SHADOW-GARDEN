
local Configuracoes = {}

function Configuracoes.Criar(Pagina, Cores)

    local Sistema = {}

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

    local Opcoes = {
        {
            Nome = "Idioma",
            Descricao = "Idioma da interface",
            Simbolo = "A"
        },
        {
            Nome = "Tema",
            Descricao = "Personalização visual",
            Simbolo = "✦"
        },
        {
            Nome = "Efeitos",
            Descricao = "Efeitos visuais do painel",
            Simbolo = "✧"
        }
    }

    function Sistema.CriarOpcao(Nome, Descricao, Simbolo, Ordem)

        local Opcao = Instance.new("Frame")
        Opcao.Name = Nome
        Opcao.Size = UDim2.new(1, -5, 0, 65)
        Opcao.BackgroundColor3 = Cores.FundoSecundario
        Opcao.BorderSizePixel = 0
        Opcao.LayoutOrder = Ordem or 1
        Opcao.Parent = Lista

        local Cantos = Instance.new("UICorner")
        Cantos.CornerRadius = UDim.new(0, 9)
        Cantos.Parent = Opcao

        local Borda = Instance.new("UIStroke")
        Borda.Color = Cores.RoxoEscuro
        Borda.Thickness = 1
        Borda.Transparency = 0.55
        Borda.Parent = Opcao

        local Icone = Instance.new("TextLabel")
        Icone.Name = "Icone"
        Icone.Size = UDim2.fromOffset(36, 36)
        Icone.Position = UDim2.new(0, 12, 0.5, -18)
        Icone.BackgroundColor3 = Cores.FundoPainel
        Icone.Text = Simbolo or "✦"
        Icone.TextColor3 = Cores.RoxoNeon
        Icone.TextSize = 19
        Icone.Font = Enum.Font.GothamBold
        Icone.Parent = Opcao

        local IconeCantos = Instance.new("UICorner")
        IconeCantos.CornerRadius = UDim.new(0, 8)
        IconeCantos.Parent = Icone

        local Texto = Instance.new("TextLabel")
        Texto.Name = "NomeOpcao"
        Texto.Size = UDim2.new(1, -85, 0, 25)
        Texto.Position = UDim2.new(0, 60, 0, 9)
        Texto.BackgroundTransparency = 1
        Texto.Text = Nome
        Texto.TextColor3 = Cores.TextoPrincipal
        Texto.TextSize = 14
        Texto.Font = Enum.Font.GothamBold
        Texto.TextXAlignment = Enum.TextXAlignment.Left
        Texto.Parent = Opcao

        local Subtexto = Instance.new("TextLabel")
        Subtexto.Name = "Descricao"
        Subtexto.Size = UDim2.new(1, -85, 0, 20)
        Subtexto.Position = UDim2.new(0, 60, 0, 34)
        Subtexto.BackgroundTransparency = 1
        Subtexto.Text = Descricao
        Subtexto.TextColor3 = Cores.TextoSecundario
        Subtexto.TextSize = 11
        Subtexto.Font = Enum.Font.Gotham
        Subtexto.TextXAlignment = Enum.TextXAlignment.Left
        Subtexto.Parent = Opcao

        local Destaque = Instance.new("TextLabel")
        Destaque.Name = "Indicador"
        Destaque.Size = UDim2.fromOffset(20, 30)
        Destaque.Position = UDim2.new(1, -28, 0.5, -15)
        Destaque.BackgroundTransparency = 1
        Destaque.Text = "›"
        Destaque.TextColor3 = Cores.RoxoNeon
        Destaque.TextSize = 25
        Destaque.Font = Enum.Font.GothamBold
        Destaque.Parent = Opcao

        Opcao.MouseEnter:Connect(function()
            Borda.Transparency = 0.15
            Opcao.BackgroundColor3 = Cores.FundoPainel
        end)

        Opcao.MouseLeave:Connect(function()
            Borda.Transparency = 0.55
            Opcao.BackgroundColor3 = Cores.FundoSecundario
        end)

        return Opcao
    end

    for Ordem, Dados in ipairs(Opcoes) do
        Sistema.CriarOpcao(
            Dados.Nome,
            Dados.Descricao,
            Dados.Simbolo,
            Ordem
        )
    end

    return Sistema
end

return Configuracoes
