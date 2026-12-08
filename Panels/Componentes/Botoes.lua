
local Botoes = {}

function Botoes.Criar(Lista, Cores, Categorias, Callback)

    local Sistema = {}

    Sistema.Botoes = {}
    Sistema.Selecionado = nil

    local CorNormal = Color3.fromRGB(23, 18, 31)
    local CorSelecionada = Color3.fromRGB(91, 33, 182)

    -- CRIAR BOTÕES

    for Ordem, Nome in ipairs(Categorias) do

        local Botao = Instance.new("TextButton")
        Botao.Name = Nome .. "Button"
        Botao.Size = UDim2.new(1, 0, 0, 36)
        Botao.BackgroundColor3 = CorNormal
        Botao.BorderSizePixel = 0
        Botao.Text = Nome
        Botao.TextColor3 = Cores.Lavanda
        Botao.TextSize = 12
        Botao.Font = Enum.Font.GothamMedium
        Botao.LayoutOrder = Ordem
        Botao.AutoButtonColor = false
        Botao.Parent = Lista

        -- CANTOS

        local Cantos = Instance.new("UICorner")
        Cantos.CornerRadius = UDim.new(0, 6)
        Cantos.Parent = Botao

        -- EFEITO DE HOVER

        Botao.MouseEnter:Connect(function()
            if Sistema.Selecionado ~= Nome then
                Botao.BackgroundColor3 = Color3.fromRGB(40, 28, 55)
            end
        end)

        Botao.MouseLeave:Connect(function()
            if Sistema.Selecionado ~= Nome then
                Botao.BackgroundColor3 = CorNormal
            end
        end)

        -- CLIQUE

        Botao.Activated:Connect(function()
            Sistema.Selecionar(Nome)

            if Callback then
                Callback(Nome)
            end
        end)

        Sistema.Botoes[Nome] = Botao
    end

    -- SELECIONAR CATEGORIA

    function Sistema.Selecionar(Nome)

        if not Sistema.Botoes[Nome] then
            return
        end

        Sistema.Selecionado = Nome

        for NomeBotao, Botao in pairs(Sistema.Botoes) do

            if NomeBotao == Nome then
                Botao.BackgroundColor3 = CorSelecionada
            else
                Botao.BackgroundColor3 = CorNormal
            end
        end
    end

    return Sistema
end

return Botoes
