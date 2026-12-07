
local Navegacao = {}

function Navegacao.Criar(Conteudo, Cores)

    local Sistema = {}

    Sistema.Paginas = {}
    Sistema.PaginaAtual = nil

    function Sistema.CriarPagina(Nome)

        local Pagina = Instance.new("Frame")
        Pagina.Name = Nome
        Pagina.Size = UDim2.new(1, 0, 1, 0)
        Pagina.BackgroundTransparency = 1
        Pagina.Visible = false
        Pagina.Parent = Conteudo

        Sistema.Paginas[Nome] = Pagina

        return Pagina
    end

    function Sistema.TrocarPagina(Nome)

        local Pagina = Sistema.Paginas[Nome]

        if not Pagina then
            warn("Página não encontrada: " .. Nome)
            return
        end

        for _, OutraPagina in pairs(Sistema.Paginas) do
            OutraPagina.Visible = false
        end

        Pagina.Visible = true
        Sistema.PaginaAtual = Nome
    end

    Sistema.CriarPagina("Farm")
    Sistema.CriarPagina("Configuracoes")

    Sistema.TrocarPagina("Farm")

    return Sistema
end

return Navegacao
