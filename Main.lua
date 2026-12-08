
local Players = game:GetService("Players")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- CONFIGURAÇÕES
local Cores = require(script.Parent.Config.Cores)

-- INTERFACE
local Painel = require(script.Parent.Interface.Painel)
local Sidebar = require(script.Parent.Interface.Sidebar)
local CriadorBotoes = require(script.Parent.Interface.Botoes)
local Minimizar = require(script.Parent.Interface.Minimizar)
local SeletorMateriais = require(script.Parent.Interface.SeletorMateriais)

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

-- CRIAR SIDEBAR
local Menu = Sidebar.Criar(Janela, Cores)

-- CRIAR NAVEGAÇÃO
local NavegacaoSistema = Navegacao.Criar(Conteudo, Cores)

-- PÁGINAS
local Paginas = NavegacaoSistema.Paginas

-- CRIAR APRESENTAÇÃO DAS PÁGINAS
local function CriarApresentacao(Pagina, Titulo, Descricao)

    local TextoTitulo = Instance.new("TextLabel")
    TextoTitulo.Name = "TituloPagina"
    TextoTitulo.Size = UDim2.new(1, -20, 0, 35)
    TextoTitulo.Position = UDim2.new(0, 10, 0, 15)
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
    TextoDescricao.Position = UDim2.new(0, 10, 0, 52)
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

-- INÍCIO
CriarApresentacao(
    Paginas.Inicio,
    "Bem-vindo ao The Eminence",
    "Painel principal. Seu próximo passo começa aqui."
)

-- FARM
CriarApresentacao(
    Paginas.Farm,
    "Farm",
    "Selecione o material que deseja utilizar."
)

-- COMBATE
CriarApresentacao(
    Paginas.Combate,
    "Combate",
    "Em breve: recursos relacionados ao combate."
)

-- TELEPORTE
CriarApresentacao(
    Paginas.Teleporte,
    "Teleporte",
    "Em breve: opções de localização e teleporte."
)

-- INVENTÁRIO
CriarApresentacao(
    Paginas.Inventario,
    "Inventário",
    "Em breve: recursos para organizar seu inventário."
)

-- MISSÕES
CriarApresentacao(
    Paginas.Missoes,
    "Missões",
    "Em breve: ferramentas para acompanhar missões."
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

-- BOTÕES DA SIDEBAR
local SistemaBotoes = CriadorBotoes.Criar(
    Menu.Lista,
    Cores,
    NavegacaoSistema.Categorias,

    function(Nome)

        local PaginaAntiga =
            Paginas[NavegacaoSistema.PaginaAtual]

        local PaginaNova = Paginas[Nome]

        if not PaginaNova then
            return
        end

        if Nome == NavegacaoSistema.PaginaAtual then
            return
        end

        Transicoes.Executar(PaginaAntiga, PaginaNova)

        NavegacaoSistema.PaginaAtual = Nome

    end
)

SistemaBotoes.Selecionar("Inicio")

-- MINIMIZAR
Minimizar.Criar(ScreenGui, Janela, Cores)

-- ANIMAÇÃO INICIAL
Entrada.Executar(Janela)

print("THE EMINENCE carregado com sucesso!")
