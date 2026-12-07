
local Painel = {}

function Painel.Criar(PlayerGui, Cores)

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "TheEminence"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.Parent = PlayerGui

    local Janela = Instance.new("Frame")
    Janela.Name = "JanelaPrincipal"
    Janela.Size = UDim2.new(0, 720, 0, 460)
    Janela.Position = UDim2.new(0.5, -360, 0.5, -230)
    Janela.BackgroundColor3 = Cores.FundoPrincipal
    Janela.BorderSizePixel = 0
    Janela.Parent = ScreenGui

    local Limites = Instance.new("UISizeConstraint")
    Limites.MinSize = Vector2.new(340, 300)
    Limites.MaxSize = Vector2.new(900, 600)
    Limites.Parent = Janela

    local Cantos = Instance.new("UICorner")
    Cantos.CornerRadius = UDim.new(0, 12)
    Cantos.Parent = Janela

    local Borda = Instance.new("UIStroke")
    Borda.Color = Cores.RoxoNeon
    Borda.Thickness = 1.5
    Borda.Transparency = 0.1
    Borda.Parent = Janela

    local Titulo = Instance.new("TextLabel")
    Titulo.Name = "Titulo"
    Titulo.Size = UDim2.new(1, -30, 0, 55)
    Titulo.Position = UDim2.new(0, 20, 0, 5)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "THE EMINENCE"
    Titulo.TextColor3 = Cores.Lavanda
    Titulo.TextSize = 24
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextXAlignment = Enum.TextXAlignment.Left
    Titulo.Parent = Janela

    local Linha = Instance.new("Frame")
    Linha.Name = "LinhaTitulo"
    Linha.Size = UDim2.new(1, -30, 0, 1)
    Linha.Position = UDim2.new(0, 15, 0, 65)
    Linha.BackgroundColor3 = Cores.RoxoEscuro
    Linha.BorderSizePixel = 0
    Linha.Parent = Janela

    local Conteudo = Instance.new("Frame")
    Conteudo.Name = "Conteudo"
    Conteudo.Size = UDim2.new(1, -20, 1, -85)
    Conteudo.Position = UDim2.new(0, 10, 0, 75)
    Conteudo.BackgroundTransparency = 1
    Conteudo.Parent = Janela

    Painel.ScreenGui = ScreenGui
    Painel.Janela = Janela
    Painel.Conteudo = Conteudo

    return Painel
end

return Painel
