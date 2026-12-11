-- SHADOW GARDEN
-- Ponto de entrada da interface modular.

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
if not Player then
    error("SHADOW GARDEN precisa ser iniciado por um LocalScript.")
end

local PlayerGui = Player:WaitForChild("PlayerGui")

-- CONFIGURAÇÕES
local Cores = require(script.Parent.Config.Cores)

-- INTERFACE
local Painel = require(script.Parent.Panels.Estrutura.Painel)
local Sidebar = require(script.Parent.Panels.Estrutura.Sidebar)
local CriadorBotoes = require(script.Parent.Panels.Componentes.Botoes)
local Minimizar = require(script.Parent.Panels.Estrutura.Minimizar)
local SeletorMateriais = require(script.Parent.Panels.Componentes.SeletorMateriais)
local SeletorIlhas = require(script.Parent.Panels.Componentes.SeletorIlhas)

-- AUTOMAÇÃO
local Farmador = require(script.Parent.Scripts.Automacao.Farmador)
local AutoMaterial = require(script.Parent.Scripts.Automacao.AutoMaterial)
local AutoFarm = require(script.Parent.Scripts.Personalizados.AutoFarm)
local MissoesAuto = require(script.Parent.Scripts.Automacao.Missoes)

-- SISTEMAS
local Navegacao = require(script.Parent.Sistemas.Navegacao)
local Configuracoes = require(script.Parent.Sistemas.Configuracoes)
local Notificacoes = require(script.Parent.Sistemas.Notificacoes)

-- ANIMAÇÕES
local Entrada = require(script.Parent.Animacoes.Entrada)
local Transicoes = require(script.Parent.Animacoes.Transicoes)

-- CRIAR PAINEL
local Interface = Painel.Criar(PlayerGui, Cores)
local Janela = Interface.Janela
local Conteudo = Interface.Conteudo
local ScreenGui = Interface.ScreenGui
local SistemaNotificacoes = Notificacoes.Criar(ScreenGui, Cores)

-- SIDEBAR E NAVEGAÇÃO
local Menu = Sidebar.Criar(Janela, Cores)
local NavegacaoSistema = Navegacao.Criar(Conteudo, Cores)
local Paginas = NavegacaoSistema.Paginas

-- APRESENTAÇÃO DAS PÁGINAS
local function CriarApresentacao(Pagina, Titulo, Descricao)
    if not Pagina then return end

    local TextoTitulo = Instance.new("TextLabel")
    TextoTitulo.Size = UDim2.new(1, -20, 0, 35)
    TextoTitulo.Position = UDim2.fromOffset(10, 15)
    TextoTitulo.BackgroundTransparency = 1
    TextoTitulo.Text = Titulo
    TextoTitulo.TextColor3 = Cores.Lavanda
    TextoTitulo.TextScaled = true
    local LimiteTitulo = Instance.new("UITextSizeConstraint")
    LimiteTitulo.MinTextSize = 13
    LimiteTitulo.MaxTextSize = 20
    LimiteTitulo.Parent = TextoTitulo
    TextoTitulo.Font = Enum.Font.GothamBold
    TextoTitulo.TextXAlignment = Enum.TextXAlignment.Left
    TextoTitulo.Parent = Pagina

    local TextoDescricao = Instance.new("TextLabel")
    TextoDescricao.Size = UDim2.new(1, -20, 0, 45)
    TextoDescricao.Position = UDim2.fromOffset(10, 52)
    TextoDescricao.BackgroundTransparency = 1
    TextoDescricao.Text = Descricao
    TextoDescricao.TextColor3 = Cores.TextoSecundario
    TextoDescricao.TextScaled = true
    local LimiteDescricao = Instance.new("UITextSizeConstraint")
    LimiteDescricao.MinTextSize = 9
    LimiteDescricao.MaxTextSize = 12
    LimiteDescricao.Parent = TextoDescricao
    TextoDescricao.Font = Enum.Font.Gotham
    TextoDescricao.TextWrapped = true
    TextoDescricao.TextXAlignment = Enum.TextXAlignment.Left
    TextoDescricao.TextYAlignment = Enum.TextYAlignment.Top
    TextoDescricao.Parent = Pagina
end

CriarApresentacao(Paginas.Inicio, "Bem-vindo ao Shadow Garden", "Painel principal.")
CriarApresentacao(Paginas.Farm, "Farm de Material", "Selecione um material e inicie a coleta.")
CriarApresentacao(Paginas.Combate, "Combate", "Recursos de combate.")
CriarApresentacao(Paginas.Teleporte, "Teleporte", "Selecione seu destino.")
CriarApresentacao(Paginas.Inventario, "Inventário", "Organização do inventário.")
CriarApresentacao(Paginas.Missoes, "Missões", "Acompanhe suas missões.")

