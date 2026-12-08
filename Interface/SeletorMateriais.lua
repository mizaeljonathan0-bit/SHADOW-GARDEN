
local SeletorMateriais = {}

SeletorMateriais.Materiais = {
    -- COMUNS
    "Blasting Charge",
    "Braided Rope",
    "Dyed Silk",
    "Iron Rivets",
    "Silver Thread",
    "Wolfbane Tincture",
    "Wood",

    -- INCOMUNS
    "Coral Bead",
    "Frostforged Iron",
    "Gold Leaf",
    "Haunted Alloy",
    "Salted Sharkskin",
    "Sun-Etched Tablet",
    "Tempered Glass",

    -- RAROS
    "Arena Token Shard",
    "Bone Glue",
    "Bronze Fittings",
    "Champion Leather",
    "Cloud Weave",
    "Forge Ember",
    "Sky Alloy",
    "Steel Plate",

    -- ÉPICOS
    "Blessed Water",
    "Brimstone Compound",
    "Charged Alloy",
    "Gladiator Steel",
    "Gladiator's Mastery Scroll",
    "Marble Mosaic",
    "Naval Shot",
    "Obsidian Plate",
    "Officer's Braid",
    "Storm Silk",

    -- LENDÁRIO
    "Colossus Core"
}

function SeletorMateriais.Criar(Pagina, Cores, Callback)

    local Sistema = {}

    Sistema.Selecionado = nil
    Sistema.Botoes = {}

    local Painel = Instance.new("Frame")
    Painel.Name = "PainelMateriais"
    Painel.Size = UDim2.fromOffset(260, 100)
    Painel.Position = UDim2.new(0, 10, 0, 110)
    Painel.BackgroundColor3 = Cores.FundoSecundario
    Painel.BorderSizePixel = 0
    Painel.Parent = Pagina

    local Cantos = Instance.new("UICorner")
    Cantos.CornerRadius = UDim.new(0, 8)
    Cantos.Parent = Painel

    local Borda = Instance.new("UIStroke")
    Borda.Color = Cores.Borda
    Borda.Thickness = 1
    Borda.Parent = Painel

    local Titulo = Instance.new("TextLabel")
    Titulo.Size = UDim2.new(1, -20, 0, 25)
    Titulo.Position = UDim2.fromOffset(10, 7)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "Materiais"
    Titulo.TextColor3 = Cores.Lavanda
    Titulo.TextSize = 14
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextXAlignment = Enum.TextXAlignment.Left
    Titulo.Parent = Painel

    local Botao = Instance.new("TextButton")
    Botao.Name = "AbrirLista"
    Botao.Size = UDim2.new(1, -20, 0, 38)
    Botao.Position = UDim2.fromOffset(10, 42)
    Botao.BackgroundColor3 = Color3.fromRGB(32, 24, 43)
    Botao.BorderSizePixel = 0
    Botao.Text = "Selecionar material     ▼"
    Botao.TextColor3 = Cores.TextoPrincipal
    Botao.TextSize = 12
    Botao.Font = Enum.Font.GothamMedium
    Botao.Parent = Painel

    local BotaoCantos = Instance.new("UICorner")
    BotaoCantos.CornerRadius = UDim.new(0, 6)
    BotaoCantos.Parent = Botao

    local Lista = Instance.new("ScrollingFrame")
    Lista.Name = "ListaMateriais"
    Lista.Size = UDim2.new(1, -20, 0, 120)
    Lista.Position = UDim2.fromOffset(10, 85)
    Lista.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
    Lista.BorderSizePixel = 0
    Lista.ScrollBarThickness = 3
    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
    Lista.Visible = false
    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
    Lista.Parent = Painel

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 4)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Lista

    local Aberta = false

    local function CriarBotaoMaterial(Nome, Ordem)

        local Item = Instance.new("TextButton")
        Item.Name = "Material_" .. Ordem
        Item.Size = UDim2.new(1, -6, 0, 30)
        Item.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
        Item.BorderSizePixel = 0
        Item.Text = Nome
        Item.TextColor3 = Cores.TextoPrincipal
        Item.TextSize = 11
        Item.Font = Enum.Font.GothamMedium
        Item.LayoutOrder = Ordem
        Item.Parent = Lista

        local Canto = Instance.new("UICorner")
        Canto.CornerRadius = UDim.new(0, 5)
        Canto.Parent = Item

        Item.Activated:Connect(function()

            Sistema.Selecionado = Nome
            Botao.Text = Nome .. "     ▼"

            for NomeMaterial, OutroBotao in pairs(Sistema.Botoes) do
                OutroBotao.BackgroundColor3 =
                    NomeMaterial == Nome
                    and Cores.RoxoEscuro
                    or Color3.fromRGB(29, 23, 38)
            end

            Aberta = false
            Lista.Visible = false
            Painel.Size = UDim2.fromOffset(260, 100)

            if Callback then
                Callback(Nome)
            end

        end)

        Sistema.Botoes[Nome] = Item
    end

    for Ordem, Nome in ipairs(SeletorMateriais.Materiais) do
        CriarBotaoMaterial(Nome, Ordem)
    end

    Botao.Activated:Connect(function()

        Aberta = not Aberta
        Lista.Visible = Aberta

        if Aberta then
            Painel.Size = UDim2.fromOffset(260, 215)
            Botao.Text = Sistema.Selecionado or "Selecionar material     ▲"
        else
            Painel.Size = UDim2.fromOffset(260, 100)
            Botao.Text = (Sistema.Selecionado or "Selecionar material") .. "     ▼"
        end

    end)

    Sistema.Painel = Painel
    Sistema.Lista = Lista
    Sistema.Botao = Botao

    return Sistema
end

return SeletorMateriais
