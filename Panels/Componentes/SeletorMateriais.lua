local SeletorMateriais = {}

SeletorMateriais.Materiais = {
    "Raw Metal", "Hemp Rope", "Canvas Scrap", "Pine Tar", "Seashell",
    "Coral Bead", "Frostforged Iron", "Gold Leaf", "Haunted Alloy",
    "Salted Sharkskin", "Sun-Etched Tablet", "Tempered Glass",
    "Arena Token Shard", "Bone Glue", "Bronze Fittings", "Champion Leather",
    "Cloud Weave", "Forge Ember", "Sky Alloy", "Steel Plate",
    "Blessed Water", "Brimstone Compound", "Charged Alloy", "Gladiator Steel",
    "Gladiator's Mastery Scroll", "Marble Mosaic", "Naval Shot",
    "Obsidian Plate", "Officer's Braid", "Storm Silk", "Colossus Core",
}

local COR_ITEM_NORMAL = Color3.fromRGB(29, 23, 38)

function SeletorMateriais.Criar(Pagina, Cores, Callback)
    local Sistema = {Selecionado=nil, Botoes={}, Aberta=false, Callback=Callback}

    local Painel = Instance.new("Frame")
    Painel.Name = "PainelMateriais"
    Painel.Size = UDim2.new(0.57, -12, 0, 48)
    Painel.Position = UDim2.new(0.43, 2, 0, 112)
    Painel.BackgroundColor3 = Cores.FundoSecundario
    Painel.BackgroundTransparency = 0.12
    Painel.BorderSizePixel = 0
    Painel.Parent = Pagina
    Instance.new("UICorner", Painel).CornerRadius = UDim.new(0, 7)
    local Borda = Instance.new("UIStroke", Painel)
    Borda.Color = Cores.Borda
    Borda.Thickness = 1

    local Botao = Instance.new("TextButton")
    Botao.Name = "AbrirLista"
    Botao.Size = UDim2.new(1, -12, 0, 34)
    Botao.Position = UDim2.fromOffset(6, 7)
    Botao.BackgroundColor3 = Color3.fromRGB(32, 24, 43)
    Botao.BorderSizePixel = 0
    Botao.TextColor3 = Cores.TextoPrincipal
    Botao.TextSize = 11
    Botao.Font = Enum.Font.GothamMedium
    Botao.Text = "Lista de materiais  ▼"
    Botao.Parent = Painel
    Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

    local Lista = Instance.new("ScrollingFrame")
    Lista.Name = "ListaMateriais"
    Lista.Size = UDim2.new(1, -12, 0, 130)
    Lista.Position = UDim2.new(0, 6, 0, 44)
    Lista.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
    Lista.BorderSizePixel = 0
    Lista.ScrollBarThickness = 3
    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Lista.Visible = false
    Lista.ZIndex = 10
    Lista.Parent = Painel
    Instance.new("UICorner", Lista).CornerRadius = UDim.new(0, 6)

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 4)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Lista

    local function AtualizarTexto()
        Botao.Text = (Sistema.Selecionado or "Lista de materiais") .. (Sistema.Aberta and "  ▲" or "  ▼")
    end

    local function AplicarSelecao(Nome)
        Sistema.Selecionado = Nome
        for NomeMat, Btn in pairs(Sistema.Botoes) do
            Btn.BackgroundColor3 = (NomeMat == Nome) and Cores.RoxoEscuro or COR_ITEM_NORMAL
        end
        Sistema.Aberta = false
        Lista.Visible = false
        AtualizarTexto()
        if Sistema.Callback then Sistema.Callback(Nome) end
    end

    for Ordem, Nome in ipairs(SeletorMateriais.Materiais) do
        local Item = Instance.new("TextButton")
        Item.Name = "Material_" .. Ordem
        Item.Size = UDim2.new(1, -6, 0, 30)
        Item.BackgroundColor3 = COR_ITEM_NORMAL
        Item.BorderSizePixel = 0
        Item.Text = Nome
        Item.TextColor3 = Cores.TextoPrincipal
        Item.TextSize = 11
        Item.Font = Enum.Font.GothamMedium
        Item.LayoutOrder = Ordem
        Item.ZIndex = 11
        Item.Parent = Lista
        Instance.new("UICorner", Item).CornerRadius = UDim.new(0, 5)
        Item.Activated:Connect(function() AplicarSelecao(Nome) end)
        Sistema.Botoes[Nome] = Item
    end

    Botao.Activated:Connect(function()
        Sistema.Aberta = not Sistema.Aberta
        Lista.Visible = Sistema.Aberta
        AtualizarTexto()
    end)

    function Sistema.Selecionar(Nome)
        if Sistema.Botoes[Nome] then AplicarSelecao(Nome) return true end
        return false
    end

    function Sistema.Limpar()
        AplicarSelecao(nil)
        AtualizarTexto()
    end

    function Sistema.Listar()
        local T = {}
        for Nome in pairs(Sistema.Botoes) do table.insert(T, Nome) end
        table.sort(T)
        return T
    end

    Sistema.Painel = Painel
    Sistema.Lista = Lista
    Sistema.Botao = Botao
    return Sistema
end

return SeletorMateriais
