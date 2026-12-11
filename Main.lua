-- SHADOW GARDEN
-- Ponto de entrada da interface modular.

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
if not Player then
    error("SHADOW GARDEN precisa ser iniciado por um LocalScript.")
end

local PlayerGui = Player:WaitForChild("PlayerGui")

local Cores = require("Config/Cores")
local Painel = require("Panels/Estrutura/Painel")
local Sidebar = require("Panels/Estrutura/Sidebar")
local CriadorBotoes = require("Panels/Componentes/Botoes")
local Minimizar = require("Panels/Estrutura/Minimizar")
local SeletorMateriais = require("Panels/Componentes/SeletorMateriais")
local SeletorIlhas = require("Panels/Componentes/SeletorIlhas")

local Farmador = require("Scripts/Automacao/Farmador")
local AutoMaterial = require("Scripts/Automacao/AutoMaterial")
local AutoFarm = require("Scripts/Personalizados/AutoFarm")
local MissoesAuto = require("Scripts/Automacao/Missoes")

local Navegacao = require("Sistemas/Navegacao")
local Configuracoes = require("Sistemas/Configuracoes")
local Notificacoes = require("Sistemas/Notificacoes")
local Entrada = require("Animacoes/Entrada")
local Transicoes = require("Animacoes/Transicoes")

local Interface = Painel.Criar(PlayerGui, Cores)
local Janela = Interface.Janela
local Conteudo = Interface.Conteudo
local ScreenGui = Interface.ScreenGui
local SistemaNotificacoes = Notificacoes.Criar(ScreenGui, Cores)

local Menu = Sidebar.Criar(Janela, Cores)
local NavegacaoSistema = Navegacao.Criar(Conteudo, Cores)
local Paginas = NavegacaoSistema.Paginas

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
CriarApresentacao(Paginas.Farm, "Farm", "Controles compactos de coleta e farm de nível.")
CriarApresentacao(Paginas.Combate, "Combate", "Recursos de combate.")
CriarApresentacao(Paginas.Teleporte, "Teleporte", "Selecione seu destino.")
CriarApresentacao(Paginas.Inventario, "Inventário", "Organização do inventário.")
CriarApresentacao(Paginas.Missoes, "Missões", "Missão atualmente aceita no jogo.")

Configuracoes.Criar(Paginas.Configuracoes, Cores, Janela)

local TextoMissaoAtual = Instance.new("TextLabel")
TextoMissaoAtual.Name = "MissaoAtual"
TextoMissaoAtual.Size = UDim2.new(1, -24, 0, 48)
TextoMissaoAtual.Position = UDim2.fromOffset(12, 112)
TextoMissaoAtual.BackgroundColor3 = Cores.FundoSecundario
TextoMissaoAtual.BackgroundTransparency = 0.12
TextoMissaoAtual.BorderSizePixel = 0
TextoMissaoAtual.Text = "Nenhuma missão ativa"
TextoMissaoAtual.TextColor3 = Cores.TextoSecundario
TextoMissaoAtual.TextSize = 13
TextoMissaoAtual.Font = Enum.Font.GothamMedium
TextoMissaoAtual.TextWrapped = true
TextoMissaoAtual.TextXAlignment = Enum.TextXAlignment.Left
TextoMissaoAtual.Parent = Paginas.Missoes
Instance.new("UICorner", TextoMissaoAtual).CornerRadius = UDim.new(0, 7)

local function AtualizarMissaoAtual()
    local ativa, tituloJogo = MissoesAuto.LerMissaoDoJogo()
    if not ativa then
        TextoMissaoAtual.Text = "Nenhuma missão ativa"
        TextoMissaoAtual.TextColor3 = Cores.TextoSecundario
        return
    end

    local dados = MissoesAuto.ObterMissaoCorreta()
    local nome = dados and (dados.missao .. " / " .. dados.mob) or tituloJogo
    TextoMissaoAtual.Text = "Missão atual: " .. tostring(nome)
    TextoMissaoAtual.TextColor3 = Cores.Lavanda
end

local SistemaMateriais = SeletorMateriais.Criar(
    Paginas.Farm,
    Cores,
    function(Material)
        print("Material selecionado:", Material)
    end
)

local SistemaIlhas = SeletorIlhas.Criar(
    Paginas.Teleporte,
    Cores,
    function(Ilha) print("Ilha selecionada:", Ilha) end,
    function(Ativo) print("Interruptor de teleporte:", Ativo) end
)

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

