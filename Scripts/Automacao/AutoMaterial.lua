local AutoMaterial = {}

local Config = {
    IntervaloAcao = 1.5,
    Rotacionar = false,
    Prioridade = {
        "Raw Metal",
        "Hemp Rope",
        "Canvas Scrap",
        "Pine Tar",
        "Seashell",
    },
    FallbackPrimeiroDisponivel = true,
}

local Estado = {
    Ativo = false,
    Sistema = nil,
    Acao = nil,
    AcaoParar = nil,
    Thread = nil,
    IndiceRot = 0,
    UltimoErro = nil,
}

local function EscolherPorPrioridade()
    local sistema = Estado.Sistema
    if not sistema then return nil end

    for _, nome in ipairs(Config.Prioridade) do
        if sistema.Botoes[nome] then
            return nome
        end
    end

    if Config.FallbackPrimeiroDisponivel then
        local todos = sistema.Listar()
        return todos[1]
    end

    return nil
end

local function EscolherPorRotacao()
    local sistema = Estado.Sistema
    if not sistema then return nil end

    local todos = sistema.Listar()
    if #todos == 0 then return nil end

    Estado.IndiceRot = (Estado.IndiceRot % #todos) + 1
    return todos[Estado.IndiceRot]
end

local function Loop()
    while Estado.Ativo do
        local nome
        if Config.Rotacionar then
            nome = EscolherPorRotacao()
        else
            nome = EscolherPorPrioridade()
        end

        if nome and Estado.Sistema and Estado.Acao then
            Estado.Sistema:Selecionar(nome)

            local ok, erro = pcall(Estado.Acao, nome)
            if not ok then
                Estado.UltimoErro = tostring(erro)
                warn("[AutoMaterial] Erro na ação: " .. tostring(erro))
            end
        end

        if Estado.Ativo then
            task.wait(Config.IntervaloAcao)
        end
    end

    Estado.Thread = nil
end

function AutoMaterial.Iniciar(SistemaSeletor, FuncaoAcao, FuncaoParar)
    assert(
        SistemaSeletor and SistemaSeletor.Selecionar and SistemaSeletor.Listar,
        "Sistema inválido — passe o retorno de SeletorMateriais.Criar()."
    )
    assert(type(FuncaoAcao) == "function", "A função de farm é obrigatória.")

    Estado.Sistema = SistemaSeletor
    Estado.Acao = FuncaoAcao
    Estado.AcaoParar = FuncaoParar
end

function AutoMaterial.Configurar(NovaConfig)
    for chave, valor in pairs(NovaConfig) do
        Config[chave] = valor
    end
end

function AutoMaterial.Ativar()
    if Estado.Ativo then return end

    if not Estado.Sistema or not Estado.Acao then
        warn("[AutoMaterial] Inicialize o sistema antes de ativar.")
        return
    end

    Estado.Ativo = true
    Estado.Thread = task.spawn(Loop)
    print("[AutoMaterial] ATIVADO")
end

function AutoMaterial.Desativar()
    if not Estado.Ativo then return end

    Estado.Ativo = false

    if Estado.AcaoParar then
        pcall(Estado.AcaoParar)
    end

    print("[AutoMaterial] DESATIVADO")
end

function AutoMaterial.Alternar()
    if Estado.Ativo then
        AutoMaterial.Desativar()
    else
        AutoMaterial.Ativar()
    end
end

function AutoMaterial.EstaAtivo()
    return Estado.Ativo
end

function AutoMaterial.UltimoErro()
    return Estado.UltimoErro
end

return AutoMaterial
