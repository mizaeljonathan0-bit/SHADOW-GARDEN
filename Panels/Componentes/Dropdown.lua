
local Dropdown = {}

local TweenService = game:GetService("TweenService")

function Dropdown.Criar(Pai, Cores, Nome, Opcoes, Callback)

    local Selecionado = nil
    local Aberto = false

    -- CONTAINER
    local Container = Instance.new("Frame")
    Container.Name = "Dropdown_" .. Nome
    Container.Size = UDim2.new(1, 0, 0, 42)
    Container.BackgroundTransparency = 1
    Container.ClipsDescendants = false
    Container.Parent = Pai

    -- BOTÃO PRINCIPAL
    local Botao = Instance.new("TextButton")
    Botao.Name = "BotaoDropdown"
    Botao.Size = UDim2.new(1, 0, 0, 42)
    Botao.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
    Botao.BorderSizePixel = 0
    Botao.Text = ""
    Botao.AutoButtonColor = false
    Botao.Parent = Container

    local Cantos = Instance.new("UICorner")
    Cantos.CornerRadius = UDim.new(0, 8)
    Cantos.Parent = Botao

    local Borda = Instance.new("UIStroke")
    Borda.Color = Cores.RoxoEscuro
    Borda.Thickness = 1
    Borda.Transparency = 0.35
    Borda.Parent = Botao

    -- TEXTO
    local Texto = Instance.new("TextLabel")
    Texto.Name = "TextoSelecionado"
    Texto.Size = UDim2.new(1, -55, 1, 0)
    Texto.Position = UDim2.new(0, 14, 0, 0)
    Texto.BackgroundTransparency = 1
    Texto.Text = Nome
    Texto.TextColor3 = Cores.Lavanda
    Texto.TextSize = 13
    Texto.Font = Enum.Font.GothamSemibold
    Texto.TextXAlignment = Enum.TextXAlignment.Left
    Texto.Parent = Botao

    -- SETA
    local Seta = Instance.new("TextLabel")
    Seta.Size = UDim2.fromOffset(30, 42)
    Seta.Position = UDim2.new(1, -35, 0, 0)
    Seta.BackgroundTransparency = 1
    Seta.Text = "▼"
    Seta.TextColor3 = Cores.RoxoNeon
    Seta.TextSize = 13
    Seta.Font = Enum.Font.GothamBold
    Seta.Parent = Botao

    -- LISTA
    local Lista = Instance.new("Frame")
    Lista.Name = "ListaOpcoes"
    Lista.Size = UDim2.new(1, 0, 0, 0)
    Lista.Position = UDim2.new(0, 0, 0, 47)
    Lista.BackgroundColor3 = Color3.fromRGB(17, 13, 23)
    Lista.BorderSizePixel = 0
    Lista.ClipsDescendants = true
    Lista.Visible = true
    Lista.Parent = Container

    local ListaCantos = Instance.new("UICorner")
    ListaCantos.CornerRadius = UDim.new(0, 8)
    ListaCantos.Parent = Lista

    local ListaBorda = Instance.new("UIStroke")
    ListaBorda.Color = Cores.RoxoEscuro
    ListaBorda.Thickness = 1
    ListaBorda.Transparency = 0.4
    ListaBorda.Parent = Lista

    local Layout = Instance.new("UIListLayout")
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Lista

    -- ATUALIZAR
    local function Atualizar()

        local Altura = Aberto and (#Opcoes * 36) or 0

        local Tamanho = Aberto and (47 + Altura) or 42

        TweenService:Create(
            Container,
            TweenInfo.new(0.2, Enum.EasingStyle.Quint),
            {
                Size = UDim2.new(1, 0, 0, Tamanho)
            }
        ):Play()

        TweenService:Create(
            Lista,
            TweenInfo.new(0.2, Enum.EasingStyle.Quint),
            {
                Size = UDim2.new(1, 0, 0, Altura)
            }
        ):Play()

        Seta.Text = Aberto and "▲" or "▼"

        if Selecionado then
            Texto.Text = Selecionado
        else
            Texto.Text = Nome
        end
    end

    -- CRIAR OPÇÕES
    for Indice, Opcao in ipairs(Opcoes) do

        local Item = Instance.new("TextButton")
        Item.Name = "Opcao_" .. tostring(Indice)
        Item.Size = UDim2.new(1, 0, 0, 36)
        Item.BackgroundColor3 = Lista.BackgroundColor3
        Item.BorderSizePixel = 0
        Item.AutoButtonColor = false
        Item.Text = "   " .. tostring(Opcao)
        Item.TextColor3 = Cores.TextoPrincipal
        Item.TextSize = 12
        Item.Font = Enum.Font.Gotham
        Item.TextXAlignment = Enum.TextXAlignment.Left
        Item.LayoutOrder = Indice
        Item.Parent = Lista

        Item.MouseEnter:Connect(function()
            TweenService:Create(
                Item,
                TweenInfo.new(0.15),
                {
                    BackgroundColor3 = Cores.RoxoEscuro
                }
            ):Play()
        end)

        Item.MouseLeave:Connect(function()
            TweenService:Create(
                Item,
                TweenInfo.new(0.15),
                {
                    BackgroundColor3 = Lista.BackgroundColor3
                }
            ):Play()
        end)

        Item.MouseButton1Click:Connect(function()

            Selecionado = tostring(Opcao)
            Aberto = false

            Atualizar()

            if Callback then
                Callback(Opcao)
            end
        end)
    end

    -- ABRIR E FECHAR
    Botao.MouseButton1Click:Connect(function()
        Aberto = not Aberto
        Atualizar()
    end)

    return {
        Container = Container,
        Botao = Botao,

        GetSelecionado = function()
            return Selecionado
        end
    }
end

return Dropdown
