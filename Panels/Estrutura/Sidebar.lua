local Sidebar = {}

function Sidebar.Criar(Painel, Cores)
    local Barra = Instance.new("Frame")
    Barra.Name = "Sidebar"
    Barra.Size = UDim2.new(0.23, 0, 1, 0)
    Barra.Position = UDim2.new(0, 0, 0, 0)
    Barra.BackgroundColor3 = Color3.fromRGB(17, 16, 22)
    Barra.BorderSizePixel = 0
    Barra.ClipsDescendants = true
    Barra.Parent = Painel
    Instance.new("UICorner", Barra).CornerRadius = UDim.new(0, 10)

    local Imagem = Instance.new("ImageLabel")
    Imagem.Name = "ImagemLogo"
    Imagem.Size = UDim2.new(0.48, 0, 0, 0)
    Imagem.Position = UDim2.new(0.26, 0, 0, 12)
    Imagem.BackgroundTransparency = 1
    Imagem.Image = "rbxassetid://16372539870"
    Imagem.ScaleType = Enum.ScaleType.Fit
    Imagem.Parent = Barra
    local Proporcao = Instance.new("UIAspectRatioConstraint")
    Proporcao.AspectRatio = 1
    Proporcao.Parent = Imagem

    local Nome = Instance.new("TextLabel")
    Nome.Name = "NomeLogo"
    Nome.Size = UDim2.new(1, -8, 0, 26)
    Nome.Position = UDim2.new(0, 4, 0, 0.0)
    Nome.BackgroundTransparency = 1
    Nome.Text = "SHADOW GARDEN"
    Nome.TextColor3 = Cores.Lavanda
    Nome.TextScaled = true
    Nome.Font = Enum.Font.GothamBold
    Nome.Parent = Barra
    local LimiteNome = Instance.new("UITextSizeConstraint")
    LimiteNome.MinTextSize = 8
    LimiteNome.MaxTextSize = 13
    LimiteNome.Parent = Nome

    local Separador = Instance.new("Frame")
    Separador.Name = "Separador"
    Separador.Size = UDim2.new(0.8, 0, 0, 1)
    Separador.Position = UDim2.new(0.1, 0, 0, 0)
    Separador.BackgroundColor3 = Cores.RoxoEscuro
    Separador.BorderSizePixel = 0
    Separador.Parent = Barra

    local Lista = Instance.new("ScrollingFrame")
    Lista.Name = "ListaCategorias"
    Lista.Size = UDim2.new(1, -10, 1, -8)
    Lista.Position = UDim2.new(0, 5, 0, 4)
    Lista.BackgroundTransparency = 1
    Lista.BorderSizePixel = 0
    Lista.ScrollingDirection = Enum.ScrollingDirection.Y
    Lista.ScrollBarThickness = 3
    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
    Lista.Parent = Barra

    -- O topo da lista acompanha o espaço usado pela identidade visual.
    local function AtualizarSidebar()
        local largura = Barra.AbsoluteSize.X
        local escala = math.clamp(largura / 155, 0.72, 1.25)
        local lado = math.floor(largura * 0.48)
        Imagem.Size = UDim2.fromOffset(lado, lado)
        Imagem.Position = UDim2.new(0.5, -lado / 2, 0, math.floor(12 * escala))
        Nome.Position = UDim2.new(0, 4, 0, math.floor((12 + lado + 5) * escala))
        Nome.Size = UDim2.new(1, -8, 0, math.floor(25 * escala))
        Separador.Position = UDim2.new(0.1, 0, 0, math.floor((42 + lado) * escala))
        Lista.Position = UDim2.new(0, 5, 0, math.floor((48 + lado) * escala))
        Lista.Size = UDim2.new(1, -10, 1, -math.floor((54 + lado) * escala))
    end
    Barra:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarSidebar)
    AtualizarSidebar()

    Sidebar.Barra = Barra
    Sidebar.Imagem = Imagem
    Sidebar.Nome = Nome
    Sidebar.Lista = Lista
    return Sidebar
end

return Sidebar