local Botoes = {}

function Botoes.Criar(Lista, Cores, Categorias, Callback)
    local Sistema = {Botoes = {}, Selecionado = nil}
    local CorNormal = Color3.fromRGB(23, 18, 31)
    local CorSelecionada = Color3.fromRGB(91, 33, 182)

    -- Organiza os botões em coluna para que não fiquem sobrepostos.
    local Layout = Instance.new("UIListLayout")
    Layout.Name = "LayoutCategorias"
    Layout.FillDirection = Enum.FillDirection.Vertical
    Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Padding = UDim.new(0, 6)
    Layout.Parent = Lista

    for Ordem, Nome in ipairs(Categorias) do
        local Botao = Instance.new("TextButton")
        Botao.Name = Nome .. "Button"
        Botao.Size = UDim2.new(1, 0, 0, 36)
        Botao.BackgroundColor3 = CorNormal
        Botao.BorderSizePixel = 0
        Botao.Text = Nome
        Botao.TextColor3 = Cores.Lavanda
        Botao.TextScaled = true
        Botao.Font = Enum.Font.GothamMedium
        Botao.LayoutOrder = Ordem
        Botao.AutoButtonColor = false
        Botao.Parent = Lista

        local Limite = Instance.new("UITextSizeConstraint")
        Limite.MinTextSize = 9
        Limite.MaxTextSize = 13
        Limite.Parent = Botao

        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

        local function AtualizarAltura()
            local escala = math.clamp(Lista.AbsoluteSize.X / 143, 0.72, 1.12)
            Botao.Size = UDim2.new(1, 0, 0, math.floor(36 * escala))
        end
        Lista:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarAltura)
        AtualizarAltura()

        Botao.MouseEnter:Connect(function()
            if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = Color3.fromRGB(40, 28, 55) end
        end)
        Botao.MouseLeave:Connect(function()
            if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = CorNormal end
        end)
        Botao.Activated:Connect(function()
            Sistema.Selecionar(Nome)
            if Callback then Callback(Nome) end
        end)
        Sistema.Botoes[Nome] = Botao
    end

    function Sistema.Selecionar(Nome)
        if not Sistema.Botoes[Nome] then return end
        Sistema.Selecionado = Nome
        for NomeBotao, Botao in pairs(Sistema.Botoes) do
            Botao.BackgroundColor3 = NomeBotao == Nome and CorSelecionada or CorNormal
        end
    end
    return Sistema
end

return Botoes
