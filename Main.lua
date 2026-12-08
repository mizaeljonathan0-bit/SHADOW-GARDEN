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
CriarApresentacao(Paginas.AutoFarm, "Auto Farm", "Espaço reservado para seu script de farm automático.")
CriarApresentacao(Paginas.Farm, "Farm de Material", "Selecione um material e inicie a coleta.")
CriarApresentacao(Paginas.Combate, "Combate", "Recursos de combate.")
CriarApresentacao(Paginas.Teleporte, "Teleporte", "Selecione seu destino.")
CriarApresentacao(Paginas.Inventario, "Inventário", "Organização do inventário.")
CriarApresentacao(Paginas.Missoes, "Missões", "Acompanhe suas missões.")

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
-- ⭐ FIAÇÃO DO AUTO MATERIAL E BOTÕES DA TELA
-- =========================================================

AutoMaterial.Iniciar(SistemaMateriais, function(NomeMaterial)
    Farmador.Farmar(NomeMaterial)
end)

-- Função para parar tudo (chamada pelo botão X)
local function PararTudo()
    AutoMaterial.Desativar()
    if Farmador.Parar then Farmador.Parar() end
    print("Auto Farm Parado.")
    SistemaNotificacoes.Enviar("Auto Farm Desligado", "Info")
end

-- Botão de Ligar Auto
local BotaoAuto = Instance.new("TextButton")
BotaoAuto.Size = UDim2.new(0.30, -8, 0, 42)
BotaoAuto.Position = UDim2.new(0.67, 0, 0, 145) -- Ao lado do seletor de materiais
BotaoAuto.TextScaled = true
local LimiteBotaoAuto = Instance.new("UITextSizeConstraint")
LimiteBotaoAuto.MinTextSize = 10
LimiteBotaoAuto.MaxTextSize = 14
LimiteBotaoAuto.Parent = BotaoAuto
BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
BotaoAuto.TextColor3 = Color3.new(1, 1, 1)
BotaoAuto.TextSize = 14
BotaoAuto.Font = Enum.Font.GothamBold
BotaoAuto.Text = "INICIAR MATERIAL"
BotaoAuto.Parent = Paginas.Farm
Instance.new("UICorner", BotaoAuto).CornerRadius = UDim.new(0, 6)

-- Botão X de Emergência
local BotaoX = Instance.new("TextButton")
BotaoX.Size = UDim2.new(0.30, -8, 0, 32)
BotaoX.Position = UDim2.new(0.67, 0, 0, 195)
BotaoX.TextScaled = true
local LimiteBotaoX = Instance.new("UITextSizeConstraint")
LimiteBotaoX.MinTextSize = 11
LimiteBotaoX.MaxTextSize = 16
LimiteBotaoX.Parent = BotaoX
BotaoX.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
BotaoX.TextColor3 = Color3.new(1, 1, 1)
BotaoX.TextSize = 16
BotaoX.Font = Enum.Font.GothamBold
BotaoX.Text = "X"
BotaoX.Parent = Paginas.Farm
Instance.new("UICorner", BotaoX).CornerRadius = UDim.new(0, 6)

-- Ações dos botões
BotaoAuto.Activated:Connect(function()
    AutoMaterial.Alternar()
    if AutoMaterial.EstaAtivo() then
        BotaoAuto.Text = "PARAR MATERIAL"
        BotaoAuto.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        SistemaNotificacoes.Enviar("Auto Farm Ligado", "Sucesso")
    else
        BotaoAuto.Text = "INICIAR MATERIAL"
        BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
        if Farmador.Parar then Farmador.Parar() end
        SistemaNotificacoes.Enviar("Auto Farm Desligado", "Info")
    end
end)

BotaoX.Activated:Connect(function()
    PararTudo()
    BotaoAuto.Text = "INICIAR MATERIAL"
    BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
end)

-- AUTO FARM GERAL: botão e página preparados para receber seu script.
local BotaoAutoFarm = Instance.new("TextButton")
BotaoAutoFarm.Name = "BotaoAutoFarmReservado"
BotaoAutoFarm.Size = UDim2.new(0.72, 0, 0, 42)
BotaoAutoFarm.Position = UDim2.new(0.14, 0, 0, 112)
BotaoAutoFarm.BackgroundColor3 = Cores.RoxoNeon
BotaoAutoFarm.TextColor3 = Color3.new(1, 1, 1)
BotaoAutoFarm.Text = "AUTO FARM — ADICIONAR SCRIPT"
BotaoAutoFarm.TextScaled = true
BotaoAutoFarm.Font = Enum.Font.GothamBold
BotaoAutoFarm.Parent = Paginas.AutoFarm
Instance.new("UICorner", BotaoAutoFarm).CornerRadius = UDim.new(0, 7)
local LimiteAutoFarm = Instance.new("UITextSizeConstraint")
LimiteAutoFarm.MinTextSize = 9
LimiteAutoFarm.MaxTextSize = 13
LimiteAutoFarm.Parent = BotaoAutoFarm
BotaoAutoFarm.Activated:Connect(function()
    SistemaNotificacoes.Enviar("Auto Farm ainda sem script. Adicione seu código em Scripts/Personalizados/AutoFarm.lua", "Info")
end)

-- MINIMIZAR E ANIMAÇÃO
Minimizar.Criar(ScreenGui, Janela, Cores)
Entrada.Executar(Janela)

print("SHADOW GARDEN carregado com sucesso!")
