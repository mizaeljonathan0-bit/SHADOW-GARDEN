
local SeletorIlhas = {}

SeletorIlhas.Ilhas = {
    "Harbor Island",
    "Solmar Island",
    "Forbidden Island",
    "Circus Town",
    "Golden Dunes",
    "Frost Island",
    "Skull Island",
    "Shark Park",
    "Rustfall",
    "Prison",
    "Valoria",
    "Windhaven",
    "Volcano Island (Vulcan Island)",
    "Ashforge Bastion",
    "Bastion Reach (Marine Ford)",
    "Nerivia (Nerúvia)",
    "Wandering Bastille",
    "Heavenstep Mountain",
    "Dark Arena",
    "Kraken's Rest"
}

function SeletorIlhas.Criar(Pagina, Cores, CallbackSelecao, CallbackInterruptor)

    local Sistema = {}

    Sistema.IlhaSelecionada = nil
    Sistema.TeleporteAtivo = false
    Sistema.Botoes = {}

    local Painel = Instance.new("Frame")
    Painel.Name = "PainelTeleporte"
    Painel.Size = UDim2.new(1, -20, 0, 150)
    Painel.Position = UDim2.fromOffset(10, 110)
    Painel.BackgroundColor3 = Cores.FundoSecundario
    Painel.BorderSizePixel = 0
    Painel.Parent = Pagina

    local Canto = Instance.new("UICorner")
    Canto.CornerRadius = UDim.new(0, 8)
    Canto.Parent = Painel

    local Borda = Instance.new("UIStroke")
    Borda.Color = Cores.Borda
    Borda.Thickness = 1
    Borda.Parent = Painel

    local Titulo = Instance.new("TextLabel")
    Titulo.Size = UDim2.new(1, -20, 0, 25)
    Titulo.Position = UDim2.fromOffset(10, 7)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "Selecionar Ilha"
    Titulo.TextColor3 = Cores.Lavanda
    Titulo.TextSize = 14
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextXAlignment = Enum.TextXAlignment.Left
    Titulo.Parent = Painel

    local BotaoIlha = Instance.new("TextButton")
    BotaoIlha.Name = "BotaoSelecionarIlha"
    BotaoIlha.Size = UDim2.new(1, -20, 0, 36)
    BotaoIlha.Position = UDim2.fromOffset(10, 42)
    BotaoIlha.BackgroundColor3 = Color3.fromRGB(32, 24, 43)
    BotaoIlha.BorderSizePixel = 0
    BotaoIlha.Text = "Escolher ilha     ▼"
    BotaoIlha.TextColor3 = Cores.TextoPrincipal
    BotaoIlha.TextScaled = true
    local LimiteTextoIlha = Instance.new("UITextSizeConstraint")
    LimiteTextoIlha.MinTextSize = 9
    LimiteTextoIlha.MaxTextSize = 12
    LimiteTextoIlha.Parent = BotaoIlha
    BotaoIlha.Font = Enum.Font.GothamMedium
    BotaoIlha.Parent = Painel

    local CantoIlha = Instance.new("UICorner")
    CantoIlha.CornerRadius = UDim.new(0, 6)
    CantoIlha.Parent = BotaoIlha

    -- INTERRUPTOR

    local Linha = Instance.new("Frame")
    Linha.Name = "ControleTeleporte"
    Linha.Size = UDim2.new(1, -20, 0, 38)
    Linha.Position = UDim2.fromOffset(10, 88)
    Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
    Linha.BorderSizePixel = 0
    Linha.Parent = Painel

    local CantoLinha = Instance.new("UICorner")
    CantoLinha.CornerRadius = UDim.new(0, 6)
    CantoLinha.Parent = Linha

    local Texto = Instance.new("TextLabel")
    Texto.Size = UDim2.new(1, -65, 1, 0)
    Texto.Position = UDim2.fromOffset(10, 0)
    Texto.BackgroundTransparency = 1
    Texto.Text = "Teleporte"
    Texto.TextColor3 = Cores.Lavanda
    Texto.TextSize = 12
    Texto.Font = Enum.Font.GothamSemibold
    Texto.TextXAlignment = Enum.TextXAlignment.Left
    Texto.Parent = Linha

    local Interruptor = Instance.new("TextButton")
    Interruptor.Size = UDim2.fromOffset(45, 24)
    Interruptor.Position = UDim2.new(1, -55, 0.5, -12)
    Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
    Interruptor.BorderSizePixel = 0
    Interruptor.Text = "OFF"
    Interruptor.TextColor3 = Color3.new(1, 1, 1)
    Interruptor.TextSize = 10
    Interruptor.Font = Enum.Font.GothamBold
    Interruptor.Parent = Linha

    local CantoInterruptor = Instance.new("UICorner")
    CantoInterruptor.CornerRadius = UDim.new(1, 0)
    CantoInterruptor.Parent = Interruptor

    -- LISTA DE ILHAS

    local Lista = Instance.new("ScrollingFrame")
    Lista.Name = "ListaIlhas"
    Lista.Size = UDim2.new(1, -20, 0, 120)
    Lista.Position = UDim2.fromOffset(10, 132)
    Lista.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
    Lista.BorderSizePixel = 0
    Lista.ScrollBarThickness = 3
    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
    Lista.Visible = false
    Lista.ZIndex = 5
    Lista.Parent = Painel

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 4)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Lista

    local ListaAberta = false

    local function CriarBotaoIlha(Nome, Ordem)

        local Item = Instance.new("TextButton")
        Item.Name = "Ilha_" .. Ordem
        Item.Size = UDim2.new(1, -6, 0, 30)
        Item.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
        Item.BorderSizePixel = 0
        Item.Text = Nome
        Item.TextColor3 = Cores.TextoPrincipal
        Item.TextSize = 11
        Item.Font = Enum.Font.GothamMedium
        Item.LayoutOrder = Ordem
        Item.ZIndex = 6
        Item.Parent = Lista

        local CantoItem = Instance.new("UICorner")
        CantoItem.CornerRadius = UDim.new(0, 5)
        CantoItem.Parent = Item

        Item.Activated:Connect(function()

            Sistema.IlhaSelecionada = Nome
            BotaoIlha.Text = Nome .. "     ▼"

            ListaAberta = false
            Lista.Visible = false
            Painel.Size = UDim2.new(1, -20, 0, 150)

            if CallbackSelecao then
                CallbackSelecao(Nome)
            end

        end)

        Sistema.Botoes[Nome] = Item
    end

    for Ordem, Nome in ipairs(SeletorIlhas.Ilhas) do
        CriarBotaoIlha(Nome, Ordem)
    end

    BotaoIlha.Activated:Connect(function()

        ListaAberta = not ListaAberta
        Lista.Visible = ListaAberta

        if ListaAberta then
            Painel.Size = UDim2.new(1, -20, 0, 260)
            BotaoIlha.Text = "Escolher ilha     ▲"
        else
            Painel.Size = UDim2.new(1, -20, 0, 150)
            BotaoIlha.Text =
                (Sistema.IlhaSelecionada or "Escolher ilha") .. "     ▼"
        end

    end)

    Interruptor.Activated:Connect(function()

        Sistema.TeleporteAtivo = not Sistema.TeleporteAtivo

        if Sistema.TeleporteAtivo then
            Interruptor.Text = "ON"
            Interruptor.BackgroundColor3 = Cores.RoxoNeon
        else
            Interruptor.Text = "OFF"
            Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
        end

        if CallbackInterruptor then
            CallbackInterruptor(Sistema.TeleporteAtivo)
        end

    end)

    Sistema.Painel = Painel
    Sistema.Lista = Lista
    Sistema.Interruptor = Interruptor
    Sistema.BotaoIlha = BotaoIlha

    return Sistema
end

return SeletorIlhas
