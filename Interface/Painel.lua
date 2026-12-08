
local Painel = {}

function Painel.Criar(PlayerGui, Cores)

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "TheEminence"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = PlayerGui

    -- JANELA PRINCIPAL
    local Janela = Instance.new("Frame")
    Janela.Name = "JanelaPrincipal"
    Janela.AnchorPoint = Vector2.new(0.5, 0.5)
    Janela.BackgroundColor3 = Color3.fromRGB(9, 9, 11)
    Janela.BorderSizePixel = 0
    Janela.ClipsDescendants = true
    Janela.Parent = ScreenGui

    -- CANTOS
    local Cantos = Instance.new("UICorner")
    Cantos.CornerRadius = UDim.new(0, 12)
    Cantos.Parent = Janela

    -- BORDA NEON
    local Borda = Instance.new("UIStroke")
    Borda.Color = Cores.RoxoNeon
    Borda.Thickness = 1.5
    Borda.Transparency = 0.12
    Borda.Parent = Janela

    -- CABEÇALHO
    local Cabecalho = Instance.new("Frame")
    Cabecalho.Name = "Cabecalho"
    Cabecalho.Size = UDim2.new(1, -190, 0, 65)
    Cabecalho.Position = UDim2.new(0, 190, 0, 0)
    Cabecalho.BackgroundColor3 = Color3.fromRGB(9, 9, 11)
    Cabecalho.BorderSizePixel = 0
    Cabecalho.Parent = Janela

    -- TÍTULO
    local Titulo = Instance.new("TextLabel")
    Titulo.Name = "Titulo"
    Titulo.Size = UDim2.new(1, -80, 1, 0)
    Titulo.Position = UDim2.new(0, 15, 0, 0)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "THE EMINENCE"
    Titulo.TextColor3 = Cores.Lavanda
    Titulo.TextSize = 22
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextXAlignment = Enum.TextXAlignment.Center
    Titulo.Parent = Cabecalho

    -- LINHA DIVISÓRIA
    local Linha = Instance.new("Frame")
    Linha.Name = "LinhaTitulo"
    Linha.Size = UDim2.new(1, -15, 0, 1)
    Linha.Position = UDim2.new(0, 10, 1, -1)
    Linha.BackgroundColor3 = Cores.RoxoEscuro
    Linha.BackgroundTransparency = 0.2
    Linha.BorderSizePixel = 0
    Linha.Parent = Cabecalho

    -- ÁREA DE CONTEÚDO
    local Conteudo = Instance.new("Frame")
    Conteudo.Name = "Conteudo"
    Conteudo.Size = UDim2.new(1, -200, 1, -75)
    Conteudo.Position = UDim2.new(0, 190, 0, 70)
    Conteudo.BackgroundColor3 = Color3.fromRGB(9, 9, 11)
    Conteudo.BackgroundTransparency = 0
    Conteudo.BorderSizePixel = 0
    Conteudo.ClipsDescendants = true
    Conteudo.Parent = Janela

    -- ADAPTAÇÃO AUTOMÁTICA
    local Camera = workspace.CurrentCamera

    local function AtualizarTamanho()

        if not Camera then
            return
        end

        local Tela = Camera.ViewportSize

        local Largura = math.floor(
            math.min(Tela.X * 0.94, 900)
        )

        local Altura = math.floor(
            math.min(Tela.Y * 0.78, 600)
        )

        Largura = math.max(300, Largura)
        Altura = math.max(260, Altura)

        Janela.Size = UDim2.fromOffset(Largura, Altura)
        Janela.Position = UDim2.fromScale(0.5, 0.5)
    end

    AtualizarTamanho()

    Camera:GetPropertyChangedSignal("ViewportSize"):Connect(
        AtualizarTamanho
    )

    -- REFERÊNCIAS DOS ELEMENTOS
    Painel.ScreenGui = ScreenGui
    Painel.Janela = Janela
    Painel.Cabecalho = Cabecalho
    Painel.Titulo = Titulo
    Painel.Conteudo = Conteudo

    return Painel
end

return Painel
