local SeletorMateriais = {}

SeletorMateriais.Materiais = {
    -- COMUNS
    "Raw Metal", "Hemp Rope", "Canvas Scrap", "Pine Tar", "Seashell",
    -- INCOMUNS
    "Coral Bead", "Frostforged Iron", "Gold Leaf", "Haunted Alloy",
    "Salted Sharkskin", "Sun-Etched Tablet", "Tempered Glass",

    -- RAROS
    "Arena Token Shard", "Bone Glue", "Bronze Fittings", "Champion Leather",
    "Cloud Weave", "Forge Ember", "Sky Alloy", "Steel Plate",

    -- ÉPICOS
    "Blessed Water", "Brimstone Compound", "Charged Alloy", "Gladiator Steel",
    "Gladiator's Mastery Scroll", "Marble Mosaic", "Naval Shot",
    "Obsidian Plate", "Officer's Braid", "Storm Silk",

    -- LENDÁRIO
    "Colossus Core",
}

local COR_ITEM_NORMAL = Color3.fromRGB(29, 23, 38)

function SeletorMateriais.Criar(Pagina, Cores, Callback)

    -- =========================================================
    -- ESTADO DO SISTEMA
    -- =========================================================
    local Sistema = {
        Selecionado = nil,   -- nome do material escolhido (ou nil)
        Botoes      = {},    -- [nome] = TextButton
        Aberta      = false, -- dropdown aberto?
        Callback    = Callback,
    }

    -- =========================================================
    -- CONSTRUÇÃO DA UI
    -- =========================================================
    local Painel = Instance.new("Frame")
    Painel.Name                   = "PainelMateriais"
    Painel.Size                   = UDim2.new(0.62, -15, 0, 100)
    Painel.Position               = UDim2.new(0, 10, 0, 110)
    Painel.BackgroundColor3       = Cores.FundoSecundario
    Painel.BorderSizePixel        = 0
    Painel.Parent                 = Pagina

    Instance.new("UICorner", Painel).CornerRadius = UDim.new(0, 8)
    local Borda = Instance.new("UIStroke", Painel)
    Borda.Color     = Cores.Borda
    Borda.Thickness = 1

    local Titulo = Instance.new("TextLabel")
    Titulo.Size                   = UDim2.new(1, -20, 0, 25)
    Titulo.Position               = UDim2.fromOffset(10, 7)
    Titulo.BackgroundTransparency = 1
    Titulo.Text                   = "Materiais"
    Titulo.TextColor3             = Cores.Lavanda
    Titulo.TextSize               = 14
    Titulo.Font                   = Enum.Font.GothamBold
    Titulo.TextXAlignment         = Enum.TextXAlignment.Left
    Titulo.Parent                 = Painel

    local Botao = Instance.new("TextButton")
    Botao.Name              = "AbrirLista"
    Botao.Size              = UDim2.new(1, -20, 0, 38)
    Botao.Position          = UDim2.fromOffset(10, 42)
    Botao.BackgroundColor3  = Color3.fromRGB(32, 24, 43)
    Botao.BorderSizePixel   = 0
    Botao.TextColor3        = Cores.TextoPrincipal
    Botao.TextScaled         = true
    local LimiteTextoBotao = Instance.new("UITextSizeConstraint")
    LimiteTextoBotao.MinTextSize = 9
    LimiteTextoBotao.MaxTextSize = 12
    LimiteTextoBotao.Parent = Botao
    Botao.Font              = Enum.Font.GothamMedium
    Botao.Text              = "Selecionar material     ▼"
    Botao.Parent            = Painel

    Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

    local Lista = Instance.new("ScrollingFrame")
    Lista.Name                  = "ListaMateriais"
    Lista.Size                  = UDim2.new(1, -20, 0, 120)
    Lista.Position              = UDim2.fromOffset(10, 85)
    Lista.BackgroundColor3      = Color3.fromRGB(20, 16, 27)
    Lista.BorderSizePixel       = 0
    Lista.ScrollBarThickness    = 3
    Lista.ScrollBarImageColor3  = Cores.RoxoNeon
    Lista.CanvasSize            = UDim2.new(0, 0, 0, 0)
    Lista.AutomaticCanvasSize   = Enum.AutomaticSize.Y
    Lista.ClipsDescendants      = true   -- NOVO: evita itens vazando
    Lista.Visible               = false
    Lista.Parent                = Painel

    Instance.new("UICorner", Lista).CornerRadius = UDim.new(0, 6)

    local Layout = Instance.new("UIListLayout")
    Layout.Padding   = UDim.new(0, 4)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent    = Lista

    -- =========================================================
    -- FUNÇÕES INTERNAS
    -- =========================================================

    -- Texto do botão principal, sempre consistente
    local function AtualizarTextoBotao()
        local Base = Sistema.Selecionado or "Selecionar material"
        local Seta = Sistema.Aberta and "▲" or "▼"
        Botao.Text = Base .. "     " .. Seta
    end

    -- Aplica seleção visual + lógica (usado pelo clique E pela API pública)
    local function AplicarSelecao(Nome)
        Sistema.Selecionado = Nome

        for NomeMat, Btn in pairs(Sistema.Botoes) do
            Btn.BackgroundColor3 = (NomeMat == Nome)
                and Cores.RoxoEscuro
                or  COR_ITEM_NORMAL
        end

        Sistema.Aberta = false
        Lista.Visible  = false
        Painel.Size    = UDim2.new(0.62, -15, 0, 100)
        AtualizarTextoBotao()

        if Sistema.Callback then
            Sistema.Callback(Nome)
        end
    end

    -- =========================================================
    -- CRIAÇÃO DOS BOTÕES DE MATERIAL
    -- =========================================================
    for Ordem, Nome in ipairs(SeletorMateriais.Materiais) do
        local Item = Instance.new("TextButton")
        Item.Name              = "Material_" .. Ordem
        Item.Size              = UDim2.new(1, -6, 0, 30)
        Item.BackgroundColor3  = COR_ITEM_NORMAL
        Item.BorderSizePixel   = 0
        Item.Text              = Nome
        Item.TextColor3        = Cores.TextoPrincipal
        Item.TextSize          = 11
        Item.Font              = Enum.Font.GothamMedium
        Item.LayoutOrder       = Ordem
        Item.Parent            = Lista

        Instance.new("UICorner", Item).CornerRadius = UDim.new(0, 5)

        Item.Activated:Connect(function()
            AplicarSelecao(Nome)
        end)

        Sistema.Botoes[Nome] = Item
    end

    -- =========================================================
    -- ABRIR / FECHAR LISTA
    -- =========================================================
    Botao.Activated:Connect(function()
        Sistema.Aberta = not Sistema.Aberta
        Lista.Visible  = Sistema.Aberta

        Painel.Size = Sistema.Aberta
            and UDim2.new(0.62, -15, 0, 215)
            or  UDim2.new(0.62, -15, 0, 100)

        AtualizarTextoBotao()
    end)

    -- =========================================================
    -- API PÚBLICA
    -- =========================================================

    -- Seleciona um material por nome (usado pelo AutoMaterial depois)
    function Sistema.Selecionar(Nome)
        if Sistema.Botoes[Nome] then
            AplicarSelecao(Nome)
            return true
        end
        return false
    end

    -- Remove a seleção atual
    function Sistema.Limpar()
        AplicarSelecao(nil)
        Botao.Text = "Selecionar material     ▼"
    end

    -- Retorna a lista de nomes (para debug / auto)
    function Sistema.Listar()
        local T = {}
        for Nome in pairs(Sistema.Botoes) do
            table.insert(T, Nome)
        end
        table.sort(T)
        return T
    end

    -- Referências externas
    Sistema.Painel = Painel
    Sistema.Lista  = Lista
    Sistema.Botao  = Botao

    return Sistema
end

return SeletorMateriais
