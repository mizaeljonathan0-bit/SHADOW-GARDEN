-- AutoMaterial.lua
-- Loop que escolhe um material no SeletorMateriais e chama a ação (Farmador)

local AutoMaterial = {}

-- =========================================================
-- CONFIGURAÇÃO
-- =========================================================
local Config = {
    IntervaloAcao = 1.5,     -- segundos entre cada ciclo
    Rotacionar    = false,   -- false = prioridade | true = passa por todos

    -- Modo Prioridade: pega o primeiro desta lista que existir no seletor
    Prioridade = {
        "Raw Metal",
        "Hemp Rope",
        "Canvas Scrap",
        "Pine Tar",
        "Seashell",
    },

    -- Se nada da prioridade existir, pega o primeiro da lista alfabética
    FallbackPrimeiroDisponivel = true,
}

-- =========================================================
-- ESTADO INTERNO
-- =========================================================
local Estado = {
    Ativo      = false,
    Sistema    = nil,   -- referência ao SeletorMateriais
    Acao       = nil,   -- função que o usuário fornece (Farmador.Farmar)
    Thread     = nil,
    IndiceRot  = 0,
    UltimoErro = nil,
}

-- =========================================================
-- ESCOLHA DO MATERIAL
-- =========================================================

-- Modo prioridade
local function EscolherPorPrioridade()
    local S = Estado.Sistema
    if not S then return nil end

    for _, Nome in ipairs(Config.Prioridade) do
        if S.Botoes[Nome] then
            return Nome
        end
    end

    if Config.FallbackPrimeiroDisponivel then
        local Todos = S.Listar()
        return Todos[1]
    end

    return nil
end

-- Modo rotação
local function EscolherPorRotacao()
    local S = Estado.Sistema
    if not S then return nil end

    local Todos = S.Listar()
    if #Todos == 0 then return nil end

    Estado.IndiceRot = (Estado.IndiceRot % #Todos) + 1
    return Todos[Estado.IndiceRot]
end

-- =========================================================
-- LOOP PRINCIPAL
-- =========================================================
local function Loop()
    while Estado.Ativo do
        local Nome = Config.Rotacionar
            and EscolherPorRotacao()
            or  EscolherPorPrioridade()

        if Nome then
            -- 1) Marca na UI (fecha lista, atualiza botão, chama Callback)
            Estado.Sistema:Selecionar(Nome)

            -- 2) Executa a ação (Farmador.Farmar)
            if Estado.Acao then
                local Ok, Erro = pcall(Estado.Acao, Nome)
                if not Ok then
                    Estado.UltimoErro = tostring(Erro)
                    warn("[AutoMaterial] Erro na ação:", Erro)
                end
            end
        end

        task.wait(Config.IntervaloAcao)
    end
end

-- =========================================================
-- API PÚBLICA
-- =========================================================

-- Chame UMA vez, depois de criar o Sistema (seletor)
function AutoMaterial.Iniciar(SistemaSeletor, FuncaoAcao)
    assert(SistemaSeletor and SistemaSeletor.Selecionar,
           "Sistema inválido — passe o retorno de SeletorMateriais.Criar()")
    Estado.Sistema = SistemaSeletor
    Estado.Acao    = FuncaoAcao
end

-- Ajusta config sem reiniciar
function AutoMaterial.Configurar(NovaConfig)
    for K, V in pairs(NovaConfig) do
        Config[K] = V
    end
end

function AutoMaterial.Ativar()
    if Estado.Ativo then return end
    if not Estado.Sistema then
        warn("[AutoMaterial] Chame Iniciar() primeiro")
        return
    end
    Estado.Ativo  = true
    Estado.Thread = task.spawn(Loop)
    print("[AutoMaterial] ATIVADO (rotacao:", Config.Rotacionar, ")")
end

function AutoMaterial.Desativar()
    if not Estado.Ativo then return end
    Estado.Ativo = false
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
