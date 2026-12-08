
local ControlesFarm = {}

function ControlesFarm.Criar(Pagina, Cores)

    local Sistema = {
        Estados = {}
    }

    local Painel = Instance.new("Frame")
    Painel.Name = "ControlesFarm"
    Painel.Size = UDim2.fromOffset(260, 112)
    Painel.Position = UDim2.fromOffset(10, 340)
    Painel.BackgroundColor3 = Cores.FundoSecundario
    Painel.BorderSizePixel = 0
    Painel.Parent = Pagina

    local Canto = Instance.new("UICorner")
    Canto.CornerRadius = UDim.new(0, 8)
    Canto.Parent = Painel

    local Borda = Instance.new("UIStroke")
    Borda.Color = Cores.Borda
    Borda.Thickness = 1
    Borda.Parent = Painel

    local function CriarInterruptor(Nome, Ordem)

        Sistema.Estados[Nome] = false

        local Linha = Instance.new("Frame")
        Linha.Name = Nome
        Linha.Size = UDim2.new(1, -16, 0, 42)
        Linha.Position = UDim2.fromOffset(8, 8 + ((Ordem - 1) * 48))
        Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
        Linha.BorderSizePixel = 0
        Linha.Parent = Painel

        local CantoLinha = Instance.new("UICorner")
        CantoLinha.CornerRadius = UDim.new(0, 6)
        CantoLinha.Parent = Linha

        local Texto = Instance.new("TextLabel")
        Texto.Size = UDim2.new(1, -75, 1, 0)
        Texto.Position = UDim2.fromOffset(10, 0)
        Texto.BackgroundTransparency = 1
        Texto.Text = Nome
        Texto.TextColor3 = Cores.Lavanda
        Texto.TextSize = 12
        Texto.Font = Enum.Font.GothamSemibold
        Texto.TextXAlignment = Enum.TextXAlignment.Left
        Texto.Parent = Linha

        local Botao = Instance.new("TextButton")
        Botao.Size = UDim2.fromOffset(48, 25)
        Botao.Position = UDim2.new(1, -58, 0.5, -12)
        Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
        Botao.BorderSizePixel = 0
        Botao.Text = "OFF"
        Botao.TextColor3 = Color3.new(1, 1, 1)
        Botao.TextSize = 10
        Botao.Font = Enum.Font.GothamBold
        Botao.Parent = Linha

        local CantoBotao = Instance.new("UICorner")
        CantoBotao.CornerRadius = UDim.new(1, 0)
        CantoBotao.Parent = Botao

        Botao.Activated:Connect(function()

            Sistema.Estados[Nome] = not Sistema.Estados[Nome]

            if Sistema.Estados[Nome] then
                Botao.Text = "ON"
                Botao.BackgroundColor3 = Cores.RoxoNeon
            else
                Botao.Text = "OFF"
                Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
            end

            print(Nome, Sistema.Estados[Nome])

        end)
    end

    CriarInterruptor("Farm Materiais", 1)
    CriarInterruptor("Farm LV", 2)

    Sistema.Painel = Painel

    return Sistema
end

return ControlesFarm
