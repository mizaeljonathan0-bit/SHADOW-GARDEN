-- SHADOW GARDEN | GERENCIADOR DE MISSOES - SEA 1
-- Iniciar(callback), Parar(), EstaAtivo(), ObterStatus()
-- Modulo separado da interface; nao altera bundle_final.lua.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Player = Players.LocalPlayer

local Missoes = {}
local Ativo = false
local Processando = false
local UltimoNivelPego = 0
local UltimoTempoPego = 0
local TEMPO_LIMITE = 1200
local CallbackStatus = nil

local Status = {
    ativo = false,
    nivel = 1,
    missao = "Nenhuma",
    alvo = "Nenhum",
    titulo = "Aguardando",
    texto = "Auto Missão desligado",
}

local MISSOES_POR_NIVEL = {
    {min=1, max=9, missao="BanditQuest1", nivelQuest=1, mob="Bandido"},
    {min=10, max=14, missao="JungleQuest", nivelQuest=1, mob="Macaco"},
    {min=15, max=19, missao="JungleQuest", nivelQuest=2, mob="Gorila"},
    {min=20, max=29, missao="JungleQuest", nivelQuest=3, mob="Rei Gorila"},
    {min=30, max=39, missao="BuggyQuest1", nivelQuest=1, mob="Pirata"},
    {min=40, max=54, missao="BuggyQuest1", nivelQuest=2, mob="Bruto"},
    {min=55, max=59, missao="BuggyQuest1", nivelQuest=3, mob="Chef"},
    {min=60, max=74, missao="DesertQuest", nivelQuest=1, mob="Bandido do Deserto"},
    {min=75, max=89, missao="DesertQuest", nivelQuest=2, mob="Oficial do Deserto"},
    {min=90, max=99, missao="SnowQuest", nivelQuest=1, mob="Bandido da Neve"},
    {min=100, max=104, missao="SnowQuest", nivelQuest=2, mob="Boneco de Neve"},
    {min=105, max=119, missao="SnowQuest", nivelQuest=3, mob="Yeti"},
    {min=120, max=129, missao="MarineQuest2", nivelQuest=1, mob="Suboficial"},
    {min=130, max=149, missao="MarineQuest2", nivelQuest=2, mob="Vice-Almirante"},
    {min=150, max=174, missao="SkyQuest", nivelQuest=1, mob="Bandido do Céu"},
    {min=175, max=189, missao="SkyQuest", nivelQuest=2, mob="Mestre das Trevas"},
    {min=190, max=209, missao="PrisonerQuest", nivelQuest=1, mob="Prisioneiro"},
    {min=210, max=224, missao="PrisonerQuest", nivelQuest=2, mob="Prisioneiro Perigoso"},
    {min=225, max=229, missao="PrisonerQuest", nivelQuest=3, mob="Seguidor"},
    {min=230, max=239, missao="PrisonerQuest", nivelQuest=4, mob="Warden"},
    {min=240, max=249, missao="PrisonerQuest", nivelQuest=5, mob="Cisne"},
    {min=250, max=274, missao="ColosseumQuest", nivelQuest=1, mob="Guerreiro"},
    {min=275, max=299, missao="ColosseumQuest", nivelQuest=2, mob="Gladiador"},
    {min=300, max=324, missao="MagmaQuest", nivelQuest=1, mob="Soldado"},
    {min=325, max=349, missao="MagmaQuest", nivelQuest=2, mob="Espião"},
    {min=350, max=374, missao="MagmaQuest", nivelQuest=3, mob="General Magma"},
    {min=375, max=399, missao="FishmanQuest", nivelQuest=1, mob="Guerreiro"},
    {min=400, max=424, missao="FishmanQuest", nivelQuest=2, mob="Comando"},
    {min=425, max=449, missao="FishmanQuest", nivelQuest=3, mob="Senhor dos Homens-Peixe"},
    {min=450, max=474, missao="SkyQuest2", nivelQuest=1, mob="Guarda de Deus"},
    {min=475, max=499, missao="SkyQuest2", nivelQuest=2, mob="Shanda"},
    {min=500, max=524, missao="SkyQuest2", nivelQuest=3, mob="Wysper"},
    {min=525, max=549, missao="SkyQuest3", nivelQuest=1, mob="Esquadrão Real"},
    {min=550, max=574, missao="SkyQuest3", nivelQuest=2, mob="Soldado Real"},
    {min=575, max=624, missao="SkyQuest3", nivelQuest=3, mob="Deus do Trovão"},
    {min=625, max=649, missao="FountainQuest", nivelQuest=1, mob="Pirata"},
    {min=650, max=674, missao="FountainQuest", nivelQuest=2, mob="Capitão"},
    {min=675, max=700, missao="FountainQuest", nivelQuest=3, mob="Cyborg"},
}

