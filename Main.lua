-- THE EMINENCE
-- Arquivo principal

local Players = game:GetService("Players")

local Player = Players.LocalPlayer
if not Player then
    error("THE EMINENCE precisa ser iniciado por um LocalScript.")
end

local PlayerGui = Player:WaitForChild("PlayerGui")

-- CONFIGURAÇÕES
local Cores = require(script.Parent.Config.Cores)

-- INTERFACE
local Painel = require(script.Parent.Interface.Painel)
local Sidebar = require(script.Parent.Interface.Sidebar)
local CriadorBotoes = require(script.Parent.Interface.Botoes)
local Minimizar = require(script.Parent.Interface.Minimizar)
local Farmador     = require(script.Parent.Interface.Farmador)
local AutoMaterial = require(script.Parent.Interface.AutoMaterial)

-- COMPONENTES
local SeletorMateriais = require(script.Parent.Interface.SeletorMateriais)
local ControlesFarm = require(script.Parent.Interface.ControlesFarm)
local SeletorIlhas = require(script.Parent.Interface.SeletorIlhas)

-- ⭐ NOVOS MÓDULOS DE AUTO MATERIAL
local Farmador     = require(script.Parent.Interface.Farmador)
local AutoMaterial = require(script.Parent.Interface.AutoMaterial)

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

-- SIDEBAR
local Menu = Sidebar.Criar(Janela, Cores)

-- NAVEGAÇÃO
local NavegacaoSistema = Navegacao.Criar(Conteudo, Cores)
local Paginas = NavegacaoSistema.Paginas

-- APRESENTAÇÃO DAS PÁGINAS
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

-- PÁGINAS
CriarApresentacao(
    Paginas.Inicio,
    "Bem-vindo ao The Eminence",
    "Painel principal. Seu próximo passo começa aqui."
)

CriarApresentacao(
    Paginas.Farm,
    "Farm",
    "Materiais e experiência."
)

CriarApresentacao(
    Paginas.Combate,
    "Combate",
    "Recursos relacionados ao combate."
)

CriarApresentacao(
    Paginas.Teleporte,
    "Teleporte",
    "Selecione seu destino."
)

CriarApresentacao(
    Paginas.Inventario,
    "Inventário",
    "Organização do inventário."
)

CriarApresentacao(
    Paginas.Missoes,
    "Missões",
    "Acompanhe suas missões."
)

-- CONFIGURAÇÕES
Configuracoes.Criar(Paginas.Configuracoes, Cores)

-- SELETOR DE MATERIAIS
local SistemaMateriais = SeletorMateriais.Criar(
    Paginas.Farm,
    Cores,
    function(Material)
        print("Material selecionado:", Material)
    end
)

-- INTERRUPTORES VISUAIS
local SistemaControlesFarm = ControlesFarm.Criar(
    Paginas.Farm,
    Cores
)

-- SELETOR DE ILHAS
local SistemaIlhas = SeletorIlhas.Criar(
    Paginas.Teleporte,
    Cores,

    function(Ilha)
        print("Ilha selecionada:", Ilha)
    end,

    function(Ativo)
        print("Interruptor de teleporte:", Ativo)
    end
)

-- NAVEGAÇÃO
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

-- PÁGINA INICIAL
NavegacaoSistema.TrocarPagina("Inicio")
SistemaBotoes.Selecionar("Inicio")

-- MINIMIZAR
local SistemaMinimizar = Minimizar.Criar(
    ScreenGui,
    Janela,
    Cores
)

-- ⭐ AUTO MATERIAL + FARMADOR (FIAÇÃO)
AutoMaterial.Iniciar(SistemaMateriais, function(NomeMaterial)
    Farmador.Farmar(NomeMaterial)
end)

AutoMaterial.Configurar({ IntervaloAcao = 1.5 })

local UIS = game:GetService("UserInputService")
UIS.InputBegan:Connect(function(Inp, Proc)
    if Proc then return end
    if Inp.KeyCode == Enum.KeyCode.M then
        AutoMaterial.Alternar()
    end
    if Inp.KeyCode == Enum.KeyCode.P then
        AutoMaterial.Desativar()
        Farmador.Parar()
    end
end)

-- ⭐ AUTO MATERIAL + FARMADOR (FIAÇÃO)
AutoMaterial.Iniciar(SistemaMateriais, function(NomeMaterial)
    Farmador.Farmar(NomeMaterial)
end)

AutoMaterial.Configurar({ IntervaloAcao = 1.5 })

local UIS = game:GetService("UserInputService")
UIS.InputBegan:Connect(function(Inp, Proc)
    if Proc then return end
    if Inp.KeyCode == Enum.KeyCode.M then
        AutoMaterial.Alternar()
    end
    if Inp.KeyCode == Enum.KeyCode.P then
        AutoMaterial.Desativar()
        Farmador.Parar()
    end
end)

-- ANIMAÇÃO INICIAL
Entrada.Executar(Janela)

print("THE EMINENCE carregado com sucesso!")