-- PAINEL DE ACOMPANHAMENTO DA MISSÃO ATUAL
local function CriarTextoMissao(Nome, Texto, PosicaoY, Cor)
    local Label = Instance.new("TextLabel")
    Label.Name = Nome
    Label.Size = UDim2.new(1, -24, 0, 28)
    Label.Position = UDim2.fromOffset(12, PosicaoY)
    Label.BackgroundColor3 = Cores.FundoSecundario
    Label.BackgroundTransparency = 0.15
    Label.BorderSizePixel = 0
    Label.Text = Texto
    Label.TextColor3 = Cor or Cores.Lavanda
    Label.TextSize = 13
    Label.Font = Enum.Font.GothamMedium
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.TextTruncate = Enum.TextTruncate.AtEnd
    Label.Parent = Paginas.Missoes
    local Canto = Instance.new("UICorner")
    Canto.CornerRadius = UDim.new(0, 7)
    Canto.Parent = Label
    return Label
end

local TextoStatusMissao = CriarTextoMissao("StatusMissao", "Status: Auto Missão desligado", 112, Cores.TextoSecundario)
local TextoAlvoMissao = CriarTextoMissao("AlvoMissao", "Alvo: --", 148)
local TextoNivelMissao = CriarTextoMissao("NivelMissao", "Seu nível: --", 184)
local TextoQuestAceita = CriarTextoMissao("QuestAceita", "Missão do jogo: aguardando", 220, Cores.TextoPrincipal)

local function AtualizarPainelMissoes(Status)
    TextoStatusMissao.Text = "Status: " .. tostring(Status.texto or "Aguardando")
    TextoAlvoMissao.Text = "Alvo: " .. tostring(Status.alvo or "Nenhum")
    TextoNivelMissao.Text = "Seu nível: " .. tostring(Status.nivel or "--")
    TextoQuestAceita.Text = "Missão do jogo: " .. tostring(Status.titulo or "Nenhuma")
end

Configuracoes.Criar(Paginas.Configuracoes, Cores, Janela)

-- SELETOR DE MATERIAIS
local SistemaMateriais = SeletorMateriais.Criar(
    Paginas.Farm,
    Cores,
    function(Material)
        print("Material selecionado:", Material)
    end
)

-- SELETOR DE ILHAS
local SistemaIlhas = SeletorIlhas.Criar(
    Paginas.Teleporte,
    Cores,
    function(Ilha) print("Ilha selecionada:", Ilha) end,
    function(Ativo) print("Interruptor de teleporte:", Ativo) end
)

-- NAVEGAÇÃO DE BOTÕES
local EmTransicao = false
local function TrocarCategoria(Nome)
    local PaginaNova = Paginas[Nome]
    if not PaginaNova then return end
    if Nome == NavegacaoSistema.PaginaAtual or EmTransicao then return end

    local PaginaAntiga = Paginas[NavegacaoSistema.PaginaAtual]
    EmTransicao = true

    if PaginaAntiga then
        Transicoes.Executar(PaginaAntiga, PaginaNova)
    else
        PaginaNova.Visible = true
    end
    NavegacaoSistema.PaginaAtual = Nome
    EmTransicao = false
end

local SistemaBotoes = CriadorBotoes.Criar(Menu.Lista, Cores, NavegacaoSistema.Categorias, TrocarCategoria)
NavegacaoSistema.TrocarPagina("Inicio")
SistemaBotoes.Selecionar("Inicio")

-- =========================================================
-- CONTROLES COMPACTOS DE FARM
-- =========================================================

AutoMaterial.Iniciar(SistemaMateriais, function(NomeMaterial)
    Farmador.Farmar(NomeMaterial)
end, function()
    if Farmador.Parar then Farmador.Parar() end
end)

