
local Sidebar = {}

function Sidebar.Criar(Painel, Cores)

    -- BARRA LATERAL
    local Barra = Instance.new("Frame")
    Barra.Name = "Sidebar"
    Barra.Size = UDim2.new(0, 175, 1, -10)
    Barra.Position = UDim2.new(0, 5, 0, 5)
    Barra.BackgroundColor3 = Color3.fromRGB(13, 11, 18)
    Barra.BorderSizePixel = 0
    Barra.Parent = Painel

    local Cantos = Instance.new("UICorner")
    Cantos.CornerRadius = UDim.new(0, 9)
    Cantos.Parent = Barra

    -- IMAGEM DO TOPO
    local Imagem = Instance.new("ImageLabel")
    Imagem.Name = "ImagemLogo"
    Imagem.Size = UDim2.fromOffset(88, 88)
    Imagem.Position = UDim2.new(0.5, -44, 0, 20)
    Imagem.BackgroundColor3 = Cores.FundoPainel
    Imagem.BackgroundTransparency = 0
    Imagem.Image = "rbxassetid://16372539870"
    Imagem.ScaleType = Enum.ScaleType.Crop
    Imagem.Parent = Barra

    local ImagemCantos = Instance.new("UICorner")
    ImagemCantos.CornerRadius = UDim.new(0, 9)
    ImagemCantos.Parent = Imagem

    -- NOME ABAIXO DA IMAGEM
    local Nome = Instance.new("TextLabel")
    Nome.Name = "NomeLogo"
    Nome.Size = UDim2.new(1, -12, 0, 28)
    Nome.Position = UDim2.new(0, 6, 0, 115)
    Nome.BackgroundTransparency = 1
    Nome.Text = "THE EMINENCE"
    Nome.TextColor3 = Cores.Lavanda
    Nome.TextSize = 12
    Nome.Font = Enum.Font.GothamBold
    Nome.TextXAlignment = Enum.TextXAlignment.Center
    Nome.Parent = Barra

    -- LINHA DIVISÓRIA
    local Separador = Instance.new("Frame")
    Separador.Name = "Separador"
    Separador.Size = UDim2.new(1, -24, 0, 1)
    Separador.Position = UDim2.new(0, 12, 0, 153)
    Separador.BackgroundColor3 = Cores.RoxoEscuro
    Separador.BackgroundTransparency = 0.1
    Separador.BorderSizePixel = 0
    Separador.Parent = Barra

    -- LISTA DE CATEGORIAS
    local Lista = Instance.new("ScrollingFrame")
    Lista.Name = "ListaCategorias"
    Lista.Size = UDim2.new(1, -16, 1, -170)
    Lista.Position = UDim2.new(0, 8, 0, 165)
    Lista.BackgroundTransparency = 1
    Lista.BorderSizePixel = 0
    Lista.ScrollBarThickness = 2
    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Lista.Parent = Barra

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 8)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Lista

    Sidebar.Barra = Barra
    Sidebar.Imagem = Imagem
    Sidebar.Nome = Nome
    Sidebar.Lista = Lista

    return Sidebar
end

return Sidebar