local function ObterNivel()
    local nivel = 1
    pcall(function()
        local leaderstats = Player:FindFirstChild("leaderstats")
        local levelA = leaderstats and leaderstats:FindFirstChild("Level")
        local data = Player:FindFirstChild("Data")
        local levelB = data and data:FindFirstChild("Level")
        if levelA then nivel = math.max(nivel, levelA.Value) end
        if levelB then nivel = math.max(nivel, levelB.Value) end
    end)
    return nivel
end

local function ObterMissaoCorreta()
    local nivel = ObterNivel()
    for _, dados in ipairs(MISSOES_POR_NIVEL) do
        if nivel >= dados.min and nivel <= dados.max then
            return dados
        end
    end
    return MISSOES_POR_NIVEL[#MISSOES_POR_NIVEL]
end

local function LerMissaoDoJogo()
    local playerGui = Player and Player:FindFirstChildOfClass("PlayerGui")
    local main = playerGui and playerGui:FindFirstChild("Main")
    local quest = main and main:FindFirstChild("Quest")
    if not quest or not quest.Visible then return false, "Nenhuma missão ativa" end

    local container = quest:FindFirstChild("Container")
    local questTitle = container and container:FindFirstChild("QuestTitle")
    local title = questTitle and questTitle:FindFirstChild("Title")
    local texto = title and title.Text or "Missão aceita"
    return true, texto
end

local function Publicar(texto)
    Status.ativo = Ativo
    Status.nivel = ObterNivel()
    Status.texto = texto or Status.texto
    if CallbackStatus then
        pcall(CallbackStatus, table.clone(Status))
    end
end

local function GerenciarMissao()
    if Processando or not Ativo then return end

    local nivelAtual = ObterNivel()
    local tempoAtual = os.clock()
    local precisaTrocarPorNivel = nivelAtual > UltimoNivelPego
    local precisaTrocarPorTempo = UltimoTempoPego > 0 and (tempoAtual - UltimoTempoPego) > TEMPO_LIMITE
    local temMissao = LerMissaoDoJogo()

    if not precisaTrocarPorNivel and not precisaTrocarPorTempo and temMissao then
        local _, titulo = LerMissaoDoJogo()
        Status.titulo = titulo
        Publicar("Missão ativa")
        return
    end

    Processando = true
    local dados = ObterMissaoCorreta()
    Status.missao = dados.missao
    Status.alvo = dados.mob
    Status.titulo = dados.missao .. " / " .. dados.mob
    Publicar("Pegando missão...")

    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local commF = remotes and remotes:FindFirstChild("CommF_")
    if not commF then
        Publicar("Remote de missão não encontrado")
        Processando = false
        return
    end

    if precisaTrocarPorNivel or precisaTrocarPorTempo then
        pcall(function() commF:InvokeServer("AbandonQuest") end)
        task.wait(1)
    end

    local sucesso = pcall(function()
        commF:InvokeServer("StartQuest", dados.missao, dados.nivelQuest)
    end)

    UltimoNivelPego = nivelAtual
    UltimoTempoPego = os.clock()
    task.wait(1)

    local ativa, tituloJogo = LerMissaoDoJogo()
    if sucesso and ativa then
        Status.titulo = tituloJogo
        Publicar("Missão aceita")
    else
        Publicar("Solicitação enviada; aguardando confirmação do jogo")
    end

    Processando = false
end

function Missoes.Iniciar(callback)
    if Ativo then
        if callback then CallbackStatus = callback end
        Publicar("Auto Missão ligado")
        return true
    end
    if not Player then return false end

    CallbackStatus = callback
    Ativo = true
    Status.ativo = true
    Publicar("Iniciando...")
    task.spawn(function()
        while Ativo do
            local ok, erro = pcall(GerenciarMissao)
            if not ok then
                warn("[SHADOW GARDEN Missoes] " .. tostring(erro))
                Publicar("Erro ao atualizar missão")
                Processando = false
            end
            task.wait(2)
        end
    end)
    return true
end

function Missoes.Parar()
    Ativo = false
    Processando = false
    Status.ativo = false
    Publicar("Auto Missão desligado")
end

function Missoes.EstaAtivo()
    return Ativo
end

function Missoes.ObterStatus()
    return table.clone(Status)
end

return Missoes