local function CriarInterruptor(Pagina, Nome, PosicaoY, Callback)
    local Linha = Instance.new("Frame")
    Linha.Name = "Linha" .. Nome:gsub("%s+", "")
    Linha.Size = UDim2.new(0.31, 0, 0, 36)
    Linha.Position = UDim2.new(0.67, 0, 0, PosicaoY)
    Linha.BackgroundTransparency = 1
    Linha.Parent = Pagina

    local Texto = Instance.new("TextLabel")
    Texto.Size = UDim2.new(1, -48, 1, 0)
    Texto.BackgroundTransparency = 1
    Texto.Text = Nome
    Texto.TextColor3 = Cores.Lavanda
    Texto.TextSize = 11
    Texto.Font = Enum.Font.GothamMedium
    Texto.TextXAlignment = Enum.TextXAlignment.Left
    Texto.Parent = Linha

    local Trilha = Instance.new("TextButton")
    Trilha.Name = "Interruptor"
    Trilha.Size = UDim2.fromOffset(44, 24)
    Trilha.Position = UDim2.new(1, -44, 0.5, -12)
    Trilha.BackgroundColor3 = Color3.fromRGB(65, 60, 72)
    Trilha.Text = ""
    Trilha.AutoButtonColor = false
    Trilha.Parent = Linha
    Instance.new("UICorner", Trilha).CornerRadius = UDim.new(1, 0)

    local Pino = Instance.new("Frame")
    Pino.Name = "Pino"
    Pino.Size = UDim2.fromOffset(18, 18)
    Pino.Position = UDim2.fromOffset(3, 3)
    Pino.BackgroundColor3 = Color3.fromRGB(245, 240, 255)
    Pino.BorderSizePixel = 0
    Pino.Parent = Trilha
    Instance.new("UICorner", Pino).CornerRadius = UDim.new(1, 0)

    local Ativo = false
    local function AtualizarVisual()
        Trilha.BackgroundColor3 = Ativo and Cores.RoxoNeon or Color3.fromRGB(65, 60, 72)
        Pino.Position = Ativo and UDim2.new(1, -21, 0, 3) or UDim2.fromOffset(3, 3)
    end

    Trilha.Activated:Connect(function()
        if Ativo then
            Callback(false)
            Ativo = false
            AtualizarVisual()
            return
        end

        local Iniciado = Callback(true)
        if Iniciado ~= false then
            Ativo = true
            AtualizarVisual()
        end
    end)

    return {
        Definir = function(NovoEstado)
            Ativo = NovoEstado == true
            AtualizarVisual()
        end,
        EstaAtivo = function() return Ativo end
    }
end

local InterruptorMissoes = CriarInterruptor(Paginas.Missoes, "Auto Missão", 270, function(Ligar)
    if Ligar then
        local Ok, Resultado = pcall(function()
            return MissoesAuto.Iniciar(AtualizarPainelMissoes)
        end)
        if Ok and Resultado ~= false then
            SistemaNotificacoes.Enviar("Auto Missão ligado", "Sucesso")
            return true
        end
        SistemaNotificacoes.Enviar("Não foi possível iniciar as missões", "Erro")
        if not Ok then warn("[Missoes] " .. tostring(Resultado)) end
        return false
    end

    MissoesAuto.Parar()
    AtualizarPainelMissoes(MissoesAuto.ObterStatus())
    SistemaNotificacoes.Enviar("Auto Missão desligado", "Info")
end)

local InterruptorMaterial = CriarInterruptor(Paginas.Farm, "Material", 142, function(Ligar)
    if Ligar then
        AutoMaterial.Ativar()
        if AutoMaterial.EstaAtivo() then
            SistemaNotificacoes.Enviar("Auto Material ligado", "Sucesso")
            return true
        end
        SistemaNotificacoes.Enviar("Não foi possível iniciar o Auto Material", "Erro")
        return false
    end

    AutoMaterial.Desativar()
    if Farmador.Parar then Farmador.Parar() end
    SistemaNotificacoes.Enviar("Auto Material desligado", "Info")
end)

local InterruptorAutoFarm = CriarInterruptor(Paginas.Farm, "Auto Farm", 232, function(Ligar)
    if Ligar then
        local Ok, Resultado = pcall(AutoFarm.Iniciar)
        if Ok and Resultado ~= false then
            SistemaNotificacoes.Enviar("Auto Farm ligado", "Sucesso")
            return true
        end
        SistemaNotificacoes.Enviar("Adicione seu script em Scripts/Personalizados/AutoFarm.lua", "Info")
        if not Ok then warn("[AutoFarm] " .. tostring(Resultado)) end
        return false
    end

    pcall(AutoFarm.Parar)
    SistemaNotificacoes.Enviar("Auto Farm desligado", "Info")
end)

-- MINIMIZAR E ANIMAÇÃO
Minimizar.Criar(ScreenGui, Janela, Cores)
Entrada.Executar(Janela)

print("SHADOW GARDEN carregado com sucesso!")
