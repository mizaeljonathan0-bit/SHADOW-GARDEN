
local Sidebar = {}

function Sidebar.Criar(Painel, Cores)

    local Barra = Instance.new("Frame")
    Barra.Name = "Sidebar"
    Barra.Size = UDim2.new(0, 175, 1, -10)
    Barra.Position = UDim2.new(0, 5, 0, 5)
    Barra.BackgroundColor3 = Cores.FundoSecundario
    Barra.BorderSizePixel = 0
    Barra.Parent = Painel

    local Cantos = Instance.new("UICorner")
    Cantos.CornerRadius = UDim.new(0, 10)
    Cantos.Parent = Barra

    local Separador = Instance.new("Frame")
    Separador.Name = "Separador"
    Separador.Size = UDim2.new(0, 1, 1, -20)
    Separador.Position = UDim2.new(1, 0, 0, 10)
    Separador.BackgroundColor3 = Cores.RoxoEscuro
    Separador.BorderSizePixel = 0
    Separador.Parent = Barra

    local Logo = Instance.new("TextLabel")
    Logo.Name = "Logo"
    Logo.Size = UDim2.new(1, -20, 0, 65)
    Logo.Position = UDim2.new(0, 10, 0, 10)
    Logo.BackgroundTransparency = 1
    Logo.Text = "THE\nEMINENCE"
    Logo.TextColor3 = Cores.Lavanda
    Logo.TextSize = 19
    Logo.Font = Enum.Font.GothamBold
    Logo.TextWrapped = true
    Logo.Parent = Barra

    local Lista = Instance.new("Frame")
    Lista.Name = "ListaCategorias"
    Lista.Size = UDim2.new(1, -20, 1, -100)
    Lista.Position = UDim2.new(0, 10, 0, 85)
    Lista.BackgroundTransparency = 1
    Lista.Parent = Barra

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 8)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Lista

    Sidebar.Barra = Barra
    Sidebar.Lista = Lista

    return Sidebar
end

return Sidebar
