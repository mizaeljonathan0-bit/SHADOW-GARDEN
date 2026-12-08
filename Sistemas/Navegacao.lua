local Navegacao = {}

function Navegacao.Criar(Conteudo, Cores)

    local Sistema = {}

    Sistema.Paginas = {}
    Sistema.PaginaAtual = nil

    -- CATEGORIAS VISÍVEIS NA BARRA LATERAL.
    -- Farm e Teleporte ficam ocultos temporariamente;
    -- suas páginas e módulos continuam preservados no projeto.

    Sistema.Categorias = {
        "Inicio",
        "AutoFarm",
        "Farm",
        "Combate",
        "Inventario",
        "Missoes",
        "Configuracoes"
    }

    -- TODAS AS PÁGINAS, INCLUSIVE AS TEMPORARIAMENTE OCULTAS.
    Sistema.PaginasInternas = {
        "Inicio",
        "AutoFarm",
        "Farm",
        "Combate",
        "Teleporte",
        "Inventario",
        "Missoes",
        "Configuracoes"
    }

    -- CRIAR PÁGINA

    function Sistema.CriarPagina(Nome)

        if Sistema.Paginas[Nome] then
            warn("Página já existe: " .. Nome)
            return Sistema.Paginas[Nome]
        end

        local Pagina = Instance.new("Frame")
        Pagina.Name = Nome .. "Frame"
        Pagina.Size = UDim2.new(1, 0, 1, 0)
        Pagina.Position = UDim2.new(0, 0, 0, 0)
        Pagina.BackgroundTransparency = 1
        Pagina.BorderSizePixel = 0
        Pagina.Visible = false
        Pagina.Parent = Conteudo

        Sistema.Paginas[Nome] = Pagina

        return Pagina
    end

    -- TROCAR PÁGINA

    function Sistema.TrocarPagina(Nome)

        local Pagina = Sistema.Paginas[Nome]

        if not Pagina then
            warn("Página não encontrada: " .. tostring(Nome))
            return
        end

        for _, OutraPagina in pairs(Sistema.Paginas) do
            OutraPagina.Visible = false
        end

        Pagina.Visible = true
        Sistema.PaginaAtual = Nome

        return Pagina
    end

    -- CRIAR TODAS AS PÁGINAS.
    -- A barra lateral usa somente Sistema.Categorias.

    for _, Nome in ipairs(Sistema.PaginasInternas) do
        Sistema.CriarPagina(Nome)
    end

    -- PÁGINA INICIAL

    Sistema.TrocarPagina("Inicio")

    return Sistema
end

return Navegacao
