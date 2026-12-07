
-- THE EMINENCE
-- Sistema principal

local Players = game:GetService("Players")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- CONFIGURAÇÕES
local Cores = require(script.Parent.Config.Cores)

-- INTERFACE
local Painel = require(script.Parent.Interface.Painel)
local Sidebar = require(script.Parent.Interface.Sidebar)
local Dropdown = require(script.Parent.Interface.Dropdown)
local Minimizar = require(script.Parent.Interface.Minimizar)

-- SISTEMAS
local Navegacao = require(script.Parent.Sistemas.Navegacao)
local Configuracoes = require(script.Parent.Sistemas.Configuracoes)

-- ANIMAÇÕES
local Entrada = require(script.Parent.Animacoes.Entrada)
local Saida = require(script.Parent.Animacoes.Saida)
local Botoes = require(script.Parent.Animacoes.Botoes)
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

local PaginaFarm = NavegacaoSistema.Paginas.Farm
local PaginaConfiguracoes = NavegacaoSistema.Paginas.Configuracoes

-- CONFIGURAÇÕES
Configuracoes.Criar(PaginaConfiguracoes, Cores)

-- BOTÕES DE NAVEGAÇÃO
local function CriarBotao(Nome, Ordem)

    local Botao = Instance.new("TextButton")

    Botao.Name = "Botao_" .. Nome
    Botao.Size = UDim2.new(1, 0, 0, 38)
    Botao.BackgroundColor3 = Cores.FundoPainel
    Botao.BorderSizePixel = 0
    Botao.Text = Nome
    Botao.TextColor3 = Cores.TextoPrincipal
    Botao.TextSize = 13
    Botao.Font = Enum.Font.GothamSemibold
    Botao.LayoutOrder = Ordem
    Botao.Parent = Menu.Lista

    local Cantos = Instance.new("UICorner")
    Cantos.CornerRadius = UDim.new(0, 7)
    Cantos.Parent = Botao

    Botoes.Aplicar(Botao, Cores)

    Botao.MouseButton1Click:Connect(function()

        local PaginaAntiga = NavegacaoSistema.PaginaAtual
            and NavegacaoSistema.Paginas[NavegacaoSistema.PaginaAtual]

        local PaginaNova = NavegacaoSistema.Paginas[Nome]

        if PaginaNova then
            Transicoes.Executar(PaginaAntiga, PaginaNova)
            NavegacaoSistema.PaginaAtual = Nome
        end
    end)

    return Botao
end

CriarBotao("Farm", 1)
CriarBotao("Configuracoes", 2)

-- DROPDOWN DE EXEMPLO
Dropdown.Criar(
    PaginaFarm,
    Cores,
    "Selecionar categoria",
    {"Materiais", "Outros"},
    function(Escolha)
        print("Selecionado:", Escolha)
    end
)

-- MINIMIZAR
Minimizar.Criar(ScreenGui, Janela, Cores)

-- ANIMAÇÃO DE ENTRADA
Entrada.Executar(Janela)

print("THE EMINENCE carregado!")
