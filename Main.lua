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
local Farmador = require(script.Parent.Scripts.Automacao.Farmador)
local AutoMaterial = require(script.Parent.Scripts.Automacao.AutoMaterial)
local SeletorMateriais = require(script.Parent.Panels.Componentes.SeletorMateriais)
local SeletorIlhas = require(script.Parent.Panels.Componentes.SeletorIlhas)

-- SISTEMAS
local Navegacao = require(script.Parent.Sistemas.Navegacao)
local Configuracoes = require(script.Parent.Sistemas.Configuracoes)

-- ANIMAÇÕES
local Entrada = require(script.Parent.Animacoes.Entrada)
local Transicoes = require(script.Parent.Animacoes.Transicoes)

-- CRIAR PAINEL
local Interface = Painel.Criar(PlayerGui, Cores)
local Janela = Interface.Janela
local Conteudo = Interface.Conteudo
local ScreenGui = Interface.ScreenGui

-- SIDEBAR E NAVEGAÇÃO
local Menu = Sidebar.Criar(Janela, Cores)
local NavegacaoSistema = Navegacao.Criar(Conteudo, Cores)
local Paginas = NavegacaoSistema.Paginas

local function CriarApresentacao(Pagina, Titulo, Descricao)
    if not Pagina then
        warn("Página não encontrada:", Titulo)
        return
    end

    local TextoTitulo = Instance.new("TextLabel")
    TextoTitulo.Name = "TituloPagina"
    TextoTitulo.Size = UDim2.new(1, -20, 0, 35)
    TextoTitulo.Position = UDim2.fromOffset(10, 15)
    TextoTitulo.BackgroundTransparency = 1
    TextoTitulo.Text = Titulo
    TextoTitulo.TextColor3 = Cores.Lavanda
    TextoTitulo.TextSize = 20
    TextoTitulo.Font = Enum.Font.GothamBold
    TextoTitulo.TextXAlignment = Enum.TextXAlignment.Left
    TextoTitulo.Parent = Pagina

    local TextoDescricao = Instance.new("TextLabel")
    TextoDescricao.Name = "DescricaoPagina"
    TextoDescricao.Size = UDim2.new(1, -20, 0, 45)
    TextoDescricao.Position = UDim2.fromOffset(10, 52)
    TextoDescricao.BackgroundTransparency = 1
    TextoDescricao.Text = Descricao
    TextoDescricao.TextColor3 = Cores.TextoSecundario
    TextoDescricao.TextSize = 12
    TextoDescricao.Font = Enum.Font.Gotham
    TextoDescricao.TextWrapped = true
    TextoDescricao.TextXAlignment = Enum.TextXAlignment.Left
    TextoDescricao.TextYAlignment = Enum.TextYAlignment.Top
    TextoDescricao.Parent = Pagina
end

CriarApresentacao(Paginas.Inicio, "Bem-vindo ao SHADOW GARDEN", "Painel principal. Seu próximo passo começa aqui.")
CriarApresentacao(Paginas.Farm, "Farm", "Selecione materiais e controle o farm automático.")
CriarApresentacao(Paginas.Combate, "Combate", "Recursos relacionados ao combate.")
CriarApresentacao(Paginas.Teleporte, "Teleporte", "Selecione seu destino.")
CriarApresentacao(Paginas.Inventario, "Inventário", "Organização do inventário.")
CriarApresentacao(Paginas.Missoes, "Missões", "Acompanhe suas missões.")

-- CONFIGURAÇÕES
Configuracoes.Criar(Paginas.Configuracoes, Cores)

-- SELETOR DE MATERIAIS E FARM AUTOMÁTICO
local SistemaMateriais = SeletorMateriais.Criar(
    Paginas.Farm,
    Cores,
    function(Material)
        print("Material selecionado:", Material)
    end
)

AutoMaterial.Iniciar(SistemaMateriais, Farmador.Farmar, Farmador.Parar)

-- BOTÃO DE AUTO FARM
local BotaoAuto = Instance.new("TextButton")
BotaoAuto.Name = "BotaoLigarAuto"
BotaoAuto.Size = UDim2.fromOffset(260, 40)
BotaoAuto.Position = UDim2.fromOffset(10, 225)
BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
BotaoAuto.BorderSizePixel = 0
BotaoAuto.TextColor3 = Color3.new(1, 1, 1)
BotaoAuto.TextSize = 14
BotaoAuto.Font = Enum.Font.GothamBold
BotaoAuto.Text = "LIGAR AUTO FARM"
BotaoAuto.Parent = Paginas.Farm
Instance.new("UICorner", BotaoAuto).CornerRadius = UDim.new(0, 7)

BotaoAuto.Activated:Connect(function()
    AutoMaterial.Alternar()

    if AutoMaterial.EstaAtivo() then
        BotaoAuto.Text = "DESLIGAR AUTO FARM"
        BotaoAuto.BackgroundColor3 = Color3.fromRGB(190, 55, 65)
    else
        BotaoAuto.Text = "LIGAR AUTO FARM"
        BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
    end
end)

-- SELETOR DE ILHAS
SeletorIlhas.Criar(
    Paginas.Teleporte,
    Cores,
    function(Ilha)
        print("Ilha selecionada:", Ilha)
    end,
    function(Ativo)
        print("Interruptor de teleporte:", Ativo)
    end
)

-- TROCA DE CATEGORIAS
local EmTransicao = false

local function TrocarCategoria(Nome)
    local PaginaNova = Paginas[Nome]

    if not PaginaNova then
        warn("Página não encontrada:", Nome)
        return
    end

    if Nome == NavegacaoSistema.PaginaAtual or EmTransicao then
        return
    end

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

-- BOTÕES DA SIDEBAR
local SistemaBotoes = CriadorBotoes.Criar(
    Menu.Lista,
    Cores,
    NavegacaoSistema.Categorias,
    TrocarCategoria
)

NavegacaoSistema.TrocarPagina("Inicio")
SistemaBotoes.Selecionar("Inicio")

-- MINIMIZAR
Minimizar.Criar(ScreenGui, Janela, Cores)

-- ANIMAÇÃO INICIAL
Entrada.Executar(Janela)

print("SHADOW GARDEN carregado com sucesso!")