local function CriarInterruptor(Pagina, Nome, Posicao, Largura, Callback)
    local Linha = Instance.new("Frame")
    Linha.Name = "Linha" .. Nome:gsub("%s+", "")
    Linha.Size = UDim2.new(Largura, 0, 0, 48)
    Linha.Position = Posicao
    Linha.BackgroundColor3 = Cores.FundoSecundario
    Linha.BackgroundTransparency = 0.12
    Linha.BorderSizePixel = 0
    Linha.Parent = Pagina
    Instance.new("UICorner", Linha).CornerRadius = UDim.new(0, 7)
    local Borda = Instance.new("UIStroke", Linha)
    Borda.Color = Cores.Borda
    Borda.Thickness = 1

    local Texto = Instance.new("TextLabel")
    Texto.Size = UDim2.new(1, -54, 1, 0)
    Texto.Position = UDim2.fromOffset(10, 0)
    Texto.BackgroundTransparency = 1
    Texto.Text = Nome .. "  •  Desligado"
    Texto.TextColor3 = Cores.Lavanda
    Texto.TextSize = 11
    Texto.Font = Enum.Font.GothamMedium
    Texto.TextXAlignment = Enum.TextXAlignment.Left
    Texto.Parent = Linha

    local Trilha = Instance.new("TextButton")
    Trilha.Name = "Interruptor"
    Trilha.Size = UDim2.fromOffset(38, 22)
    Trilha.Position = UDim2.new(1, -46, 0.5, -11)
    Trilha.BackgroundColor3 = Color3.fromRGB(65, 60, 72)
    Trilha.Text = ""
    Trilha.AutoButtonColor = false
    Trilha.Parent = Linha
    Instance.new("UICorner", Trilha).CornerRadius = UDim.new(1, 0)

    local Pino = Instance.new("Frame")
    Pino.Size = UDim2.fromOffset(16, 16)
    Pino.Position = UDim2.fromOffset(3, 3)
    Pino.BackgroundColor3 = Color3.fromRGB(245, 240, 255)
    Pino.BorderSizePixel = 0
    Pino.Parent = Trilha
    Instance.new("UICorner", Pino).CornerRadius = UDim.new(1, 0)

    local Ativo = false
    local function AtualizarVisual()
        Trilha.BackgroundColor3 = Ativo and Cores.RoxoNeon or Color3.fromRGB(65, 60, 72)
        Pino.Position = Ativo and UDim2.new(1, -19, 0, 3) or UDim2.fromOffset(3, 3)
        Texto.Text = Nome .. (Ativo and "  •  Ligado" or "  •  Desligado")
    end

    Trilha.Activated:Connect(function()
        if Ativo then
            Callback(false)
            Ativo = false
            AtualizarVisual()
            return
        end
        local iniciou = Callback(true)
        if iniciou ~= false then
            Ativo = true
            AtualizarVisual()
        end
    end)

    return {
        Definir = function(valor)
            Ativo = valor == true
            AtualizarVisual()
        end,
        EstaAtivo = function() return Ativo end
    }
end

AutoMaterial.Iniciar(SistemaMateriais, function(NomeMaterial)
    Farmador.Farmar(NomeMaterial)
end, function()
    if Farmador.Parar then Farmador.Parar() end
end)

local InterruptorMaterial = CriarInterruptor(
    Paginas.Farm,
    "Materiais",
    UDim2.new(0, 10, 0, 112),
    0.39,
    function(Ligar)
        if Ligar then
            AutoMaterial.Ativar()
            if AutoMaterial.EstaAtivo() then
                SistemaNotificacoes.Enviar("Auto Material ligado", "Sucesso")
                return true
            end
            return false
        end
        AutoMaterial.Desativar()
        if Farmador.Parar then Farmador.Parar() end
    end
)

SistemaMateriais.Painel.Size = UDim2.new(0.57, -12, 0, 48)
SistemaMateriais.Painel.Position = UDim2.new(0.43, 2, 0, 112)
SistemaMateriais.Titulo.Visible = false
SistemaMateriais.Botao.Size = UDim2.new(1, -12, 0, 34)
SistemaMateriais.Botao.Position = UDim2.fromOffset(6, 7)
SistemaMateriais.Lista.Position = UDim2.new(0, 6, 0, 44)
SistemaMateriais.Lista.Size = UDim2.new(1, -12, 0, 130)

local InterruptorAutoFarm = CriarInterruptor(
    Paginas.Farm,
    "Farm de Level",
    UDim2.new(0, 10, 0, 170),
    0.96,
    function(Ligar)
        if Ligar then
            local okMissao, resultadoMissao = pcall(function()
                return MissoesAuto.Iniciar(AtualizarMissaoAtual)
            end)
            if not okMissao or resultadoMissao == false then
                if not okMissao then warn("[Missoes] " .. tostring(resultadoMissao)) end
                return false
            end

            local okFarm, resultadoFarm = pcall(AutoFarm.Iniciar)
            if not okFarm or resultadoFarm == false then
                MissoesAuto.Parar()
                if not okFarm then warn("[AutoFarm] " .. tostring(resultadoFarm)) end
                SistemaNotificacoes.Enviar("Não foi possível iniciar o Farm de Level", "Erro")
                return false
            end
            SistemaNotificacoes.Enviar("Farm de Level ligado", "Sucesso")
            return true
        end

        AutoFarm.Parar()
        MissoesAuto.Parar()
        AtualizarMissaoAtual()
        SistemaNotificacoes.Enviar("Farm de Level desligado", "Info")
    end
)

task.spawn(function()
    while ScreenGui.Parent do
        pcall(AtualizarMissaoAtual)
        task.wait(0.5)
    end
end)

Minimizar.Criar(ScreenGui, Janela, Cores)
Entrada.Executar(Janela)
print("SHADOW GARDEN carregado com sucesso!")
