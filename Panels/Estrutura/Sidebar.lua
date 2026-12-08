
local Sidebar = {}

function Sidebar.Criar(Painel, Cores)

    -- BARRA LATERAL

    local Barra = Instance.new("Frame")
    Barra.Name = "Sidebar"
    Barra.Size = UDim2.new(0, 155, 1, 0)
    Barra.Position = UDim2.new(0, 0, 0, 0)
    Barra.BackgroundColor3 = Color3.fromRGB(17, 16, 22)
    Barra.BorderSizePixel = 0
    Barra.ClipsDescendants = true
    Barra.Parent = Painel

    local Cantos = Instance.new("UICorner")
    Cantos.CornerRadius = UDim.new(0, 10)
    Cantos.Parent = Barra

    -- IMAGEM

    local Imagem = Instance.new("ImageLabel")
    Imagem.Name = "ImagemLogo"
    Imagem.Size = UDim2.fromOffset(75, 75)
    Imagem.Position = UDim2.new(0.5, -37.5, 0, 15)
    Imagem.BackgroundTransparency = 1
    Imagem.Image = "rbxassetid://16372539870"
    Imagem.ScaleType = Enum.ScaleType.Fit
    Imagem.Parent = Barra

    -- NOME

    local Nome = Instance.new("TextLabel")
    Nome.Name = "NomeLogo"
    Nome.Size = UDim2.new(1, -10, 0, 30)
    Nome.Position = UDim2.new(0, 5, 0, 95)
    Nome.BackgroundTransparency = 1
    Nome.Text = "SHADOW GARDEN"
    Nome.TextColor3 = Cores.Lavanda
    Nome.TextSize = 13
    Nome.Font = Enum.Font.GothamBold
    Nome.TextXAlignment = Enum.TextXAlignment.Center
    Nome.Parent = Barra

    -- LINHA DIVISORIA

    local Separador = Instance.new("Frame")
    Separador.Name = "Separador"
    Separador.Size = UDim2.new(0.8, 0, 0, 1)
    Separador.Position = UDim2.new(0.1, 0, 0, 135)
    Separador.BackgroundColor3 = Cores.RoxoEscuro
    Separador.BorderSizePixel = 0
    Separador.Parent = Barra

    -- AREA DAS CATEGORIAS

    local Lista = Instance.new("ScrollingFrame")
    Lista.Name = "ListaCategorias"
    Lista.Size = UDim2.new(1, -12, 1, -145)
    Lista.Position = UDim2.new(0, 6, 0, 140)
    Lista.BackgroundTransparency = 1
    Lista.BorderSizePixel = 0
    Lista.ScrollingDirection = Enum.ScrollingDirection.Y
    Lista.ScrollBarThickness = 3
    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
    Lista.Parent = Barra

    local Layout = Instance.new("UIListLayout")
    Layout.Name = "OrganizadorCategorias"
    Layout.Padding = UDim.new(0, 6)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Lista

    -- REFERENCIAS

    Sidebar.Barra = Barra
    Sidebar.Imagem = Imagem
    Sidebar.Nome = Nome
    Sidebar.Lista = Lista

    return Sidebar
end

return Sidebar
