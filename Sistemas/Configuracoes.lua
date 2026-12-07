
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

    local Lista = Instance.new("Frame")
    Lista.Name = "ListaOpcoes"
    Lista.Size = UDim2.new(1, -20, 1, -60)
    Lista.Position = UDim2.new(0, 10, 0, 50)
    Lista.BackgroundTransparency = 1
    Lista.Parent = Pagina

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 10)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Lista

    function Sistema.CriarOpcao(Nome, Descricao)

        local Opcao = Instance.new("Frame")
        Opcao.Name = Nome
        Opcao.Size = UDim2.new(1, 0, 0, 55)
        Opcao.BackgroundColor3 = Cores.FundoSecundario
        Opcao.BorderSizePixel = 0
        Opcao.Parent = Lista

        local Cantos = Instance.new("UICorner")
        Cantos.CornerRadius = UDim.new(0, 8)
        Cantos.Parent = Opcao

        local Texto = Instance.new("TextLabel")
        Texto.Size = UDim2.new(1, -20, 0, 25)
        Texto.Position = UDim2.new(0, 10, 0, 5)
        Texto.BackgroundTransparency = 1
        Texto.Text = Nome
        Texto.TextColor3 = Cores.TextoPrincipal
        Texto.TextSize = 14
        Texto.Font = Enum.Font.GothamBold
        Texto.TextXAlignment = Enum.TextXAlignment.Left
        Texto.Parent = Opcao

        local Subtexto = Instance.new("TextLabel")
        Subtexto.Size = UDim2.new(1, -20, 0, 18)
        Subtexto.Position = UDim2.new(0, 10, 0, 30)
        Subtexto.BackgroundTransparency = 1
        Subtexto.Text = Descricao
        Subtexto.TextColor3 = Cores.TextoSecundario
        Subtexto.TextSize = 11
        Subtexto.Font = Enum.Font.Gotham
        Subtexto.TextXAlignment = Enum.TextXAlignment.Left
        Subtexto.Parent = Opcao

        return Opcao
    end

    Sistema.CriarOpcao("Idioma", "Idioma da interface")
    Sistema.CriarOpcao("Tema", "Personalização visual")
    Sistema.CriarOpcao("Efeitos", "Efeitos visuais do painel")

    return Sistema
end

return Configuracoes
