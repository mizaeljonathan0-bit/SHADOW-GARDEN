
local Dropdown = {}

function Dropdown.Criar(Pai, Cores, Nome, Opcoes, Callback)

    local Selecionado = nil
    local Aberto = false

    local Container = Instance.new("Frame")
    Container.Name = "Dropdown_" .. Nome
    Container.Size = UDim2.new(1, 0, 0, 42)
    Container.BackgroundTransparency = 1
    Container.ClipsDescendants = false
    Container.Parent = Pai

    local Botao = Instance.new("TextButton")
    Botao.Name = "BotaoDropdown"
    Botao.Size = UDim2.new(1, 0, 0, 42)
    Botao.BackgroundColor3 = Cores.FundoSecundario
    Botao.BorderSizePixel = 0
    Botao.Text = Nome .. "   ▼"
    Botao.TextColor3 = Cores.Lavanda
    Botao.TextSize = 13
    Botao.Font = Enum.Font.GothamBold
    Botao.Parent = Container

    local Cantos = Instance.new("UICorner")
    Cantos.CornerRadius = UDim.new(0, 8)
    Cantos.Parent = Botao

    local Lista = Instance.new("Frame")
    Lista.Name = "ListaOpcoes"
    Lista.Size = UDim2.new(1, 0, 0, 0)
    Lista.Position = UDim2.new(0, 0, 0, 47)
    Lista.BackgroundColor3 = Cores.FundoPainel
    Lista.BorderSizePixel = 0
    Lista.ClipsDescendants = true
    Lista.Parent = Container

    local ListaCantos = Instance.new("UICorner")
    ListaCantos.CornerRadius = UDim.new(0, 8)
    ListaCantos.Parent = Lista

    local Layout = Instance.new("UIListLayout")
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Lista

    local function Atualizar()
        local Altura = Aberto and (#Opcoes * 34) or 0
        Lista.Size = UDim2.new(1, 0, 0, Altura)
        Container.Size = UDim2.new(1, 0, 0, Aberto and (47 + Altura) or 42)
        Botao.Text = Nome .. (Selecionado and ": " .. Selecionado or "") .. (Aberto and "   ▲" or "   ▼")
    end

    for _, Opcao in ipairs(Opcoes) do
        local Item = Instance.new("TextButton")
        Item.Name = "Opcao_" .. tostring(Opcao)
        Item.Size = UDim2.new(1, 0, 0, 34)
        Item.BackgroundColor3 = Cores.FundoPainel
        Item.BorderSizePixel = 0
        Item.Text = tostring(Opcao)
        Item.TextColor3 = Cores.TextoPrincipal
        Item.TextSize = 12
        Item.Font = Enum.Font.Gotham
        Item.Parent = Lista

        Item.MouseButton1Click:Connect(function()
            Selecionado = tostring(Opcao)
            Aberto = false
            Atualizar()

            if Callback then
                Callback(Opcao)
            end
        end)
    end

    Botao.MouseButton1Click:Connect(function()
        Aberto = not Aberto
        Atualizar()
    end)

    return {
        Container = Container,

        GetSelecionado = function()
            return Selecionado
        end
    }
end

return Dropdown
