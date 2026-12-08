
return (function(oldRequire, ...)
  local _vararg = { ... }
  local _modules = {}

  local require = function(path)
    if _modules[path] == nil then
      local fallback
      pcall(function()
        fallback = oldRequire(path)
      end)
      if typeof(fallback) ~= 'nil' then
        return fallback
      end
      error('[bundler] module not found: ' .. path)
    end

    local mod = _modules[path]
    if mod.cached then
      return mod.value
    end

    mod.value = mod.load()
    mod.cached = true
    return mod.value
  end

  _modules['Animacoes/Botoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Botoes = {}
        
        local TweenService = game:GetService("TweenService")
        
        function Botoes.Aplicar(Botao, Cores)
        
            local Original = Botao.BackgroundColor3
        
            local Entrar = TweenService:Create(
                Botao,
                TweenInfo.new(0.18),
                {
                    BackgroundColor3 = Cores.RoxoEscuro
                }
            )
        
            local Sair = TweenService:Create(
                Botao,
                TweenInfo.new(0.18),
                {
                    BackgroundColor3 = Original
                }
            )
        
            Botao.MouseEnter:Connect(function()
                Entrar:Play()
            end)
        
            Botao.MouseLeave:Connect(function()
                Sair:Play()
            end)
        
            Botao.MouseButton1Down:Connect(function()
                Botao.Size = UDim2.new(
                    Botao.Size.X.Scale,
                    Botao.Size.X.Offset - 2,
                    Botao.Size.Y.Scale,
                    Botao.Size.Y.Offset - 2
                )
            end)
        
            Botao.MouseButton1Up:Connect(function()
                Botao.Size = UDim2.new(
                    Botao.Size.X.Scale,
                    Botao.Size.X.Offset + 2,
                    Botao.Size.Y.Scale,
                    Botao.Size.Y.Offset + 2
                )
            end)
        end
        
        return Botoes

      end)(unpack(_vararg))
    end,
  }

  _modules['Animacoes/Entrada.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Entrada = {}
        
        local TweenService = game:GetService("TweenService")
        
        function Entrada.Executar(Janela)
        
            Janela.Visible = true
        
            local TamanhoOriginal = Janela.Size
            local PosicaoOriginal = Janela.Position
        
            Janela.Size = UDim2.new(
                TamanhoOriginal.X.Scale,
                TamanhoOriginal.X.Offset - 40,
                TamanhoOriginal.Y.Scale,
                TamanhoOriginal.Y.Offset - 40
            )
        
            Janela.Position = UDim2.new(
                PosicaoOriginal.X.Scale,
                PosicaoOriginal.X.Offset + 20,
                PosicaoOriginal.Y.Scale,
                PosicaoOriginal.Y.Offset + 20
            )
        
            Janela.BackgroundTransparency = 1
        
            local Animacao = TweenService:Create(
                Janela,
                TweenInfo.new(
                    0.45,
                    Enum.EasingStyle.Quint,
                    Enum.EasingDirection.Out
                ),
                {
                    Size = TamanhoOriginal,
                    Position = PosicaoOriginal,
                    BackgroundTransparency = 0
                }
            )
        
            Animacao:Play()
        
            return Animacao
        end
        
        return Entrada

      end)(unpack(_vararg))
    end,
  }

  _modules['Animacoes/Saida.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Saida = {}
        
        local TweenService = game:GetService("TweenService")
        
        function Saida.Executar(Janela)
        
            local TamanhoOriginal = Janela.Size
        
            local Animacao = TweenService:Create(
                Janela,
                TweenInfo.new(
                    0.35,
                    Enum.EasingStyle.Quint,
                    Enum.EasingDirection.In
                ),
                {
                    Size = UDim2.new(
                        TamanhoOriginal.X.Scale,
                        TamanhoOriginal.X.Offset - 30,
                        TamanhoOriginal.Y.Scale,
                        TamanhoOriginal.Y.Offset - 30
                    ),
                    BackgroundTransparency = 1
                }
            )
        
            Animacao:Play()
        
            Animacao.Completed:Connect(function()
                Janela.Visible = false
                Janela.Size = TamanhoOriginal
                Janela.BackgroundTransparency = 0
            end)
        
            return Animacao
        end
        
        return Saida

      end)(unpack(_vararg))
    end,
  }

  _modules['Animacoes/Transicoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Transicoes = {}
        
        local TweenService = game:GetService("TweenService")
        
        local Duracao = 0.22
        local EmTransicao = false
        
        function Transicoes.Executar(PaginaAntiga, PaginaNova)
        
            if EmTransicao then
                return
            end
        
            if not PaginaNova or PaginaAntiga == PaginaNova then
                return
            end
        
            EmTransicao = true
        
            local Info = TweenInfo.new(
                Duracao,
                Enum.EasingStyle.Quint,
                Enum.EasingDirection.Out
            )
        
            -- SAÍDA DA PÁGINA ATUAL
        
            if PaginaAntiga then
        
                local PosicaoOriginal = PaginaAntiga.Position
        
                local Saida = TweenService:Create(
                    PaginaAntiga,
                    Info,
                    {
                        Position = PosicaoOriginal + UDim2.fromOffset(-18, 0)
                    }
                )
        
                Saida:Play()
                Saida.Completed:Wait()
        
                PaginaAntiga.Visible = false
                PaginaAntiga.Position = PosicaoOriginal
            end
        
            -- ENTRADA DA NOVA PÁGINA
        
            local PosicaoOriginal = PaginaNova.Position
        
            PaginaNova.Position = PosicaoOriginal + UDim2.fromOffset(18, 0)
            PaginaNova.Visible = true
        
            local Entrada = TweenService:Create(
                PaginaNova,
                Info,
                {
                    Position = PosicaoOriginal
                }
            )
        
            Entrada:Play()
            Entrada.Completed:Wait()
        
            EmTransicao = false
        end
        
        return Transicoes

      end)(unpack(_vararg))
    end,
  }

  _modules['Config/Cores.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Cores = {
        
            -- Fundos
            FundoPrincipal = Color3.fromRGB(9, 9, 11),
            FundoSecundario = Color3.fromRGB(15, 15, 20),
            FundoPainel = Color3.fromRGB(18, 18, 25),
        
            -- Roxos
            RoxoNeon = Color3.fromRGB(168, 85, 247),
            RoxoEscuro = Color3.fromRGB(107, 33, 168),
            Lavanda = Color3.fromRGB(233, 213, 255),
        
            -- Textos
            TextoPrincipal = Color3.fromRGB(255, 255, 255),
            TextoSecundario = Color3.fromRGB(170, 170, 180),
        
            -- Bordas e destaques
            Borda = Color3.fromRGB(90, 35, 130),
            Destaque = Color3.fromRGB(190, 100, 255),
        
        }
        
        return Cores

      end)(unpack(_vararg))
    end,
  }

  _modules['Main.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        -- SHADOW GARDEN
        -- Ponto de entrada da interface modular.

        local Players = game:GetService("Players")
        local Player = Players.LocalPlayer
        if not Player then
            error("SHADOW GARDEN precisa ser iniciado por um LocalScript.")
        end

        local PlayerGui = Player:WaitForChild("PlayerGui")

        -- CONFIGURAÇÕES
        local Cores = require("Config/Cores")

        -- INTERFACE
        local Painel = require("Panels/Estrutura/Painel")
        local Sidebar = require("Panels/Estrutura/Sidebar")
        local CriadorBotoes = require("Panels/Componentes/Botoes")
        local Minimizar = require("Panels/Estrutura/Minimizar")
        local SeletorMateriais = require("Panels/Componentes/SeletorMateriais")
        local SeletorIlhas = require("Panels/Componentes/SeletorIlhas")

        -- AUTOMAÇÃO
        local Farmador = require("Scripts/Automacao/Farmador")
        local AutoMaterial = require("Scripts/Automacao/AutoMaterial")
        local AutoFarm = require("Scripts/Personalizados/AutoFarm")

        -- SISTEMAS
        local Navegacao = require("Sistemas/Navegacao")
        local Configuracoes = require("Sistemas/Configuracoes")
        local Notificacoes = require("Sistemas/Notificacoes")

        -- ANIMAÇÕES
        local Entrada = require("Animacoes/Entrada")
        local Transicoes = require("Animacoes/Transicoes")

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

      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Componentes/Botoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Botoes = {}

        function Botoes.Criar(Lista, Cores, Categorias, Callback)
            local Sistema = {Botoes = {}, Selecionado = nil}
            local CorNormal = Color3.fromRGB(23, 18, 31)
            local CorSelecionada = Color3.fromRGB(91, 33, 182)

            -- Organiza os botões em coluna para que não fiquem sobrepostos.
            local Layout = Instance.new("UIListLayout")
            Layout.Name = "LayoutCategorias"
            Layout.FillDirection = Enum.FillDirection.Vertical
            Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            Layout.Padding = UDim.new(0, 4)
            Layout.Parent = Lista

            for Ordem, Nome in ipairs(Categorias) do
                local Botao = Instance.new("TextButton")
                Botao.Name = Nome .. "Button"
                Botao.Size = UDim2.new(1, 0, 0, 29)
                Botao.BackgroundColor3 = CorNormal
                Botao.BorderSizePixel = 0
                Botao.Text = Nome
                Botao.TextColor3 = Cores.Lavanda
                Botao.TextScaled = true
                Botao.Font = Enum.Font.GothamMedium
                Botao.LayoutOrder = Ordem
                Botao.AutoButtonColor = false
                Botao.Parent = Lista

                local Limite = Instance.new("UITextSizeConstraint")
                Limite.MinTextSize = 9
                Limite.MaxTextSize = 13
                Limite.Parent = Botao

                Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                local function AtualizarAltura()
                    local escala = math.clamp(Lista.AbsoluteSize.X / 143, 0.68, 1.0)
                    Botao.Size = UDim2.new(1, 0, 0, math.floor(29 * escala))
                end
                Lista:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarAltura)
                AtualizarAltura()

                Botao.MouseEnter:Connect(function()
                    if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = Color3.fromRGB(40, 28, 55) end
                end)
                Botao.MouseLeave:Connect(function()
                    if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = CorNormal end
                end)
                Botao.Activated:Connect(function()
                    Sistema.Selecionar(Nome)
                    if Callback then Callback(Nome) end
                end)
                Sistema.Botoes[Nome] = Botao
            end

            function Sistema.Selecionar(Nome)
                if not Sistema.Botoes[Nome] then return end
                Sistema.Selecionado = Nome
                for NomeBotao, Botao in pairs(Sistema.Botoes) do
                    Botao.BackgroundColor3 = NomeBotao == Nome and CorSelecionada or CorNormal
                end
            end
            return Sistema
        end

        return Botoes

      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Componentes/ControlesFarm.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)

        local ControlesFarm = {}

        function ControlesFarm.Criar(Pagina, Cores)

            local Sistema = {
                Estados = {}
            }

            local Painel = Instance.new("Frame")
            Painel.Name = "ControlesFarm"
            Painel.Size = UDim2.fromOffset(260, 112)
            Painel.Position = UDim2.fromOffset(10, 340)
            Painel.BackgroundColor3 = Cores.FundoSecundario
            Painel.BorderSizePixel = 0
            Painel.Parent = Pagina

            local Canto = Instance.new("UICorner")
            Canto.CornerRadius = UDim.new(0, 8)
            Canto.Parent = Painel

            local Borda = Instance.new("UIStroke")
            Borda.Color = Cores.Borda
            Borda.Thickness = 1
            Borda.Parent = Painel

            local function CriarInterruptor(Nome, Ordem)

                Sistema.Estados[Nome] = false

                local Linha = Instance.new("Frame")
                Linha.Name = Nome
                Linha.Size = UDim2.new(1, -16, 0, 42)
                Linha.Position = UDim2.fromOffset(8, 8 + ((Ordem - 1) * 48))
                Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                Linha.BorderSizePixel = 0
                Linha.Parent = Painel

                local CantoLinha = Instance.new("UICorner")
                CantoLinha.CornerRadius = UDim.new(0, 6)
                CantoLinha.Parent = Linha

                local Texto = Instance.new("TextLabel")
                Texto.Size = UDim2.new(1, -75, 1, 0)
                Texto.Position = UDim2.fromOffset(10, 0)
                Texto.BackgroundTransparency = 1
                Texto.Text = Nome
                Texto.TextColor3 = Cores.Lavanda
                Texto.TextSize = 12
                Texto.Font = Enum.Font.GothamSemibold
                Texto.TextXAlignment = Enum.TextXAlignment.Left
                Texto.Parent = Linha

                local Botao = Instance.new("TextButton")
                Botao.Size = UDim2.fromOffset(48, 25)
                Botao.Position = UDim2.new(1, -58, 0.5, -12)
                Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                Botao.BorderSizePixel = 0
                Botao.Text = "OFF"
                Botao.TextColor3 = Color3.new(1, 1, 1)
                Botao.TextSize = 10
                Botao.Font = Enum.Font.GothamBold
                Botao.Parent = Linha

                local CantoBotao = Instance.new("UICorner")
                CantoBotao.CornerRadius = UDim.new(1, 0)
                CantoBotao.Parent = Botao

                Botao.Activated:Connect(function()

                    Sistema.Estados[Nome] = not Sistema.Estados[Nome]

                    if Sistema.Estados[Nome] then
                        Botao.Text = "ON"
                        Botao.BackgroundColor3 = Cores.RoxoNeon
                    else
                        Botao.Text = "OFF"
                        Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                    end

                    print(Nome, Sistema.Estados[Nome])

                end)
            end

            CriarInterruptor("Farm Materiais", 1)
            CriarInterruptor("Farm LV", 2)

            Sistema.Painel = Painel

            return Sistema
        end

        return ControlesFarm

      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Componentes/Dropdown.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Dropdown = {}
        
        local TweenService = game:GetService("TweenService")
        
        function Dropdown.Criar(Pai, Cores, Nome, Opcoes, Callback)
        
            local Selecionado = nil
            local Aberto = false
        
            -- CONTAINER
            local Container = Instance.new("Frame")
            Container.Name = "Dropdown_" .. Nome
            Container.Size = UDim2.new(1, 0, 0, 42)
            Container.BackgroundTransparency = 1
            Container.ClipsDescendants = false
            Container.Parent = Pai
        
            -- BOTÃO PRINCIPAL
            local Botao = Instance.new("TextButton")
            Botao.Name = "BotaoDropdown"
            Botao.Size = UDim2.new(1, 0, 0, 42)
            Botao.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
            Botao.BorderSizePixel = 0
            Botao.Text = ""
            Botao.AutoButtonColor = false
            Botao.Parent = Container
        
            local Cantos = Instance.new("UICorner")
            Cantos.CornerRadius = UDim.new(0, 8)
            Cantos.Parent = Botao
        
            local Borda = Instance.new("UIStroke")
            Borda.Color = Cores.RoxoEscuro
            Borda.Thickness = 1
            Borda.Transparency = 0.35
            Borda.Parent = Botao
        
            -- TEXTO
            local Texto = Instance.new("TextLabel")
            Texto.Name = "TextoSelecionado"
            Texto.Size = UDim2.new(1, -55, 1, 0)
            Texto.Position = UDim2.new(0, 14, 0, 0)
            Texto.BackgroundTransparency = 1
            Texto.Text = Nome
            Texto.TextColor3 = Cores.Lavanda
            Texto.TextSize = 13
            Texto.Font = Enum.Font.GothamSemibold
            Texto.TextXAlignment = Enum.TextXAlignment.Left
            Texto.Parent = Botao
        
            -- SETA
            local Seta = Instance.new("TextLabel")
            Seta.Size = UDim2.fromOffset(30, 42)
            Seta.Position = UDim2.new(1, -35, 0, 0)
            Seta.BackgroundTransparency = 1
            Seta.Text = "▼"
            Seta.TextColor3 = Cores.RoxoNeon
            Seta.TextSize = 13
            Seta.Font = Enum.Font.GothamBold
            Seta.Parent = Botao
        
            -- LISTA
            local Lista = Instance.new("Frame")
            Lista.Name = "ListaOpcoes"
            Lista.Size = UDim2.new(1, 0, 0, 0)
            Lista.Position = UDim2.new(0, 0, 0, 47)
            Lista.BackgroundColor3 = Color3.fromRGB(17, 13, 23)
            Lista.BorderSizePixel = 0
            Lista.ClipsDescendants = true
            Lista.Visible = true
            Lista.Parent = Container
        
            local ListaCantos = Instance.new("UICorner")
            ListaCantos.CornerRadius = UDim.new(0, 8)
            ListaCantos.Parent = Lista
        
            local ListaBorda = Instance.new("UIStroke")
            ListaBorda.Color = Cores.RoxoEscuro
            ListaBorda.Thickness = 1
            ListaBorda.Transparency = 0.4
            ListaBorda.Parent = Lista
        
            local Layout = Instance.new("UIListLayout")
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            Layout.Parent = Lista
        
            -- ATUALIZAR
            local function Atualizar()
        
                local Altura = Aberto and (#Opcoes * 36) or 0
        
                local Tamanho = Aberto and (47 + Altura) or 42
        
                TweenService:Create(
                    Container,
                    TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                    {
                        Size = UDim2.new(1, 0, 0, Tamanho)
                    }
                ):Play()
        
                TweenService:Create(
                    Lista,
                    TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                    {
                        Size = UDim2.new(1, 0, 0, Altura)
                    }
                ):Play()
        
                Seta.Text = Aberto and "▲" or "▼"
        
                if Selecionado then
                    Texto.Text = Selecionado
                else
                    Texto.Text = Nome
                end
            end
        
            -- CRIAR OPÇÕES
            for Indice, Opcao in ipairs(Opcoes) do
        
                local Item = Instance.new("TextButton")
                Item.Name = "Opcao_" .. tostring(Indice)
                Item.Size = UDim2.new(1, 0, 0, 36)
                Item.BackgroundColor3 = Lista.BackgroundColor3
                Item.BorderSizePixel = 0
                Item.AutoButtonColor = false
                Item.Text = "   " .. tostring(Opcao)
                Item.TextColor3 = Cores.TextoPrincipal
                Item.TextSize = 12
                Item.Font = Enum.Font.Gotham
                Item.TextXAlignment = Enum.TextXAlignment.Left
                Item.LayoutOrder = Indice
                Item.Parent = Lista
        
                Item.MouseEnter:Connect(function()
                    TweenService:Create(
                        Item,
                        TweenInfo.new(0.15),
                        {
                            BackgroundColor3 = Cores.RoxoEscuro
                        }
                    ):Play()
                end)
        
                Item.MouseLeave:Connect(function()
                    TweenService:Create(
                        Item,
                        TweenInfo.new(0.15),
                        {
                            BackgroundColor3 = Lista.BackgroundColor3
                        }
                    ):Play()
                end)
        
                Item.MouseButton1Click:Connect(function()
        
                    Selecionado = tostring(Opcao)
                    Aberto = false
        
                    Atualizar()
        
                    if Callback then
                        Callback(Opcao)
                    end
                end)
            end
        
            -- ABRIR E FECHAR
            Botao.MouseButton1Click:Connect(function()
                Aberto = not Aberto
                Atualizar()
            end)
        
            return {
                Container = Container,
                Botao = Botao,
        
                GetSelecionado = function()
                    return Selecionado
                end
            }
        end
        
        return Dropdown

      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Componentes/SeletorIlhas.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)

        local SeletorIlhas = {}

        SeletorIlhas.Ilhas = {
            "Harbor Island",
            "Solmar Island",
            "Forbidden Island",
            "Circus Town",
            "Golden Dunes",
            "Frost Island",
            "Skull Island",
            "Shark Park",
            "Rustfall",
            "Prison",
            "Valoria",
            "Windhaven",
            "Volcano Island (Vulcan Island)",
            "Ashforge Bastion",
            "Bastion Reach (Marine Ford)",
            "Nerivia (Nerúvia)",
            "Wandering Bastille",
            "Heavenstep Mountain",
            "Dark Arena",
            "Kraken's Rest"
        }

        function SeletorIlhas.Criar(Pagina, Cores, CallbackSelecao, CallbackInterruptor)

            local Sistema = {}

            Sistema.IlhaSelecionada = nil
            Sistema.TeleporteAtivo = false
            Sistema.Botoes = {}

            local Painel = Instance.new("Frame")
            Painel.Name = "PainelTeleporte"
            Painel.Size = UDim2.new(1, -20, 0, 150)
            Painel.Position = UDim2.fromOffset(10, 110)
            Painel.BackgroundColor3 = Cores.FundoSecundario
            Painel.BorderSizePixel = 0
            Painel.Parent = Pagina

            local Canto = Instance.new("UICorner")
            Canto.CornerRadius = UDim.new(0, 8)
            Canto.Parent = Painel

            local Borda = Instance.new("UIStroke")
            Borda.Color = Cores.Borda
            Borda.Thickness = 1
            Borda.Parent = Painel

            local Titulo = Instance.new("TextLabel")
            Titulo.Size = UDim2.new(1, -20, 0, 25)
            Titulo.Position = UDim2.fromOffset(10, 7)
            Titulo.BackgroundTransparency = 1
            Titulo.Text = "Selecionar Ilha"
            Titulo.TextColor3 = Cores.Lavanda
            Titulo.TextSize = 14
            Titulo.Font = Enum.Font.GothamBold
            Titulo.TextXAlignment = Enum.TextXAlignment.Left
            Titulo.Parent = Painel

            local BotaoIlha = Instance.new("TextButton")
            BotaoIlha.Name = "BotaoSelecionarIlha"
            BotaoIlha.Size = UDim2.new(1, -20, 0, 36)
            BotaoIlha.Position = UDim2.fromOffset(10, 42)
            BotaoIlha.BackgroundColor3 = Color3.fromRGB(32, 24, 43)
            BotaoIlha.BorderSizePixel = 0
            BotaoIlha.Text = "Escolher ilha     ▼"
            BotaoIlha.TextColor3 = Cores.TextoPrincipal
            BotaoIlha.TextScaled = true
            local LimiteTextoIlha = Instance.new("UITextSizeConstraint")
            LimiteTextoIlha.MinTextSize = 9
            LimiteTextoIlha.MaxTextSize = 12
            LimiteTextoIlha.Parent = BotaoIlha
            BotaoIlha.Font = Enum.Font.GothamMedium
            BotaoIlha.Parent = Painel

            local CantoIlha = Instance.new("UICorner")
            CantoIlha.CornerRadius = UDim.new(0, 6)
            CantoIlha.Parent = BotaoIlha

            -- INTERRUPTOR

            local Linha = Instance.new("Frame")
            Linha.Name = "ControleTeleporte"
            Linha.Size = UDim2.new(1, -20, 0, 38)
            Linha.Position = UDim2.fromOffset(10, 88)
            Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
            Linha.BorderSizePixel = 0
            Linha.Parent = Painel

            local CantoLinha = Instance.new("UICorner")
            CantoLinha.CornerRadius = UDim.new(0, 6)
            CantoLinha.Parent = Linha

            local Texto = Instance.new("TextLabel")
            Texto.Size = UDim2.new(1, -65, 1, 0)
            Texto.Position = UDim2.fromOffset(10, 0)
            Texto.BackgroundTransparency = 1
            Texto.Text = "Teleporte"
            Texto.TextColor3 = Cores.Lavanda
            Texto.TextSize = 12
            Texto.Font = Enum.Font.GothamSemibold
            Texto.TextXAlignment = Enum.TextXAlignment.Left
            Texto.Parent = Linha

            local Interruptor = Instance.new("TextButton")
            Interruptor.Size = UDim2.fromOffset(45, 24)
            Interruptor.Position = UDim2.new(1, -55, 0.5, -12)
            Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
            Interruptor.BorderSizePixel = 0
            Interruptor.Text = "OFF"
            Interruptor.TextColor3 = Color3.new(1, 1, 1)
            Interruptor.TextSize = 10
            Interruptor.Font = Enum.Font.GothamBold
            Interruptor.Parent = Linha

            local CantoInterruptor = Instance.new("UICorner")
            CantoInterruptor.CornerRadius = UDim.new(1, 0)
            CantoInterruptor.Parent = Interruptor

            -- LISTA DE ILHAS

            local Lista = Instance.new("ScrollingFrame")
            Lista.Name = "ListaIlhas"
            Lista.Size = UDim2.new(1, -20, 0, 120)
            Lista.Position = UDim2.fromOffset(10, 132)
            Lista.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
            Lista.BorderSizePixel = 0
            Lista.ScrollBarThickness = 3
            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
            Lista.Visible = false
            Lista.ZIndex = 5
            Lista.Parent = Painel

            local Layout = Instance.new("UIListLayout")
            Layout.Padding = UDim.new(0, 4)
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            Layout.Parent = Lista

            local ListaAberta = false

            local function CriarBotaoIlha(Nome, Ordem)

                local Item = Instance.new("TextButton")
                Item.Name = "Ilha_" .. Ordem
                Item.Size = UDim2.new(1, -6, 0, 30)
                Item.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                Item.BorderSizePixel = 0
                Item.Text = Nome
                Item.TextColor3 = Cores.TextoPrincipal
                Item.TextSize = 11
                Item.Font = Enum.Font.GothamMedium
                Item.LayoutOrder = Ordem
                Item.ZIndex = 6
                Item.Parent = Lista

                local CantoItem = Instance.new("UICorner")
                CantoItem.CornerRadius = UDim.new(0, 5)
                CantoItem.Parent = Item

                Item.Activated:Connect(function()

                    Sistema.IlhaSelecionada = Nome
                    BotaoIlha.Text = Nome .. "     ▼"

                    ListaAberta = false
                    Lista.Visible = false
                    Painel.Size = UDim2.new(1, -20, 0, 150)

                    if CallbackSelecao then
                        CallbackSelecao(Nome)
                    end

                end)

                Sistema.Botoes[Nome] = Item
            end

            for Ordem, Nome in ipairs(SeletorIlhas.Ilhas) do
                CriarBotaoIlha(Nome, Ordem)
            end

            BotaoIlha.Activated:Connect(function()

                ListaAberta = not ListaAberta
                Lista.Visible = ListaAberta

                if ListaAberta then
                    Painel.Size = UDim2.new(1, -20, 0, 260)
                    BotaoIlha.Text = "Escolher ilha     ▲"
                else
                    Painel.Size = UDim2.new(1, -20, 0, 150)
                    BotaoIlha.Text =
                        (Sistema.IlhaSelecionada or "Escolher ilha") .. "     ▼"
                end

            end)

            Interruptor.Activated:Connect(function()

                Sistema.TeleporteAtivo = not Sistema.TeleporteAtivo

                if Sistema.TeleporteAtivo then
                    Interruptor.Text = "ON"
                    Interruptor.BackgroundColor3 = Cores.RoxoNeon
                else
                    Interruptor.Text = "OFF"
                    Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                end

                if CallbackInterruptor then
                    CallbackInterruptor(Sistema.TeleporteAtivo)
                end

            end)

            Sistema.Painel = Painel
            Sistema.Lista = Lista
            Sistema.Interruptor = Interruptor
            Sistema.BotaoIlha = BotaoIlha

            return Sistema
        end

        return SeletorIlhas

      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Componentes/SeletorMateriais.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local SeletorMateriais = {}

        SeletorMateriais.Materiais = {
            -- COMUNS
            "Raw Metal", "Hemp Rope", "Canvas Scrap", "Pine Tar", "Seashell",
            -- INCOMUNS
            "Coral Bead", "Frostforged Iron", "Gold Leaf", "Haunted Alloy",
            "Salted Sharkskin", "Sun-Etched Tablet", "Tempered Glass",

            -- RAROS
            "Arena Token Shard", "Bone Glue", "Bronze Fittings", "Champion Leather",
            "Cloud Weave", "Forge Ember", "Sky Alloy", "Steel Plate",

            -- ÉPICOS
            "Blessed Water", "Brimstone Compound", "Charged Alloy", "Gladiator Steel",
            "Gladiator's Mastery Scroll", "Marble Mosaic", "Naval Shot",
            "Obsidian Plate", "Officer's Braid", "Storm Silk",

            -- LENDÁRIO
            "Colossus Core",
        }

        local COR_ITEM_NORMAL = Color3.fromRGB(29, 23, 38)

        function SeletorMateriais.Criar(Pagina, Cores, Callback)

            -- =========================================================
            -- ESTADO DO SISTEMA
            -- =========================================================
            local Sistema = {
                Selecionado = nil,   -- nome do material escolhido (ou nil)
                Botoes      = {},    -- [nome] = TextButton
                Aberta      = false, -- dropdown aberto?
                Callback    = Callback,
            }

            -- =========================================================
            -- CONSTRUÇÃO DA UI
            -- =========================================================
            local Painel = Instance.new("Frame")
            Painel.Name                   = "PainelMateriais"
            Painel.Size                   = UDim2.new(0.62, -15, 0, 100)
            Painel.Position               = UDim2.new(0, 10, 0, 110)
            Painel.BackgroundColor3       = Cores.FundoSecundario
            Painel.BorderSizePixel        = 0
            Painel.Parent                 = Pagina

            Instance.new("UICorner", Painel).CornerRadius = UDim.new(0, 8)
            local Borda = Instance.new("UIStroke", Painel)
            Borda.Color     = Cores.Borda
            Borda.Thickness = 1

            local Titulo = Instance.new("TextLabel")
            Titulo.Size                   = UDim2.new(1, -20, 0, 25)
            Titulo.Position               = UDim2.fromOffset(10, 7)
            Titulo.BackgroundTransparency = 1
            Titulo.Text                   = "Materiais"
            Titulo.TextColor3             = Cores.Lavanda
            Titulo.TextSize               = 14
            Titulo.Font                   = Enum.Font.GothamBold
            Titulo.TextXAlignment         = Enum.TextXAlignment.Left
            Titulo.Parent                 = Painel

            local Botao = Instance.new("TextButton")
            Botao.Name              = "AbrirLista"
            Botao.Size              = UDim2.new(1, -20, 0, 38)
            Botao.Position          = UDim2.fromOffset(10, 42)
            Botao.BackgroundColor3  = Color3.fromRGB(32, 24, 43)
            Botao.BorderSizePixel   = 0
            Botao.TextColor3        = Cores.TextoPrincipal
            Botao.TextScaled         = true
            local LimiteTextoBotao = Instance.new("UITextSizeConstraint")
            LimiteTextoBotao.MinTextSize = 9
            LimiteTextoBotao.MaxTextSize = 12
            LimiteTextoBotao.Parent = Botao
            Botao.Font              = Enum.Font.GothamMedium
            Botao.Text              = "Selecionar material     ▼"
            Botao.Parent            = Painel

            Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

            local Lista = Instance.new("ScrollingFrame")
            Lista.Name                  = "ListaMateriais"
            Lista.Size                  = UDim2.new(1, -20, 0, 120)
            Lista.Position              = UDim2.fromOffset(10, 85)
            Lista.BackgroundColor3      = Color3.fromRGB(20, 16, 27)
            Lista.BorderSizePixel       = 0
            Lista.ScrollBarThickness    = 3
            Lista.ScrollBarImageColor3  = Cores.RoxoNeon
            Lista.CanvasSize            = UDim2.new(0, 0, 0, 0)
            Lista.AutomaticCanvasSize   = Enum.AutomaticSize.Y
            Lista.ClipsDescendants      = true   -- NOVO: evita itens vazando
            Lista.Visible               = false
            Lista.Parent                = Painel

            Instance.new("UICorner", Lista).CornerRadius = UDim.new(0, 6)

            local Layout = Instance.new("UIListLayout")
            Layout.Padding   = UDim.new(0, 4)
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            Layout.Parent    = Lista

            -- =========================================================
            -- FUNÇÕES INTERNAS
            -- =========================================================

            -- Texto do botão principal, sempre consistente
            local function AtualizarTextoBotao()
                local Base = Sistema.Selecionado or "Selecionar material"
                local Seta = Sistema.Aberta and "▲" or "▼"
                Botao.Text = Base .. "     " .. Seta
            end

            -- Aplica seleção visual + lógica (usado pelo clique E pela API pública)
            local function AplicarSelecao(Nome)
                Sistema.Selecionado = Nome

                for NomeMat, Btn in pairs(Sistema.Botoes) do
                    Btn.BackgroundColor3 = (NomeMat == Nome)
                        and Cores.RoxoEscuro
                        or  COR_ITEM_NORMAL
                end

                Sistema.Aberta = false
                Lista.Visible  = false
                Painel.Size    = UDim2.new(0.62, -15, 0, 100)
                AtualizarTextoBotao()

                if Sistema.Callback then
                    Sistema.Callback(Nome)
                end
            end

            -- =========================================================
            -- CRIAÇÃO DOS BOTÕES DE MATERIAL
            -- =========================================================
            for Ordem, Nome in ipairs(SeletorMateriais.Materiais) do
                local Item = Instance.new("TextButton")
                Item.Name              = "Material_" .. Ordem
                Item.Size              = UDim2.new(1, -6, 0, 30)
                Item.BackgroundColor3  = COR_ITEM_NORMAL
                Item.BorderSizePixel   = 0
                Item.Text              = Nome
                Item.TextColor3        = Cores.TextoPrincipal
                Item.TextSize          = 11
                Item.Font              = Enum.Font.GothamMedium
                Item.LayoutOrder       = Ordem
                Item.Parent            = Lista

                Instance.new("UICorner", Item).CornerRadius = UDim.new(0, 5)

                Item.Activated:Connect(function()
                    AplicarSelecao(Nome)
                end)

                Sistema.Botoes[Nome] = Item
            end

            -- =========================================================
            -- ABRIR / FECHAR LISTA
            -- =========================================================
            Botao.Activated:Connect(function()
                Sistema.Aberta = not Sistema.Aberta
                Lista.Visible  = Sistema.Aberta

                Painel.Size = Sistema.Aberta
                    and UDim2.new(0.62, -15, 0, 215)
                    or  UDim2.new(0.62, -15, 0, 100)

                AtualizarTextoBotao()
            end)

            -- =========================================================
            -- API PÚBLICA
            -- =========================================================

            -- Seleciona um material por nome (usado pelo AutoMaterial depois)
            function Sistema.Selecionar(Nome)
                if Sistema.Botoes[Nome] then
                    AplicarSelecao(Nome)
                    return true
                end
                return false
            end

            -- Remove a seleção atual
            function Sistema.Limpar()
                AplicarSelecao(nil)
                Botao.Text = "Selecionar material     ▼"
            end

            -- Retorna a lista de nomes (para debug / auto)
            function Sistema.Listar()
                local T = {}
                for Nome in pairs(Sistema.Botoes) do
                    table.insert(T, Nome)
                end
                table.sort(T)
                return T
            end

            -- Referências externas
            Sistema.Painel = Painel
            Sistema.Lista  = Lista
            Sistema.Botao  = Botao

            return Sistema
        end

        return SeletorMateriais

      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Estrutura/Minimizar.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Minimizar = {}

        function Minimizar.Criar(ScreenGui, Janela, Cores)

            local Sistema = {}
            local UserInputService = game:GetService("UserInputService")

            local Botao = Instance.new("TextButton")
            Botao.Name = "BotaoMinimizar"
            Botao.Size = UDim2.fromOffset(32, 32)
            Botao.Position = UDim2.new(1, -45, 0, 12)
            Botao.BackgroundColor3 = Cores.FundoSecundario
            Botao.Text = "—"
            Botao.TextColor3 = Cores.RoxoNeon
            Botao.TextSize = 20
            Botao.Font = Enum.Font.GothamBold
            Botao.AutoButtonColor = true
            Botao.Parent = Janela

            Instance.new("UICorner", Botao).CornerRadius = UDim.new(1, 0)

            -- A BOLINHA COMEÇA NO CANTO INFERIOR DIREITO, NÃO NO CENTRO.
            -- A posição não é redefinida ao minimizar/abrir o painel.

            local Bolinha = Instance.new("ImageButton")
            Bolinha.Name = "BotaoRetomarPainel"
            Bolinha.Size = UDim2.fromOffset(58, 58)
            Bolinha.AnchorPoint = Vector2.new(1, 1)
            Bolinha.Position = UDim2.new(1, -18, 1, -90)
            Bolinha.BackgroundColor3 = Cores.FundoPrincipal
            Bolinha.BorderSizePixel = 0
            Bolinha.Image = "rbxassetid://16372539870"
            Bolinha.ScaleType = Enum.ScaleType.Fit
            Bolinha.Visible = false
            Bolinha.AutoButtonColor = false
            Bolinha.Parent = ScreenGui

            Instance.new("UICorner", Bolinha).CornerRadius = UDim.new(1, 0)

            local Borda = Instance.new("UIStroke")
            Borda.Color = Cores.RoxoNeon
            Borda.Thickness = 2
            Borda.Parent = Bolinha

            Botao.Activated:Connect(function()
                Janela.Visible = false
                Bolinha.Visible = true
            end)

            local Arrastando = false
            local FoiArrastada = false
            local EntradaAtiva
            local PosicaoInicial
            local MovimentoInicial

            Bolinha.InputBegan:Connect(function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1
                or Input.UserInputType == Enum.UserInputType.Touch then
                    Arrastando = true
                    FoiArrastada = false
                    EntradaAtiva = Input
                    MovimentoInicial = Input.Position
                    PosicaoInicial = Bolinha.AbsolutePosition
                end
            end)

            UserInputService.InputChanged:Connect(function(Input)
                if not Arrastando or not MovimentoInicial then return end

                local MovimentoValido =
                    Input.UserInputType == Enum.UserInputType.MouseMovement
                    or Input.UserInputType == Enum.UserInputType.Touch

                if MovimentoValido then
                    local Delta = Input.Position - MovimentoInicial
                    if Delta.Magnitude > 5 then FoiArrastada = true end

                    local Camera = workspace.CurrentCamera
                    if not Camera then return end

                    local Tela = Camera.ViewportSize
                    local Tamanho = Bolinha.AbsoluteSize
                    local X = math.clamp(PosicaoInicial.X + Delta.X, 0, Tela.X - Tamanho.X)
                    local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, Tela.Y - Tamanho.Y)

                    Bolinha.AnchorPoint = Vector2.new(0, 0)
                    Bolinha.Position = UDim2.fromOffset(X, Y)
                end
            end)

            UserInputService.InputEnded:Connect(function(Input)
                if not Arrastando or Input ~= EntradaAtiva then return end

                Arrastando = false

                if not FoiArrastada then
                    Janela.Visible = true
                    Bolinha.Visible = false
                end

                EntradaAtiva = nil
                MovimentoInicial = nil
                PosicaoInicial = nil
            end)

            Sistema.Bolinha = Bolinha
            Sistema.Botao = Botao

            return Sistema
        end

        return Minimizar

      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Estrutura/Painel.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Painel = {}

        function Painel.Criar(PlayerGui, Cores)
            local UserInputService = game:GetService("UserInputService")
            local TweenService = game:GetService("TweenService")

            local ScreenGui = Instance.new("ScreenGui")
            ScreenGui.Name = "TheEminence"
            ScreenGui.ResetOnSpawn = false
            ScreenGui.IgnoreGuiInset = true
            ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            ScreenGui.Parent = PlayerGui

            local Janela = Instance.new("Frame")
            Janela.Name = "JanelaPrincipal"
            Janela.AnchorPoint = Vector2.new(0.5, 0.5)
            Janela.BackgroundColor3 = Color3.fromRGB(9, 9, 13)
            Janela.BorderSizePixel = 0
            Janela.ClipsDescendants = true
            Janela.Parent = ScreenGui

            Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 10)
            local Borda = Instance.new("UIStroke", Janela)
            Borda.Name = "BordaNeon"
            Borda.Color = Cores.RoxoNeon
            Borda.Thickness = 1.5

            -- Dois pontos de luz percorrem o contorno do painel.
            local function CriarLuzBorda(Atraso)
                local Luz = Instance.new("Frame")
                Luz.Name = "LuzNeonMovel"
                Luz.Size = UDim2.fromOffset(8, 8)
                Luz.AnchorPoint = Vector2.new(0.5, 0.5)
                Luz.Position = UDim2.fromOffset(8, 8)
                Luz.BackgroundColor3 = Cores.Lavanda
                Luz.BorderSizePixel = 0
                Luz.ZIndex = 20
                Luz.Parent = Janela
                Instance.new("UICorner", Luz).CornerRadius = UDim.new(1, 0)
                local Brilho = Instance.new("UIStroke", Luz)
                Brilho.Color = Cores.RoxoNeon
                Brilho.Thickness = 2

                task.spawn(function()
                    task.wait(Atraso)
                    while Luz.Parent do
                        local Largura, Altura = Janela.AbsoluteSize.X, Janela.AbsoluteSize.Y
                        local Pontos = {
                            UDim2.fromOffset(Largura - 8, 8),
                            UDim2.fromOffset(Largura - 8, Altura - 8),
                            UDim2.fromOffset(8, Altura - 8),
                            UDim2.fromOffset(8, 8)
                        }
                        for _, Destino in ipairs(Pontos) do
                            if not Luz.Parent then break end
                            local Movimento = TweenService:Create(
                                Luz,
                                TweenInfo.new(1.35, Enum.EasingStyle.Linear),
                                {Position = Destino}
                            )
                            Movimento:Play()
                            Movimento.Completed:Wait()
                        end
                    end
                end)
            end

            CriarLuzBorda(0)
            CriarLuzBorda(1.35)

            -- Layout proporcional: sidebar, cabeçalho e conteúdo acompanham a janela.
            local function AtualizarTamanho()
                local Camera = workspace.CurrentCamera
                if not Camera then return end
                local Tela = Camera.ViewportSize
                local largura, altura

                if Tela.X > Tela.Y then
                    -- Paisagem: painel compacto e centralizado.
                    largura = math.min(Tela.X * 0.46, 760)
                    altura = math.min(Tela.Y * 0.68, 500)
                else
                    -- Retrato: usa mais largura, mas reduz bastante a altura.
                    largura = Tela.X * 0.86
                    altura = Tela.Y * 0.64
                end

                Janela.Size = UDim2.fromOffset(math.floor(largura), math.floor(altura))
                if Janela.AnchorPoint == Vector2.new(0.5, 0.5) then
                    Janela.Position = UDim2.fromScale(0.5, 0.5)
                end
            end

            AtualizarTamanho()
            local Camera = workspace.CurrentCamera
            if Camera then
                Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
            end

            local Cabecalho = Instance.new("Frame")
            Cabecalho.Name = "Cabecalho"
            Cabecalho.Size = UDim2.new(0.77, 0, 0, 48)
            Cabecalho.Position = UDim2.new(0.23, 0, 0, 0)
            Cabecalho.BackgroundTransparency = 1
            Cabecalho.BorderSizePixel = 0
            Cabecalho.Active = true
            Cabecalho.Parent = Janela

            local Titulo = Instance.new("TextLabel")
            Titulo.Name = "Titulo"
            Titulo.Size = UDim2.new(1, -58, 1, 0)
            Titulo.Position = UDim2.fromOffset(8, 0)
            Titulo.BackgroundTransparency = 1
            Titulo.Text = "THE EMINENCE"
            Titulo.TextColor3 = Cores.Lavanda
            Titulo.TextScaled = true
            Titulo.Font = Enum.Font.GothamBold
            Titulo.Parent = Cabecalho

            local LimiteTitulo = Instance.new("UITextSizeConstraint")
            LimiteTitulo.MinTextSize = 13
            LimiteTitulo.MaxTextSize = 22
            LimiteTitulo.Parent = Titulo

            local Linha = Instance.new("Frame")
            Linha.Name = "LinhaCabecalho"
            Linha.Size = UDim2.new(1, -10, 0, 1)
            Linha.Position = UDim2.new(0, 5, 1, -1)
            Linha.BackgroundColor3 = Cores.RoxoEscuro
            Linha.BackgroundTransparency = 0.25
            Linha.BorderSizePixel = 0
            Linha.Parent = Cabecalho

            local Arrastando, EntradaAtiva, PosicaoInicial, MovimentoInicial = false, nil, nil, nil
            Cabecalho.InputBegan:Connect(function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1
                or Input.UserInputType == Enum.UserInputType.Touch then
                    Arrastando = true
                    EntradaAtiva = Input
                    MovimentoInicial = Input.Position
                    PosicaoInicial = Janela.AbsolutePosition
                    Janela.AnchorPoint = Vector2.new(0, 0)
                end
            end)

            UserInputService.InputChanged:Connect(function(Input)
                if not Arrastando or not MovimentoInicial then return end
                if Input.UserInputType ~= Enum.UserInputType.MouseMovement
                and Input.UserInputType ~= Enum.UserInputType.Touch then return end
                local Delta = Input.Position - MovimentoInicial
                local CameraAtual = workspace.CurrentCamera
                if not CameraAtual then return end
                local Tela = CameraAtual.ViewportSize
                local Tamanho = Janela.AbsoluteSize
                local X = math.clamp(PosicaoInicial.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                Janela.Position = UDim2.fromOffset(X, Y)
            end)

            UserInputService.InputEnded:Connect(function(Input)
                if Arrastando and (Input == EntradaAtiva or Input.UserInputType == Enum.UserInputType.MouseButton1) then
                    Arrastando, EntradaAtiva, MovimentoInicial, PosicaoInicial = false, nil, nil, nil
                end
            end)

            local Conteudo = Instance.new("Frame")
            Conteudo.Name = "Conteudo"
            Conteudo.Size = UDim2.new(0.75, -8, 1, -58)
            Conteudo.Position = UDim2.new(0.24, 4, 0, 52)
            Conteudo.BackgroundTransparency = 1
            Conteudo.BorderSizePixel = 0
            Conteudo.ClipsDescendants = true
            Conteudo.Parent = Janela

            Painel.ScreenGui = ScreenGui
            Painel.Janela = Janela
            Painel.Cabecalho = Cabecalho
            Painel.Titulo = Titulo
            Painel.Conteudo = Conteudo
            return Painel
        end

        return Painel
      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Estrutura/Sidebar.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Sidebar = {}

        function Sidebar.Criar(Painel, Cores)
            local Barra = Instance.new("Frame")
            Barra.Name = "Sidebar"
            Barra.Size = UDim2.new(0.23, 0, 1, 0)
            Barra.Position = UDim2.new(0, 0, 0, 0)
            Barra.BackgroundColor3 = Color3.fromRGB(17, 16, 22)
            Barra.BorderSizePixel = 0
            Barra.ClipsDescendants = true
            Barra.Parent = Painel
            Instance.new("UICorner", Barra).CornerRadius = UDim.new(0, 10)

            local Imagem = Instance.new("ImageLabel")
            Imagem.Name = "ImagemLogo"
            Imagem.Size = UDim2.new(0.48, 0, 0, 0)
            Imagem.Position = UDim2.new(0.26, 0, 0, 12)
            Imagem.BackgroundTransparency = 1
            Imagem.Image = "rbxassetid://16372539870"
            Imagem.ScaleType = Enum.ScaleType.Fit
            Imagem.Parent = Barra
            local Proporcao = Instance.new("UIAspectRatioConstraint")
            Proporcao.AspectRatio = 1
            Proporcao.Parent = Imagem

            local Nome = Instance.new("TextLabel")
            Nome.Name = "NomeLogo"
            Nome.Size = UDim2.new(1, -8, 0, 26)
            Nome.Position = UDim2.new(0, 4, 0, 0.0)
            Nome.BackgroundTransparency = 1
            Nome.Text = "SHADOW GARDEN"
            Nome.TextColor3 = Cores.Lavanda
            Nome.TextScaled = true
            Nome.Font = Enum.Font.GothamBold
            Nome.Parent = Barra
            local LimiteNome = Instance.new("UITextSizeConstraint")
            LimiteNome.MinTextSize = 8
            LimiteNome.MaxTextSize = 13
            LimiteNome.Parent = Nome

            local Separador = Instance.new("Frame")
            Separador.Name = "Separador"
            Separador.Size = UDim2.new(0.8, 0, 0, 1)
            Separador.Position = UDim2.new(0.1, 0, 0, 0)
            Separador.BackgroundColor3 = Cores.RoxoEscuro
            Separador.BorderSizePixel = 0
            Separador.Parent = Barra

            local Lista = Instance.new("ScrollingFrame")
            Lista.Name = "ListaCategorias"
            Lista.Size = UDim2.new(1, -10, 1, -8)
            Lista.Position = UDim2.new(0, 5, 0, 4)
            Lista.BackgroundTransparency = 1
            Lista.BorderSizePixel = 0
            Lista.ScrollingDirection = Enum.ScrollingDirection.Y
            Lista.ScrollBarThickness = 3
            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
            Lista.Parent = Barra

            -- O topo da lista acompanha o espaço usado pela identidade visual.
            local function AtualizarSidebar()
                local largura = Barra.AbsoluteSize.X
                local escala = math.clamp(largura / 155, 0.72, 1.25)
                local lado = math.floor(largura * 0.48)
                Imagem.Size = UDim2.fromOffset(lado, lado)
                Imagem.Position = UDim2.new(0.5, -lado / 2, 0, math.floor(12 * escala))
                Nome.Position = UDim2.new(0, 4, 0, math.floor((12 + lado + 5) * escala))
                Nome.Size = UDim2.new(1, -8, 0, math.floor(25 * escala))
                Separador.Position = UDim2.new(0.1, 0, 0, math.floor((42 + lado) * escala))
                Lista.Position = UDim2.new(0, 5, 0, math.floor((48 + lado) * escala))
                Lista.Size = UDim2.new(1, -10, 1, -math.floor((54 + lado) * escala))
            end
            Barra:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarSidebar)
            AtualizarSidebar()

            Sidebar.Barra = Barra
            Sidebar.Imagem = Imagem
            Sidebar.Nome = Nome
            Sidebar.Lista = Lista
            return Sidebar
        end

        return Sidebar
      end)(unpack(_vararg))
    end,
  }

  _modules['Scripts/Automacao/AutoMaterial.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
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

      end)(unpack(_vararg))
    end,
  }

  _modules['Scripts/Automacao/Farmador.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Players = game:GetService("Players")
        local TweenService = game:GetService("TweenService")

        local MapaDrops = {
            ["Raw Metal"]    = "Marine",
            ["Hemp Rope"]    = "Marine",
            ["Canvas Scrap"] = "Marine",
            ["Pine Tar"]     = "Marine",
            ["Seashell"]     = "Marine",
        }
        local LocalPlayer = Players.LocalPlayer

        local Farmador = {}

        local Config = {
            VelocidadeVoo = 80,
            DistanciaAtaque = 10,
            AlturaVoo = 5,
            TempoMaxFarm = 45,
            IntervaloAtaque = 0.3,
            RaioProcuraNPC = 500,
        }

        local Voo = {
            Ativo = false,
            HRP = nil,
            Tween = nil,
        }

        local EmExecucao = false

        function Farmador.IniciarVoo()
            if Voo.Ativo then return true end

            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return false end

            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.PlatformStand = true
            end

            Voo.Ativo = true
            Voo.HRP = hrp
            return true
        end

        function Farmador.PararVoo()
            Voo.Ativo = false

            if Voo.Tween then
                Voo.Tween:Cancel()
                Voo.Tween = nil
            end

            Voo.HRP = nil

            local char = LocalPlayer.Character
            local humanoid = char and char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.PlatformStand = false
            end
        end

        function Farmador.VoarPara(Posicao)
            if not Voo.Ativo or not Voo.HRP or not Voo.HRP.Parent then return end

            local distancia = (Voo.HRP.Position - Posicao).Magnitude
            if distancia < 2 then return end

            if Voo.Tween then
                Voo.Tween:Cancel()
            end

            local tempo = distancia / Config.VelocidadeVoo
            Voo.Tween = TweenService:Create(
                Voo.HRP,
                TweenInfo.new(tempo, Enum.EasingStyle.Linear),
                { CFrame = CFrame.new(Posicao) }
            )
            Voo.Tween:Play()
        end

        function Farmador.AcharNPC(NomeMaterial)
            local prefixo = MapaDrops.ObterNPC(NomeMaterial)
            if not prefixo then return nil end

            local playability = workspace:FindFirstChild("Playability")
            local pastaInimigos = playability and playability:FindFirstChild("Enemys")
            if not pastaInimigos then return nil end

            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return nil end

            local melhorNPC, menorDistancia = nil, math.huge

            for _, obj in ipairs(pastaInimigos:GetChildren()) do
                if MapaDrops.CombinaNome(obj.Name, prefixo) then
                    local humanoid = obj:FindFirstChildOfClass("Humanoid")
                    local hrpNPC = obj:FindFirstChild("HumanoidRootPart")

                    if humanoid and hrpNPC and humanoid.Health > 0 then
                        local distancia = (hrp.Position - hrpNPC.Position).Magnitude
                        if distancia < menorDistancia and distancia <= Config.RaioProcuraNPC then
                            menorDistancia = distancia
                            melhorNPC = obj
                        end
                    end
                end
            end

            return melhorNPC
        end

        local function Atacar()
            local char = LocalPlayer.Character
            if not char then return end

            local ferramenta = char:FindFirstChildWhichIsA("Tool")
            if ferramenta then
                pcall(function()
                    ferramenta:Activate()
                end)
            end
        end

        function Farmador.Farmar(NomeMaterial)
            if EmExecucao then return end

            local NPC = Farmador.AcharNPC(NomeMaterial)
            if not NPC then
                warn("[Farmador] Nenhum NPC encontrado para: " .. tostring(NomeMaterial))
                return
            end

            if not Farmador.IniciarVoo() then
                warn("[Farmador] Personagem ou HumanoidRootPart não encontrado.")
                return
            end

            EmExecucao = true
            print("[Farmador] Indo atrás de: " .. NPC.Name)

            local inicio = os.clock()
            local morreu = false

            while EmExecucao and os.clock() - inicio < Config.TempoMaxFarm do
                if not NPC.Parent then
                    morreu = true
                    break
                end

                local humanoid = NPC:FindFirstChildOfClass("Humanoid")
                local hrpNPC = NPC:FindFirstChild("HumanoidRootPart")

                if not humanoid or humanoid.Health <= 0 then
                    morreu = true
                    break
                end

                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")

                if not hrp then
                    break
                elseif hrpNPC then
                    local distancia = (hrp.Position - hrpNPC.Position).Magnitude

                    if distancia > Config.DistanciaAtaque then
                        Farmador.VoarPara(hrpNPC.Position + Vector3.new(0, Config.AlturaVoo, 0))
                    else
                        Atacar()
                        task.wait(Config.IntervaloAtaque)
                    end
                end

                task.wait(0.1)
            end

            EmExecucao = false
            Farmador.PararVoo()

            if morreu then
                print("[Farmador] NPC derrotado ou removido.")
            end
        end

        function Farmador.Parar()
            EmExecucao = false
            Farmador.PararVoo()
        end

        return Farmador

      end)(unpack(_vararg))
    end,
  }

  _modules['Scripts/Automacao/MapaDrops.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        -- MapaDrops.lua
        -- Mapeia: "Nome do material" -> "Prefixo do nome do NPC"
        -- O script procura qualquer inimigo cujo nome COMECE com esse prefixo.

        local MapaDrops = {
            -- ===== SOLMAR ISLAND =====
            ["Raw Metal"]    = "Marine Recruit",
            ["Hemp Rope"]    = "Marine Recruit",
            ["Canvas Scrap"] = "Marine Recruit",
            ["Pine Tar"]     = "Marine Recruit",
            ["Seashell"]     = "Marine Recruit",

            -- Adicione conforme for descobrindo outros NPCs:
            -- ["Iron Rivets"] = "Marine Corporal",
            -- ["Wood"]        = "Forest Spirit",
            -- etc...
        }

        -- Retorna o prefixo de NPC que dropa o material, ou nil
        function MapaDrops.ObterNPC(NomeMaterial)
            return MapaDrops[NomeMaterial]
        end

        -- Verifica se um objeto do workspace é o NPC desejado
        function MapaDrops.CombinaNome(NomeObjeto, Prefixo)
            if not NomeObjeto or not Prefixo then return false end
            -- "Marine Recruit_397" começa com "Marine Recruit"
            return string.sub(NomeObjeto, 1, #Prefixo) == Prefixo
        end

        return MapaDrops

      end)(unpack(_vararg))
    end,
  }

  _modules['Scripts/Personalizados/AutoFarm.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        -- SHADOW GARDEN - AUTO FARM SEA 1 (BANDIT)
        -- Modulo independente: Iniciar(), Parar(), EstaAtivo()
        -- Nao altera bundle_final.lua. O bundle deve ser gerado pelo Bundler no Termux.

        local Players = game:GetService("Players")
        local VirtualUser = game:GetService("VirtualUser")
        local VirtualInputManager = game:GetService("VirtualInputManager")

        local AutoFarm = {}
        local Ativo = false
        local Player = Players.LocalPlayer

        local CONFIG = {
            NomeInimigo = "Bandit",
            NomeQuestNPC = "Adventurer",
            NomeQuest = "Bandit",
            AlturaAcima = 3,
            DistanciaAtaque = 65,
            DistanciaInteracaoQuest = 18,
            IntervaloLoop = 0.25,
            IntervaloAtaque = 0.18,
            IntervaloNovaQuest = 1.5,
        }

        local UltimaInteracaoQuest = 0
        local UltimoAviso = 0

        local function ObterPersonagem()
            if not Player then return nil end
            return Player.Character
        end

        local function ObterRoot()
            local Personagem = ObterPersonagem()
            return Personagem and Personagem:FindFirstChild("HumanoidRootPart")
        end

        local function ObterHumanoid()
            local Personagem = ObterPersonagem()
            return Personagem and Personagem:FindFirstChildOfClass("Humanoid")
        end

        local function QuestAtiva()
            local PlayerGui = Player and Player:FindFirstChildOfClass("PlayerGui")
            local Main = PlayerGui and PlayerGui:FindFirstChild("Main")
            local QuestFrame = Main and Main:FindFirstChild("Quest")
            if not QuestFrame or not QuestFrame.Visible then
                return false, ""
            end

            local Titulo = QuestFrame:FindFirstChild("Container")
            Titulo = Titulo and Titulo:FindFirstChild("QuestTitle")
            Titulo = Titulo and Titulo:FindFirstChild("Title")

            local Texto = Titulo and Titulo.Text or ""
            return true, Texto
        end

        local function EncontrarQuestNPC()
            local Root = ObterRoot()
            if not Root then return nil end

            local Melhor, Menor = nil, math.huge
            for _, Objeto in ipairs(workspace:GetDescendants()) do
                if Objeto:IsA("Model") and string.find(string.lower(Objeto.Name), string.lower(CONFIG.NomeQuestNPC), 1, true) then
                    local Parte = Objeto:FindFirstChild("HumanoidRootPart") or Objeto:FindFirstChild("Head") or Objeto:FindFirstChildWhichIsA("BasePart")
                    if Parte then
                        local Distancia = (Parte.Position - Root.Position).Magnitude
                        if Distancia < Menor then
                            Melhor, Menor = Objeto, Distancia
                        end
                    end
                end
            end
            return Melhor, Menor
        end

        local function InteragirComQuest()
            if os.clock() - UltimaInteracaoQuest < CONFIG.IntervaloNovaQuest then
                return false
            end

            local NPC, Distancia = EncontrarQuestNPC()
            local Root = ObterRoot()
            if not NPC or not Root then return false end

            local Parte = NPC:FindFirstChild("HumanoidRootPart") or NPC:FindFirstChild("Head") or NPC:FindFirstChildWhichIsA("BasePart")
            if not Parte then return false end

            if Distancia and Distancia > CONFIG.DistanciaInteracaoQuest then
                Root.CFrame = Parte.CFrame * CFrame.new(0, 0, 3)
                task.wait(0.35)
            end

            local Interagiu = false
            for _, Item in ipairs(NPC:GetDescendants()) do
                if Item:IsA("ProximityPrompt") then
                    if typeof(fireproximityprompt) == "function" then
                        pcall(fireproximityprompt, Item)
                        Interagiu = true
                        break
                    else
                        pcall(function()
                            Item:InputHoldBegin()
                            task.wait(Item.HoldDuration or 0.5)
                            Item:InputHoldEnd()
                        end)
                        Interagiu = true
                        break
                    end
                elseif Item:IsA("ClickDetector") and typeof(fireclickdetector) == "function" then
                    pcall(fireclickdetector, Item)
                    Interagiu = true
                    break
                end
            end

            if not Interagiu then
                -- Alguns NPCs aceitam clique normal; tenta clicar na tela sem chamar remotes do jogo.
                pcall(function()
                    VirtualUser:CaptureController()
                    VirtualUser:Button1Down(Vector2.new(0, 0))
                    task.wait(0.08)
                    VirtualUser:Button1Up(Vector2.new(0, 0))
                end)
            end

            UltimaInteracaoQuest = os.clock()
            return Interagiu
        end

        local function EncontrarInimigo()
            local Root = ObterRoot()
            local Pasta = workspace:FindFirstChild("Enemies")
            if not Root or not Pasta then return nil end

            local Melhor, Menor = nil, math.huge
            for _, Mob in ipairs(Pasta:GetChildren()) do
                if string.find(string.lower(Mob.Name), string.lower(CONFIG.NomeInimigo), 1, true) then
                    local Humanoid = Mob:FindFirstChildOfClass("Humanoid")
                    local MobRoot = Mob:FindFirstChild("HumanoidRootPart")
                    if Humanoid and MobRoot and Humanoid.Health > 0 then
                        local Distancia = (MobRoot.Position - Root.Position).Magnitude
                        if Distancia < Menor and Distancia <= CONFIG.DistanciaAtaque then
                            Melhor, Menor = Mob, Distancia
                        end
                    end
                end
            end
            return Melhor
        end

        local function EquiparArma()
            local Personagem = ObterPersonagem()
            local Humanoid = ObterHumanoid()
            if not Personagem or not Humanoid then return end

            local Ferramenta = Personagem:FindFirstChildOfClass("Tool")
            if Ferramenta then return Ferramenta end

            local Mochila = Player:FindFirstChildOfClass("Backpack")
            if Mochila then
                Ferramenta = Mochila:FindFirstChildOfClass("Tool")
                if Ferramenta then
                    pcall(function() Humanoid:EquipTool(Ferramenta) end)
                    return Ferramenta
                end
            end
        end

        local function Atacar()
            local Ferramenta = EquiparArma()
            if Ferramenta then
                pcall(function() Ferramenta:Activate() end)
            end

            -- Entrada de clique como apoio. O servidor ainda valida alcance e dano.
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:Button1Down(Vector2.new(0, 0))
                task.wait(0.05)
                VirtualUser:Button1Up(Vector2.new(0, 0))
            end)
        end

        local function Avisar(Texto)
            if os.clock() - UltimoAviso > 4 then
                print("[SHADOW GARDEN AutoFarm] " .. Texto)
                UltimoAviso = os.clock()
            end
        end

        function AutoFarm.Iniciar()
            if Ativo then return true end
            if not Player then return false end

            Ativo = true
            task.spawn(function()
                while Ativo do
                    local Root = ObterRoot()
                    local Humanoid = ObterHumanoid()

                    if not Root or not Humanoid or Humanoid.Health <= 0 then
                        task.wait(0.6)
                        continue
                    end

                    local TemQuest, TextoQuest = QuestAtiva()
                    if not TemQuest then
                        Avisar("Procurando o NPC Adventurer para aceitar Bandit Quest...")
                        InteragirComQuest()
                        task.wait(CONFIG.IntervaloLoop)
                        continue
                    end

                    if TextoQuest ~= "" and not string.find(string.lower(TextoQuest), "bandit", 1, true) then
                        Avisar("Outra missão está ativa; aguardando terminar antes de iniciar Bandit Quest.")
                        task.wait(0.8)
                        continue
                    end

                    local Mob = EncontrarInimigo()
                    local MobHumanoid = Mob and Mob:FindFirstChildOfClass("Humanoid")
                    local MobRoot = Mob and Mob:FindFirstChild("HumanoidRootPart")

                    if Mob and MobHumanoid and MobRoot and MobHumanoid.Health > 0 then
                        -- CFrame mantém o personagem acima do Bandit.
                        pcall(function()
                            Root.CFrame = MobRoot.CFrame * CFrame.new(0, CONFIG.AlturaAcima, 0)
                        end)
                        Atacar()
                        task.wait(CONFIG.IntervaloAtaque)
                    else
                        task.wait(CONFIG.IntervaloLoop)
                    end
                end
            end)

            return true
        end

        function AutoFarm.Parar()
            Ativo = false
        end

        function AutoFarm.EstaAtivo()
            return Ativo
        end

        function AutoFarm.Configurar(Novas)
            if type(Novas) ~= "table" then return false end
            for Chave, Valor in pairs(Novas) do
                if CONFIG[Chave] ~= nil then
                    CONFIG[Chave] = Valor
                end
            end
            return true
        end

        return AutoFarm

      end)(unpack(_vararg))
    end,
  }

  _modules['Sistemas/Configuracoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Configuracoes = {}

        function Configuracoes.Criar(Pagina, Cores, Janela)

            local Sistema = {}
            local Camera = workspace.CurrentCamera
            local TamanhoAtual = "Grande"

            local Titulo = Instance.new("TextLabel")
            Titulo.Name = "TituloConfiguracoes"
            Titulo.Size = UDim2.new(1, -20, 0, 40)
            Titulo.Position = UDim2.new(0, 10, 0, 5)
            Titulo.BackgroundTransparency = 1
            Titulo.Text = "CONFIGURAÇÕES"
            Titulo.TextColor3 = Cores.Lavanda
            Titulo.TextSize = 20
            Titulo.Font = Enum.Font.GothamBold
            Titulo.TextXAlignment = Enum.TextXAlignment.Left
            Titulo.Parent = Pagina

            local Lista = Instance.new("ScrollingFrame")
            Lista.Name = "ListaOpcoes"
            Lista.Size = UDim2.new(1, -20, 1, -60)
            Lista.Position = UDim2.new(0, 10, 0, 50)
            Lista.BackgroundTransparency = 1
            Lista.BorderSizePixel = 0
            Lista.ScrollBarThickness = 3
            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
            Lista.Parent = Pagina

            local Layout = Instance.new("UIListLayout")
            Layout.Padding = UDim.new(0, 10)
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            Layout.Parent = Lista

            local function CriarCartao(Nome, Altura, Ordem)
                local Cartao = Instance.new("Frame")
                Cartao.Name = Nome
                Cartao.Size = UDim2.new(1, -5, 0, Altura)
                Cartao.BackgroundColor3 = Cores.FundoSecundario
                Cartao.BorderSizePixel = 0
                Cartao.LayoutOrder = Ordem
                Cartao.Parent = Lista
                Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                local Borda = Instance.new("UIStroke")
                Borda.Color = Cores.RoxoEscuro
                Borda.Thickness = 1
                Borda.Transparency = 0.45
                Borda.Parent = Cartao
                return Cartao
            end

            local CartaoTamanho = CriarCartao("TamanhoDoPainel", 112, 1)

            local NomeTamanho = Instance.new("TextLabel")
            NomeTamanho.Size = UDim2.new(1, -20, 0, 25)
            NomeTamanho.Position = UDim2.fromOffset(12, 8)
            NomeTamanho.BackgroundTransparency = 1
            NomeTamanho.Text = "Tamanho do painel"
            NomeTamanho.TextColor3 = Cores.TextoPrincipal
            NomeTamanho.TextSize = 14
            NomeTamanho.Font = Enum.Font.GothamBold
            NomeTamanho.TextXAlignment = Enum.TextXAlignment.Left
            NomeTamanho.Parent = CartaoTamanho

            local BotoesTamanho = Instance.new("Frame")
            BotoesTamanho.Size = UDim2.new(1, -20, 0, 42)
            BotoesTamanho.Position = UDim2.fromOffset(10, 54)
            BotoesTamanho.BackgroundTransparency = 1
            BotoesTamanho.Parent = CartaoTamanho

            local LinhaBotoes = Instance.new("UIListLayout")
            LinhaBotoes.FillDirection = Enum.FillDirection.Horizontal
            LinhaBotoes.HorizontalAlignment = Enum.HorizontalAlignment.Left
            LinhaBotoes.VerticalAlignment = Enum.VerticalAlignment.Center
            LinhaBotoes.Padding = UDim.new(0, 8)
            LinhaBotoes.Parent = BotoesTamanho

            local Botoes = {}

            local function AplicarTamanho(Nome)
                Camera = workspace.CurrentCamera
                if not Camera or not Janela then return end

                local Tela = Camera.ViewportSize
                local FatorLargura, FatorAltura

                if Tela.X < 800 then
                    if Nome == "Grande" then
                        FatorLargura, FatorAltura = 0.96, 0.82
                    elseif Nome == "Médio" then
                        FatorLargura, FatorAltura = 0.88, 0.74
                    else
                        FatorLargura, FatorAltura = 0.78, 0.66
                    end
                else
                    if Nome == "Grande" then
                        FatorLargura, FatorAltura = math.min(0.58, 900 / Tela.X), math.min(0.70, 620 / Tela.Y)
                    elseif Nome == "Médio" then
                        FatorLargura, FatorAltura = 0.48, 0.58
                    else
                        FatorLargura, FatorAltura = 0.40, 0.48
                    end
                end

                Janela.Size = UDim2.fromOffset(
                    math.floor(Tela.X * FatorLargura),
                    math.floor(Tela.Y * FatorAltura)
                )
                Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                Janela.Position = UDim2.fromScale(0.5, 0.5)
                TamanhoAtual = Nome
            end

            local function AtualizarBotoes()
                for Nome, Botao in pairs(Botoes) do
                    local Selecionado = Nome == TamanhoAtual
                    Botao.BackgroundColor3 = Selecionado and Cores.RoxoNeon or Cores.FundoPainel
                    Botao.TextColor3 = Cores.TextoPrincipal
                end
            end

            for _, Nome in ipairs({"Grande", "Médio", "Pequeno"}) do
                local Botao = Instance.new("TextButton")
                Botao.Name = "Tamanho" .. Nome
                Botao.Size = UDim2.new(1/3, -6, 1, 0)
                Botao.BackgroundColor3 = Nome == TamanhoAtual and Cores.RoxoNeon or Cores.FundoPainel
                Botao.Text = Nome
                Botao.TextColor3 = Cores.TextoPrincipal
                Botao.TextScaled = true
                Botao.Font = Enum.Font.GothamBold
                local LimiteTexto = Instance.new("UITextSizeConstraint")
                LimiteTexto.MinTextSize = 9
                LimiteTexto.MaxTextSize = 13
                LimiteTexto.Parent = Botao
                Botao.AutoButtonColor = true
                Botao.Parent = BotoesTamanho
                Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
                Botoes[Nome] = Botao

                Botao.Activated:Connect(function()
                    AplicarTamanho(Nome)
                    AtualizarBotoes()
                end)
            end

            local Opcoes = {
                {Nome = "Idioma", Descricao = "Idioma da interface", Simbolo = "A"},
                {Nome = "Tema", Descricao = "Personalização visual", Simbolo = "✦"},
                {Nome = "Efeitos", Descricao = "Efeitos visuais do painel", Simbolo = "✧"}
            }

            for Ordem, Dados in ipairs(Opcoes) do
                local Cartao = CriarCartao(Dados.Nome, 65, Ordem + 1)

                local Icone = Instance.new("TextLabel")
                Icone.Size = UDim2.fromOffset(36, 36)
                Icone.Position = UDim2.new(0, 12, 0.5, -18)
                Icone.BackgroundColor3 = Cores.FundoPainel
                Icone.Text = Dados.Simbolo
                Icone.TextColor3 = Cores.RoxoNeon
                Icone.TextSize = 19
                Icone.Font = Enum.Font.GothamBold
                Icone.Parent = Cartao
                Instance.new("UICorner", Icone).CornerRadius = UDim.new(0, 8)

                local Texto = Instance.new("TextLabel")
                Texto.Size = UDim2.new(1, -85, 0, 25)
                Texto.Position = UDim2.new(0, 60, 0, 9)
                Texto.BackgroundTransparency = 1
                Texto.Text = Dados.Nome
                Texto.TextColor3 = Cores.TextoPrincipal
                Texto.TextSize = 14
                Texto.Font = Enum.Font.GothamBold
                Texto.TextXAlignment = Enum.TextXAlignment.Left
                Texto.Parent = Cartao

                local Subtexto = Instance.new("TextLabel")
                Subtexto.Size = UDim2.new(1, -85, 0, 20)
                Subtexto.Position = UDim2.new(0, 60, 0, 34)
                Subtexto.BackgroundTransparency = 1
                Subtexto.Text = Dados.Descricao
                Subtexto.TextColor3 = Cores.TextoSecundario
                Subtexto.TextSize = 11
                Subtexto.Font = Enum.Font.Gotham
                Subtexto.TextXAlignment = Enum.TextXAlignment.Left
                Subtexto.Parent = Cartao
            end

            Sistema.AplicarTamanho = AplicarTamanho
            Sistema.TamanhoAtual = function() return TamanhoAtual end

            return Sistema
        end

        return Configuracoes

      end)(unpack(_vararg))
    end,
  }

  _modules['Sistemas/Navegacao.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Navegacao = {}

        function Navegacao.Criar(Conteudo, Cores)

            local Sistema = {}

            Sistema.Paginas = {}
            Sistema.PaginaAtual = nil

            -- CATEGORIAS VISÍVEIS NA BARRA LATERAL.
            -- Farm e Teleporte ficam ocultos temporariamente;
            -- suas páginas e módulos continuam preservados no projeto.

            Sistema.Categorias = {
                "Inicio",
                "Farm",
                "Combate",
                "Inventario",
                "Missoes",
                "Configuracoes"
            }

            -- TODAS AS PÁGINAS, INCLUSIVE AS TEMPORARIAMENTE OCULTAS.
            Sistema.PaginasInternas = {
                "Inicio",
                "Farm",
                "Combate",
                "Teleporte",
                "Inventario",
                "Missoes",
                "Configuracoes"
            }

            -- CRIAR PÁGINA

            function Sistema.CriarPagina(Nome)

                if Sistema.Paginas[Nome] then
                    warn("Página já existe: " .. Nome)
                    return Sistema.Paginas[Nome]
                end

                local Pagina = Instance.new("Frame")
                Pagina.Name = Nome .. "Frame"
                Pagina.Size = UDim2.new(1, 0, 1, 0)
                Pagina.Position = UDim2.new(0, 0, 0, 0)
                Pagina.BackgroundTransparency = 1
                Pagina.BorderSizePixel = 0
                Pagina.Visible = false
                Pagina.Parent = Conteudo

                Sistema.Paginas[Nome] = Pagina

                return Pagina
            end

            -- TROCAR PÁGINA

            function Sistema.TrocarPagina(Nome)

                local Pagina = Sistema.Paginas[Nome]

                if not Pagina then
                    warn("Página não encontrada: " .. tostring(Nome))
                    return
                end

                for _, OutraPagina in pairs(Sistema.Paginas) do
                    OutraPagina.Visible = false
                end

                Pagina.Visible = true
                Sistema.PaginaAtual = Nome

                return Pagina
            end

            -- CRIAR TODAS AS PÁGINAS.
            -- A barra lateral usa somente Sistema.Categorias.

            for _, Nome in ipairs(Sistema.PaginasInternas) do
                Sistema.CriarPagina(Nome)
            end

            -- PÁGINA INICIAL

            Sistema.TrocarPagina("Inicio")

            return Sistema
        end

        return Navegacao

      end)(unpack(_vararg))
    end,
  }

  _modules['Sistemas/Notificacoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Notificacoes = {}

        function Notificacoes.Criar(ScreenGui, Cores)

            local Sistema = {}
            local TweenService = game:GetService("TweenService")
            local Debris = game:GetService("Debris")

            local Container = Instance.new("Frame")
            Container.Name = "CentralNotificacoes"
            Container.Size = UDim2.fromOffset(300, 360)
            Container.Position = UDim2.new(1, -316, 0, 18)
            Container.BackgroundTransparency = 1
            Container.BorderSizePixel = 0
            Container.Parent = ScreenGui

            local Lista = Instance.new("UIListLayout")
            Lista.Padding = UDim.new(0, 8)
            Lista.SortOrder = Enum.SortOrder.LayoutOrder
            Lista.VerticalAlignment = Enum.VerticalAlignment.Top
            Lista.Parent = Container

            local Icones = {
                Sucesso = "rbxassetid://6031094676",
                Alerta = "rbxassetid://14457900265",
                Erro = "rbxassetid://2592670449",
                Info = "rbxassetid://6031075931"
            }

            function Sistema.Enviar(Mensagem, Tipo)
                Tipo = Tipo or "Info"

                local Cartao = Instance.new("Frame")
                Cartao.Name = "Notificacao"
                Cartao.Size = UDim2.new(1, 0, 0, 66)
                Cartao.BackgroundColor3 = Cores.FundoPainel
                Cartao.BackgroundTransparency = 0.08
                Cartao.BorderSizePixel = 0
                Cartao.ClipsDescendants = true
                Cartao.Parent = Container
                Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                local Borda = Instance.new("UIStroke")
                Borda.Color = Tipo == "Erro" and Color3.fromRGB(210, 65, 75)
                    or (Tipo == "Alerta" and Color3.fromRGB(225, 160, 65) or Cores.RoxoNeon)
                Borda.Thickness = 1.2
                Borda.Parent = Cartao

                local Imagem = Instance.new("ImageLabel")
                Imagem.Name = "ImagemAlerta"
                Imagem.Size = UDim2.fromOffset(38, 38)
                Imagem.Position = UDim2.new(0, 12, 0.5, -19)
                Imagem.BackgroundTransparency = 1
                Imagem.Image = Icones[Tipo] or Icones.Info
                Imagem.ScaleType = Enum.ScaleType.Fit
                Imagem.Parent = Cartao

                local Texto = Instance.new("TextLabel")
                Texto.Name = "Mensagem"
                Texto.Size = UDim2.new(1, -64, 1, -12)
                Texto.Position = UDim2.fromOffset(58, 6)
                Texto.BackgroundTransparency = 1
                Texto.Text = tostring(Mensagem)
                Texto.TextColor3 = Cores.TextoPrincipal
                Texto.TextSize = 13
                Texto.Font = Enum.Font.GothamBold
                Texto.TextWrapped = true
                Texto.TextXAlignment = Enum.TextXAlignment.Left
                Texto.TextYAlignment = Enum.TextYAlignment.Center
                Texto.Parent = Cartao

                Cartao.BackgroundTransparency = 1
                Borda.Transparency = 1
                Imagem.ImageTransparency = 1
                Texto.TextTransparency = 1

                TweenService:Create(Cartao, TweenInfo.new(0.2), {
                    BackgroundTransparency = 0.08
                }):Play()
                TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 0}):Play()
                TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 0}):Play()
                TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 0}):Play()

                task.delay(3.8, function()
                    if not Cartao.Parent then return end
                    local Saida = TweenService:Create(Cartao, TweenInfo.new(0.2), {
                        BackgroundTransparency = 1
                    })
                    TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 1}):Play()
                    TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 1}):Play()
                    TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
                    Saida:Play()
                    Saida.Completed:Wait()
                    Cartao:Destroy()
                end)

                Debris:AddItem(Cartao, 5)
                return Cartao
            end

            Sistema.Container = Container
            return Sistema
        end

        return Notificacoes

      end)(unpack(_vararg))
    end,
  }

  _modules['bundle_final.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)

        return (function(oldRequire, ...)
          local _vararg = { ... }
          local _modules = {}

          local require = function(path)
            if _modules[path] == nil then
              local fallback
              pcall(function()
                fallback = oldRequire(path)
              end)
              if typeof(fallback) ~= 'nil' then
                return fallback
              end
              error('[bundler] module not found: ' .. path)
            end

            local mod = _modules[path]
            if mod.cached then
              return mod.value
            end

            mod.value = mod.load()
            mod.cached = true
            return mod.value
          end

          _modules['Animacoes/Botoes.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                
                local Botoes = {}
                
                local TweenService = game:GetService("TweenService")
                
                function Botoes.Aplicar(Botao, Cores)
                
                    local Original = Botao.BackgroundColor3
                
                    local Entrar = TweenService:Create(
                        Botao,
                        TweenInfo.new(0.18),
                        {
                            BackgroundColor3 = Cores.RoxoEscuro
                        }
                    )
                
                    local Sair = TweenService:Create(
                        Botao,
                        TweenInfo.new(0.18),
                        {
                            BackgroundColor3 = Original
                        }
                    )
                
                    Botao.MouseEnter:Connect(function()
                        Entrar:Play()
                    end)
                
                    Botao.MouseLeave:Connect(function()
                        Sair:Play()
                    end)
                
                    Botao.MouseButton1Down:Connect(function()
                        Botao.Size = UDim2.new(
                            Botao.Size.X.Scale,
                            Botao.Size.X.Offset - 2,
                            Botao.Size.Y.Scale,
                            Botao.Size.Y.Offset - 2
                        )
                    end)
                
                    Botao.MouseButton1Up:Connect(function()
                        Botao.Size = UDim2.new(
                            Botao.Size.X.Scale,
                            Botao.Size.X.Offset + 2,
                            Botao.Size.Y.Scale,
                            Botao.Size.Y.Offset + 2
                        )
                    end)
                end
                
                return Botoes

              end)(unpack(_vararg))
            end,
          }

          _modules['Animacoes/Entrada.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                
                local Entrada = {}
                
                local TweenService = game:GetService("TweenService")
                
                function Entrada.Executar(Janela)
                
                    Janela.Visible = true
                
                    local TamanhoOriginal = Janela.Size
                    local PosicaoOriginal = Janela.Position
                
                    Janela.Size = UDim2.new(
                        TamanhoOriginal.X.Scale,
                        TamanhoOriginal.X.Offset - 40,
                        TamanhoOriginal.Y.Scale,
                        TamanhoOriginal.Y.Offset - 40
                    )
                
                    Janela.Position = UDim2.new(
                        PosicaoOriginal.X.Scale,
                        PosicaoOriginal.X.Offset + 20,
                        PosicaoOriginal.Y.Scale,
                        PosicaoOriginal.Y.Offset + 20
                    )
                
                    Janela.BackgroundTransparency = 1
                
                    local Animacao = TweenService:Create(
                        Janela,
                        TweenInfo.new(
                            0.45,
                            Enum.EasingStyle.Quint,
                            Enum.EasingDirection.Out
                        ),
                        {
                            Size = TamanhoOriginal,
                            Position = PosicaoOriginal,
                            BackgroundTransparency = 0
                        }
                    )
                
                    Animacao:Play()
                
                    return Animacao
                end
                
                return Entrada

              end)(unpack(_vararg))
            end,
          }

          _modules['Animacoes/Saida.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                
                local Saida = {}
                
                local TweenService = game:GetService("TweenService")
                
                function Saida.Executar(Janela)
                
                    local TamanhoOriginal = Janela.Size
                
                    local Animacao = TweenService:Create(
                        Janela,
                        TweenInfo.new(
                            0.35,
                            Enum.EasingStyle.Quint,
                            Enum.EasingDirection.In
                        ),
                        {
                            Size = UDim2.new(
                                TamanhoOriginal.X.Scale,
                                TamanhoOriginal.X.Offset - 30,
                                TamanhoOriginal.Y.Scale,
                                TamanhoOriginal.Y.Offset - 30
                            ),
                            BackgroundTransparency = 1
                        }
                    )
                
                    Animacao:Play()
                
                    Animacao.Completed:Connect(function()
                        Janela.Visible = false
                        Janela.Size = TamanhoOriginal
                        Janela.BackgroundTransparency = 0
                    end)
                
                    return Animacao
                end
                
                return Saida

              end)(unpack(_vararg))
            end,
          }

          _modules['Animacoes/Transicoes.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                
                local Transicoes = {}
                
                local TweenService = game:GetService("TweenService")
                
                local Duracao = 0.22
                local EmTransicao = false
                
                function Transicoes.Executar(PaginaAntiga, PaginaNova)
                
                    if EmTransicao then
                        return
                    end
                
                    if not PaginaNova or PaginaAntiga == PaginaNova then
                        return
                    end
                
                    EmTransicao = true
                
                    local Info = TweenInfo.new(
                        Duracao,
                        Enum.EasingStyle.Quint,
                        Enum.EasingDirection.Out
                    )
                
                    -- SAÍDA DA PÁGINA ATUAL
                
                    if PaginaAntiga then
                
                        local PosicaoOriginal = PaginaAntiga.Position
                
                        local Saida = TweenService:Create(
                            PaginaAntiga,
                            Info,
                            {
                                Position = PosicaoOriginal + UDim2.fromOffset(-18, 0)
                            }
                        )
                
                        Saida:Play()
                        Saida.Completed:Wait()
                
                        PaginaAntiga.Visible = false
                        PaginaAntiga.Position = PosicaoOriginal
                    end
                
                    -- ENTRADA DA NOVA PÁGINA
                
                    local PosicaoOriginal = PaginaNova.Position
                
                    PaginaNova.Position = PosicaoOriginal + UDim2.fromOffset(18, 0)
                    PaginaNova.Visible = true
                
                    local Entrada = TweenService:Create(
                        PaginaNova,
                        Info,
                        {
                            Position = PosicaoOriginal
                        }
                    )
                
                    Entrada:Play()
                    Entrada.Completed:Wait()
                
                    EmTransicao = false
                end
                
                return Transicoes

              end)(unpack(_vararg))
            end,
          }

          _modules['Config/Cores.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                
                local Cores = {
                
                    -- Fundos
                    FundoPrincipal = Color3.fromRGB(9, 9, 11),
                    FundoSecundario = Color3.fromRGB(15, 15, 20),
                    FundoPainel = Color3.fromRGB(18, 18, 25),
                
                    -- Roxos
                    RoxoNeon = Color3.fromRGB(168, 85, 247),
                    RoxoEscuro = Color3.fromRGB(107, 33, 168),
                    Lavanda = Color3.fromRGB(233, 213, 255),
                
                    -- Textos
                    TextoPrincipal = Color3.fromRGB(255, 255, 255),
                    TextoSecundario = Color3.fromRGB(170, 170, 180),
                
                    -- Bordas e destaques
                    Borda = Color3.fromRGB(90, 35, 130),
                    Destaque = Color3.fromRGB(190, 100, 255),
                
                }
                
                return Cores

              end)(unpack(_vararg))
            end,
          }

          _modules['Main.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                -- SHADOW GARDEN
                -- Ponto de entrada da interface modular.

                local Players = game:GetService("Players")
                local Player = Players.LocalPlayer
                if not Player then
                    error("SHADOW GARDEN precisa ser iniciado por um LocalScript.")
                end

                local PlayerGui = Player:WaitForChild("PlayerGui")

                -- CONFIGURAÇÕES
                local Cores = require("Config/Cores")

                -- INTERFACE
                local Painel = require("Panels/Estrutura/Painel")
                local Sidebar = require("Panels/Estrutura/Sidebar")
                local CriadorBotoes = require("Panels/Componentes/Botoes")
                local Minimizar = require("Panels/Estrutura/Minimizar")
                local SeletorMateriais = require("Panels/Componentes/SeletorMateriais")
                local SeletorIlhas = require("Panels/Componentes/SeletorIlhas")

                -- AUTOMAÇÃO
                local Farmador = require("Scripts/Automacao/Farmador")
                local AutoMaterial = require("Scripts/Automacao/AutoMaterial")
                local AutoFarm = require("Scripts/Personalizados/AutoFarm")

                -- SISTEMAS
                local Navegacao = require("Sistemas/Navegacao")
                local Configuracoes = require("Sistemas/Configuracoes")
                local Notificacoes = require("Sistemas/Notificacoes")

                -- ANIMAÇÕES
                local Entrada = require("Animacoes/Entrada")
                local Transicoes = require("Animacoes/Transicoes")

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

              end)(unpack(_vararg))
            end,
          }

          _modules['Panels/Componentes/Botoes.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                local Botoes = {}

                function Botoes.Criar(Lista, Cores, Categorias, Callback)
                    local Sistema = {Botoes = {}, Selecionado = nil}
                    local CorNormal = Color3.fromRGB(23, 18, 31)
                    local CorSelecionada = Color3.fromRGB(91, 33, 182)

                    -- Organiza os botões em coluna para que não fiquem sobrepostos.
                    local Layout = Instance.new("UIListLayout")
                    Layout.Name = "LayoutCategorias"
                    Layout.FillDirection = Enum.FillDirection.Vertical
                    Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                    Layout.Padding = UDim.new(0, 4)
                    Layout.Parent = Lista

                    for Ordem, Nome in ipairs(Categorias) do
                        local Botao = Instance.new("TextButton")
                        Botao.Name = Nome .. "Button"
                        Botao.Size = UDim2.new(1, 0, 0, 29)
                        Botao.BackgroundColor3 = CorNormal
                        Botao.BorderSizePixel = 0
                        Botao.Text = Nome
                        Botao.TextColor3 = Cores.Lavanda
                        Botao.TextScaled = true
                        Botao.Font = Enum.Font.GothamMedium
                        Botao.LayoutOrder = Ordem
                        Botao.AutoButtonColor = false
                        Botao.Parent = Lista

                        local Limite = Instance.new("UITextSizeConstraint")
                        Limite.MinTextSize = 9
                        Limite.MaxTextSize = 13
                        Limite.Parent = Botao

                        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                        local function AtualizarAltura()
                            local escala = math.clamp(Lista.AbsoluteSize.X / 143, 0.68, 1.0)
                            Botao.Size = UDim2.new(1, 0, 0, math.floor(29 * escala))
                        end
                        Lista:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarAltura)
                        AtualizarAltura()

                        Botao.MouseEnter:Connect(function()
                            if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = Color3.fromRGB(40, 28, 55) end
                        end)
                        Botao.MouseLeave:Connect(function()
                            if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = CorNormal end
                        end)
                        Botao.Activated:Connect(function()
                            Sistema.Selecionar(Nome)
                            if Callback then Callback(Nome) end
                        end)
                        Sistema.Botoes[Nome] = Botao
                    end

                    function Sistema.Selecionar(Nome)
                        if not Sistema.Botoes[Nome] then return end
                        Sistema.Selecionado = Nome
                        for NomeBotao, Botao in pairs(Sistema.Botoes) do
                            Botao.BackgroundColor3 = NomeBotao == Nome and CorSelecionada or CorNormal
                        end
                    end
                    return Sistema
                end

                return Botoes

              end)(unpack(_vararg))
            end,
          }

          _modules['Panels/Componentes/ControlesFarm.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)

                local ControlesFarm = {}

                function ControlesFarm.Criar(Pagina, Cores)

                    local Sistema = {
                        Estados = {}
                    }

                    local Painel = Instance.new("Frame")
                    Painel.Name = "ControlesFarm"
                    Painel.Size = UDim2.fromOffset(260, 112)
                    Painel.Position = UDim2.fromOffset(10, 340)
                    Painel.BackgroundColor3 = Cores.FundoSecundario
                    Painel.BorderSizePixel = 0
                    Painel.Parent = Pagina

                    local Canto = Instance.new("UICorner")
                    Canto.CornerRadius = UDim.new(0, 8)
                    Canto.Parent = Painel

                    local Borda = Instance.new("UIStroke")
                    Borda.Color = Cores.Borda
                    Borda.Thickness = 1
                    Borda.Parent = Painel

                    local function CriarInterruptor(Nome, Ordem)

                        Sistema.Estados[Nome] = false

                        local Linha = Instance.new("Frame")
                        Linha.Name = Nome
                        Linha.Size = UDim2.new(1, -16, 0, 42)
                        Linha.Position = UDim2.fromOffset(8, 8 + ((Ordem - 1) * 48))
                        Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                        Linha.BorderSizePixel = 0
                        Linha.Parent = Painel

                        local CantoLinha = Instance.new("UICorner")
                        CantoLinha.CornerRadius = UDim.new(0, 6)
                        CantoLinha.Parent = Linha

                        local Texto = Instance.new("TextLabel")
                        Texto.Size = UDim2.new(1, -75, 1, 0)
                        Texto.Position = UDim2.fromOffset(10, 0)
                        Texto.BackgroundTransparency = 1
                        Texto.Text = Nome
                        Texto.TextColor3 = Cores.Lavanda
                        Texto.TextSize = 12
                        Texto.Font = Enum.Font.GothamSemibold
                        Texto.TextXAlignment = Enum.TextXAlignment.Left
                        Texto.Parent = Linha

                        local Botao = Instance.new("TextButton")
                        Botao.Size = UDim2.fromOffset(48, 25)
                        Botao.Position = UDim2.new(1, -58, 0.5, -12)
                        Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                        Botao.BorderSizePixel = 0
                        Botao.Text = "OFF"
                        Botao.TextColor3 = Color3.new(1, 1, 1)
                        Botao.TextSize = 10
                        Botao.Font = Enum.Font.GothamBold
                        Botao.Parent = Linha

                        local CantoBotao = Instance.new("UICorner")
                        CantoBotao.CornerRadius = UDim.new(1, 0)
                        CantoBotao.Parent = Botao

                        Botao.Activated:Connect(function()

                            Sistema.Estados[Nome] = not Sistema.Estados[Nome]

                            if Sistema.Estados[Nome] then
                                Botao.Text = "ON"
                                Botao.BackgroundColor3 = Cores.RoxoNeon
                            else
                                Botao.Text = "OFF"
                                Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                            end

                            print(Nome, Sistema.Estados[Nome])

                        end)
                    end

                    CriarInterruptor("Farm Materiais", 1)
                    CriarInterruptor("Farm LV", 2)

                    Sistema.Painel = Painel

                    return Sistema
                end

                return ControlesFarm

              end)(unpack(_vararg))
            end,
          }

          _modules['Panels/Componentes/Dropdown.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                
                local Dropdown = {}
                
                local TweenService = game:GetService("TweenService")
                
                function Dropdown.Criar(Pai, Cores, Nome, Opcoes, Callback)
                
                    local Selecionado = nil
                    local Aberto = false
                
                    -- CONTAINER
                    local Container = Instance.new("Frame")
                    Container.Name = "Dropdown_" .. Nome
                    Container.Size = UDim2.new(1, 0, 0, 42)
                    Container.BackgroundTransparency = 1
                    Container.ClipsDescendants = false
                    Container.Parent = Pai
                
                    -- BOTÃO PRINCIPAL
                    local Botao = Instance.new("TextButton")
                    Botao.Name = "BotaoDropdown"
                    Botao.Size = UDim2.new(1, 0, 0, 42)
                    Botao.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
                    Botao.BorderSizePixel = 0
                    Botao.Text = ""
                    Botao.AutoButtonColor = false
                    Botao.Parent = Container
                
                    local Cantos = Instance.new("UICorner")
                    Cantos.CornerRadius = UDim.new(0, 8)
                    Cantos.Parent = Botao
                
                    local Borda = Instance.new("UIStroke")
                    Borda.Color = Cores.RoxoEscuro
                    Borda.Thickness = 1
                    Borda.Transparency = 0.35
                    Borda.Parent = Botao
                
                    -- TEXTO
                    local Texto = Instance.new("TextLabel")
                    Texto.Name = "TextoSelecionado"
                    Texto.Size = UDim2.new(1, -55, 1, 0)
                    Texto.Position = UDim2.new(0, 14, 0, 0)
                    Texto.BackgroundTransparency = 1
                    Texto.Text = Nome
                    Texto.TextColor3 = Cores.Lavanda
                    Texto.TextSize = 13
                    Texto.Font = Enum.Font.GothamSemibold
                    Texto.TextXAlignment = Enum.TextXAlignment.Left
                    Texto.Parent = Botao
                
                    -- SETA
                    local Seta = Instance.new("TextLabel")
                    Seta.Size = UDim2.fromOffset(30, 42)
                    Seta.Position = UDim2.new(1, -35, 0, 0)
                    Seta.BackgroundTransparency = 1
                    Seta.Text = "▼"
                    Seta.TextColor3 = Cores.RoxoNeon
                    Seta.TextSize = 13
                    Seta.Font = Enum.Font.GothamBold
                    Seta.Parent = Botao
                
                    -- LISTA
                    local Lista = Instance.new("Frame")
                    Lista.Name = "ListaOpcoes"
                    Lista.Size = UDim2.new(1, 0, 0, 0)
                    Lista.Position = UDim2.new(0, 0, 0, 47)
                    Lista.BackgroundColor3 = Color3.fromRGB(17, 13, 23)
                    Lista.BorderSizePixel = 0
                    Lista.ClipsDescendants = true
                    Lista.Visible = true
                    Lista.Parent = Container
                
                    local ListaCantos = Instance.new("UICorner")
                    ListaCantos.CornerRadius = UDim.new(0, 8)
                    ListaCantos.Parent = Lista
                
                    local ListaBorda = Instance.new("UIStroke")
                    ListaBorda.Color = Cores.RoxoEscuro
                    ListaBorda.Thickness = 1
                    ListaBorda.Transparency = 0.4
                    ListaBorda.Parent = Lista
                
                    local Layout = Instance.new("UIListLayout")
                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                    Layout.Parent = Lista
                
                    -- ATUALIZAR
                    local function Atualizar()
                
                        local Altura = Aberto and (#Opcoes * 36) or 0
                
                        local Tamanho = Aberto and (47 + Altura) or 42
                
                        TweenService:Create(
                            Container,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                            {
                                Size = UDim2.new(1, 0, 0, Tamanho)
                            }
                        ):Play()
                
                        TweenService:Create(
                            Lista,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                            {
                                Size = UDim2.new(1, 0, 0, Altura)
                            }
                        ):Play()
                
                        Seta.Text = Aberto and "▲" or "▼"
                
                        if Selecionado then
                            Texto.Text = Selecionado
                        else
                            Texto.Text = Nome
                        end
                    end
                
                    -- CRIAR OPÇÕES
                    for Indice, Opcao in ipairs(Opcoes) do
                
                        local Item = Instance.new("TextButton")
                        Item.Name = "Opcao_" .. tostring(Indice)
                        Item.Size = UDim2.new(1, 0, 0, 36)
                        Item.BackgroundColor3 = Lista.BackgroundColor3
                        Item.BorderSizePixel = 0
                        Item.AutoButtonColor = false
                        Item.Text = "   " .. tostring(Opcao)
                        Item.TextColor3 = Cores.TextoPrincipal
                        Item.TextSize = 12
                        Item.Font = Enum.Font.Gotham
                        Item.TextXAlignment = Enum.TextXAlignment.Left
                        Item.LayoutOrder = Indice
                        Item.Parent = Lista
                
                        Item.MouseEnter:Connect(function()
                            TweenService:Create(
                                Item,
                                TweenInfo.new(0.15),
                                {
                                    BackgroundColor3 = Cores.RoxoEscuro
                                }
                            ):Play()
                        end)
                
                        Item.MouseLeave:Connect(function()
                            TweenService:Create(
                                Item,
                                TweenInfo.new(0.15),
                                {
                                    BackgroundColor3 = Lista.BackgroundColor3
                                }
                            ):Play()
                        end)
                
                        Item.MouseButton1Click:Connect(function()
                
                            Selecionado = tostring(Opcao)
                            Aberto = false
                
                            Atualizar()
                
                            if Callback then
                                Callback(Opcao)
                            end
                        end)
                    end
                
                    -- ABRIR E FECHAR
                    Botao.MouseButton1Click:Connect(function()
                        Aberto = not Aberto
                        Atualizar()
                    end)
                
                    return {
                        Container = Container,
                        Botao = Botao,
                
                        GetSelecionado = function()
                            return Selecionado
                        end
                    }
                end
                
                return Dropdown

              end)(unpack(_vararg))
            end,
          }

          _modules['Panels/Componentes/SeletorIlhas.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)

                local SeletorIlhas = {}

                SeletorIlhas.Ilhas = {
                    "Harbor Island",
                    "Solmar Island",
                    "Forbidden Island",
                    "Circus Town",
                    "Golden Dunes",
                    "Frost Island",
                    "Skull Island",
                    "Shark Park",
                    "Rustfall",
                    "Prison",
                    "Valoria",
                    "Windhaven",
                    "Volcano Island (Vulcan Island)",
                    "Ashforge Bastion",
                    "Bastion Reach (Marine Ford)",
                    "Nerivia (Nerúvia)",
                    "Wandering Bastille",
                    "Heavenstep Mountain",
                    "Dark Arena",
                    "Kraken's Rest"
                }

                function SeletorIlhas.Criar(Pagina, Cores, CallbackSelecao, CallbackInterruptor)

                    local Sistema = {}

                    Sistema.IlhaSelecionada = nil
                    Sistema.TeleporteAtivo = false
                    Sistema.Botoes = {}

                    local Painel = Instance.new("Frame")
                    Painel.Name = "PainelTeleporte"
                    Painel.Size = UDim2.new(1, -20, 0, 150)
                    Painel.Position = UDim2.fromOffset(10, 110)
                    Painel.BackgroundColor3 = Cores.FundoSecundario
                    Painel.BorderSizePixel = 0
                    Painel.Parent = Pagina

                    local Canto = Instance.new("UICorner")
                    Canto.CornerRadius = UDim.new(0, 8)
                    Canto.Parent = Painel

                    local Borda = Instance.new("UIStroke")
                    Borda.Color = Cores.Borda
                    Borda.Thickness = 1
                    Borda.Parent = Painel

                    local Titulo = Instance.new("TextLabel")
                    Titulo.Size = UDim2.new(1, -20, 0, 25)
                    Titulo.Position = UDim2.fromOffset(10, 7)
                    Titulo.BackgroundTransparency = 1
                    Titulo.Text = "Selecionar Ilha"
                    Titulo.TextColor3 = Cores.Lavanda
                    Titulo.TextSize = 14
                    Titulo.Font = Enum.Font.GothamBold
                    Titulo.TextXAlignment = Enum.TextXAlignment.Left
                    Titulo.Parent = Painel

                    local BotaoIlha = Instance.new("TextButton")
                    BotaoIlha.Name = "BotaoSelecionarIlha"
                    BotaoIlha.Size = UDim2.new(1, -20, 0, 36)
                    BotaoIlha.Position = UDim2.fromOffset(10, 42)
                    BotaoIlha.BackgroundColor3 = Color3.fromRGB(32, 24, 43)
                    BotaoIlha.BorderSizePixel = 0
                    BotaoIlha.Text = "Escolher ilha     ▼"
                    BotaoIlha.TextColor3 = Cores.TextoPrincipal
                    BotaoIlha.TextScaled = true
                    local LimiteTextoIlha = Instance.new("UITextSizeConstraint")
                    LimiteTextoIlha.MinTextSize = 9
                    LimiteTextoIlha.MaxTextSize = 12
                    LimiteTextoIlha.Parent = BotaoIlha
                    BotaoIlha.Font = Enum.Font.GothamMedium
                    BotaoIlha.Parent = Painel

                    local CantoIlha = Instance.new("UICorner")
                    CantoIlha.CornerRadius = UDim.new(0, 6)
                    CantoIlha.Parent = BotaoIlha

                    -- INTERRUPTOR

                    local Linha = Instance.new("Frame")
                    Linha.Name = "ControleTeleporte"
                    Linha.Size = UDim2.new(1, -20, 0, 38)
                    Linha.Position = UDim2.fromOffset(10, 88)
                    Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                    Linha.BorderSizePixel = 0
                    Linha.Parent = Painel

                    local CantoLinha = Instance.new("UICorner")
                    CantoLinha.CornerRadius = UDim.new(0, 6)
                    CantoLinha.Parent = Linha

                    local Texto = Instance.new("TextLabel")
                    Texto.Size = UDim2.new(1, -65, 1, 0)
                    Texto.Position = UDim2.fromOffset(10, 0)
                    Texto.BackgroundTransparency = 1
                    Texto.Text = "Teleporte"
                    Texto.TextColor3 = Cores.Lavanda
                    Texto.TextSize = 12
                    Texto.Font = Enum.Font.GothamSemibold
                    Texto.TextXAlignment = Enum.TextXAlignment.Left
                    Texto.Parent = Linha

                    local Interruptor = Instance.new("TextButton")
                    Interruptor.Size = UDim2.fromOffset(45, 24)
                    Interruptor.Position = UDim2.new(1, -55, 0.5, -12)
                    Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                    Interruptor.BorderSizePixel = 0
                    Interruptor.Text = "OFF"
                    Interruptor.TextColor3 = Color3.new(1, 1, 1)
                    Interruptor.TextSize = 10
                    Interruptor.Font = Enum.Font.GothamBold
                    Interruptor.Parent = Linha

                    local CantoInterruptor = Instance.new("UICorner")
                    CantoInterruptor.CornerRadius = UDim.new(1, 0)
                    CantoInterruptor.Parent = Interruptor

                    -- LISTA DE ILHAS

                    local Lista = Instance.new("ScrollingFrame")
                    Lista.Name = "ListaIlhas"
                    Lista.Size = UDim2.new(1, -20, 0, 120)
                    Lista.Position = UDim2.fromOffset(10, 132)
                    Lista.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
                    Lista.BorderSizePixel = 0
                    Lista.ScrollBarThickness = 3
                    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                    Lista.Visible = false
                    Lista.ZIndex = 5
                    Lista.Parent = Painel

                    local Layout = Instance.new("UIListLayout")
                    Layout.Padding = UDim.new(0, 4)
                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                    Layout.Parent = Lista

                    local ListaAberta = false

                    local function CriarBotaoIlha(Nome, Ordem)

                        local Item = Instance.new("TextButton")
                        Item.Name = "Ilha_" .. Ordem
                        Item.Size = UDim2.new(1, -6, 0, 30)
                        Item.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                        Item.BorderSizePixel = 0
                        Item.Text = Nome
                        Item.TextColor3 = Cores.TextoPrincipal
                        Item.TextSize = 11
                        Item.Font = Enum.Font.GothamMedium
                        Item.LayoutOrder = Ordem
                        Item.ZIndex = 6
                        Item.Parent = Lista

                        local CantoItem = Instance.new("UICorner")
                        CantoItem.CornerRadius = UDim.new(0, 5)
                        CantoItem.Parent = Item

                        Item.Activated:Connect(function()

                            Sistema.IlhaSelecionada = Nome
                            BotaoIlha.Text = Nome .. "     ▼"

                            ListaAberta = false
                            Lista.Visible = false
                            Painel.Size = UDim2.new(1, -20, 0, 150)

                            if CallbackSelecao then
                                CallbackSelecao(Nome)
                            end

                        end)

                        Sistema.Botoes[Nome] = Item
                    end

                    for Ordem, Nome in ipairs(SeletorIlhas.Ilhas) do
                        CriarBotaoIlha(Nome, Ordem)
                    end

                    BotaoIlha.Activated:Connect(function()

                        ListaAberta = not ListaAberta
                        Lista.Visible = ListaAberta

                        if ListaAberta then
                            Painel.Size = UDim2.new(1, -20, 0, 260)
                            BotaoIlha.Text = "Escolher ilha     ▲"
                        else
                            Painel.Size = UDim2.new(1, -20, 0, 150)
                            BotaoIlha.Text =
                                (Sistema.IlhaSelecionada or "Escolher ilha") .. "     ▼"
                        end

                    end)

                    Interruptor.Activated:Connect(function()

                        Sistema.TeleporteAtivo = not Sistema.TeleporteAtivo

                        if Sistema.TeleporteAtivo then
                            Interruptor.Text = "ON"
                            Interruptor.BackgroundColor3 = Cores.RoxoNeon
                        else
                            Interruptor.Text = "OFF"
                            Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                        end

                        if CallbackInterruptor then
                            CallbackInterruptor(Sistema.TeleporteAtivo)
                        end

                    end)

                    Sistema.Painel = Painel
                    Sistema.Lista = Lista
                    Sistema.Interruptor = Interruptor
                    Sistema.BotaoIlha = BotaoIlha

                    return Sistema
                end

                return SeletorIlhas

              end)(unpack(_vararg))
            end,
          }

          _modules['Panels/Componentes/SeletorMateriais.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                local SeletorMateriais = {}

                SeletorMateriais.Materiais = {
                    -- COMUNS
                    "Raw Metal", "Hemp Rope", "Canvas Scrap", "Pine Tar", "Seashell",
                    -- INCOMUNS
                    "Coral Bead", "Frostforged Iron", "Gold Leaf", "Haunted Alloy",
                    "Salted Sharkskin", "Sun-Etched Tablet", "Tempered Glass",

                    -- RAROS
                    "Arena Token Shard", "Bone Glue", "Bronze Fittings", "Champion Leather",
                    "Cloud Weave", "Forge Ember", "Sky Alloy", "Steel Plate",

                    -- ÉPICOS
                    "Blessed Water", "Brimstone Compound", "Charged Alloy", "Gladiator Steel",
                    "Gladiator's Mastery Scroll", "Marble Mosaic", "Naval Shot",
                    "Obsidian Plate", "Officer's Braid", "Storm Silk",

                    -- LENDÁRIO
                    "Colossus Core",
                }

                local COR_ITEM_NORMAL = Color3.fromRGB(29, 23, 38)

                function SeletorMateriais.Criar(Pagina, Cores, Callback)

                    -- =========================================================
                    -- ESTADO DO SISTEMA
                    -- =========================================================
                    local Sistema = {
                        Selecionado = nil,   -- nome do material escolhido (ou nil)
                        Botoes      = {},    -- [nome] = TextButton
                        Aberta      = false, -- dropdown aberto?
                        Callback    = Callback,
                    }

                    -- =========================================================
                    -- CONSTRUÇÃO DA UI
                    -- =========================================================
                    local Painel = Instance.new("Frame")
                    Painel.Name                   = "PainelMateriais"
                    Painel.Size                   = UDim2.new(0.62, -15, 0, 100)
                    Painel.Position               = UDim2.new(0, 10, 0, 110)
                    Painel.BackgroundColor3       = Cores.FundoSecundario
                    Painel.BorderSizePixel        = 0
                    Painel.Parent                 = Pagina

                    Instance.new("UICorner", Painel).CornerRadius = UDim.new(0, 8)
                    local Borda = Instance.new("UIStroke", Painel)
                    Borda.Color     = Cores.Borda
                    Borda.Thickness = 1

                    local Titulo = Instance.new("TextLabel")
                    Titulo.Size                   = UDim2.new(1, -20, 0, 25)
                    Titulo.Position               = UDim2.fromOffset(10, 7)
                    Titulo.BackgroundTransparency = 1
                    Titulo.Text                   = "Materiais"
                    Titulo.TextColor3             = Cores.Lavanda
                    Titulo.TextSize               = 14
                    Titulo.Font                   = Enum.Font.GothamBold
                    Titulo.TextXAlignment         = Enum.TextXAlignment.Left
                    Titulo.Parent                 = Painel

                    local Botao = Instance.new("TextButton")
                    Botao.Name              = "AbrirLista"
                    Botao.Size              = UDim2.new(1, -20, 0, 38)
                    Botao.Position          = UDim2.fromOffset(10, 42)
                    Botao.BackgroundColor3  = Color3.fromRGB(32, 24, 43)
                    Botao.BorderSizePixel   = 0
                    Botao.TextColor3        = Cores.TextoPrincipal
                    Botao.TextScaled         = true
                    local LimiteTextoBotao = Instance.new("UITextSizeConstraint")
                    LimiteTextoBotao.MinTextSize = 9
                    LimiteTextoBotao.MaxTextSize = 12
                    LimiteTextoBotao.Parent = Botao
                    Botao.Font              = Enum.Font.GothamMedium
                    Botao.Text              = "Selecionar material     ▼"
                    Botao.Parent            = Painel

                    Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                    local Lista = Instance.new("ScrollingFrame")
                    Lista.Name                  = "ListaMateriais"
                    Lista.Size                  = UDim2.new(1, -20, 0, 120)
                    Lista.Position              = UDim2.fromOffset(10, 85)
                    Lista.BackgroundColor3      = Color3.fromRGB(20, 16, 27)
                    Lista.BorderSizePixel       = 0
                    Lista.ScrollBarThickness    = 3
                    Lista.ScrollBarImageColor3  = Cores.RoxoNeon
                    Lista.CanvasSize            = UDim2.new(0, 0, 0, 0)
                    Lista.AutomaticCanvasSize   = Enum.AutomaticSize.Y
                    Lista.ClipsDescendants      = true   -- NOVO: evita itens vazando
                    Lista.Visible               = false
                    Lista.Parent                = Painel

                    Instance.new("UICorner", Lista).CornerRadius = UDim.new(0, 6)

                    local Layout = Instance.new("UIListLayout")
                    Layout.Padding   = UDim.new(0, 4)
                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                    Layout.Parent    = Lista

                    -- =========================================================
                    -- FUNÇÕES INTERNAS
                    -- =========================================================

                    -- Texto do botão principal, sempre consistente
                    local function AtualizarTextoBotao()
                        local Base = Sistema.Selecionado or "Selecionar material"
                        local Seta = Sistema.Aberta and "▲" or "▼"
                        Botao.Text = Base .. "     " .. Seta
                    end

                    -- Aplica seleção visual + lógica (usado pelo clique E pela API pública)
                    local function AplicarSelecao(Nome)
                        Sistema.Selecionado = Nome

                        for NomeMat, Btn in pairs(Sistema.Botoes) do
                            Btn.BackgroundColor3 = (NomeMat == Nome)
                                and Cores.RoxoEscuro
                                or  COR_ITEM_NORMAL
                        end

                        Sistema.Aberta = false
                        Lista.Visible  = false
                        Painel.Size    = UDim2.new(0.62, -15, 0, 100)
                        AtualizarTextoBotao()

                        if Sistema.Callback then
                            Sistema.Callback(Nome)
                        end
                    end

                    -- =========================================================
                    -- CRIAÇÃO DOS BOTÕES DE MATERIAL
                    -- =========================================================
                    for Ordem, Nome in ipairs(SeletorMateriais.Materiais) do
                        local Item = Instance.new("TextButton")
                        Item.Name              = "Material_" .. Ordem
                        Item.Size              = UDim2.new(1, -6, 0, 30)
                        Item.BackgroundColor3  = COR_ITEM_NORMAL
                        Item.BorderSizePixel   = 0
                        Item.Text              = Nome
                        Item.TextColor3        = Cores.TextoPrincipal
                        Item.TextSize          = 11
                        Item.Font              = Enum.Font.GothamMedium
                        Item.LayoutOrder       = Ordem
                        Item.Parent            = Lista

                        Instance.new("UICorner", Item).CornerRadius = UDim.new(0, 5)

                        Item.Activated:Connect(function()
                            AplicarSelecao(Nome)
                        end)

                        Sistema.Botoes[Nome] = Item
                    end

                    -- =========================================================
                    -- ABRIR / FECHAR LISTA
                    -- =========================================================
                    Botao.Activated:Connect(function()
                        Sistema.Aberta = not Sistema.Aberta
                        Lista.Visible  = Sistema.Aberta

                        Painel.Size = Sistema.Aberta
                            and UDim2.new(0.62, -15, 0, 215)
                            or  UDim2.new(0.62, -15, 0, 100)

                        AtualizarTextoBotao()
                    end)

                    -- =========================================================
                    -- API PÚBLICA
                    -- =========================================================

                    -- Seleciona um material por nome (usado pelo AutoMaterial depois)
                    function Sistema.Selecionar(Nome)
                        if Sistema.Botoes[Nome] then
                            AplicarSelecao(Nome)
                            return true
                        end
                        return false
                    end

                    -- Remove a seleção atual
                    function Sistema.Limpar()
                        AplicarSelecao(nil)
                        Botao.Text = "Selecionar material     ▼"
                    end

                    -- Retorna a lista de nomes (para debug / auto)
                    function Sistema.Listar()
                        local T = {}
                        for Nome in pairs(Sistema.Botoes) do
                            table.insert(T, Nome)
                        end
                        table.sort(T)
                        return T
                    end

                    -- Referências externas
                    Sistema.Painel = Painel
                    Sistema.Lista  = Lista
                    Sistema.Botao  = Botao

                    return Sistema
                end

                return SeletorMateriais

              end)(unpack(_vararg))
            end,
          }

          _modules['Panels/Estrutura/Minimizar.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                local Minimizar = {}

                function Minimizar.Criar(ScreenGui, Janela, Cores)

                    local Sistema = {}
                    local UserInputService = game:GetService("UserInputService")

                    local Botao = Instance.new("TextButton")
                    Botao.Name = "BotaoMinimizar"
                    Botao.Size = UDim2.fromOffset(32, 32)
                    Botao.Position = UDim2.new(1, -45, 0, 12)
                    Botao.BackgroundColor3 = Cores.FundoSecundario
                    Botao.Text = "—"
                    Botao.TextColor3 = Cores.RoxoNeon
                    Botao.TextSize = 20
                    Botao.Font = Enum.Font.GothamBold
                    Botao.AutoButtonColor = true
                    Botao.Parent = Janela

                    Instance.new("UICorner", Botao).CornerRadius = UDim.new(1, 0)

                    -- A BOLINHA COMEÇA NO CANTO INFERIOR DIREITO, NÃO NO CENTRO.
                    -- A posição não é redefinida ao minimizar/abrir o painel.

                    local Bolinha = Instance.new("ImageButton")
                    Bolinha.Name = "BotaoRetomarPainel"
                    Bolinha.Size = UDim2.fromOffset(58, 58)
                    Bolinha.AnchorPoint = Vector2.new(1, 1)
                    Bolinha.Position = UDim2.new(1, -18, 1, -90)
                    Bolinha.BackgroundColor3 = Cores.FundoPrincipal
                    Bolinha.BorderSizePixel = 0
                    Bolinha.Image = "rbxassetid://16372539870"
                    Bolinha.ScaleType = Enum.ScaleType.Fit
                    Bolinha.Visible = false
                    Bolinha.AutoButtonColor = false
                    Bolinha.Parent = ScreenGui

                    Instance.new("UICorner", Bolinha).CornerRadius = UDim.new(1, 0)

                    local Borda = Instance.new("UIStroke")
                    Borda.Color = Cores.RoxoNeon
                    Borda.Thickness = 2
                    Borda.Parent = Bolinha

                    Botao.Activated:Connect(function()
                        Janela.Visible = false
                        Bolinha.Visible = true
                    end)

                    local Arrastando = false
                    local FoiArrastada = false
                    local EntradaAtiva
                    local PosicaoInicial
                    local MovimentoInicial

                    Bolinha.InputBegan:Connect(function(Input)
                        if Input.UserInputType == Enum.UserInputType.MouseButton1
                        or Input.UserInputType == Enum.UserInputType.Touch then
                            Arrastando = true
                            FoiArrastada = false
                            EntradaAtiva = Input
                            MovimentoInicial = Input.Position
                            PosicaoInicial = Bolinha.AbsolutePosition
                        end
                    end)

                    UserInputService.InputChanged:Connect(function(Input)
                        if not Arrastando or not MovimentoInicial then return end

                        local MovimentoValido =
                            Input.UserInputType == Enum.UserInputType.MouseMovement
                            or Input.UserInputType == Enum.UserInputType.Touch

                        if MovimentoValido then
                            local Delta = Input.Position - MovimentoInicial
                            if Delta.Magnitude > 5 then FoiArrastada = true end

                            local Camera = workspace.CurrentCamera
                            if not Camera then return end

                            local Tela = Camera.ViewportSize
                            local Tamanho = Bolinha.AbsoluteSize
                            local X = math.clamp(PosicaoInicial.X + Delta.X, 0, Tela.X - Tamanho.X)
                            local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, Tela.Y - Tamanho.Y)

                            Bolinha.AnchorPoint = Vector2.new(0, 0)
                            Bolinha.Position = UDim2.fromOffset(X, Y)
                        end
                    end)

                    UserInputService.InputEnded:Connect(function(Input)
                        if not Arrastando or Input ~= EntradaAtiva then return end

                        Arrastando = false

                        if not FoiArrastada then
                            Janela.Visible = true
                            Bolinha.Visible = false
                        end

                        EntradaAtiva = nil
                        MovimentoInicial = nil
                        PosicaoInicial = nil
                    end)

                    Sistema.Bolinha = Bolinha
                    Sistema.Botao = Botao

                    return Sistema
                end

                return Minimizar

              end)(unpack(_vararg))
            end,
          }

          _modules['Panels/Estrutura/Painel.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                local Painel = {}

                function Painel.Criar(PlayerGui, Cores)
                    local UserInputService = game:GetService("UserInputService")
                    local TweenService = game:GetService("TweenService")

                    local ScreenGui = Instance.new("ScreenGui")
                    ScreenGui.Name = "TheEminence"
                    ScreenGui.ResetOnSpawn = false
                    ScreenGui.IgnoreGuiInset = true
                    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                    ScreenGui.Parent = PlayerGui

                    local Janela = Instance.new("Frame")
                    Janela.Name = "JanelaPrincipal"
                    Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                    Janela.BackgroundColor3 = Color3.fromRGB(9, 9, 13)
                    Janela.BorderSizePixel = 0
                    Janela.ClipsDescendants = true
                    Janela.Parent = ScreenGui

                    Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 10)
                    local Borda = Instance.new("UIStroke", Janela)
                    Borda.Name = "BordaNeon"
                    Borda.Color = Cores.RoxoNeon
                    Borda.Thickness = 1.5

                    -- Dois pontos de luz percorrem o contorno do painel.
                    local function CriarLuzBorda(Atraso)
                        local Luz = Instance.new("Frame")
                        Luz.Name = "LuzNeonMovel"
                        Luz.Size = UDim2.fromOffset(8, 8)
                        Luz.AnchorPoint = Vector2.new(0.5, 0.5)
                        Luz.Position = UDim2.fromOffset(8, 8)
                        Luz.BackgroundColor3 = Cores.Lavanda
                        Luz.BorderSizePixel = 0
                        Luz.ZIndex = 20
                        Luz.Parent = Janela
                        Instance.new("UICorner", Luz).CornerRadius = UDim.new(1, 0)
                        local Brilho = Instance.new("UIStroke", Luz)
                        Brilho.Color = Cores.RoxoNeon
                        Brilho.Thickness = 2

                        task.spawn(function()
                            task.wait(Atraso)
                            while Luz.Parent do
                                local Largura, Altura = Janela.AbsoluteSize.X, Janela.AbsoluteSize.Y
                                local Pontos = {
                                    UDim2.fromOffset(Largura - 8, 8),
                                    UDim2.fromOffset(Largura - 8, Altura - 8),
                                    UDim2.fromOffset(8, Altura - 8),
                                    UDim2.fromOffset(8, 8)
                                }
                                for _, Destino in ipairs(Pontos) do
                                    if not Luz.Parent then break end
                                    local Movimento = TweenService:Create(
                                        Luz,
                                        TweenInfo.new(1.35, Enum.EasingStyle.Linear),
                                        {Position = Destino}
                                    )
                                    Movimento:Play()
                                    Movimento.Completed:Wait()
                                end
                            end
                        end)
                    end

                    CriarLuzBorda(0)
                    CriarLuzBorda(1.35)

                    -- Layout proporcional: sidebar, cabeçalho e conteúdo acompanham a janela.
                    local function AtualizarTamanho()
                        local Camera = workspace.CurrentCamera
                        if not Camera then return end
                        local Tela = Camera.ViewportSize
                        local largura, altura

                        if Tela.X > Tela.Y then
                            -- Paisagem: painel compacto e centralizado.
                            largura = math.min(Tela.X * 0.46, 760)
                            altura = math.min(Tela.Y * 0.68, 500)
                        else
                            -- Retrato: usa mais largura, mas reduz bastante a altura.
                            largura = Tela.X * 0.86
                            altura = Tela.Y * 0.64
                        end

                        Janela.Size = UDim2.fromOffset(math.floor(largura), math.floor(altura))
                        if Janela.AnchorPoint == Vector2.new(0.5, 0.5) then
                            Janela.Position = UDim2.fromScale(0.5, 0.5)
                        end
                    end

                    AtualizarTamanho()
                    local Camera = workspace.CurrentCamera
                    if Camera then
                        Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
                    end

                    local Cabecalho = Instance.new("Frame")
                    Cabecalho.Name = "Cabecalho"
                    Cabecalho.Size = UDim2.new(0.77, 0, 0, 48)
                    Cabecalho.Position = UDim2.new(0.23, 0, 0, 0)
                    Cabecalho.BackgroundTransparency = 1
                    Cabecalho.BorderSizePixel = 0
                    Cabecalho.Active = true
                    Cabecalho.Parent = Janela

                    local Titulo = Instance.new("TextLabel")
                    Titulo.Name = "Titulo"
                    Titulo.Size = UDim2.new(1, -58, 1, 0)
                    Titulo.Position = UDim2.fromOffset(8, 0)
                    Titulo.BackgroundTransparency = 1
                    Titulo.Text = "THE EMINENCE"
                    Titulo.TextColor3 = Cores.Lavanda
                    Titulo.TextScaled = true
                    Titulo.Font = Enum.Font.GothamBold
                    Titulo.Parent = Cabecalho

                    local LimiteTitulo = Instance.new("UITextSizeConstraint")
                    LimiteTitulo.MinTextSize = 13
                    LimiteTitulo.MaxTextSize = 22
                    LimiteTitulo.Parent = Titulo

                    local Linha = Instance.new("Frame")
                    Linha.Name = "LinhaCabecalho"
                    Linha.Size = UDim2.new(1, -10, 0, 1)
                    Linha.Position = UDim2.new(0, 5, 1, -1)
                    Linha.BackgroundColor3 = Cores.RoxoEscuro
                    Linha.BackgroundTransparency = 0.25
                    Linha.BorderSizePixel = 0
                    Linha.Parent = Cabecalho

                    local Arrastando, EntradaAtiva, PosicaoInicial, MovimentoInicial = false, nil, nil, nil
                    Cabecalho.InputBegan:Connect(function(Input)
                        if Input.UserInputType == Enum.UserInputType.MouseButton1
                        or Input.UserInputType == Enum.UserInputType.Touch then
                            Arrastando = true
                            EntradaAtiva = Input
                            MovimentoInicial = Input.Position
                            PosicaoInicial = Janela.AbsolutePosition
                            Janela.AnchorPoint = Vector2.new(0, 0)
                        end
                    end)

                    UserInputService.InputChanged:Connect(function(Input)
                        if not Arrastando or not MovimentoInicial then return end
                        if Input.UserInputType ~= Enum.UserInputType.MouseMovement
                        and Input.UserInputType ~= Enum.UserInputType.Touch then return end
                        local Delta = Input.Position - MovimentoInicial
                        local CameraAtual = workspace.CurrentCamera
                        if not CameraAtual then return end
                        local Tela = CameraAtual.ViewportSize
                        local Tamanho = Janela.AbsoluteSize
                        local X = math.clamp(PosicaoInicial.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                        local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                        Janela.Position = UDim2.fromOffset(X, Y)
                    end)

                    UserInputService.InputEnded:Connect(function(Input)
                        if Arrastando and (Input == EntradaAtiva or Input.UserInputType == Enum.UserInputType.MouseButton1) then
                            Arrastando, EntradaAtiva, MovimentoInicial, PosicaoInicial = false, nil, nil, nil
                        end
                    end)

                    local Conteudo = Instance.new("Frame")
                    Conteudo.Name = "Conteudo"
                    Conteudo.Size = UDim2.new(0.75, -8, 1, -58)
                    Conteudo.Position = UDim2.new(0.24, 4, 0, 52)
                    Conteudo.BackgroundTransparency = 1
                    Conteudo.BorderSizePixel = 0
                    Conteudo.ClipsDescendants = true
                    Conteudo.Parent = Janela

                    Painel.ScreenGui = ScreenGui
                    Painel.Janela = Janela
                    Painel.Cabecalho = Cabecalho
                    Painel.Titulo = Titulo
                    Painel.Conteudo = Conteudo
                    return Painel
                end

                return Painel
              end)(unpack(_vararg))
            end,
          }

          _modules['Panels/Estrutura/Sidebar.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                local Sidebar = {}

                function Sidebar.Criar(Painel, Cores)
                    local Barra = Instance.new("Frame")
                    Barra.Name = "Sidebar"
                    Barra.Size = UDim2.new(0.23, 0, 1, 0)
                    Barra.Position = UDim2.new(0, 0, 0, 0)
                    Barra.BackgroundColor3 = Color3.fromRGB(17, 16, 22)
                    Barra.BorderSizePixel = 0
                    Barra.ClipsDescendants = true
                    Barra.Parent = Painel
                    Instance.new("UICorner", Barra).CornerRadius = UDim.new(0, 10)

                    local Imagem = Instance.new("ImageLabel")
                    Imagem.Name = "ImagemLogo"
                    Imagem.Size = UDim2.new(0.48, 0, 0, 0)
                    Imagem.Position = UDim2.new(0.26, 0, 0, 12)
                    Imagem.BackgroundTransparency = 1
                    Imagem.Image = "rbxassetid://16372539870"
                    Imagem.ScaleType = Enum.ScaleType.Fit
                    Imagem.Parent = Barra
                    local Proporcao = Instance.new("UIAspectRatioConstraint")
                    Proporcao.AspectRatio = 1
                    Proporcao.Parent = Imagem

                    local Nome = Instance.new("TextLabel")
                    Nome.Name = "NomeLogo"
                    Nome.Size = UDim2.new(1, -8, 0, 26)
                    Nome.Position = UDim2.new(0, 4, 0, 0.0)
                    Nome.BackgroundTransparency = 1
                    Nome.Text = "SHADOW GARDEN"
                    Nome.TextColor3 = Cores.Lavanda
                    Nome.TextScaled = true
                    Nome.Font = Enum.Font.GothamBold
                    Nome.Parent = Barra
                    local LimiteNome = Instance.new("UITextSizeConstraint")
                    LimiteNome.MinTextSize = 8
                    LimiteNome.MaxTextSize = 13
                    LimiteNome.Parent = Nome

                    local Separador = Instance.new("Frame")
                    Separador.Name = "Separador"
                    Separador.Size = UDim2.new(0.8, 0, 0, 1)
                    Separador.Position = UDim2.new(0.1, 0, 0, 0)
                    Separador.BackgroundColor3 = Cores.RoxoEscuro
                    Separador.BorderSizePixel = 0
                    Separador.Parent = Barra

                    local Lista = Instance.new("ScrollingFrame")
                    Lista.Name = "ListaCategorias"
                    Lista.Size = UDim2.new(1, -10, 1, -8)
                    Lista.Position = UDim2.new(0, 5, 0, 4)
                    Lista.BackgroundTransparency = 1
                    Lista.BorderSizePixel = 0
                    Lista.ScrollingDirection = Enum.ScrollingDirection.Y
                    Lista.ScrollBarThickness = 3
                    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                    Lista.Parent = Barra

                    -- O topo da lista acompanha o espaço usado pela identidade visual.
                    local function AtualizarSidebar()
                        local largura = Barra.AbsoluteSize.X
                        local escala = math.clamp(largura / 155, 0.72, 1.25)
                        local lado = math.floor(largura * 0.48)
                        Imagem.Size = UDim2.fromOffset(lado, lado)
                        Imagem.Position = UDim2.new(0.5, -lado / 2, 0, math.floor(12 * escala))
                        Nome.Position = UDim2.new(0, 4, 0, math.floor((12 + lado + 5) * escala))
                        Nome.Size = UDim2.new(1, -8, 0, math.floor(25 * escala))
                        Separador.Position = UDim2.new(0.1, 0, 0, math.floor((42 + lado) * escala))
                        Lista.Position = UDim2.new(0, 5, 0, math.floor((48 + lado) * escala))
                        Lista.Size = UDim2.new(1, -10, 1, -math.floor((54 + lado) * escala))
                    end
                    Barra:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarSidebar)
                    AtualizarSidebar()

                    Sidebar.Barra = Barra
                    Sidebar.Imagem = Imagem
                    Sidebar.Nome = Nome
                    Sidebar.Lista = Lista
                    return Sidebar
                end

                return Sidebar
              end)(unpack(_vararg))
            end,
          }

          _modules['Scripts/Automacao/AutoMaterial.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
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

              end)(unpack(_vararg))
            end,
          }

          _modules['Scripts/Automacao/Farmador.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                local Players = game:GetService("Players")
                local TweenService = game:GetService("TweenService")

                local MapaDrops = {
                    ["Raw Metal"]    = "Marine",
                    ["Hemp Rope"]    = "Marine",
                    ["Canvas Scrap"] = "Marine",
                    ["Pine Tar"]     = "Marine",
                    ["Seashell"]     = "Marine",
                }
                local LocalPlayer = Players.LocalPlayer

                local Farmador = {}

                local Config = {
                    VelocidadeVoo = 80,
                    DistanciaAtaque = 10,
                    AlturaVoo = 5,
                    TempoMaxFarm = 45,
                    IntervaloAtaque = 0.3,
                    RaioProcuraNPC = 500,
                }

                local Voo = {
                    Ativo = false,
                    HRP = nil,
                    Tween = nil,
                }

                local EmExecucao = false

                function Farmador.IniciarVoo()
                    if Voo.Ativo then return true end

                    local char = LocalPlayer.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if not hrp then return false end

                    local humanoid = char:FindFirstChildOfClass("Humanoid")
                    if humanoid then
                        humanoid.PlatformStand = true
                    end

                    Voo.Ativo = true
                    Voo.HRP = hrp
                    return true
                end

                function Farmador.PararVoo()
                    Voo.Ativo = false

                    if Voo.Tween then
                        Voo.Tween:Cancel()
                        Voo.Tween = nil
                    end

                    Voo.HRP = nil

                    local char = LocalPlayer.Character
                    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
                    if humanoid then
                        humanoid.PlatformStand = false
                    end
                end

                function Farmador.VoarPara(Posicao)
                    if not Voo.Ativo or not Voo.HRP or not Voo.HRP.Parent then return end

                    local distancia = (Voo.HRP.Position - Posicao).Magnitude
                    if distancia < 2 then return end

                    if Voo.Tween then
                        Voo.Tween:Cancel()
                    end

                    local tempo = distancia / Config.VelocidadeVoo
                    Voo.Tween = TweenService:Create(
                        Voo.HRP,
                        TweenInfo.new(tempo, Enum.EasingStyle.Linear),
                        { CFrame = CFrame.new(Posicao) }
                    )
                    Voo.Tween:Play()
                end

                function Farmador.AcharNPC(NomeMaterial)
                    local prefixo = MapaDrops.ObterNPC(NomeMaterial)
                    if not prefixo then return nil end

                    local playability = workspace:FindFirstChild("Playability")
                    local pastaInimigos = playability and playability:FindFirstChild("Enemys")
                    if not pastaInimigos then return nil end

                    local char = LocalPlayer.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if not hrp then return nil end

                    local melhorNPC, menorDistancia = nil, math.huge

                    for _, obj in ipairs(pastaInimigos:GetChildren()) do
                        if MapaDrops.CombinaNome(obj.Name, prefixo) then
                            local humanoid = obj:FindFirstChildOfClass("Humanoid")
                            local hrpNPC = obj:FindFirstChild("HumanoidRootPart")

                            if humanoid and hrpNPC and humanoid.Health > 0 then
                                local distancia = (hrp.Position - hrpNPC.Position).Magnitude
                                if distancia < menorDistancia and distancia <= Config.RaioProcuraNPC then
                                    menorDistancia = distancia
                                    melhorNPC = obj
                                end
                            end
                        end
                    end

                    return melhorNPC
                end

                local function Atacar()
                    local char = LocalPlayer.Character
                    if not char then return end

                    local ferramenta = char:FindFirstChildWhichIsA("Tool")
                    if ferramenta then
                        pcall(function()
                            ferramenta:Activate()
                        end)
                    end
                end

                function Farmador.Farmar(NomeMaterial)
                    if EmExecucao then return end

                    local NPC = Farmador.AcharNPC(NomeMaterial)
                    if not NPC then
                        warn("[Farmador] Nenhum NPC encontrado para: " .. tostring(NomeMaterial))
                        return
                    end

                    if not Farmador.IniciarVoo() then
                        warn("[Farmador] Personagem ou HumanoidRootPart não encontrado.")
                        return
                    end

                    EmExecucao = true
                    print("[Farmador] Indo atrás de: " .. NPC.Name)

                    local inicio = os.clock()
                    local morreu = false

                    while EmExecucao and os.clock() - inicio < Config.TempoMaxFarm do
                        if not NPC.Parent then
                            morreu = true
                            break
                        end

                        local humanoid = NPC:FindFirstChildOfClass("Humanoid")
                        local hrpNPC = NPC:FindFirstChild("HumanoidRootPart")

                        if not humanoid or humanoid.Health <= 0 then
                            morreu = true
                            break
                        end

                        local char = LocalPlayer.Character
                        local hrp = char and char:FindFirstChild("HumanoidRootPart")

                        if not hrp then
                            break
                        elseif hrpNPC then
                            local distancia = (hrp.Position - hrpNPC.Position).Magnitude

                            if distancia > Config.DistanciaAtaque then
                                Farmador.VoarPara(hrpNPC.Position + Vector3.new(0, Config.AlturaVoo, 0))
                            else
                                Atacar()
                                task.wait(Config.IntervaloAtaque)
                            end
                        end

                        task.wait(0.1)
                    end

                    EmExecucao = false
                    Farmador.PararVoo()

                    if morreu then
                        print("[Farmador] NPC derrotado ou removido.")
                    end
                end

                function Farmador.Parar()
                    EmExecucao = false
                    Farmador.PararVoo()
                end

                return Farmador

              end)(unpack(_vararg))
            end,
          }

          _modules['Scripts/Automacao/MapaDrops.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                -- MapaDrops.lua
                -- Mapeia: "Nome do material" -> "Prefixo do nome do NPC"
                -- O script procura qualquer inimigo cujo nome COMECE com esse prefixo.

                local MapaDrops = {
                    -- ===== SOLMAR ISLAND =====
                    ["Raw Metal"]    = "Marine Recruit",
                    ["Hemp Rope"]    = "Marine Recruit",
                    ["Canvas Scrap"] = "Marine Recruit",
                    ["Pine Tar"]     = "Marine Recruit",
                    ["Seashell"]     = "Marine Recruit",

                    -- Adicione conforme for descobrindo outros NPCs:
                    -- ["Iron Rivets"] = "Marine Corporal",
                    -- ["Wood"]        = "Forest Spirit",
                    -- etc...
                }

                -- Retorna o prefixo de NPC que dropa o material, ou nil
                function MapaDrops.ObterNPC(NomeMaterial)
                    return MapaDrops[NomeMaterial]
                end

                -- Verifica se um objeto do workspace é o NPC desejado
                function MapaDrops.CombinaNome(NomeObjeto, Prefixo)
                    if not NomeObjeto or not Prefixo then return false end
                    -- "Marine Recruit_397" começa com "Marine Recruit"
                    return string.sub(NomeObjeto, 1, #Prefixo) == Prefixo
                end

                return MapaDrops

              end)(unpack(_vararg))
            end,
          }

          _modules['Scripts/Personalizados/AutoFarm.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                -- SHADOW GARDEN - AUTO FARM PERSONALIZADO
                -- Controlado pelos métodos Iniciar() e Parar() da interface.

                local Players = game:GetService("Players")
                local VirtualUser = game:GetService("VirtualUser")

                local AutoFarm = {}
                local Ativo = false
                local Player = Players.LocalPlayer

                local function ObterRoot()
                    if not Player then return nil end
                    local Personagem = Player.Character or Player.CharacterAdded:Wait()
                    return Personagem:FindFirstChild("HumanoidRootPart")
                end

                local function EncontrarInimigo(Root)
                    local Pasta = workspace:FindFirstChild("Enemies")
                    if not Pasta or not Root then return nil end

                    local MaisProximo, MenorDistancia = nil, math.huge
                    for _, Mob in ipairs(Pasta:GetChildren()) do
                        local Humanoid = Mob:FindFirstChildOfClass("Humanoid")
                        local MobRoot = Mob:FindFirstChild("HumanoidRootPart")
                        if Humanoid and MobRoot and Humanoid.Health > 0 then
                            local Distancia = (MobRoot.Position - Root.Position).Magnitude
                            if Distancia < MenorDistancia then
                                MenorDistancia = Distancia
                                MaisProximo = Mob
                            end
                        end
                    end
                    return MaisProximo
                end

                local function Atacar()
                    pcall(function()
                        VirtualUser:Button1Down(Vector2.new(0, 0))
                        task.wait(0.1)
                        VirtualUser:Button1Up(Vector2.new(0, 0))
                    end)
                end

                function AutoFarm.Iniciar()
                    if Ativo then return true end
                    if not Player then return false end

                    Ativo = true
                    task.spawn(function()
                        while Ativo do
                            local Root = ObterRoot()
                            if not Root then
                                task.wait(0.5)
                                continue
                            end

                            local Mob = EncontrarInimigo(Root)
                            local Humanoid = Mob and Mob:FindFirstChildOfClass("Humanoid")
                            local MobRoot = Mob and Mob:FindFirstChild("HumanoidRootPart")

                            if Mob and Humanoid and MobRoot and Humanoid.Health > 0 then
                                pcall(function()
                                    Root.CFrame = MobRoot.CFrame * CFrame.new(0, 3, 3)
                                end)

                                while Ativo and Mob.Parent and Humanoid.Parent and Humanoid.Health > 0 do
                                    if not ObterRoot() then break end
                                    Atacar()
                                    task.wait(0.2)
                                end
                            else
                                task.wait(0.5)
                            end
                        end
                    end)
                    return true
                end

                function AutoFarm.Parar()
                    Ativo = false
                end

                function AutoFarm.EstaAtivo()
                    return Ativo
                end

                return AutoFarm

              end)(unpack(_vararg))
            end,
          }

          _modules['Sistemas/Configuracoes.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                local Configuracoes = {}

                function Configuracoes.Criar(Pagina, Cores, Janela)

                    local Sistema = {}
                    local Camera = workspace.CurrentCamera
                    local TamanhoAtual = "Grande"

                    local Titulo = Instance.new("TextLabel")
                    Titulo.Name = "TituloConfiguracoes"
                    Titulo.Size = UDim2.new(1, -20, 0, 40)
                    Titulo.Position = UDim2.new(0, 10, 0, 5)
                    Titulo.BackgroundTransparency = 1
                    Titulo.Text = "CONFIGURAÇÕES"
                    Titulo.TextColor3 = Cores.Lavanda
                    Titulo.TextSize = 20
                    Titulo.Font = Enum.Font.GothamBold
                    Titulo.TextXAlignment = Enum.TextXAlignment.Left
                    Titulo.Parent = Pagina

                    local Lista = Instance.new("ScrollingFrame")
                    Lista.Name = "ListaOpcoes"
                    Lista.Size = UDim2.new(1, -20, 1, -60)
                    Lista.Position = UDim2.new(0, 10, 0, 50)
                    Lista.BackgroundTransparency = 1
                    Lista.BorderSizePixel = 0
                    Lista.ScrollBarThickness = 3
                    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                    Lista.Parent = Pagina

                    local Layout = Instance.new("UIListLayout")
                    Layout.Padding = UDim.new(0, 10)
                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                    Layout.Parent = Lista

                    local function CriarCartao(Nome, Altura, Ordem)
                        local Cartao = Instance.new("Frame")
                        Cartao.Name = Nome
                        Cartao.Size = UDim2.new(1, -5, 0, Altura)
                        Cartao.BackgroundColor3 = Cores.FundoSecundario
                        Cartao.BorderSizePixel = 0
                        Cartao.LayoutOrder = Ordem
                        Cartao.Parent = Lista
                        Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                        local Borda = Instance.new("UIStroke")
                        Borda.Color = Cores.RoxoEscuro
                        Borda.Thickness = 1
                        Borda.Transparency = 0.45
                        Borda.Parent = Cartao
                        return Cartao
                    end

                    local CartaoTamanho = CriarCartao("TamanhoDoPainel", 112, 1)

                    local NomeTamanho = Instance.new("TextLabel")
                    NomeTamanho.Size = UDim2.new(1, -20, 0, 25)
                    NomeTamanho.Position = UDim2.fromOffset(12, 8)
                    NomeTamanho.BackgroundTransparency = 1
                    NomeTamanho.Text = "Tamanho do painel"
                    NomeTamanho.TextColor3 = Cores.TextoPrincipal
                    NomeTamanho.TextSize = 14
                    NomeTamanho.Font = Enum.Font.GothamBold
                    NomeTamanho.TextXAlignment = Enum.TextXAlignment.Left
                    NomeTamanho.Parent = CartaoTamanho

                    local BotoesTamanho = Instance.new("Frame")
                    BotoesTamanho.Size = UDim2.new(1, -20, 0, 42)
                    BotoesTamanho.Position = UDim2.fromOffset(10, 54)
                    BotoesTamanho.BackgroundTransparency = 1
                    BotoesTamanho.Parent = CartaoTamanho

                    local LinhaBotoes = Instance.new("UIListLayout")
                    LinhaBotoes.FillDirection = Enum.FillDirection.Horizontal
                    LinhaBotoes.HorizontalAlignment = Enum.HorizontalAlignment.Left
                    LinhaBotoes.VerticalAlignment = Enum.VerticalAlignment.Center
                    LinhaBotoes.Padding = UDim.new(0, 8)
                    LinhaBotoes.Parent = BotoesTamanho

                    local Botoes = {}

                    local function AplicarTamanho(Nome)
                        Camera = workspace.CurrentCamera
                        if not Camera or not Janela then return end

                        local Tela = Camera.ViewportSize
                        local FatorLargura, FatorAltura

                        if Tela.X < 800 then
                            if Nome == "Grande" then
                                FatorLargura, FatorAltura = 0.96, 0.82
                            elseif Nome == "Médio" then
                                FatorLargura, FatorAltura = 0.88, 0.74
                            else
                                FatorLargura, FatorAltura = 0.78, 0.66
                            end
                        else
                            if Nome == "Grande" then
                                FatorLargura, FatorAltura = math.min(0.58, 900 / Tela.X), math.min(0.70, 620 / Tela.Y)
                            elseif Nome == "Médio" then
                                FatorLargura, FatorAltura = 0.48, 0.58
                            else
                                FatorLargura, FatorAltura = 0.40, 0.48
                            end
                        end

                        Janela.Size = UDim2.fromOffset(
                            math.floor(Tela.X * FatorLargura),
                            math.floor(Tela.Y * FatorAltura)
                        )
                        Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                        Janela.Position = UDim2.fromScale(0.5, 0.5)
                        TamanhoAtual = Nome
                    end

                    local function AtualizarBotoes()
                        for Nome, Botao in pairs(Botoes) do
                            local Selecionado = Nome == TamanhoAtual
                            Botao.BackgroundColor3 = Selecionado and Cores.RoxoNeon or Cores.FundoPainel
                            Botao.TextColor3 = Cores.TextoPrincipal
                        end
                    end

                    for _, Nome in ipairs({"Grande", "Médio", "Pequeno"}) do
                        local Botao = Instance.new("TextButton")
                        Botao.Name = "Tamanho" .. Nome
                        Botao.Size = UDim2.new(1/3, -6, 1, 0)
                        Botao.BackgroundColor3 = Nome == TamanhoAtual and Cores.RoxoNeon or Cores.FundoPainel
                        Botao.Text = Nome
                        Botao.TextColor3 = Cores.TextoPrincipal
                        Botao.TextScaled = true
                        Botao.Font = Enum.Font.GothamBold
                        local LimiteTexto = Instance.new("UITextSizeConstraint")
                        LimiteTexto.MinTextSize = 9
                        LimiteTexto.MaxTextSize = 13
                        LimiteTexto.Parent = Botao
                        Botao.AutoButtonColor = true
                        Botao.Parent = BotoesTamanho
                        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
                        Botoes[Nome] = Botao

                        Botao.Activated:Connect(function()
                            AplicarTamanho(Nome)
                            AtualizarBotoes()
                        end)
                    end

                    local Opcoes = {
                        {Nome = "Idioma", Descricao = "Idioma da interface", Simbolo = "A"},
                        {Nome = "Tema", Descricao = "Personalização visual", Simbolo = "✦"},
                        {Nome = "Efeitos", Descricao = "Efeitos visuais do painel", Simbolo = "✧"}
                    }

                    for Ordem, Dados in ipairs(Opcoes) do
                        local Cartao = CriarCartao(Dados.Nome, 65, Ordem + 1)

                        local Icone = Instance.new("TextLabel")
                        Icone.Size = UDim2.fromOffset(36, 36)
                        Icone.Position = UDim2.new(0, 12, 0.5, -18)
                        Icone.BackgroundColor3 = Cores.FundoPainel
                        Icone.Text = Dados.Simbolo
                        Icone.TextColor3 = Cores.RoxoNeon
                        Icone.TextSize = 19
                        Icone.Font = Enum.Font.GothamBold
                        Icone.Parent = Cartao
                        Instance.new("UICorner", Icone).CornerRadius = UDim.new(0, 8)

                        local Texto = Instance.new("TextLabel")
                        Texto.Size = UDim2.new(1, -85, 0, 25)
                        Texto.Position = UDim2.new(0, 60, 0, 9)
                        Texto.BackgroundTransparency = 1
                        Texto.Text = Dados.Nome
                        Texto.TextColor3 = Cores.TextoPrincipal
                        Texto.TextSize = 14
                        Texto.Font = Enum.Font.GothamBold
                        Texto.TextXAlignment = Enum.TextXAlignment.Left
                        Texto.Parent = Cartao

                        local Subtexto = Instance.new("TextLabel")
                        Subtexto.Size = UDim2.new(1, -85, 0, 20)
                        Subtexto.Position = UDim2.new(0, 60, 0, 34)
                        Subtexto.BackgroundTransparency = 1
                        Subtexto.Text = Dados.Descricao
                        Subtexto.TextColor3 = Cores.TextoSecundario
                        Subtexto.TextSize = 11
                        Subtexto.Font = Enum.Font.Gotham
                        Subtexto.TextXAlignment = Enum.TextXAlignment.Left
                        Subtexto.Parent = Cartao
                    end

                    Sistema.AplicarTamanho = AplicarTamanho
                    Sistema.TamanhoAtual = function() return TamanhoAtual end

                    return Sistema
                end

                return Configuracoes

              end)(unpack(_vararg))
            end,
          }

          _modules['Sistemas/Navegacao.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                local Navegacao = {}

                function Navegacao.Criar(Conteudo, Cores)

                    local Sistema = {}

                    Sistema.Paginas = {}
                    Sistema.PaginaAtual = nil

                    -- CATEGORIAS VISÍVEIS NA BARRA LATERAL.
                    -- Farm e Teleporte ficam ocultos temporariamente;
                    -- suas páginas e módulos continuam preservados no projeto.

                    Sistema.Categorias = {
                        "Inicio",
                        "Farm",
                        "Combate",
                        "Inventario",
                        "Missoes",
                        "Configuracoes"
                    }

                    -- TODAS AS PÁGINAS, INCLUSIVE AS TEMPORARIAMENTE OCULTAS.
                    Sistema.PaginasInternas = {
                        "Inicio",
                        "Farm",
                        "Combate",
                        "Teleporte",
                        "Inventario",
                        "Missoes",
                        "Configuracoes"
                    }

                    -- CRIAR PÁGINA

                    function Sistema.CriarPagina(Nome)

                        if Sistema.Paginas[Nome] then
                            warn("Página já existe: " .. Nome)
                            return Sistema.Paginas[Nome]
                        end

                        local Pagina = Instance.new("Frame")
                        Pagina.Name = Nome .. "Frame"
                        Pagina.Size = UDim2.new(1, 0, 1, 0)
                        Pagina.Position = UDim2.new(0, 0, 0, 0)
                        Pagina.BackgroundTransparency = 1
                        Pagina.BorderSizePixel = 0
                        Pagina.Visible = false
                        Pagina.Parent = Conteudo

                        Sistema.Paginas[Nome] = Pagina

                        return Pagina
                    end

                    -- TROCAR PÁGINA

                    function Sistema.TrocarPagina(Nome)

                        local Pagina = Sistema.Paginas[Nome]

                        if not Pagina then
                            warn("Página não encontrada: " .. tostring(Nome))
                            return
                        end

                        for _, OutraPagina in pairs(Sistema.Paginas) do
                            OutraPagina.Visible = false
                        end

                        Pagina.Visible = true
                        Sistema.PaginaAtual = Nome

                        return Pagina
                    end

                    -- CRIAR TODAS AS PÁGINAS.
                    -- A barra lateral usa somente Sistema.Categorias.

                    for _, Nome in ipairs(Sistema.PaginasInternas) do
                        Sistema.CriarPagina(Nome)
                    end

                    -- PÁGINA INICIAL

                    Sistema.TrocarPagina("Inicio")

                    return Sistema
                end

                return Navegacao

              end)(unpack(_vararg))
            end,
          }

          _modules['Sistemas/Notificacoes.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)
                local Notificacoes = {}

                function Notificacoes.Criar(ScreenGui, Cores)

                    local Sistema = {}
                    local TweenService = game:GetService("TweenService")
                    local Debris = game:GetService("Debris")

                    local Container = Instance.new("Frame")
                    Container.Name = "CentralNotificacoes"
                    Container.Size = UDim2.fromOffset(300, 360)
                    Container.Position = UDim2.new(1, -316, 0, 18)
                    Container.BackgroundTransparency = 1
                    Container.BorderSizePixel = 0
                    Container.Parent = ScreenGui

                    local Lista = Instance.new("UIListLayout")
                    Lista.Padding = UDim.new(0, 8)
                    Lista.SortOrder = Enum.SortOrder.LayoutOrder
                    Lista.VerticalAlignment = Enum.VerticalAlignment.Top
                    Lista.Parent = Container

                    local Icones = {
                        Sucesso = "rbxassetid://6031094676",
                        Alerta = "rbxassetid://14457900265",
                        Erro = "rbxassetid://2592670449",
                        Info = "rbxassetid://6031075931"
                    }

                    function Sistema.Enviar(Mensagem, Tipo)
                        Tipo = Tipo or "Info"

                        local Cartao = Instance.new("Frame")
                        Cartao.Name = "Notificacao"
                        Cartao.Size = UDim2.new(1, 0, 0, 66)
                        Cartao.BackgroundColor3 = Cores.FundoPainel
                        Cartao.BackgroundTransparency = 0.08
                        Cartao.BorderSizePixel = 0
                        Cartao.ClipsDescendants = true
                        Cartao.Parent = Container
                        Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                        local Borda = Instance.new("UIStroke")
                        Borda.Color = Tipo == "Erro" and Color3.fromRGB(210, 65, 75)
                            or (Tipo == "Alerta" and Color3.fromRGB(225, 160, 65) or Cores.RoxoNeon)
                        Borda.Thickness = 1.2
                        Borda.Parent = Cartao

                        local Imagem = Instance.new("ImageLabel")
                        Imagem.Name = "ImagemAlerta"
                        Imagem.Size = UDim2.fromOffset(38, 38)
                        Imagem.Position = UDim2.new(0, 12, 0.5, -19)
                        Imagem.BackgroundTransparency = 1
                        Imagem.Image = Icones[Tipo] or Icones.Info
                        Imagem.ScaleType = Enum.ScaleType.Fit
                        Imagem.Parent = Cartao

                        local Texto = Instance.new("TextLabel")
                        Texto.Name = "Mensagem"
                        Texto.Size = UDim2.new(1, -64, 1, -12)
                        Texto.Position = UDim2.fromOffset(58, 6)
                        Texto.BackgroundTransparency = 1
                        Texto.Text = tostring(Mensagem)
                        Texto.TextColor3 = Cores.TextoPrincipal
                        Texto.TextSize = 13
                        Texto.Font = Enum.Font.GothamBold
                        Texto.TextWrapped = true
                        Texto.TextXAlignment = Enum.TextXAlignment.Left
                        Texto.TextYAlignment = Enum.TextYAlignment.Center
                        Texto.Parent = Cartao

                        Cartao.BackgroundTransparency = 1
                        Borda.Transparency = 1
                        Imagem.ImageTransparency = 1
                        Texto.TextTransparency = 1

                        TweenService:Create(Cartao, TweenInfo.new(0.2), {
                            BackgroundTransparency = 0.08
                        }):Play()
                        TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 0}):Play()
                        TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 0}):Play()
                        TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 0}):Play()

                        task.delay(3.8, function()
                            if not Cartao.Parent then return end
                            local Saida = TweenService:Create(Cartao, TweenInfo.new(0.2), {
                                BackgroundTransparency = 1
                            })
                            TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 1}):Play()
                            TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 1}):Play()
                            TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
                            Saida:Play()
                            Saida.Completed:Wait()
                            Cartao:Destroy()
                        end)

                        Debris:AddItem(Cartao, 5)
                        return Cartao
                    end

                    Sistema.Container = Container
                    return Sistema
                end

                return Notificacoes

              end)(unpack(_vararg))
            end,
          }

          _modules['bundle_final.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)

                return (function(oldRequire, ...)
                  local _vararg = { ... }
                  local _modules = {}

                  local require = function(path)
                    if _modules[path] == nil then
                      local fallback
                      pcall(function()
                        fallback = oldRequire(path)
                      end)
                      if typeof(fallback) ~= 'nil' then
                        return fallback
                      end
                      error('[bundler] module not found: ' .. path)
                    end

                    local mod = _modules[path]
                    if mod.cached then
                      return mod.value
                    end

                    mod.value = mod.load()
                    mod.cached = true
                    return mod.value
                  end

                  _modules['Animacoes/Botoes.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        
                        local Botoes = {}
                        
                        local TweenService = game:GetService("TweenService")
                        
                        function Botoes.Aplicar(Botao, Cores)
                        
                            local Original = Botao.BackgroundColor3
                        
                            local Entrar = TweenService:Create(
                                Botao,
                                TweenInfo.new(0.18),
                                {
                                    BackgroundColor3 = Cores.RoxoEscuro
                                }
                            )
                        
                            local Sair = TweenService:Create(
                                Botao,
                                TweenInfo.new(0.18),
                                {
                                    BackgroundColor3 = Original
                                }
                            )
                        
                            Botao.MouseEnter:Connect(function()
                                Entrar:Play()
                            end)
                        
                            Botao.MouseLeave:Connect(function()
                                Sair:Play()
                            end)
                        
                            Botao.MouseButton1Down:Connect(function()
                                Botao.Size = UDim2.new(
                                    Botao.Size.X.Scale,
                                    Botao.Size.X.Offset - 2,
                                    Botao.Size.Y.Scale,
                                    Botao.Size.Y.Offset - 2
                                )
                            end)
                        
                            Botao.MouseButton1Up:Connect(function()
                                Botao.Size = UDim2.new(
                                    Botao.Size.X.Scale,
                                    Botao.Size.X.Offset + 2,
                                    Botao.Size.Y.Scale,
                                    Botao.Size.Y.Offset + 2
                                )
                            end)
                        end
                        
                        return Botoes

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Animacoes/Entrada.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        
                        local Entrada = {}
                        
                        local TweenService = game:GetService("TweenService")
                        
                        function Entrada.Executar(Janela)
                        
                            Janela.Visible = true
                        
                            local TamanhoOriginal = Janela.Size
                            local PosicaoOriginal = Janela.Position
                        
                            Janela.Size = UDim2.new(
                                TamanhoOriginal.X.Scale,
                                TamanhoOriginal.X.Offset - 40,
                                TamanhoOriginal.Y.Scale,
                                TamanhoOriginal.Y.Offset - 40
                            )
                        
                            Janela.Position = UDim2.new(
                                PosicaoOriginal.X.Scale,
                                PosicaoOriginal.X.Offset + 20,
                                PosicaoOriginal.Y.Scale,
                                PosicaoOriginal.Y.Offset + 20
                            )
                        
                            Janela.BackgroundTransparency = 1
                        
                            local Animacao = TweenService:Create(
                                Janela,
                                TweenInfo.new(
                                    0.45,
                                    Enum.EasingStyle.Quint,
                                    Enum.EasingDirection.Out
                                ),
                                {
                                    Size = TamanhoOriginal,
                                    Position = PosicaoOriginal,
                                    BackgroundTransparency = 0
                                }
                            )
                        
                            Animacao:Play()
                        
                            return Animacao
                        end
                        
                        return Entrada

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Animacoes/Saida.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        
                        local Saida = {}
                        
                        local TweenService = game:GetService("TweenService")
                        
                        function Saida.Executar(Janela)
                        
                            local TamanhoOriginal = Janela.Size
                        
                            local Animacao = TweenService:Create(
                                Janela,
                                TweenInfo.new(
                                    0.35,
                                    Enum.EasingStyle.Quint,
                                    Enum.EasingDirection.In
                                ),
                                {
                                    Size = UDim2.new(
                                        TamanhoOriginal.X.Scale,
                                        TamanhoOriginal.X.Offset - 30,
                                        TamanhoOriginal.Y.Scale,
                                        TamanhoOriginal.Y.Offset - 30
                                    ),
                                    BackgroundTransparency = 1
                                }
                            )
                        
                            Animacao:Play()
                        
                            Animacao.Completed:Connect(function()
                                Janela.Visible = false
                                Janela.Size = TamanhoOriginal
                                Janela.BackgroundTransparency = 0
                            end)
                        
                            return Animacao
                        end
                        
                        return Saida

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Animacoes/Transicoes.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        
                        local Transicoes = {}
                        
                        local TweenService = game:GetService("TweenService")
                        
                        local Duracao = 0.22
                        local EmTransicao = false
                        
                        function Transicoes.Executar(PaginaAntiga, PaginaNova)
                        
                            if EmTransicao then
                                return
                            end
                        
                            if not PaginaNova or PaginaAntiga == PaginaNova then
                                return
                            end
                        
                            EmTransicao = true
                        
                            local Info = TweenInfo.new(
                                Duracao,
                                Enum.EasingStyle.Quint,
                                Enum.EasingDirection.Out
                            )
                        
                            -- SAÍDA DA PÁGINA ATUAL
                        
                            if PaginaAntiga then
                        
                                local PosicaoOriginal = PaginaAntiga.Position
                        
                                local Saida = TweenService:Create(
                                    PaginaAntiga,
                                    Info,
                                    {
                                        Position = PosicaoOriginal + UDim2.fromOffset(-18, 0)
                                    }
                                )
                        
                                Saida:Play()
                                Saida.Completed:Wait()
                        
                                PaginaAntiga.Visible = false
                                PaginaAntiga.Position = PosicaoOriginal
                            end
                        
                            -- ENTRADA DA NOVA PÁGINA
                        
                            local PosicaoOriginal = PaginaNova.Position
                        
                            PaginaNova.Position = PosicaoOriginal + UDim2.fromOffset(18, 0)
                            PaginaNova.Visible = true
                        
                            local Entrada = TweenService:Create(
                                PaginaNova,
                                Info,
                                {
                                    Position = PosicaoOriginal
                                }
                            )
                        
                            Entrada:Play()
                            Entrada.Completed:Wait()
                        
                            EmTransicao = false
                        end
                        
                        return Transicoes

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Config/Cores.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        
                        local Cores = {
                        
                            -- Fundos
                            FundoPrincipal = Color3.fromRGB(9, 9, 11),
                            FundoSecundario = Color3.fromRGB(15, 15, 20),
                            FundoPainel = Color3.fromRGB(18, 18, 25),
                        
                            -- Roxos
                            RoxoNeon = Color3.fromRGB(168, 85, 247),
                            RoxoEscuro = Color3.fromRGB(107, 33, 168),
                            Lavanda = Color3.fromRGB(233, 213, 255),
                        
                            -- Textos
                            TextoPrincipal = Color3.fromRGB(255, 255, 255),
                            TextoSecundario = Color3.fromRGB(170, 170, 180),
                        
                            -- Bordas e destaques
                            Borda = Color3.fromRGB(90, 35, 130),
                            Destaque = Color3.fromRGB(190, 100, 255),
                        
                        }
                        
                        return Cores

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Main.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        -- SHADOW GARDEN
                        -- Ponto de entrada da interface modular.

                        local Players = game:GetService("Players")
                        local Player = Players.LocalPlayer
                        if not Player then
                            error("SHADOW GARDEN precisa ser iniciado por um LocalScript.")
                        end

                        local PlayerGui = Player:WaitForChild("PlayerGui")

                        -- CONFIGURAÇÕES
                        local Cores = require("Config/Cores")

                        -- INTERFACE
                        local Painel = require("Panels/Estrutura/Painel")
                        local Sidebar = require("Panels/Estrutura/Sidebar")
                        local CriadorBotoes = require("Panels/Componentes/Botoes")
                        local Minimizar = require("Panels/Estrutura/Minimizar")
                        local SeletorMateriais = require("Panels/Componentes/SeletorMateriais")
                        local SeletorIlhas = require("Panels/Componentes/SeletorIlhas")

                        -- AUTOMAÇÃO
                        local Farmador = require("Scripts/Automacao/Farmador")
                        local AutoMaterial = require("Scripts/Automacao/AutoMaterial")
                        local AutoFarm = require("Scripts/Personalizados/AutoFarm")

                        -- SISTEMAS
                        local Navegacao = require("Sistemas/Navegacao")
                        local Configuracoes = require("Sistemas/Configuracoes")
                        local Notificacoes = require("Sistemas/Notificacoes")

                        -- ANIMAÇÕES
                        local Entrada = require("Animacoes/Entrada")
                        local Transicoes = require("Animacoes/Transicoes")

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

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Panels/Componentes/Botoes.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        local Botoes = {}

                        function Botoes.Criar(Lista, Cores, Categorias, Callback)
                            local Sistema = {Botoes = {}, Selecionado = nil}
                            local CorNormal = Color3.fromRGB(23, 18, 31)
                            local CorSelecionada = Color3.fromRGB(91, 33, 182)

                            -- Organiza os botões em coluna para que não fiquem sobrepostos.
                            local Layout = Instance.new("UIListLayout")
                            Layout.Name = "LayoutCategorias"
                            Layout.FillDirection = Enum.FillDirection.Vertical
                            Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                            Layout.SortOrder = Enum.SortOrder.LayoutOrder
                            Layout.Padding = UDim.new(0, 4)
                            Layout.Parent = Lista

                            for Ordem, Nome in ipairs(Categorias) do
                                local Botao = Instance.new("TextButton")
                                Botao.Name = Nome .. "Button"
                                Botao.Size = UDim2.new(1, 0, 0, 29)
                                Botao.BackgroundColor3 = CorNormal
                                Botao.BorderSizePixel = 0
                                Botao.Text = Nome
                                Botao.TextColor3 = Cores.Lavanda
                                Botao.TextScaled = true
                                Botao.Font = Enum.Font.GothamMedium
                                Botao.LayoutOrder = Ordem
                                Botao.AutoButtonColor = false
                                Botao.Parent = Lista

                                local Limite = Instance.new("UITextSizeConstraint")
                                Limite.MinTextSize = 9
                                Limite.MaxTextSize = 13
                                Limite.Parent = Botao

                                Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                                local function AtualizarAltura()
                                    local escala = math.clamp(Lista.AbsoluteSize.X / 143, 0.68, 1.0)
                                    Botao.Size = UDim2.new(1, 0, 0, math.floor(29 * escala))
                                end
                                Lista:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarAltura)
                                AtualizarAltura()

                                Botao.MouseEnter:Connect(function()
                                    if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = Color3.fromRGB(40, 28, 55) end
                                end)
                                Botao.MouseLeave:Connect(function()
                                    if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = CorNormal end
                                end)
                                Botao.Activated:Connect(function()
                                    Sistema.Selecionar(Nome)
                                    if Callback then Callback(Nome) end
                                end)
                                Sistema.Botoes[Nome] = Botao
                            end

                            function Sistema.Selecionar(Nome)
                                if not Sistema.Botoes[Nome] then return end
                                Sistema.Selecionado = Nome
                                for NomeBotao, Botao in pairs(Sistema.Botoes) do
                                    Botao.BackgroundColor3 = NomeBotao == Nome and CorSelecionada or CorNormal
                                end
                            end
                            return Sistema
                        end

                        return Botoes

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Panels/Componentes/ControlesFarm.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)

                        local ControlesFarm = {}

                        function ControlesFarm.Criar(Pagina, Cores)

                            local Sistema = {
                                Estados = {}
                            }

                            local Painel = Instance.new("Frame")
                            Painel.Name = "ControlesFarm"
                            Painel.Size = UDim2.fromOffset(260, 112)
                            Painel.Position = UDim2.fromOffset(10, 340)
                            Painel.BackgroundColor3 = Cores.FundoSecundario
                            Painel.BorderSizePixel = 0
                            Painel.Parent = Pagina

                            local Canto = Instance.new("UICorner")
                            Canto.CornerRadius = UDim.new(0, 8)
                            Canto.Parent = Painel

                            local Borda = Instance.new("UIStroke")
                            Borda.Color = Cores.Borda
                            Borda.Thickness = 1
                            Borda.Parent = Painel

                            local function CriarInterruptor(Nome, Ordem)

                                Sistema.Estados[Nome] = false

                                local Linha = Instance.new("Frame")
                                Linha.Name = Nome
                                Linha.Size = UDim2.new(1, -16, 0, 42)
                                Linha.Position = UDim2.fromOffset(8, 8 + ((Ordem - 1) * 48))
                                Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                Linha.BorderSizePixel = 0
                                Linha.Parent = Painel

                                local CantoLinha = Instance.new("UICorner")
                                CantoLinha.CornerRadius = UDim.new(0, 6)
                                CantoLinha.Parent = Linha

                                local Texto = Instance.new("TextLabel")
                                Texto.Size = UDim2.new(1, -75, 1, 0)
                                Texto.Position = UDim2.fromOffset(10, 0)
                                Texto.BackgroundTransparency = 1
                                Texto.Text = Nome
                                Texto.TextColor3 = Cores.Lavanda
                                Texto.TextSize = 12
                                Texto.Font = Enum.Font.GothamSemibold
                                Texto.TextXAlignment = Enum.TextXAlignment.Left
                                Texto.Parent = Linha

                                local Botao = Instance.new("TextButton")
                                Botao.Size = UDim2.fromOffset(48, 25)
                                Botao.Position = UDim2.new(1, -58, 0.5, -12)
                                Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                Botao.BorderSizePixel = 0
                                Botao.Text = "OFF"
                                Botao.TextColor3 = Color3.new(1, 1, 1)
                                Botao.TextSize = 10
                                Botao.Font = Enum.Font.GothamBold
                                Botao.Parent = Linha

                                local CantoBotao = Instance.new("UICorner")
                                CantoBotao.CornerRadius = UDim.new(1, 0)
                                CantoBotao.Parent = Botao

                                Botao.Activated:Connect(function()

                                    Sistema.Estados[Nome] = not Sistema.Estados[Nome]

                                    if Sistema.Estados[Nome] then
                                        Botao.Text = "ON"
                                        Botao.BackgroundColor3 = Cores.RoxoNeon
                                    else
                                        Botao.Text = "OFF"
                                        Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                    end

                                    print(Nome, Sistema.Estados[Nome])

                                end)
                            end

                            CriarInterruptor("Farm Materiais", 1)
                            CriarInterruptor("Farm LV", 2)

                            Sistema.Painel = Painel

                            return Sistema
                        end

                        return ControlesFarm

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Panels/Componentes/Dropdown.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        
                        local Dropdown = {}
                        
                        local TweenService = game:GetService("TweenService")
                        
                        function Dropdown.Criar(Pai, Cores, Nome, Opcoes, Callback)
                        
                            local Selecionado = nil
                            local Aberto = false
                        
                            -- CONTAINER
                            local Container = Instance.new("Frame")
                            Container.Name = "Dropdown_" .. Nome
                            Container.Size = UDim2.new(1, 0, 0, 42)
                            Container.BackgroundTransparency = 1
                            Container.ClipsDescendants = false
                            Container.Parent = Pai
                        
                            -- BOTÃO PRINCIPAL
                            local Botao = Instance.new("TextButton")
                            Botao.Name = "BotaoDropdown"
                            Botao.Size = UDim2.new(1, 0, 0, 42)
                            Botao.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
                            Botao.BorderSizePixel = 0
                            Botao.Text = ""
                            Botao.AutoButtonColor = false
                            Botao.Parent = Container
                        
                            local Cantos = Instance.new("UICorner")
                            Cantos.CornerRadius = UDim.new(0, 8)
                            Cantos.Parent = Botao
                        
                            local Borda = Instance.new("UIStroke")
                            Borda.Color = Cores.RoxoEscuro
                            Borda.Thickness = 1
                            Borda.Transparency = 0.35
                            Borda.Parent = Botao
                        
                            -- TEXTO
                            local Texto = Instance.new("TextLabel")
                            Texto.Name = "TextoSelecionado"
                            Texto.Size = UDim2.new(1, -55, 1, 0)
                            Texto.Position = UDim2.new(0, 14, 0, 0)
                            Texto.BackgroundTransparency = 1
                            Texto.Text = Nome
                            Texto.TextColor3 = Cores.Lavanda
                            Texto.TextSize = 13
                            Texto.Font = Enum.Font.GothamSemibold
                            Texto.TextXAlignment = Enum.TextXAlignment.Left
                            Texto.Parent = Botao
                        
                            -- SETA
                            local Seta = Instance.new("TextLabel")
                            Seta.Size = UDim2.fromOffset(30, 42)
                            Seta.Position = UDim2.new(1, -35, 0, 0)
                            Seta.BackgroundTransparency = 1
                            Seta.Text = "▼"
                            Seta.TextColor3 = Cores.RoxoNeon
                            Seta.TextSize = 13
                            Seta.Font = Enum.Font.GothamBold
                            Seta.Parent = Botao
                        
                            -- LISTA
                            local Lista = Instance.new("Frame")
                            Lista.Name = "ListaOpcoes"
                            Lista.Size = UDim2.new(1, 0, 0, 0)
                            Lista.Position = UDim2.new(0, 0, 0, 47)
                            Lista.BackgroundColor3 = Color3.fromRGB(17, 13, 23)
                            Lista.BorderSizePixel = 0
                            Lista.ClipsDescendants = true
                            Lista.Visible = true
                            Lista.Parent = Container
                        
                            local ListaCantos = Instance.new("UICorner")
                            ListaCantos.CornerRadius = UDim.new(0, 8)
                            ListaCantos.Parent = Lista
                        
                            local ListaBorda = Instance.new("UIStroke")
                            ListaBorda.Color = Cores.RoxoEscuro
                            ListaBorda.Thickness = 1
                            ListaBorda.Transparency = 0.4
                            ListaBorda.Parent = Lista
                        
                            local Layout = Instance.new("UIListLayout")
                            Layout.SortOrder = Enum.SortOrder.LayoutOrder
                            Layout.Parent = Lista
                        
                            -- ATUALIZAR
                            local function Atualizar()
                        
                                local Altura = Aberto and (#Opcoes * 36) or 0
                        
                                local Tamanho = Aberto and (47 + Altura) or 42
                        
                                TweenService:Create(
                                    Container,
                                    TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                                    {
                                        Size = UDim2.new(1, 0, 0, Tamanho)
                                    }
                                ):Play()
                        
                                TweenService:Create(
                                    Lista,
                                    TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                                    {
                                        Size = UDim2.new(1, 0, 0, Altura)
                                    }
                                ):Play()
                        
                                Seta.Text = Aberto and "▲" or "▼"
                        
                                if Selecionado then
                                    Texto.Text = Selecionado
                                else
                                    Texto.Text = Nome
                                end
                            end
                        
                            -- CRIAR OPÇÕES
                            for Indice, Opcao in ipairs(Opcoes) do
                        
                                local Item = Instance.new("TextButton")
                                Item.Name = "Opcao_" .. tostring(Indice)
                                Item.Size = UDim2.new(1, 0, 0, 36)
                                Item.BackgroundColor3 = Lista.BackgroundColor3
                                Item.BorderSizePixel = 0
                                Item.AutoButtonColor = false
                                Item.Text = "   " .. tostring(Opcao)
                                Item.TextColor3 = Cores.TextoPrincipal
                                Item.TextSize = 12
                                Item.Font = Enum.Font.Gotham
                                Item.TextXAlignment = Enum.TextXAlignment.Left
                                Item.LayoutOrder = Indice
                                Item.Parent = Lista
                        
                                Item.MouseEnter:Connect(function()
                                    TweenService:Create(
                                        Item,
                                        TweenInfo.new(0.15),
                                        {
                                            BackgroundColor3 = Cores.RoxoEscuro
                                        }
                                    ):Play()
                                end)
                        
                                Item.MouseLeave:Connect(function()
                                    TweenService:Create(
                                        Item,
                                        TweenInfo.new(0.15),
                                        {
                                            BackgroundColor3 = Lista.BackgroundColor3
                                        }
                                    ):Play()
                                end)
                        
                                Item.MouseButton1Click:Connect(function()
                        
                                    Selecionado = tostring(Opcao)
                                    Aberto = false
                        
                                    Atualizar()
                        
                                    if Callback then
                                        Callback(Opcao)
                                    end
                                end)
                            end
                        
                            -- ABRIR E FECHAR
                            Botao.MouseButton1Click:Connect(function()
                                Aberto = not Aberto
                                Atualizar()
                            end)
                        
                            return {
                                Container = Container,
                                Botao = Botao,
                        
                                GetSelecionado = function()
                                    return Selecionado
                                end
                            }
                        end
                        
                        return Dropdown

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Panels/Componentes/SeletorIlhas.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)

                        local SeletorIlhas = {}

                        SeletorIlhas.Ilhas = {
                            "Harbor Island",
                            "Solmar Island",
                            "Forbidden Island",
                            "Circus Town",
                            "Golden Dunes",
                            "Frost Island",
                            "Skull Island",
                            "Shark Park",
                            "Rustfall",
                            "Prison",
                            "Valoria",
                            "Windhaven",
                            "Volcano Island (Vulcan Island)",
                            "Ashforge Bastion",
                            "Bastion Reach (Marine Ford)",
                            "Nerivia (Nerúvia)",
                            "Wandering Bastille",
                            "Heavenstep Mountain",
                            "Dark Arena",
                            "Kraken's Rest"
                        }

                        function SeletorIlhas.Criar(Pagina, Cores, CallbackSelecao, CallbackInterruptor)

                            local Sistema = {}

                            Sistema.IlhaSelecionada = nil
                            Sistema.TeleporteAtivo = false
                            Sistema.Botoes = {}

                            local Painel = Instance.new("Frame")
                            Painel.Name = "PainelTeleporte"
                            Painel.Size = UDim2.new(1, -20, 0, 150)
                            Painel.Position = UDim2.fromOffset(10, 110)
                            Painel.BackgroundColor3 = Cores.FundoSecundario
                            Painel.BorderSizePixel = 0
                            Painel.Parent = Pagina

                            local Canto = Instance.new("UICorner")
                            Canto.CornerRadius = UDim.new(0, 8)
                            Canto.Parent = Painel

                            local Borda = Instance.new("UIStroke")
                            Borda.Color = Cores.Borda
                            Borda.Thickness = 1
                            Borda.Parent = Painel

                            local Titulo = Instance.new("TextLabel")
                            Titulo.Size = UDim2.new(1, -20, 0, 25)
                            Titulo.Position = UDim2.fromOffset(10, 7)
                            Titulo.BackgroundTransparency = 1
                            Titulo.Text = "Selecionar Ilha"
                            Titulo.TextColor3 = Cores.Lavanda
                            Titulo.TextSize = 14
                            Titulo.Font = Enum.Font.GothamBold
                            Titulo.TextXAlignment = Enum.TextXAlignment.Left
                            Titulo.Parent = Painel

                            local BotaoIlha = Instance.new("TextButton")
                            BotaoIlha.Name = "BotaoSelecionarIlha"
                            BotaoIlha.Size = UDim2.new(1, -20, 0, 36)
                            BotaoIlha.Position = UDim2.fromOffset(10, 42)
                            BotaoIlha.BackgroundColor3 = Color3.fromRGB(32, 24, 43)
                            BotaoIlha.BorderSizePixel = 0
                            BotaoIlha.Text = "Escolher ilha     ▼"
                            BotaoIlha.TextColor3 = Cores.TextoPrincipal
                            BotaoIlha.TextScaled = true
                            local LimiteTextoIlha = Instance.new("UITextSizeConstraint")
                            LimiteTextoIlha.MinTextSize = 9
                            LimiteTextoIlha.MaxTextSize = 12
                            LimiteTextoIlha.Parent = BotaoIlha
                            BotaoIlha.Font = Enum.Font.GothamMedium
                            BotaoIlha.Parent = Painel

                            local CantoIlha = Instance.new("UICorner")
                            CantoIlha.CornerRadius = UDim.new(0, 6)
                            CantoIlha.Parent = BotaoIlha

                            -- INTERRUPTOR

                            local Linha = Instance.new("Frame")
                            Linha.Name = "ControleTeleporte"
                            Linha.Size = UDim2.new(1, -20, 0, 38)
                            Linha.Position = UDim2.fromOffset(10, 88)
                            Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                            Linha.BorderSizePixel = 0
                            Linha.Parent = Painel

                            local CantoLinha = Instance.new("UICorner")
                            CantoLinha.CornerRadius = UDim.new(0, 6)
                            CantoLinha.Parent = Linha

                            local Texto = Instance.new("TextLabel")
                            Texto.Size = UDim2.new(1, -65, 1, 0)
                            Texto.Position = UDim2.fromOffset(10, 0)
                            Texto.BackgroundTransparency = 1
                            Texto.Text = "Teleporte"
                            Texto.TextColor3 = Cores.Lavanda
                            Texto.TextSize = 12
                            Texto.Font = Enum.Font.GothamSemibold
                            Texto.TextXAlignment = Enum.TextXAlignment.Left
                            Texto.Parent = Linha

                            local Interruptor = Instance.new("TextButton")
                            Interruptor.Size = UDim2.fromOffset(45, 24)
                            Interruptor.Position = UDim2.new(1, -55, 0.5, -12)
                            Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                            Interruptor.BorderSizePixel = 0
                            Interruptor.Text = "OFF"
                            Interruptor.TextColor3 = Color3.new(1, 1, 1)
                            Interruptor.TextSize = 10
                            Interruptor.Font = Enum.Font.GothamBold
                            Interruptor.Parent = Linha

                            local CantoInterruptor = Instance.new("UICorner")
                            CantoInterruptor.CornerRadius = UDim.new(1, 0)
                            CantoInterruptor.Parent = Interruptor

                            -- LISTA DE ILHAS

                            local Lista = Instance.new("ScrollingFrame")
                            Lista.Name = "ListaIlhas"
                            Lista.Size = UDim2.new(1, -20, 0, 120)
                            Lista.Position = UDim2.fromOffset(10, 132)
                            Lista.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
                            Lista.BorderSizePixel = 0
                            Lista.ScrollBarThickness = 3
                            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                            Lista.Visible = false
                            Lista.ZIndex = 5
                            Lista.Parent = Painel

                            local Layout = Instance.new("UIListLayout")
                            Layout.Padding = UDim.new(0, 4)
                            Layout.SortOrder = Enum.SortOrder.LayoutOrder
                            Layout.Parent = Lista

                            local ListaAberta = false

                            local function CriarBotaoIlha(Nome, Ordem)

                                local Item = Instance.new("TextButton")
                                Item.Name = "Ilha_" .. Ordem
                                Item.Size = UDim2.new(1, -6, 0, 30)
                                Item.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                Item.BorderSizePixel = 0
                                Item.Text = Nome
                                Item.TextColor3 = Cores.TextoPrincipal
                                Item.TextSize = 11
                                Item.Font = Enum.Font.GothamMedium
                                Item.LayoutOrder = Ordem
                                Item.ZIndex = 6
                                Item.Parent = Lista

                                local CantoItem = Instance.new("UICorner")
                                CantoItem.CornerRadius = UDim.new(0, 5)
                                CantoItem.Parent = Item

                                Item.Activated:Connect(function()

                                    Sistema.IlhaSelecionada = Nome
                                    BotaoIlha.Text = Nome .. "     ▼"

                                    ListaAberta = false
                                    Lista.Visible = false
                                    Painel.Size = UDim2.new(1, -20, 0, 150)

                                    if CallbackSelecao then
                                        CallbackSelecao(Nome)
                                    end

                                end)

                                Sistema.Botoes[Nome] = Item
                            end

                            for Ordem, Nome in ipairs(SeletorIlhas.Ilhas) do
                                CriarBotaoIlha(Nome, Ordem)
                            end

                            BotaoIlha.Activated:Connect(function()

                                ListaAberta = not ListaAberta
                                Lista.Visible = ListaAberta

                                if ListaAberta then
                                    Painel.Size = UDim2.new(1, -20, 0, 260)
                                    BotaoIlha.Text = "Escolher ilha     ▲"
                                else
                                    Painel.Size = UDim2.new(1, -20, 0, 150)
                                    BotaoIlha.Text =
                                        (Sistema.IlhaSelecionada or "Escolher ilha") .. "     ▼"
                                end

                            end)

                            Interruptor.Activated:Connect(function()

                                Sistema.TeleporteAtivo = not Sistema.TeleporteAtivo

                                if Sistema.TeleporteAtivo then
                                    Interruptor.Text = "ON"
                                    Interruptor.BackgroundColor3 = Cores.RoxoNeon
                                else
                                    Interruptor.Text = "OFF"
                                    Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                end

                                if CallbackInterruptor then
                                    CallbackInterruptor(Sistema.TeleporteAtivo)
                                end

                            end)

                            Sistema.Painel = Painel
                            Sistema.Lista = Lista
                            Sistema.Interruptor = Interruptor
                            Sistema.BotaoIlha = BotaoIlha

                            return Sistema
                        end

                        return SeletorIlhas

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Panels/Componentes/SeletorMateriais.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        local SeletorMateriais = {}

                        SeletorMateriais.Materiais = {
                            -- COMUNS
                            "Raw Metal", "Hemp Rope", "Canvas Scrap", "Pine Tar", "Seashell",
                            -- INCOMUNS
                            "Coral Bead", "Frostforged Iron", "Gold Leaf", "Haunted Alloy",
                            "Salted Sharkskin", "Sun-Etched Tablet", "Tempered Glass",

                            -- RAROS
                            "Arena Token Shard", "Bone Glue", "Bronze Fittings", "Champion Leather",
                            "Cloud Weave", "Forge Ember", "Sky Alloy", "Steel Plate",

                            -- ÉPICOS
                            "Blessed Water", "Brimstone Compound", "Charged Alloy", "Gladiator Steel",
                            "Gladiator's Mastery Scroll", "Marble Mosaic", "Naval Shot",
                            "Obsidian Plate", "Officer's Braid", "Storm Silk",

                            -- LENDÁRIO
                            "Colossus Core",
                        }

                        local COR_ITEM_NORMAL = Color3.fromRGB(29, 23, 38)

                        function SeletorMateriais.Criar(Pagina, Cores, Callback)

                            -- =========================================================
                            -- ESTADO DO SISTEMA
                            -- =========================================================
                            local Sistema = {
                                Selecionado = nil,   -- nome do material escolhido (ou nil)
                                Botoes      = {},    -- [nome] = TextButton
                                Aberta      = false, -- dropdown aberto?
                                Callback    = Callback,
                            }

                            -- =========================================================
                            -- CONSTRUÇÃO DA UI
                            -- =========================================================
                            local Painel = Instance.new("Frame")
                            Painel.Name                   = "PainelMateriais"
                            Painel.Size                   = UDim2.new(0.62, -15, 0, 100)
                            Painel.Position               = UDim2.new(0, 10, 0, 110)
                            Painel.BackgroundColor3       = Cores.FundoSecundario
                            Painel.BorderSizePixel        = 0
                            Painel.Parent                 = Pagina

                            Instance.new("UICorner", Painel).CornerRadius = UDim.new(0, 8)
                            local Borda = Instance.new("UIStroke", Painel)
                            Borda.Color     = Cores.Borda
                            Borda.Thickness = 1

                            local Titulo = Instance.new("TextLabel")
                            Titulo.Size                   = UDim2.new(1, -20, 0, 25)
                            Titulo.Position               = UDim2.fromOffset(10, 7)
                            Titulo.BackgroundTransparency = 1
                            Titulo.Text                   = "Materiais"
                            Titulo.TextColor3             = Cores.Lavanda
                            Titulo.TextSize               = 14
                            Titulo.Font                   = Enum.Font.GothamBold
                            Titulo.TextXAlignment         = Enum.TextXAlignment.Left
                            Titulo.Parent                 = Painel

                            local Botao = Instance.new("TextButton")
                            Botao.Name              = "AbrirLista"
                            Botao.Size              = UDim2.new(1, -20, 0, 38)
                            Botao.Position          = UDim2.fromOffset(10, 42)
                            Botao.BackgroundColor3  = Color3.fromRGB(32, 24, 43)
                            Botao.BorderSizePixel   = 0
                            Botao.TextColor3        = Cores.TextoPrincipal
                            Botao.TextScaled         = true
                            local LimiteTextoBotao = Instance.new("UITextSizeConstraint")
                            LimiteTextoBotao.MinTextSize = 9
                            LimiteTextoBotao.MaxTextSize = 12
                            LimiteTextoBotao.Parent = Botao
                            Botao.Font              = Enum.Font.GothamMedium
                            Botao.Text              = "Selecionar material     ▼"
                            Botao.Parent            = Painel

                            Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                            local Lista = Instance.new("ScrollingFrame")
                            Lista.Name                  = "ListaMateriais"
                            Lista.Size                  = UDim2.new(1, -20, 0, 120)
                            Lista.Position              = UDim2.fromOffset(10, 85)
                            Lista.BackgroundColor3      = Color3.fromRGB(20, 16, 27)
                            Lista.BorderSizePixel       = 0
                            Lista.ScrollBarThickness    = 3
                            Lista.ScrollBarImageColor3  = Cores.RoxoNeon
                            Lista.CanvasSize            = UDim2.new(0, 0, 0, 0)
                            Lista.AutomaticCanvasSize   = Enum.AutomaticSize.Y
                            Lista.ClipsDescendants      = true   -- NOVO: evita itens vazando
                            Lista.Visible               = false
                            Lista.Parent                = Painel

                            Instance.new("UICorner", Lista).CornerRadius = UDim.new(0, 6)

                            local Layout = Instance.new("UIListLayout")
                            Layout.Padding   = UDim.new(0, 4)
                            Layout.SortOrder = Enum.SortOrder.LayoutOrder
                            Layout.Parent    = Lista

                            -- =========================================================
                            -- FUNÇÕES INTERNAS
                            -- =========================================================

                            -- Texto do botão principal, sempre consistente
                            local function AtualizarTextoBotao()
                                local Base = Sistema.Selecionado or "Selecionar material"
                                local Seta = Sistema.Aberta and "▲" or "▼"
                                Botao.Text = Base .. "     " .. Seta
                            end

                            -- Aplica seleção visual + lógica (usado pelo clique E pela API pública)
                            local function AplicarSelecao(Nome)
                                Sistema.Selecionado = Nome

                                for NomeMat, Btn in pairs(Sistema.Botoes) do
                                    Btn.BackgroundColor3 = (NomeMat == Nome)
                                        and Cores.RoxoEscuro
                                        or  COR_ITEM_NORMAL
                                end

                                Sistema.Aberta = false
                                Lista.Visible  = false
                                Painel.Size    = UDim2.new(0.62, -15, 0, 100)
                                AtualizarTextoBotao()

                                if Sistema.Callback then
                                    Sistema.Callback(Nome)
                                end
                            end

                            -- =========================================================
                            -- CRIAÇÃO DOS BOTÕES DE MATERIAL
                            -- =========================================================
                            for Ordem, Nome in ipairs(SeletorMateriais.Materiais) do
                                local Item = Instance.new("TextButton")
                                Item.Name              = "Material_" .. Ordem
                                Item.Size              = UDim2.new(1, -6, 0, 30)
                                Item.BackgroundColor3  = COR_ITEM_NORMAL
                                Item.BorderSizePixel   = 0
                                Item.Text              = Nome
                                Item.TextColor3        = Cores.TextoPrincipal
                                Item.TextSize          = 11
                                Item.Font              = Enum.Font.GothamMedium
                                Item.LayoutOrder       = Ordem
                                Item.Parent            = Lista

                                Instance.new("UICorner", Item).CornerRadius = UDim.new(0, 5)

                                Item.Activated:Connect(function()
                                    AplicarSelecao(Nome)
                                end)

                                Sistema.Botoes[Nome] = Item
                            end

                            -- =========================================================
                            -- ABRIR / FECHAR LISTA
                            -- =========================================================
                            Botao.Activated:Connect(function()
                                Sistema.Aberta = not Sistema.Aberta
                                Lista.Visible  = Sistema.Aberta

                                Painel.Size = Sistema.Aberta
                                    and UDim2.new(0.62, -15, 0, 215)
                                    or  UDim2.new(0.62, -15, 0, 100)

                                AtualizarTextoBotao()
                            end)

                            -- =========================================================
                            -- API PÚBLICA
                            -- =========================================================

                            -- Seleciona um material por nome (usado pelo AutoMaterial depois)
                            function Sistema.Selecionar(Nome)
                                if Sistema.Botoes[Nome] then
                                    AplicarSelecao(Nome)
                                    return true
                                end
                                return false
                            end

                            -- Remove a seleção atual
                            function Sistema.Limpar()
                                AplicarSelecao(nil)
                                Botao.Text = "Selecionar material     ▼"
                            end

                            -- Retorna a lista de nomes (para debug / auto)
                            function Sistema.Listar()
                                local T = {}
                                for Nome in pairs(Sistema.Botoes) do
                                    table.insert(T, Nome)
                                end
                                table.sort(T)
                                return T
                            end

                            -- Referências externas
                            Sistema.Painel = Painel
                            Sistema.Lista  = Lista
                            Sistema.Botao  = Botao

                            return Sistema
                        end

                        return SeletorMateriais

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Panels/Estrutura/Minimizar.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        local Minimizar = {}

                        function Minimizar.Criar(ScreenGui, Janela, Cores)

                            local Sistema = {}
                            local UserInputService = game:GetService("UserInputService")

                            local Botao = Instance.new("TextButton")
                            Botao.Name = "BotaoMinimizar"
                            Botao.Size = UDim2.fromOffset(32, 32)
                            Botao.Position = UDim2.new(1, -45, 0, 12)
                            Botao.BackgroundColor3 = Cores.FundoSecundario
                            Botao.Text = "—"
                            Botao.TextColor3 = Cores.RoxoNeon
                            Botao.TextSize = 20
                            Botao.Font = Enum.Font.GothamBold
                            Botao.AutoButtonColor = true
                            Botao.Parent = Janela

                            Instance.new("UICorner", Botao).CornerRadius = UDim.new(1, 0)

                            -- A BOLINHA COMEÇA NO CANTO INFERIOR DIREITO, NÃO NO CENTRO.
                            -- A posição não é redefinida ao minimizar/abrir o painel.

                            local Bolinha = Instance.new("ImageButton")
                            Bolinha.Name = "BotaoRetomarPainel"
                            Bolinha.Size = UDim2.fromOffset(58, 58)
                            Bolinha.AnchorPoint = Vector2.new(1, 1)
                            Bolinha.Position = UDim2.new(1, -18, 1, -90)
                            Bolinha.BackgroundColor3 = Cores.FundoPrincipal
                            Bolinha.BorderSizePixel = 0
                            Bolinha.Image = "rbxassetid://16372539870"
                            Bolinha.ScaleType = Enum.ScaleType.Fit
                            Bolinha.Visible = false
                            Bolinha.AutoButtonColor = false
                            Bolinha.Parent = ScreenGui

                            Instance.new("UICorner", Bolinha).CornerRadius = UDim.new(1, 0)

                            local Borda = Instance.new("UIStroke")
                            Borda.Color = Cores.RoxoNeon
                            Borda.Thickness = 2
                            Borda.Parent = Bolinha

                            Botao.Activated:Connect(function()
                                Janela.Visible = false
                                Bolinha.Visible = true
                            end)

                            local Arrastando = false
                            local FoiArrastada = false
                            local EntradaAtiva
                            local PosicaoInicial
                            local MovimentoInicial

                            Bolinha.InputBegan:Connect(function(Input)
                                if Input.UserInputType == Enum.UserInputType.MouseButton1
                                or Input.UserInputType == Enum.UserInputType.Touch then
                                    Arrastando = true
                                    FoiArrastada = false
                                    EntradaAtiva = Input
                                    MovimentoInicial = Input.Position
                                    PosicaoInicial = Bolinha.AbsolutePosition
                                end
                            end)

                            UserInputService.InputChanged:Connect(function(Input)
                                if not Arrastando or not MovimentoInicial then return end

                                local MovimentoValido =
                                    Input.UserInputType == Enum.UserInputType.MouseMovement
                                    or Input.UserInputType == Enum.UserInputType.Touch

                                if MovimentoValido then
                                    local Delta = Input.Position - MovimentoInicial
                                    if Delta.Magnitude > 5 then FoiArrastada = true end

                                    local Camera = workspace.CurrentCamera
                                    if not Camera then return end

                                    local Tela = Camera.ViewportSize
                                    local Tamanho = Bolinha.AbsoluteSize
                                    local X = math.clamp(PosicaoInicial.X + Delta.X, 0, Tela.X - Tamanho.X)
                                    local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, Tela.Y - Tamanho.Y)

                                    Bolinha.AnchorPoint = Vector2.new(0, 0)
                                    Bolinha.Position = UDim2.fromOffset(X, Y)
                                end
                            end)

                            UserInputService.InputEnded:Connect(function(Input)
                                if not Arrastando or Input ~= EntradaAtiva then return end

                                Arrastando = false

                                if not FoiArrastada then
                                    Janela.Visible = true
                                    Bolinha.Visible = false
                                end

                                EntradaAtiva = nil
                                MovimentoInicial = nil
                                PosicaoInicial = nil
                            end)

                            Sistema.Bolinha = Bolinha
                            Sistema.Botao = Botao

                            return Sistema
                        end

                        return Minimizar

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Panels/Estrutura/Painel.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        local Painel = {}

                        function Painel.Criar(PlayerGui, Cores)
                            local UserInputService = game:GetService("UserInputService")
                            local TweenService = game:GetService("TweenService")

                            local ScreenGui = Instance.new("ScreenGui")
                            ScreenGui.Name = "TheEminence"
                            ScreenGui.ResetOnSpawn = false
                            ScreenGui.IgnoreGuiInset = true
                            ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                            ScreenGui.Parent = PlayerGui

                            local Janela = Instance.new("Frame")
                            Janela.Name = "JanelaPrincipal"
                            Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                            Janela.BackgroundColor3 = Color3.fromRGB(9, 9, 13)
                            Janela.BorderSizePixel = 0
                            Janela.ClipsDescendants = true
                            Janela.Parent = ScreenGui

                            Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 10)
                            local Borda = Instance.new("UIStroke", Janela)
                            Borda.Name = "BordaNeon"
                            Borda.Color = Cores.RoxoNeon
                            Borda.Thickness = 1.5

                            -- Dois pontos de luz percorrem o contorno do painel.
                            local function CriarLuzBorda(Atraso)
                                local Luz = Instance.new("Frame")
                                Luz.Name = "LuzNeonMovel"
                                Luz.Size = UDim2.fromOffset(8, 8)
                                Luz.AnchorPoint = Vector2.new(0.5, 0.5)
                                Luz.Position = UDim2.fromOffset(8, 8)
                                Luz.BackgroundColor3 = Cores.Lavanda
                                Luz.BorderSizePixel = 0
                                Luz.ZIndex = 20
                                Luz.Parent = Janela
                                Instance.new("UICorner", Luz).CornerRadius = UDim.new(1, 0)
                                local Brilho = Instance.new("UIStroke", Luz)
                                Brilho.Color = Cores.RoxoNeon
                                Brilho.Thickness = 2

                                task.spawn(function()
                                    task.wait(Atraso)
                                    while Luz.Parent do
                                        local Largura, Altura = Janela.AbsoluteSize.X, Janela.AbsoluteSize.Y
                                        local Pontos = {
                                            UDim2.fromOffset(Largura - 8, 8),
                                            UDim2.fromOffset(Largura - 8, Altura - 8),
                                            UDim2.fromOffset(8, Altura - 8),
                                            UDim2.fromOffset(8, 8)
                                        }
                                        for _, Destino in ipairs(Pontos) do
                                            if not Luz.Parent then break end
                                            local Movimento = TweenService:Create(
                                                Luz,
                                                TweenInfo.new(1.35, Enum.EasingStyle.Linear),
                                                {Position = Destino}
                                            )
                                            Movimento:Play()
                                            Movimento.Completed:Wait()
                                        end
                                    end
                                end)
                            end

                            CriarLuzBorda(0)
                            CriarLuzBorda(1.35)

                            -- Layout proporcional: sidebar, cabeçalho e conteúdo acompanham a janela.
                            local function AtualizarTamanho()
                                local Camera = workspace.CurrentCamera
                                if not Camera then return end
                                local Tela = Camera.ViewportSize
                                local largura, altura

                                if Tela.X > Tela.Y then
                                    -- Paisagem: painel compacto e centralizado.
                                    largura = math.min(Tela.X * 0.46, 760)
                                    altura = math.min(Tela.Y * 0.68, 500)
                                else
                                    -- Retrato: usa mais largura, mas reduz bastante a altura.
                                    largura = Tela.X * 0.86
                                    altura = Tela.Y * 0.64
                                end

                                Janela.Size = UDim2.fromOffset(math.floor(largura), math.floor(altura))
                                if Janela.AnchorPoint == Vector2.new(0.5, 0.5) then
                                    Janela.Position = UDim2.fromScale(0.5, 0.5)
                                end
                            end

                            AtualizarTamanho()
                            local Camera = workspace.CurrentCamera
                            if Camera then
                                Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
                            end

                            local Cabecalho = Instance.new("Frame")
                            Cabecalho.Name = "Cabecalho"
                            Cabecalho.Size = UDim2.new(0.77, 0, 0, 48)
                            Cabecalho.Position = UDim2.new(0.23, 0, 0, 0)
                            Cabecalho.BackgroundTransparency = 1
                            Cabecalho.BorderSizePixel = 0
                            Cabecalho.Active = true
                            Cabecalho.Parent = Janela

                            local Titulo = Instance.new("TextLabel")
                            Titulo.Name = "Titulo"
                            Titulo.Size = UDim2.new(1, -58, 1, 0)
                            Titulo.Position = UDim2.fromOffset(8, 0)
                            Titulo.BackgroundTransparency = 1
                            Titulo.Text = "THE EMINENCE"
                            Titulo.TextColor3 = Cores.Lavanda
                            Titulo.TextScaled = true
                            Titulo.Font = Enum.Font.GothamBold
                            Titulo.Parent = Cabecalho

                            local LimiteTitulo = Instance.new("UITextSizeConstraint")
                            LimiteTitulo.MinTextSize = 13
                            LimiteTitulo.MaxTextSize = 22
                            LimiteTitulo.Parent = Titulo

                            local Linha = Instance.new("Frame")
                            Linha.Name = "LinhaCabecalho"
                            Linha.Size = UDim2.new(1, -10, 0, 1)
                            Linha.Position = UDim2.new(0, 5, 1, -1)
                            Linha.BackgroundColor3 = Cores.RoxoEscuro
                            Linha.BackgroundTransparency = 0.25
                            Linha.BorderSizePixel = 0
                            Linha.Parent = Cabecalho

                            local Arrastando, EntradaAtiva, PosicaoInicial, MovimentoInicial = false, nil, nil, nil
                            Cabecalho.InputBegan:Connect(function(Input)
                                if Input.UserInputType == Enum.UserInputType.MouseButton1
                                or Input.UserInputType == Enum.UserInputType.Touch then
                                    Arrastando = true
                                    EntradaAtiva = Input
                                    MovimentoInicial = Input.Position
                                    PosicaoInicial = Janela.AbsolutePosition
                                    Janela.AnchorPoint = Vector2.new(0, 0)
                                end
                            end)

                            UserInputService.InputChanged:Connect(function(Input)
                                if not Arrastando or not MovimentoInicial then return end
                                if Input.UserInputType ~= Enum.UserInputType.MouseMovement
                                and Input.UserInputType ~= Enum.UserInputType.Touch then return end
                                local Delta = Input.Position - MovimentoInicial
                                local CameraAtual = workspace.CurrentCamera
                                if not CameraAtual then return end
                                local Tela = CameraAtual.ViewportSize
                                local Tamanho = Janela.AbsoluteSize
                                local X = math.clamp(PosicaoInicial.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                                local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                                Janela.Position = UDim2.fromOffset(X, Y)
                            end)

                            UserInputService.InputEnded:Connect(function(Input)
                                if Arrastando and (Input == EntradaAtiva or Input.UserInputType == Enum.UserInputType.MouseButton1) then
                                    Arrastando, EntradaAtiva, MovimentoInicial, PosicaoInicial = false, nil, nil, nil
                                end
                            end)

                            local Conteudo = Instance.new("Frame")
                            Conteudo.Name = "Conteudo"
                            Conteudo.Size = UDim2.new(0.75, -8, 1, -58)
                            Conteudo.Position = UDim2.new(0.24, 4, 0, 52)
                            Conteudo.BackgroundTransparency = 1
                            Conteudo.BorderSizePixel = 0
                            Conteudo.ClipsDescendants = true
                            Conteudo.Parent = Janela

                            Painel.ScreenGui = ScreenGui
                            Painel.Janela = Janela
                            Painel.Cabecalho = Cabecalho
                            Painel.Titulo = Titulo
                            Painel.Conteudo = Conteudo
                            return Painel
                        end

                        return Painel
                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Panels/Estrutura/Sidebar.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        local Sidebar = {}

                        function Sidebar.Criar(Painel, Cores)
                            local Barra = Instance.new("Frame")
                            Barra.Name = "Sidebar"
                            Barra.Size = UDim2.new(0.23, 0, 1, 0)
                            Barra.Position = UDim2.new(0, 0, 0, 0)
                            Barra.BackgroundColor3 = Color3.fromRGB(17, 16, 22)
                            Barra.BorderSizePixel = 0
                            Barra.ClipsDescendants = true
                            Barra.Parent = Painel
                            Instance.new("UICorner", Barra).CornerRadius = UDim.new(0, 10)

                            local Imagem = Instance.new("ImageLabel")
                            Imagem.Name = "ImagemLogo"
                            Imagem.Size = UDim2.new(0.48, 0, 0, 0)
                            Imagem.Position = UDim2.new(0.26, 0, 0, 12)
                            Imagem.BackgroundTransparency = 1
                            Imagem.Image = "rbxassetid://16372539870"
                            Imagem.ScaleType = Enum.ScaleType.Fit
                            Imagem.Parent = Barra
                            local Proporcao = Instance.new("UIAspectRatioConstraint")
                            Proporcao.AspectRatio = 1
                            Proporcao.Parent = Imagem

                            local Nome = Instance.new("TextLabel")
                            Nome.Name = "NomeLogo"
                            Nome.Size = UDim2.new(1, -8, 0, 26)
                            Nome.Position = UDim2.new(0, 4, 0, 0.0)
                            Nome.BackgroundTransparency = 1
                            Nome.Text = "SHADOW GARDEN"
                            Nome.TextColor3 = Cores.Lavanda
                            Nome.TextScaled = true
                            Nome.Font = Enum.Font.GothamBold
                            Nome.Parent = Barra
                            local LimiteNome = Instance.new("UITextSizeConstraint")
                            LimiteNome.MinTextSize = 8
                            LimiteNome.MaxTextSize = 13
                            LimiteNome.Parent = Nome

                            local Separador = Instance.new("Frame")
                            Separador.Name = "Separador"
                            Separador.Size = UDim2.new(0.8, 0, 0, 1)
                            Separador.Position = UDim2.new(0.1, 0, 0, 0)
                            Separador.BackgroundColor3 = Cores.RoxoEscuro
                            Separador.BorderSizePixel = 0
                            Separador.Parent = Barra

                            local Lista = Instance.new("ScrollingFrame")
                            Lista.Name = "ListaCategorias"
                            Lista.Size = UDim2.new(1, -10, 1, -8)
                            Lista.Position = UDim2.new(0, 5, 0, 4)
                            Lista.BackgroundTransparency = 1
                            Lista.BorderSizePixel = 0
                            Lista.ScrollingDirection = Enum.ScrollingDirection.Y
                            Lista.ScrollBarThickness = 3
                            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                            Lista.Parent = Barra

                            -- O topo da lista acompanha o espaço usado pela identidade visual.
                            local function AtualizarSidebar()
                                local largura = Barra.AbsoluteSize.X
                                local escala = math.clamp(largura / 155, 0.72, 1.25)
                                local lado = math.floor(largura * 0.48)
                                Imagem.Size = UDim2.fromOffset(lado, lado)
                                Imagem.Position = UDim2.new(0.5, -lado / 2, 0, math.floor(12 * escala))
                                Nome.Position = UDim2.new(0, 4, 0, math.floor((12 + lado + 5) * escala))
                                Nome.Size = UDim2.new(1, -8, 0, math.floor(25 * escala))
                                Separador.Position = UDim2.new(0.1, 0, 0, math.floor((42 + lado) * escala))
                                Lista.Position = UDim2.new(0, 5, 0, math.floor((48 + lado) * escala))
                                Lista.Size = UDim2.new(1, -10, 1, -math.floor((54 + lado) * escala))
                            end
                            Barra:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarSidebar)
                            AtualizarSidebar()

                            Sidebar.Barra = Barra
                            Sidebar.Imagem = Imagem
                            Sidebar.Nome = Nome
                            Sidebar.Lista = Lista
                            return Sidebar
                        end

                        return Sidebar
                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Scripts/Automacao/AutoMaterial.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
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

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Scripts/Automacao/Farmador.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        local Players = game:GetService("Players")
                        local TweenService = game:GetService("TweenService")

                        local MapaDrops = {
                            ["Raw Metal"]    = "Marine",
                            ["Hemp Rope"]    = "Marine",
                            ["Canvas Scrap"] = "Marine",
                            ["Pine Tar"]     = "Marine",
                            ["Seashell"]     = "Marine",
                        }
                        local LocalPlayer = Players.LocalPlayer

                        local Farmador = {}

                        local Config = {
                            VelocidadeVoo = 80,
                            DistanciaAtaque = 10,
                            AlturaVoo = 5,
                            TempoMaxFarm = 45,
                            IntervaloAtaque = 0.3,
                            RaioProcuraNPC = 500,
                        }

                        local Voo = {
                            Ativo = false,
                            HRP = nil,
                            Tween = nil,
                        }

                        local EmExecucao = false

                        function Farmador.IniciarVoo()
                            if Voo.Ativo then return true end

                            local char = LocalPlayer.Character
                            local hrp = char and char:FindFirstChild("HumanoidRootPart")
                            if not hrp then return false end

                            local humanoid = char:FindFirstChildOfClass("Humanoid")
                            if humanoid then
                                humanoid.PlatformStand = true
                            end

                            Voo.Ativo = true
                            Voo.HRP = hrp
                            return true
                        end

                        function Farmador.PararVoo()
                            Voo.Ativo = false

                            if Voo.Tween then
                                Voo.Tween:Cancel()
                                Voo.Tween = nil
                            end

                            Voo.HRP = nil

                            local char = LocalPlayer.Character
                            local humanoid = char and char:FindFirstChildOfClass("Humanoid")
                            if humanoid then
                                humanoid.PlatformStand = false
                            end
                        end

                        function Farmador.VoarPara(Posicao)
                            if not Voo.Ativo or not Voo.HRP or not Voo.HRP.Parent then return end

                            local distancia = (Voo.HRP.Position - Posicao).Magnitude
                            if distancia < 2 then return end

                            if Voo.Tween then
                                Voo.Tween:Cancel()
                            end

                            local tempo = distancia / Config.VelocidadeVoo
                            Voo.Tween = TweenService:Create(
                                Voo.HRP,
                                TweenInfo.new(tempo, Enum.EasingStyle.Linear),
                                { CFrame = CFrame.new(Posicao) }
                            )
                            Voo.Tween:Play()
                        end

                        function Farmador.AcharNPC(NomeMaterial)
                            local prefixo = MapaDrops.ObterNPC(NomeMaterial)
                            if not prefixo then return nil end

                            local playability = workspace:FindFirstChild("Playability")
                            local pastaInimigos = playability and playability:FindFirstChild("Enemys")
                            if not pastaInimigos then return nil end

                            local char = LocalPlayer.Character
                            local hrp = char and char:FindFirstChild("HumanoidRootPart")
                            if not hrp then return nil end

                            local melhorNPC, menorDistancia = nil, math.huge

                            for _, obj in ipairs(pastaInimigos:GetChildren()) do
                                if MapaDrops.CombinaNome(obj.Name, prefixo) then
                                    local humanoid = obj:FindFirstChildOfClass("Humanoid")
                                    local hrpNPC = obj:FindFirstChild("HumanoidRootPart")

                                    if humanoid and hrpNPC and humanoid.Health > 0 then
                                        local distancia = (hrp.Position - hrpNPC.Position).Magnitude
                                        if distancia < menorDistancia and distancia <= Config.RaioProcuraNPC then
                                            menorDistancia = distancia
                                            melhorNPC = obj
                                        end
                                    end
                                end
                            end

                            return melhorNPC
                        end

                        local function Atacar()
                            local char = LocalPlayer.Character
                            if not char then return end

                            local ferramenta = char:FindFirstChildWhichIsA("Tool")
                            if ferramenta then
                                pcall(function()
                                    ferramenta:Activate()
                                end)
                            end
                        end

                        function Farmador.Farmar(NomeMaterial)
                            if EmExecucao then return end

                            local NPC = Farmador.AcharNPC(NomeMaterial)
                            if not NPC then
                                warn("[Farmador] Nenhum NPC encontrado para: " .. tostring(NomeMaterial))
                                return
                            end

                            if not Farmador.IniciarVoo() then
                                warn("[Farmador] Personagem ou HumanoidRootPart não encontrado.")
                                return
                            end

                            EmExecucao = true
                            print("[Farmador] Indo atrás de: " .. NPC.Name)

                            local inicio = os.clock()
                            local morreu = false

                            while EmExecucao and os.clock() - inicio < Config.TempoMaxFarm do
                                if not NPC.Parent then
                                    morreu = true
                                    break
                                end

                                local humanoid = NPC:FindFirstChildOfClass("Humanoid")
                                local hrpNPC = NPC:FindFirstChild("HumanoidRootPart")

                                if not humanoid or humanoid.Health <= 0 then
                                    morreu = true
                                    break
                                end

                                local char = LocalPlayer.Character
                                local hrp = char and char:FindFirstChild("HumanoidRootPart")

                                if not hrp then
                                    break
                                elseif hrpNPC then
                                    local distancia = (hrp.Position - hrpNPC.Position).Magnitude

                                    if distancia > Config.DistanciaAtaque then
                                        Farmador.VoarPara(hrpNPC.Position + Vector3.new(0, Config.AlturaVoo, 0))
                                    else
                                        Atacar()
                                        task.wait(Config.IntervaloAtaque)
                                    end
                                end

                                task.wait(0.1)
                            end

                            EmExecucao = false
                            Farmador.PararVoo()

                            if morreu then
                                print("[Farmador] NPC derrotado ou removido.")
                            end
                        end

                        function Farmador.Parar()
                            EmExecucao = false
                            Farmador.PararVoo()
                        end

                        return Farmador

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Scripts/Automacao/MapaDrops.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        -- MapaDrops.lua
                        -- Mapeia: "Nome do material" -> "Prefixo do nome do NPC"
                        -- O script procura qualquer inimigo cujo nome COMECE com esse prefixo.

                        local MapaDrops = {
                            -- ===== SOLMAR ISLAND =====
                            ["Raw Metal"]    = "Marine Recruit",
                            ["Hemp Rope"]    = "Marine Recruit",
                            ["Canvas Scrap"] = "Marine Recruit",
                            ["Pine Tar"]     = "Marine Recruit",
                            ["Seashell"]     = "Marine Recruit",

                            -- Adicione conforme for descobrindo outros NPCs:
                            -- ["Iron Rivets"] = "Marine Corporal",
                            -- ["Wood"]        = "Forest Spirit",
                            -- etc...
                        }

                        -- Retorna o prefixo de NPC que dropa o material, ou nil
                        function MapaDrops.ObterNPC(NomeMaterial)
                            return MapaDrops[NomeMaterial]
                        end

                        -- Verifica se um objeto do workspace é o NPC desejado
                        function MapaDrops.CombinaNome(NomeObjeto, Prefixo)
                            if not NomeObjeto or not Prefixo then return false end
                            -- "Marine Recruit_397" começa com "Marine Recruit"
                            return string.sub(NomeObjeto, 1, #Prefixo) == Prefixo
                        end

                        return MapaDrops

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Scripts/Personalizados/AutoFarm.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        --[[
                            SHADOW GARDEN - SEU AUTO FARM PERSONALIZADO

                            COLOQUE SEU CÓDIGO DE AUTO FARM NESTE ARQUIVO.
                            Não cole o conteúdo do script fora deste módulo.

                            A interface chama:
                              AutoFarm.Iniciar() quando o interruptor é ligado.
                              AutoFarm.Parar() quando o interruptor é desligado.

                            Exemplo de estrutura:

                            local AutoFarm = {}
                            local Ativo = false

                            function AutoFarm.Iniciar()
                                Ativo = true
                                -- Inicie aqui o loop do seu Auto Farm.
                                return true
                            end

                            function AutoFarm.Parar()
                                Ativo = false
                                -- Encerre aqui o loop e restaure estados.
                            end

                            return AutoFarm

                            Quando terminar, mantenha o "return AutoFarm" no final.
                        ]]

                        local AutoFarm = {}

                        function AutoFarm.Iniciar()
                            warn("[AutoFarm] Adicione seu script em Scripts/Personalizados/AutoFarm.lua")
                            return false -- mantém o interruptor desligado até existir uma automação real
                        end

                        function AutoFarm.Parar()
                            -- Sua rotina de parada será adicionada junto com seu script.
                        end

                        return AutoFarm

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Sistemas/Configuracoes.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        local Configuracoes = {}

                        function Configuracoes.Criar(Pagina, Cores, Janela)

                            local Sistema = {}
                            local Camera = workspace.CurrentCamera
                            local TamanhoAtual = "Grande"

                            local Titulo = Instance.new("TextLabel")
                            Titulo.Name = "TituloConfiguracoes"
                            Titulo.Size = UDim2.new(1, -20, 0, 40)
                            Titulo.Position = UDim2.new(0, 10, 0, 5)
                            Titulo.BackgroundTransparency = 1
                            Titulo.Text = "CONFIGURAÇÕES"
                            Titulo.TextColor3 = Cores.Lavanda
                            Titulo.TextSize = 20
                            Titulo.Font = Enum.Font.GothamBold
                            Titulo.TextXAlignment = Enum.TextXAlignment.Left
                            Titulo.Parent = Pagina

                            local Lista = Instance.new("ScrollingFrame")
                            Lista.Name = "ListaOpcoes"
                            Lista.Size = UDim2.new(1, -20, 1, -60)
                            Lista.Position = UDim2.new(0, 10, 0, 50)
                            Lista.BackgroundTransparency = 1
                            Lista.BorderSizePixel = 0
                            Lista.ScrollBarThickness = 3
                            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                            Lista.Parent = Pagina

                            local Layout = Instance.new("UIListLayout")
                            Layout.Padding = UDim.new(0, 10)
                            Layout.SortOrder = Enum.SortOrder.LayoutOrder
                            Layout.Parent = Lista

                            local function CriarCartao(Nome, Altura, Ordem)
                                local Cartao = Instance.new("Frame")
                                Cartao.Name = Nome
                                Cartao.Size = UDim2.new(1, -5, 0, Altura)
                                Cartao.BackgroundColor3 = Cores.FundoSecundario
                                Cartao.BorderSizePixel = 0
                                Cartao.LayoutOrder = Ordem
                                Cartao.Parent = Lista
                                Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                                local Borda = Instance.new("UIStroke")
                                Borda.Color = Cores.RoxoEscuro
                                Borda.Thickness = 1
                                Borda.Transparency = 0.45
                                Borda.Parent = Cartao
                                return Cartao
                            end

                            local CartaoTamanho = CriarCartao("TamanhoDoPainel", 112, 1)

                            local NomeTamanho = Instance.new("TextLabel")
                            NomeTamanho.Size = UDim2.new(1, -20, 0, 25)
                            NomeTamanho.Position = UDim2.fromOffset(12, 8)
                            NomeTamanho.BackgroundTransparency = 1
                            NomeTamanho.Text = "Tamanho do painel"
                            NomeTamanho.TextColor3 = Cores.TextoPrincipal
                            NomeTamanho.TextSize = 14
                            NomeTamanho.Font = Enum.Font.GothamBold
                            NomeTamanho.TextXAlignment = Enum.TextXAlignment.Left
                            NomeTamanho.Parent = CartaoTamanho

                            local BotoesTamanho = Instance.new("Frame")
                            BotoesTamanho.Size = UDim2.new(1, -20, 0, 42)
                            BotoesTamanho.Position = UDim2.fromOffset(10, 54)
                            BotoesTamanho.BackgroundTransparency = 1
                            BotoesTamanho.Parent = CartaoTamanho

                            local LinhaBotoes = Instance.new("UIListLayout")
                            LinhaBotoes.FillDirection = Enum.FillDirection.Horizontal
                            LinhaBotoes.HorizontalAlignment = Enum.HorizontalAlignment.Left
                            LinhaBotoes.VerticalAlignment = Enum.VerticalAlignment.Center
                            LinhaBotoes.Padding = UDim.new(0, 8)
                            LinhaBotoes.Parent = BotoesTamanho

                            local Botoes = {}

                            local function AplicarTamanho(Nome)
                                Camera = workspace.CurrentCamera
                                if not Camera or not Janela then return end

                                local Tela = Camera.ViewportSize
                                local FatorLargura, FatorAltura

                                if Tela.X < 800 then
                                    if Nome == "Grande" then
                                        FatorLargura, FatorAltura = 0.96, 0.82
                                    elseif Nome == "Médio" then
                                        FatorLargura, FatorAltura = 0.88, 0.74
                                    else
                                        FatorLargura, FatorAltura = 0.78, 0.66
                                    end
                                else
                                    if Nome == "Grande" then
                                        FatorLargura, FatorAltura = math.min(0.58, 900 / Tela.X), math.min(0.70, 620 / Tela.Y)
                                    elseif Nome == "Médio" then
                                        FatorLargura, FatorAltura = 0.48, 0.58
                                    else
                                        FatorLargura, FatorAltura = 0.40, 0.48
                                    end
                                end

                                Janela.Size = UDim2.fromOffset(
                                    math.floor(Tela.X * FatorLargura),
                                    math.floor(Tela.Y * FatorAltura)
                                )
                                Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                                Janela.Position = UDim2.fromScale(0.5, 0.5)
                                TamanhoAtual = Nome
                            end

                            local function AtualizarBotoes()
                                for Nome, Botao in pairs(Botoes) do
                                    local Selecionado = Nome == TamanhoAtual
                                    Botao.BackgroundColor3 = Selecionado and Cores.RoxoNeon or Cores.FundoPainel
                                    Botao.TextColor3 = Cores.TextoPrincipal
                                end
                            end

                            for _, Nome in ipairs({"Grande", "Médio", "Pequeno"}) do
                                local Botao = Instance.new("TextButton")
                                Botao.Name = "Tamanho" .. Nome
                                Botao.Size = UDim2.new(1/3, -6, 1, 0)
                                Botao.BackgroundColor3 = Nome == TamanhoAtual and Cores.RoxoNeon or Cores.FundoPainel
                                Botao.Text = Nome
                                Botao.TextColor3 = Cores.TextoPrincipal
                                Botao.TextScaled = true
                                Botao.Font = Enum.Font.GothamBold
                                local LimiteTexto = Instance.new("UITextSizeConstraint")
                                LimiteTexto.MinTextSize = 9
                                LimiteTexto.MaxTextSize = 13
                                LimiteTexto.Parent = Botao
                                Botao.AutoButtonColor = true
                                Botao.Parent = BotoesTamanho
                                Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
                                Botoes[Nome] = Botao

                                Botao.Activated:Connect(function()
                                    AplicarTamanho(Nome)
                                    AtualizarBotoes()
                                end)
                            end

                            local Opcoes = {
                                {Nome = "Idioma", Descricao = "Idioma da interface", Simbolo = "A"},
                                {Nome = "Tema", Descricao = "Personalização visual", Simbolo = "✦"},
                                {Nome = "Efeitos", Descricao = "Efeitos visuais do painel", Simbolo = "✧"}
                            }

                            for Ordem, Dados in ipairs(Opcoes) do
                                local Cartao = CriarCartao(Dados.Nome, 65, Ordem + 1)

                                local Icone = Instance.new("TextLabel")
                                Icone.Size = UDim2.fromOffset(36, 36)
                                Icone.Position = UDim2.new(0, 12, 0.5, -18)
                                Icone.BackgroundColor3 = Cores.FundoPainel
                                Icone.Text = Dados.Simbolo
                                Icone.TextColor3 = Cores.RoxoNeon
                                Icone.TextSize = 19
                                Icone.Font = Enum.Font.GothamBold
                                Icone.Parent = Cartao
                                Instance.new("UICorner", Icone).CornerRadius = UDim.new(0, 8)

                                local Texto = Instance.new("TextLabel")
                                Texto.Size = UDim2.new(1, -85, 0, 25)
                                Texto.Position = UDim2.new(0, 60, 0, 9)
                                Texto.BackgroundTransparency = 1
                                Texto.Text = Dados.Nome
                                Texto.TextColor3 = Cores.TextoPrincipal
                                Texto.TextSize = 14
                                Texto.Font = Enum.Font.GothamBold
                                Texto.TextXAlignment = Enum.TextXAlignment.Left
                                Texto.Parent = Cartao

                                local Subtexto = Instance.new("TextLabel")
                                Subtexto.Size = UDim2.new(1, -85, 0, 20)
                                Subtexto.Position = UDim2.new(0, 60, 0, 34)
                                Subtexto.BackgroundTransparency = 1
                                Subtexto.Text = Dados.Descricao
                                Subtexto.TextColor3 = Cores.TextoSecundario
                                Subtexto.TextSize = 11
                                Subtexto.Font = Enum.Font.Gotham
                                Subtexto.TextXAlignment = Enum.TextXAlignment.Left
                                Subtexto.Parent = Cartao
                            end

                            Sistema.AplicarTamanho = AplicarTamanho
                            Sistema.TamanhoAtual = function() return TamanhoAtual end

                            return Sistema
                        end

                        return Configuracoes

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Sistemas/Navegacao.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        local Navegacao = {}

                        function Navegacao.Criar(Conteudo, Cores)

                            local Sistema = {}

                            Sistema.Paginas = {}
                            Sistema.PaginaAtual = nil

                            -- CATEGORIAS VISÍVEIS NA BARRA LATERAL.
                            -- Farm e Teleporte ficam ocultos temporariamente;
                            -- suas páginas e módulos continuam preservados no projeto.

                            Sistema.Categorias = {
                                "Inicio",
                                "Farm",
                                "Combate",
                                "Inventario",
                                "Missoes",
                                "Configuracoes"
                            }

                            -- TODAS AS PÁGINAS, INCLUSIVE AS TEMPORARIAMENTE OCULTAS.
                            Sistema.PaginasInternas = {
                                "Inicio",
                                "Farm",
                                "Combate",
                                "Teleporte",
                                "Inventario",
                                "Missoes",
                                "Configuracoes"
                            }

                            -- CRIAR PÁGINA

                            function Sistema.CriarPagina(Nome)

                                if Sistema.Paginas[Nome] then
                                    warn("Página já existe: " .. Nome)
                                    return Sistema.Paginas[Nome]
                                end

                                local Pagina = Instance.new("Frame")
                                Pagina.Name = Nome .. "Frame"
                                Pagina.Size = UDim2.new(1, 0, 1, 0)
                                Pagina.Position = UDim2.new(0, 0, 0, 0)
                                Pagina.BackgroundTransparency = 1
                                Pagina.BorderSizePixel = 0
                                Pagina.Visible = false
                                Pagina.Parent = Conteudo

                                Sistema.Paginas[Nome] = Pagina

                                return Pagina
                            end

                            -- TROCAR PÁGINA

                            function Sistema.TrocarPagina(Nome)

                                local Pagina = Sistema.Paginas[Nome]

                                if not Pagina then
                                    warn("Página não encontrada: " .. tostring(Nome))
                                    return
                                end

                                for _, OutraPagina in pairs(Sistema.Paginas) do
                                    OutraPagina.Visible = false
                                end

                                Pagina.Visible = true
                                Sistema.PaginaAtual = Nome

                                return Pagina
                            end

                            -- CRIAR TODAS AS PÁGINAS.
                            -- A barra lateral usa somente Sistema.Categorias.

                            for _, Nome in ipairs(Sistema.PaginasInternas) do
                                Sistema.CriarPagina(Nome)
                            end

                            -- PÁGINA INICIAL

                            Sistema.TrocarPagina("Inicio")

                            return Sistema
                        end

                        return Navegacao

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Sistemas/Notificacoes.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)
                        local Notificacoes = {}

                        function Notificacoes.Criar(ScreenGui, Cores)

                            local Sistema = {}
                            local TweenService = game:GetService("TweenService")
                            local Debris = game:GetService("Debris")

                            local Container = Instance.new("Frame")
                            Container.Name = "CentralNotificacoes"
                            Container.Size = UDim2.fromOffset(300, 360)
                            Container.Position = UDim2.new(1, -316, 0, 18)
                            Container.BackgroundTransparency = 1
                            Container.BorderSizePixel = 0
                            Container.Parent = ScreenGui

                            local Lista = Instance.new("UIListLayout")
                            Lista.Padding = UDim.new(0, 8)
                            Lista.SortOrder = Enum.SortOrder.LayoutOrder
                            Lista.VerticalAlignment = Enum.VerticalAlignment.Top
                            Lista.Parent = Container

                            local Icones = {
                                Sucesso = "rbxassetid://6031094676",
                                Alerta = "rbxassetid://14457900265",
                                Erro = "rbxassetid://2592670449",
                                Info = "rbxassetid://6031075931"
                            }

                            function Sistema.Enviar(Mensagem, Tipo)
                                Tipo = Tipo or "Info"

                                local Cartao = Instance.new("Frame")
                                Cartao.Name = "Notificacao"
                                Cartao.Size = UDim2.new(1, 0, 0, 66)
                                Cartao.BackgroundColor3 = Cores.FundoPainel
                                Cartao.BackgroundTransparency = 0.08
                                Cartao.BorderSizePixel = 0
                                Cartao.ClipsDescendants = true
                                Cartao.Parent = Container
                                Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                                local Borda = Instance.new("UIStroke")
                                Borda.Color = Tipo == "Erro" and Color3.fromRGB(210, 65, 75)
                                    or (Tipo == "Alerta" and Color3.fromRGB(225, 160, 65) or Cores.RoxoNeon)
                                Borda.Thickness = 1.2
                                Borda.Parent = Cartao

                                local Imagem = Instance.new("ImageLabel")
                                Imagem.Name = "ImagemAlerta"
                                Imagem.Size = UDim2.fromOffset(38, 38)
                                Imagem.Position = UDim2.new(0, 12, 0.5, -19)
                                Imagem.BackgroundTransparency = 1
                                Imagem.Image = Icones[Tipo] or Icones.Info
                                Imagem.ScaleType = Enum.ScaleType.Fit
                                Imagem.Parent = Cartao

                                local Texto = Instance.new("TextLabel")
                                Texto.Name = "Mensagem"
                                Texto.Size = UDim2.new(1, -64, 1, -12)
                                Texto.Position = UDim2.fromOffset(58, 6)
                                Texto.BackgroundTransparency = 1
                                Texto.Text = tostring(Mensagem)
                                Texto.TextColor3 = Cores.TextoPrincipal
                                Texto.TextSize = 13
                                Texto.Font = Enum.Font.GothamBold
                                Texto.TextWrapped = true
                                Texto.TextXAlignment = Enum.TextXAlignment.Left
                                Texto.TextYAlignment = Enum.TextYAlignment.Center
                                Texto.Parent = Cartao

                                Cartao.BackgroundTransparency = 1
                                Borda.Transparency = 1
                                Imagem.ImageTransparency = 1
                                Texto.TextTransparency = 1

                                TweenService:Create(Cartao, TweenInfo.new(0.2), {
                                    BackgroundTransparency = 0.08
                                }):Play()
                                TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 0}):Play()
                                TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 0}):Play()
                                TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 0}):Play()

                                task.delay(3.8, function()
                                    if not Cartao.Parent then return end
                                    local Saida = TweenService:Create(Cartao, TweenInfo.new(0.2), {
                                        BackgroundTransparency = 1
                                    })
                                    TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 1}):Play()
                                    TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 1}):Play()
                                    TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
                                    Saida:Play()
                                    Saida.Completed:Wait()
                                    Cartao:Destroy()
                                end)

                                Debris:AddItem(Cartao, 5)
                                return Cartao
                            end

                            Sistema.Container = Container
                            return Sistema
                        end

                        return Notificacoes

                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['bundle_final.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)

                        return (function(oldRequire, ...)
                          local _vararg = { ... }
                          local _modules = {}

                          local require = function(path)
                            if _modules[path] == nil then
                              local fallback
                              pcall(function()
                                fallback = oldRequire(path)
                              end)
                              if typeof(fallback) ~= 'nil' then
                                return fallback
                              end
                              error('[bundler] module not found: ' .. path)
                            end

                            local mod = _modules[path]
                            if mod.cached then
                              return mod.value
                            end

                            mod.value = mod.load()
                            mod.cached = true
                            return mod.value
                          end

                          _modules['Animacoes/Botoes.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                
                                local Botoes = {}
                                
                                local TweenService = game:GetService("TweenService")
                                
                                function Botoes.Aplicar(Botao, Cores)
                                
                                    local Original = Botao.BackgroundColor3
                                
                                    local Entrar = TweenService:Create(
                                        Botao,
                                        TweenInfo.new(0.18),
                                        {
                                            BackgroundColor3 = Cores.RoxoEscuro
                                        }
                                    )
                                
                                    local Sair = TweenService:Create(
                                        Botao,
                                        TweenInfo.new(0.18),
                                        {
                                            BackgroundColor3 = Original
                                        }
                                    )
                                
                                    Botao.MouseEnter:Connect(function()
                                        Entrar:Play()
                                    end)
                                
                                    Botao.MouseLeave:Connect(function()
                                        Sair:Play()
                                    end)
                                
                                    Botao.MouseButton1Down:Connect(function()
                                        Botao.Size = UDim2.new(
                                            Botao.Size.X.Scale,
                                            Botao.Size.X.Offset - 2,
                                            Botao.Size.Y.Scale,
                                            Botao.Size.Y.Offset - 2
                                        )
                                    end)
                                
                                    Botao.MouseButton1Up:Connect(function()
                                        Botao.Size = UDim2.new(
                                            Botao.Size.X.Scale,
                                            Botao.Size.X.Offset + 2,
                                            Botao.Size.Y.Scale,
                                            Botao.Size.Y.Offset + 2
                                        )
                                    end)
                                end
                                
                                return Botoes

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Animacoes/Entrada.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                
                                local Entrada = {}
                                
                                local TweenService = game:GetService("TweenService")
                                
                                function Entrada.Executar(Janela)
                                
                                    Janela.Visible = true
                                
                                    local TamanhoOriginal = Janela.Size
                                    local PosicaoOriginal = Janela.Position
                                
                                    Janela.Size = UDim2.new(
                                        TamanhoOriginal.X.Scale,
                                        TamanhoOriginal.X.Offset - 40,
                                        TamanhoOriginal.Y.Scale,
                                        TamanhoOriginal.Y.Offset - 40
                                    )
                                
                                    Janela.Position = UDim2.new(
                                        PosicaoOriginal.X.Scale,
                                        PosicaoOriginal.X.Offset + 20,
                                        PosicaoOriginal.Y.Scale,
                                        PosicaoOriginal.Y.Offset + 20
                                    )
                                
                                    Janela.BackgroundTransparency = 1
                                
                                    local Animacao = TweenService:Create(
                                        Janela,
                                        TweenInfo.new(
                                            0.45,
                                            Enum.EasingStyle.Quint,
                                            Enum.EasingDirection.Out
                                        ),
                                        {
                                            Size = TamanhoOriginal,
                                            Position = PosicaoOriginal,
                                            BackgroundTransparency = 0
                                        }
                                    )
                                
                                    Animacao:Play()
                                
                                    return Animacao
                                end
                                
                                return Entrada

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Animacoes/Saida.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                
                                local Saida = {}
                                
                                local TweenService = game:GetService("TweenService")
                                
                                function Saida.Executar(Janela)
                                
                                    local TamanhoOriginal = Janela.Size
                                
                                    local Animacao = TweenService:Create(
                                        Janela,
                                        TweenInfo.new(
                                            0.35,
                                            Enum.EasingStyle.Quint,
                                            Enum.EasingDirection.In
                                        ),
                                        {
                                            Size = UDim2.new(
                                                TamanhoOriginal.X.Scale,
                                                TamanhoOriginal.X.Offset - 30,
                                                TamanhoOriginal.Y.Scale,
                                                TamanhoOriginal.Y.Offset - 30
                                            ),
                                            BackgroundTransparency = 1
                                        }
                                    )
                                
                                    Animacao:Play()
                                
                                    Animacao.Completed:Connect(function()
                                        Janela.Visible = false
                                        Janela.Size = TamanhoOriginal
                                        Janela.BackgroundTransparency = 0
                                    end)
                                
                                    return Animacao
                                end
                                
                                return Saida

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Animacoes/Transicoes.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                
                                local Transicoes = {}
                                
                                local TweenService = game:GetService("TweenService")
                                
                                local Duracao = 0.22
                                local EmTransicao = false
                                
                                function Transicoes.Executar(PaginaAntiga, PaginaNova)
                                
                                    if EmTransicao then
                                        return
                                    end
                                
                                    if not PaginaNova or PaginaAntiga == PaginaNova then
                                        return
                                    end
                                
                                    EmTransicao = true
                                
                                    local Info = TweenInfo.new(
                                        Duracao,
                                        Enum.EasingStyle.Quint,
                                        Enum.EasingDirection.Out
                                    )
                                
                                    -- SAÍDA DA PÁGINA ATUAL
                                
                                    if PaginaAntiga then
                                
                                        local PosicaoOriginal = PaginaAntiga.Position
                                
                                        local Saida = TweenService:Create(
                                            PaginaAntiga,
                                            Info,
                                            {
                                                Position = PosicaoOriginal + UDim2.fromOffset(-18, 0)
                                            }
                                        )
                                
                                        Saida:Play()
                                        Saida.Completed:Wait()
                                
                                        PaginaAntiga.Visible = false
                                        PaginaAntiga.Position = PosicaoOriginal
                                    end
                                
                                    -- ENTRADA DA NOVA PÁGINA
                                
                                    local PosicaoOriginal = PaginaNova.Position
                                
                                    PaginaNova.Position = PosicaoOriginal + UDim2.fromOffset(18, 0)
                                    PaginaNova.Visible = true
                                
                                    local Entrada = TweenService:Create(
                                        PaginaNova,
                                        Info,
                                        {
                                            Position = PosicaoOriginal
                                        }
                                    )
                                
                                    Entrada:Play()
                                    Entrada.Completed:Wait()
                                
                                    EmTransicao = false
                                end
                                
                                return Transicoes

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Config/Cores.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                
                                local Cores = {
                                
                                    -- Fundos
                                    FundoPrincipal = Color3.fromRGB(9, 9, 11),
                                    FundoSecundario = Color3.fromRGB(15, 15, 20),
                                    FundoPainel = Color3.fromRGB(18, 18, 25),
                                
                                    -- Roxos
                                    RoxoNeon = Color3.fromRGB(168, 85, 247),
                                    RoxoEscuro = Color3.fromRGB(107, 33, 168),
                                    Lavanda = Color3.fromRGB(233, 213, 255),
                                
                                    -- Textos
                                    TextoPrincipal = Color3.fromRGB(255, 255, 255),
                                    TextoSecundario = Color3.fromRGB(170, 170, 180),
                                
                                    -- Bordas e destaques
                                    Borda = Color3.fromRGB(90, 35, 130),
                                    Destaque = Color3.fromRGB(190, 100, 255),
                                
                                }
                                
                                return Cores

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Main.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                -- SHADOW GARDEN
                                -- Ponto de entrada da interface modular.

                                local Players = game:GetService("Players")
                                local Player = Players.LocalPlayer
                                if not Player then
                                    error("SHADOW GARDEN precisa ser iniciado por um LocalScript.")
                                end

                                local PlayerGui = Player:WaitForChild("PlayerGui")

                                -- CONFIGURAÇÕES
                                local Cores = require("Config/Cores")

                                -- INTERFACE
                                local Painel = require("Panels/Estrutura/Painel")
                                local Sidebar = require("Panels/Estrutura/Sidebar")
                                local CriadorBotoes = require("Panels/Componentes/Botoes")
                                local Minimizar = require("Panels/Estrutura/Minimizar")
                                local SeletorMateriais = require("Panels/Componentes/SeletorMateriais")
                                local SeletorIlhas = require("Panels/Componentes/SeletorIlhas")

                                -- AUTOMAÇÃO
                                local Farmador = require("Scripts/Automacao/Farmador")
                                local AutoMaterial = require("Scripts/Automacao/AutoMaterial")

                                -- SISTEMAS
                                local Navegacao = require("Sistemas/Navegacao")
                                local Configuracoes = require("Sistemas/Configuracoes")
                                local Notificacoes = require("Sistemas/Notificacoes")

                                -- ANIMAÇÕES
                                local Entrada = require("Animacoes/Entrada")
                                local Transicoes = require("Animacoes/Transicoes")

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

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Panels/Componentes/Botoes.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                local Botoes = {}

                                function Botoes.Criar(Lista, Cores, Categorias, Callback)
                                    local Sistema = {Botoes = {}, Selecionado = nil}
                                    local CorNormal = Color3.fromRGB(23, 18, 31)
                                    local CorSelecionada = Color3.fromRGB(91, 33, 182)

                                    -- Organiza os botões em coluna para que não fiquem sobrepostos.
                                    local Layout = Instance.new("UIListLayout")
                                    Layout.Name = "LayoutCategorias"
                                    Layout.FillDirection = Enum.FillDirection.Vertical
                                    Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                    Layout.Padding = UDim.new(0, 4)
                                    Layout.Parent = Lista

                                    for Ordem, Nome in ipairs(Categorias) do
                                        local Botao = Instance.new("TextButton")
                                        Botao.Name = Nome .. "Button"
                                        Botao.Size = UDim2.new(1, 0, 0, 29)
                                        Botao.BackgroundColor3 = CorNormal
                                        Botao.BorderSizePixel = 0
                                        Botao.Text = Nome
                                        Botao.TextColor3 = Cores.Lavanda
                                        Botao.TextScaled = true
                                        Botao.Font = Enum.Font.GothamMedium
                                        Botao.LayoutOrder = Ordem
                                        Botao.AutoButtonColor = false
                                        Botao.Parent = Lista

                                        local Limite = Instance.new("UITextSizeConstraint")
                                        Limite.MinTextSize = 9
                                        Limite.MaxTextSize = 13
                                        Limite.Parent = Botao

                                        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                                        local function AtualizarAltura()
                                            local escala = math.clamp(Lista.AbsoluteSize.X / 143, 0.68, 1.0)
                                            Botao.Size = UDim2.new(1, 0, 0, math.floor(29 * escala))
                                        end
                                        Lista:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarAltura)
                                        AtualizarAltura()

                                        Botao.MouseEnter:Connect(function()
                                            if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = Color3.fromRGB(40, 28, 55) end
                                        end)
                                        Botao.MouseLeave:Connect(function()
                                            if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = CorNormal end
                                        end)
                                        Botao.Activated:Connect(function()
                                            Sistema.Selecionar(Nome)
                                            if Callback then Callback(Nome) end
                                        end)
                                        Sistema.Botoes[Nome] = Botao
                                    end

                                    function Sistema.Selecionar(Nome)
                                        if not Sistema.Botoes[Nome] then return end
                                        Sistema.Selecionado = Nome
                                        for NomeBotao, Botao in pairs(Sistema.Botoes) do
                                            Botao.BackgroundColor3 = NomeBotao == Nome and CorSelecionada or CorNormal
                                        end
                                    end
                                    return Sistema
                                end

                                return Botoes

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Panels/Componentes/ControlesFarm.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)

                                local ControlesFarm = {}

                                function ControlesFarm.Criar(Pagina, Cores)

                                    local Sistema = {
                                        Estados = {}
                                    }

                                    local Painel = Instance.new("Frame")
                                    Painel.Name = "ControlesFarm"
                                    Painel.Size = UDim2.fromOffset(260, 112)
                                    Painel.Position = UDim2.fromOffset(10, 340)
                                    Painel.BackgroundColor3 = Cores.FundoSecundario
                                    Painel.BorderSizePixel = 0
                                    Painel.Parent = Pagina

                                    local Canto = Instance.new("UICorner")
                                    Canto.CornerRadius = UDim.new(0, 8)
                                    Canto.Parent = Painel

                                    local Borda = Instance.new("UIStroke")
                                    Borda.Color = Cores.Borda
                                    Borda.Thickness = 1
                                    Borda.Parent = Painel

                                    local function CriarInterruptor(Nome, Ordem)

                                        Sistema.Estados[Nome] = false

                                        local Linha = Instance.new("Frame")
                                        Linha.Name = Nome
                                        Linha.Size = UDim2.new(1, -16, 0, 42)
                                        Linha.Position = UDim2.fromOffset(8, 8 + ((Ordem - 1) * 48))
                                        Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                        Linha.BorderSizePixel = 0
                                        Linha.Parent = Painel

                                        local CantoLinha = Instance.new("UICorner")
                                        CantoLinha.CornerRadius = UDim.new(0, 6)
                                        CantoLinha.Parent = Linha

                                        local Texto = Instance.new("TextLabel")
                                        Texto.Size = UDim2.new(1, -75, 1, 0)
                                        Texto.Position = UDim2.fromOffset(10, 0)
                                        Texto.BackgroundTransparency = 1
                                        Texto.Text = Nome
                                        Texto.TextColor3 = Cores.Lavanda
                                        Texto.TextSize = 12
                                        Texto.Font = Enum.Font.GothamSemibold
                                        Texto.TextXAlignment = Enum.TextXAlignment.Left
                                        Texto.Parent = Linha

                                        local Botao = Instance.new("TextButton")
                                        Botao.Size = UDim2.fromOffset(48, 25)
                                        Botao.Position = UDim2.new(1, -58, 0.5, -12)
                                        Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                        Botao.BorderSizePixel = 0
                                        Botao.Text = "OFF"
                                        Botao.TextColor3 = Color3.new(1, 1, 1)
                                        Botao.TextSize = 10
                                        Botao.Font = Enum.Font.GothamBold
                                        Botao.Parent = Linha

                                        local CantoBotao = Instance.new("UICorner")
                                        CantoBotao.CornerRadius = UDim.new(1, 0)
                                        CantoBotao.Parent = Botao

                                        Botao.Activated:Connect(function()

                                            Sistema.Estados[Nome] = not Sistema.Estados[Nome]

                                            if Sistema.Estados[Nome] then
                                                Botao.Text = "ON"
                                                Botao.BackgroundColor3 = Cores.RoxoNeon
                                            else
                                                Botao.Text = "OFF"
                                                Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                            end

                                            print(Nome, Sistema.Estados[Nome])

                                        end)
                                    end

                                    CriarInterruptor("Farm Materiais", 1)
                                    CriarInterruptor("Farm LV", 2)

                                    Sistema.Painel = Painel

                                    return Sistema
                                end

                                return ControlesFarm

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Panels/Componentes/Dropdown.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                
                                local Dropdown = {}
                                
                                local TweenService = game:GetService("TweenService")
                                
                                function Dropdown.Criar(Pai, Cores, Nome, Opcoes, Callback)
                                
                                    local Selecionado = nil
                                    local Aberto = false
                                
                                    -- CONTAINER
                                    local Container = Instance.new("Frame")
                                    Container.Name = "Dropdown_" .. Nome
                                    Container.Size = UDim2.new(1, 0, 0, 42)
                                    Container.BackgroundTransparency = 1
                                    Container.ClipsDescendants = false
                                    Container.Parent = Pai
                                
                                    -- BOTÃO PRINCIPAL
                                    local Botao = Instance.new("TextButton")
                                    Botao.Name = "BotaoDropdown"
                                    Botao.Size = UDim2.new(1, 0, 0, 42)
                                    Botao.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
                                    Botao.BorderSizePixel = 0
                                    Botao.Text = ""
                                    Botao.AutoButtonColor = false
                                    Botao.Parent = Container
                                
                                    local Cantos = Instance.new("UICorner")
                                    Cantos.CornerRadius = UDim.new(0, 8)
                                    Cantos.Parent = Botao
                                
                                    local Borda = Instance.new("UIStroke")
                                    Borda.Color = Cores.RoxoEscuro
                                    Borda.Thickness = 1
                                    Borda.Transparency = 0.35
                                    Borda.Parent = Botao
                                
                                    -- TEXTO
                                    local Texto = Instance.new("TextLabel")
                                    Texto.Name = "TextoSelecionado"
                                    Texto.Size = UDim2.new(1, -55, 1, 0)
                                    Texto.Position = UDim2.new(0, 14, 0, 0)
                                    Texto.BackgroundTransparency = 1
                                    Texto.Text = Nome
                                    Texto.TextColor3 = Cores.Lavanda
                                    Texto.TextSize = 13
                                    Texto.Font = Enum.Font.GothamSemibold
                                    Texto.TextXAlignment = Enum.TextXAlignment.Left
                                    Texto.Parent = Botao
                                
                                    -- SETA
                                    local Seta = Instance.new("TextLabel")
                                    Seta.Size = UDim2.fromOffset(30, 42)
                                    Seta.Position = UDim2.new(1, -35, 0, 0)
                                    Seta.BackgroundTransparency = 1
                                    Seta.Text = "▼"
                                    Seta.TextColor3 = Cores.RoxoNeon
                                    Seta.TextSize = 13
                                    Seta.Font = Enum.Font.GothamBold
                                    Seta.Parent = Botao
                                
                                    -- LISTA
                                    local Lista = Instance.new("Frame")
                                    Lista.Name = "ListaOpcoes"
                                    Lista.Size = UDim2.new(1, 0, 0, 0)
                                    Lista.Position = UDim2.new(0, 0, 0, 47)
                                    Lista.BackgroundColor3 = Color3.fromRGB(17, 13, 23)
                                    Lista.BorderSizePixel = 0
                                    Lista.ClipsDescendants = true
                                    Lista.Visible = true
                                    Lista.Parent = Container
                                
                                    local ListaCantos = Instance.new("UICorner")
                                    ListaCantos.CornerRadius = UDim.new(0, 8)
                                    ListaCantos.Parent = Lista
                                
                                    local ListaBorda = Instance.new("UIStroke")
                                    ListaBorda.Color = Cores.RoxoEscuro
                                    ListaBorda.Thickness = 1
                                    ListaBorda.Transparency = 0.4
                                    ListaBorda.Parent = Lista
                                
                                    local Layout = Instance.new("UIListLayout")
                                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                    Layout.Parent = Lista
                                
                                    -- ATUALIZAR
                                    local function Atualizar()
                                
                                        local Altura = Aberto and (#Opcoes * 36) or 0
                                
                                        local Tamanho = Aberto and (47 + Altura) or 42
                                
                                        TweenService:Create(
                                            Container,
                                            TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                                            {
                                                Size = UDim2.new(1, 0, 0, Tamanho)
                                            }
                                        ):Play()
                                
                                        TweenService:Create(
                                            Lista,
                                            TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                                            {
                                                Size = UDim2.new(1, 0, 0, Altura)
                                            }
                                        ):Play()
                                
                                        Seta.Text = Aberto and "▲" or "▼"
                                
                                        if Selecionado then
                                            Texto.Text = Selecionado
                                        else
                                            Texto.Text = Nome
                                        end
                                    end
                                
                                    -- CRIAR OPÇÕES
                                    for Indice, Opcao in ipairs(Opcoes) do
                                
                                        local Item = Instance.new("TextButton")
                                        Item.Name = "Opcao_" .. tostring(Indice)
                                        Item.Size = UDim2.new(1, 0, 0, 36)
                                        Item.BackgroundColor3 = Lista.BackgroundColor3
                                        Item.BorderSizePixel = 0
                                        Item.AutoButtonColor = false
                                        Item.Text = "   " .. tostring(Opcao)
                                        Item.TextColor3 = Cores.TextoPrincipal
                                        Item.TextSize = 12
                                        Item.Font = Enum.Font.Gotham
                                        Item.TextXAlignment = Enum.TextXAlignment.Left
                                        Item.LayoutOrder = Indice
                                        Item.Parent = Lista
                                
                                        Item.MouseEnter:Connect(function()
                                            TweenService:Create(
                                                Item,
                                                TweenInfo.new(0.15),
                                                {
                                                    BackgroundColor3 = Cores.RoxoEscuro
                                                }
                                            ):Play()
                                        end)
                                
                                        Item.MouseLeave:Connect(function()
                                            TweenService:Create(
                                                Item,
                                                TweenInfo.new(0.15),
                                                {
                                                    BackgroundColor3 = Lista.BackgroundColor3
                                                }
                                            ):Play()
                                        end)
                                
                                        Item.MouseButton1Click:Connect(function()
                                
                                            Selecionado = tostring(Opcao)
                                            Aberto = false
                                
                                            Atualizar()
                                
                                            if Callback then
                                                Callback(Opcao)
                                            end
                                        end)
                                    end
                                
                                    -- ABRIR E FECHAR
                                    Botao.MouseButton1Click:Connect(function()
                                        Aberto = not Aberto
                                        Atualizar()
                                    end)
                                
                                    return {
                                        Container = Container,
                                        Botao = Botao,
                                
                                        GetSelecionado = function()
                                            return Selecionado
                                        end
                                    }
                                end
                                
                                return Dropdown

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Panels/Componentes/SeletorIlhas.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)

                                local SeletorIlhas = {}

                                SeletorIlhas.Ilhas = {
                                    "Harbor Island",
                                    "Solmar Island",
                                    "Forbidden Island",
                                    "Circus Town",
                                    "Golden Dunes",
                                    "Frost Island",
                                    "Skull Island",
                                    "Shark Park",
                                    "Rustfall",
                                    "Prison",
                                    "Valoria",
                                    "Windhaven",
                                    "Volcano Island (Vulcan Island)",
                                    "Ashforge Bastion",
                                    "Bastion Reach (Marine Ford)",
                                    "Nerivia (Nerúvia)",
                                    "Wandering Bastille",
                                    "Heavenstep Mountain",
                                    "Dark Arena",
                                    "Kraken's Rest"
                                }

                                function SeletorIlhas.Criar(Pagina, Cores, CallbackSelecao, CallbackInterruptor)

                                    local Sistema = {}

                                    Sistema.IlhaSelecionada = nil
                                    Sistema.TeleporteAtivo = false
                                    Sistema.Botoes = {}

                                    local Painel = Instance.new("Frame")
                                    Painel.Name = "PainelTeleporte"
                                    Painel.Size = UDim2.new(1, -20, 0, 150)
                                    Painel.Position = UDim2.fromOffset(10, 110)
                                    Painel.BackgroundColor3 = Cores.FundoSecundario
                                    Painel.BorderSizePixel = 0
                                    Painel.Parent = Pagina

                                    local Canto = Instance.new("UICorner")
                                    Canto.CornerRadius = UDim.new(0, 8)
                                    Canto.Parent = Painel

                                    local Borda = Instance.new("UIStroke")
                                    Borda.Color = Cores.Borda
                                    Borda.Thickness = 1
                                    Borda.Parent = Painel

                                    local Titulo = Instance.new("TextLabel")
                                    Titulo.Size = UDim2.new(1, -20, 0, 25)
                                    Titulo.Position = UDim2.fromOffset(10, 7)
                                    Titulo.BackgroundTransparency = 1
                                    Titulo.Text = "Selecionar Ilha"
                                    Titulo.TextColor3 = Cores.Lavanda
                                    Titulo.TextSize = 14
                                    Titulo.Font = Enum.Font.GothamBold
                                    Titulo.TextXAlignment = Enum.TextXAlignment.Left
                                    Titulo.Parent = Painel

                                    local BotaoIlha = Instance.new("TextButton")
                                    BotaoIlha.Name = "BotaoSelecionarIlha"
                                    BotaoIlha.Size = UDim2.new(1, -20, 0, 36)
                                    BotaoIlha.Position = UDim2.fromOffset(10, 42)
                                    BotaoIlha.BackgroundColor3 = Color3.fromRGB(32, 24, 43)
                                    BotaoIlha.BorderSizePixel = 0
                                    BotaoIlha.Text = "Escolher ilha     ▼"
                                    BotaoIlha.TextColor3 = Cores.TextoPrincipal
                                    BotaoIlha.TextScaled = true
                                    local LimiteTextoIlha = Instance.new("UITextSizeConstraint")
                                    LimiteTextoIlha.MinTextSize = 9
                                    LimiteTextoIlha.MaxTextSize = 12
                                    LimiteTextoIlha.Parent = BotaoIlha
                                    BotaoIlha.Font = Enum.Font.GothamMedium
                                    BotaoIlha.Parent = Painel

                                    local CantoIlha = Instance.new("UICorner")
                                    CantoIlha.CornerRadius = UDim.new(0, 6)
                                    CantoIlha.Parent = BotaoIlha

                                    -- INTERRUPTOR

                                    local Linha = Instance.new("Frame")
                                    Linha.Name = "ControleTeleporte"
                                    Linha.Size = UDim2.new(1, -20, 0, 38)
                                    Linha.Position = UDim2.fromOffset(10, 88)
                                    Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                    Linha.BorderSizePixel = 0
                                    Linha.Parent = Painel

                                    local CantoLinha = Instance.new("UICorner")
                                    CantoLinha.CornerRadius = UDim.new(0, 6)
                                    CantoLinha.Parent = Linha

                                    local Texto = Instance.new("TextLabel")
                                    Texto.Size = UDim2.new(1, -65, 1, 0)
                                    Texto.Position = UDim2.fromOffset(10, 0)
                                    Texto.BackgroundTransparency = 1
                                    Texto.Text = "Teleporte"
                                    Texto.TextColor3 = Cores.Lavanda
                                    Texto.TextSize = 12
                                    Texto.Font = Enum.Font.GothamSemibold
                                    Texto.TextXAlignment = Enum.TextXAlignment.Left
                                    Texto.Parent = Linha

                                    local Interruptor = Instance.new("TextButton")
                                    Interruptor.Size = UDim2.fromOffset(45, 24)
                                    Interruptor.Position = UDim2.new(1, -55, 0.5, -12)
                                    Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                    Interruptor.BorderSizePixel = 0
                                    Interruptor.Text = "OFF"
                                    Interruptor.TextColor3 = Color3.new(1, 1, 1)
                                    Interruptor.TextSize = 10
                                    Interruptor.Font = Enum.Font.GothamBold
                                    Interruptor.Parent = Linha

                                    local CantoInterruptor = Instance.new("UICorner")
                                    CantoInterruptor.CornerRadius = UDim.new(1, 0)
                                    CantoInterruptor.Parent = Interruptor

                                    -- LISTA DE ILHAS

                                    local Lista = Instance.new("ScrollingFrame")
                                    Lista.Name = "ListaIlhas"
                                    Lista.Size = UDim2.new(1, -20, 0, 120)
                                    Lista.Position = UDim2.fromOffset(10, 132)
                                    Lista.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
                                    Lista.BorderSizePixel = 0
                                    Lista.ScrollBarThickness = 3
                                    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                                    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                                    Lista.Visible = false
                                    Lista.ZIndex = 5
                                    Lista.Parent = Painel

                                    local Layout = Instance.new("UIListLayout")
                                    Layout.Padding = UDim.new(0, 4)
                                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                    Layout.Parent = Lista

                                    local ListaAberta = false

                                    local function CriarBotaoIlha(Nome, Ordem)

                                        local Item = Instance.new("TextButton")
                                        Item.Name = "Ilha_" .. Ordem
                                        Item.Size = UDim2.new(1, -6, 0, 30)
                                        Item.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                        Item.BorderSizePixel = 0
                                        Item.Text = Nome
                                        Item.TextColor3 = Cores.TextoPrincipal
                                        Item.TextSize = 11
                                        Item.Font = Enum.Font.GothamMedium
                                        Item.LayoutOrder = Ordem
                                        Item.ZIndex = 6
                                        Item.Parent = Lista

                                        local CantoItem = Instance.new("UICorner")
                                        CantoItem.CornerRadius = UDim.new(0, 5)
                                        CantoItem.Parent = Item

                                        Item.Activated:Connect(function()

                                            Sistema.IlhaSelecionada = Nome
                                            BotaoIlha.Text = Nome .. "     ▼"

                                            ListaAberta = false
                                            Lista.Visible = false
                                            Painel.Size = UDim2.new(1, -20, 0, 150)

                                            if CallbackSelecao then
                                                CallbackSelecao(Nome)
                                            end

                                        end)

                                        Sistema.Botoes[Nome] = Item
                                    end

                                    for Ordem, Nome in ipairs(SeletorIlhas.Ilhas) do
                                        CriarBotaoIlha(Nome, Ordem)
                                    end

                                    BotaoIlha.Activated:Connect(function()

                                        ListaAberta = not ListaAberta
                                        Lista.Visible = ListaAberta

                                        if ListaAberta then
                                            Painel.Size = UDim2.new(1, -20, 0, 260)
                                            BotaoIlha.Text = "Escolher ilha     ▲"
                                        else
                                            Painel.Size = UDim2.new(1, -20, 0, 150)
                                            BotaoIlha.Text =
                                                (Sistema.IlhaSelecionada or "Escolher ilha") .. "     ▼"
                                        end

                                    end)

                                    Interruptor.Activated:Connect(function()

                                        Sistema.TeleporteAtivo = not Sistema.TeleporteAtivo

                                        if Sistema.TeleporteAtivo then
                                            Interruptor.Text = "ON"
                                            Interruptor.BackgroundColor3 = Cores.RoxoNeon
                                        else
                                            Interruptor.Text = "OFF"
                                            Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                        end

                                        if CallbackInterruptor then
                                            CallbackInterruptor(Sistema.TeleporteAtivo)
                                        end

                                    end)

                                    Sistema.Painel = Painel
                                    Sistema.Lista = Lista
                                    Sistema.Interruptor = Interruptor
                                    Sistema.BotaoIlha = BotaoIlha

                                    return Sistema
                                end

                                return SeletorIlhas

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Panels/Componentes/SeletorMateriais.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                local SeletorMateriais = {}

                                SeletorMateriais.Materiais = {
                                    -- COMUNS
                                    "Raw Metal", "Hemp Rope", "Canvas Scrap", "Pine Tar", "Seashell",
                                    -- INCOMUNS
                                    "Coral Bead", "Frostforged Iron", "Gold Leaf", "Haunted Alloy",
                                    "Salted Sharkskin", "Sun-Etched Tablet", "Tempered Glass",

                                    -- RAROS
                                    "Arena Token Shard", "Bone Glue", "Bronze Fittings", "Champion Leather",
                                    "Cloud Weave", "Forge Ember", "Sky Alloy", "Steel Plate",

                                    -- ÉPICOS
                                    "Blessed Water", "Brimstone Compound", "Charged Alloy", "Gladiator Steel",
                                    "Gladiator's Mastery Scroll", "Marble Mosaic", "Naval Shot",
                                    "Obsidian Plate", "Officer's Braid", "Storm Silk",

                                    -- LENDÁRIO
                                    "Colossus Core",
                                }

                                local COR_ITEM_NORMAL = Color3.fromRGB(29, 23, 38)

                                function SeletorMateriais.Criar(Pagina, Cores, Callback)

                                    -- =========================================================
                                    -- ESTADO DO SISTEMA
                                    -- =========================================================
                                    local Sistema = {
                                        Selecionado = nil,   -- nome do material escolhido (ou nil)
                                        Botoes      = {},    -- [nome] = TextButton
                                        Aberta      = false, -- dropdown aberto?
                                        Callback    = Callback,
                                    }

                                    -- =========================================================
                                    -- CONSTRUÇÃO DA UI
                                    -- =========================================================
                                    local Painel = Instance.new("Frame")
                                    Painel.Name                   = "PainelMateriais"
                                    Painel.Size                   = UDim2.new(0.62, -15, 0, 100)
                                    Painel.Position               = UDim2.new(0, 10, 0, 110)
                                    Painel.BackgroundColor3       = Cores.FundoSecundario
                                    Painel.BorderSizePixel        = 0
                                    Painel.Parent                 = Pagina

                                    Instance.new("UICorner", Painel).CornerRadius = UDim.new(0, 8)
                                    local Borda = Instance.new("UIStroke", Painel)
                                    Borda.Color     = Cores.Borda
                                    Borda.Thickness = 1

                                    local Titulo = Instance.new("TextLabel")
                                    Titulo.Size                   = UDim2.new(1, -20, 0, 25)
                                    Titulo.Position               = UDim2.fromOffset(10, 7)
                                    Titulo.BackgroundTransparency = 1
                                    Titulo.Text                   = "Materiais"
                                    Titulo.TextColor3             = Cores.Lavanda
                                    Titulo.TextSize               = 14
                                    Titulo.Font                   = Enum.Font.GothamBold
                                    Titulo.TextXAlignment         = Enum.TextXAlignment.Left
                                    Titulo.Parent                 = Painel

                                    local Botao = Instance.new("TextButton")
                                    Botao.Name              = "AbrirLista"
                                    Botao.Size              = UDim2.new(1, -20, 0, 38)
                                    Botao.Position          = UDim2.fromOffset(10, 42)
                                    Botao.BackgroundColor3  = Color3.fromRGB(32, 24, 43)
                                    Botao.BorderSizePixel   = 0
                                    Botao.TextColor3        = Cores.TextoPrincipal
                                    Botao.TextScaled         = true
                                    local LimiteTextoBotao = Instance.new("UITextSizeConstraint")
                                    LimiteTextoBotao.MinTextSize = 9
                                    LimiteTextoBotao.MaxTextSize = 12
                                    LimiteTextoBotao.Parent = Botao
                                    Botao.Font              = Enum.Font.GothamMedium
                                    Botao.Text              = "Selecionar material     ▼"
                                    Botao.Parent            = Painel

                                    Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                                    local Lista = Instance.new("ScrollingFrame")
                                    Lista.Name                  = "ListaMateriais"
                                    Lista.Size                  = UDim2.new(1, -20, 0, 120)
                                    Lista.Position              = UDim2.fromOffset(10, 85)
                                    Lista.BackgroundColor3      = Color3.fromRGB(20, 16, 27)
                                    Lista.BorderSizePixel       = 0
                                    Lista.ScrollBarThickness    = 3
                                    Lista.ScrollBarImageColor3  = Cores.RoxoNeon
                                    Lista.CanvasSize            = UDim2.new(0, 0, 0, 0)
                                    Lista.AutomaticCanvasSize   = Enum.AutomaticSize.Y
                                    Lista.ClipsDescendants      = true   -- NOVO: evita itens vazando
                                    Lista.Visible               = false
                                    Lista.Parent                = Painel

                                    Instance.new("UICorner", Lista).CornerRadius = UDim.new(0, 6)

                                    local Layout = Instance.new("UIListLayout")
                                    Layout.Padding   = UDim.new(0, 4)
                                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                    Layout.Parent    = Lista

                                    -- =========================================================
                                    -- FUNÇÕES INTERNAS
                                    -- =========================================================

                                    -- Texto do botão principal, sempre consistente
                                    local function AtualizarTextoBotao()
                                        local Base = Sistema.Selecionado or "Selecionar material"
                                        local Seta = Sistema.Aberta and "▲" or "▼"
                                        Botao.Text = Base .. "     " .. Seta
                                    end

                                    -- Aplica seleção visual + lógica (usado pelo clique E pela API pública)
                                    local function AplicarSelecao(Nome)
                                        Sistema.Selecionado = Nome

                                        for NomeMat, Btn in pairs(Sistema.Botoes) do
                                            Btn.BackgroundColor3 = (NomeMat == Nome)
                                                and Cores.RoxoEscuro
                                                or  COR_ITEM_NORMAL
                                        end

                                        Sistema.Aberta = false
                                        Lista.Visible  = false
                                        Painel.Size    = UDim2.new(0.62, -15, 0, 100)
                                        AtualizarTextoBotao()

                                        if Sistema.Callback then
                                            Sistema.Callback(Nome)
                                        end
                                    end

                                    -- =========================================================
                                    -- CRIAÇÃO DOS BOTÕES DE MATERIAL
                                    -- =========================================================
                                    for Ordem, Nome in ipairs(SeletorMateriais.Materiais) do
                                        local Item = Instance.new("TextButton")
                                        Item.Name              = "Material_" .. Ordem
                                        Item.Size              = UDim2.new(1, -6, 0, 30)
                                        Item.BackgroundColor3  = COR_ITEM_NORMAL
                                        Item.BorderSizePixel   = 0
                                        Item.Text              = Nome
                                        Item.TextColor3        = Cores.TextoPrincipal
                                        Item.TextSize          = 11
                                        Item.Font              = Enum.Font.GothamMedium
                                        Item.LayoutOrder       = Ordem
                                        Item.Parent            = Lista

                                        Instance.new("UICorner", Item).CornerRadius = UDim.new(0, 5)

                                        Item.Activated:Connect(function()
                                            AplicarSelecao(Nome)
                                        end)

                                        Sistema.Botoes[Nome] = Item
                                    end

                                    -- =========================================================
                                    -- ABRIR / FECHAR LISTA
                                    -- =========================================================
                                    Botao.Activated:Connect(function()
                                        Sistema.Aberta = not Sistema.Aberta
                                        Lista.Visible  = Sistema.Aberta

                                        Painel.Size = Sistema.Aberta
                                            and UDim2.new(0.62, -15, 0, 215)
                                            or  UDim2.new(0.62, -15, 0, 100)

                                        AtualizarTextoBotao()
                                    end)

                                    -- =========================================================
                                    -- API PÚBLICA
                                    -- =========================================================

                                    -- Seleciona um material por nome (usado pelo AutoMaterial depois)
                                    function Sistema.Selecionar(Nome)
                                        if Sistema.Botoes[Nome] then
                                            AplicarSelecao(Nome)
                                            return true
                                        end
                                        return false
                                    end

                                    -- Remove a seleção atual
                                    function Sistema.Limpar()
                                        AplicarSelecao(nil)
                                        Botao.Text = "Selecionar material     ▼"
                                    end

                                    -- Retorna a lista de nomes (para debug / auto)
                                    function Sistema.Listar()
                                        local T = {}
                                        for Nome in pairs(Sistema.Botoes) do
                                            table.insert(T, Nome)
                                        end
                                        table.sort(T)
                                        return T
                                    end

                                    -- Referências externas
                                    Sistema.Painel = Painel
                                    Sistema.Lista  = Lista
                                    Sistema.Botao  = Botao

                                    return Sistema
                                end

                                return SeletorMateriais

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Panels/Estrutura/Minimizar.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                local Minimizar = {}

                                function Minimizar.Criar(ScreenGui, Janela, Cores)

                                    local Sistema = {}
                                    local UserInputService = game:GetService("UserInputService")

                                    local Botao = Instance.new("TextButton")
                                    Botao.Name = "BotaoMinimizar"
                                    Botao.Size = UDim2.fromOffset(32, 32)
                                    Botao.Position = UDim2.new(1, -45, 0, 12)
                                    Botao.BackgroundColor3 = Cores.FundoSecundario
                                    Botao.Text = "—"
                                    Botao.TextColor3 = Cores.RoxoNeon
                                    Botao.TextSize = 20
                                    Botao.Font = Enum.Font.GothamBold
                                    Botao.AutoButtonColor = true
                                    Botao.Parent = Janela

                                    Instance.new("UICorner", Botao).CornerRadius = UDim.new(1, 0)

                                    -- A BOLINHA COMEÇA NO CANTO INFERIOR DIREITO, NÃO NO CENTRO.
                                    -- A posição não é redefinida ao minimizar/abrir o painel.

                                    local Bolinha = Instance.new("ImageButton")
                                    Bolinha.Name = "BotaoRetomarPainel"
                                    Bolinha.Size = UDim2.fromOffset(58, 58)
                                    Bolinha.AnchorPoint = Vector2.new(1, 1)
                                    Bolinha.Position = UDim2.new(1, -18, 1, -90)
                                    Bolinha.BackgroundColor3 = Cores.FundoPrincipal
                                    Bolinha.BorderSizePixel = 0
                                    Bolinha.Image = "rbxassetid://16372539870"
                                    Bolinha.ScaleType = Enum.ScaleType.Fit
                                    Bolinha.Visible = false
                                    Bolinha.AutoButtonColor = false
                                    Bolinha.Parent = ScreenGui

                                    Instance.new("UICorner", Bolinha).CornerRadius = UDim.new(1, 0)

                                    local Borda = Instance.new("UIStroke")
                                    Borda.Color = Cores.RoxoNeon
                                    Borda.Thickness = 2
                                    Borda.Parent = Bolinha

                                    Botao.Activated:Connect(function()
                                        Janela.Visible = false
                                        Bolinha.Visible = true
                                    end)

                                    local Arrastando = false
                                    local FoiArrastada = false
                                    local EntradaAtiva
                                    local PosicaoInicial
                                    local MovimentoInicial

                                    Bolinha.InputBegan:Connect(function(Input)
                                        if Input.UserInputType == Enum.UserInputType.MouseButton1
                                        or Input.UserInputType == Enum.UserInputType.Touch then
                                            Arrastando = true
                                            FoiArrastada = false
                                            EntradaAtiva = Input
                                            MovimentoInicial = Input.Position
                                            PosicaoInicial = Bolinha.AbsolutePosition
                                        end
                                    end)

                                    UserInputService.InputChanged:Connect(function(Input)
                                        if not Arrastando or not MovimentoInicial then return end

                                        local MovimentoValido =
                                            Input.UserInputType == Enum.UserInputType.MouseMovement
                                            or Input.UserInputType == Enum.UserInputType.Touch

                                        if MovimentoValido then
                                            local Delta = Input.Position - MovimentoInicial
                                            if Delta.Magnitude > 5 then FoiArrastada = true end

                                            local Camera = workspace.CurrentCamera
                                            if not Camera then return end

                                            local Tela = Camera.ViewportSize
                                            local Tamanho = Bolinha.AbsoluteSize
                                            local X = math.clamp(PosicaoInicial.X + Delta.X, 0, Tela.X - Tamanho.X)
                                            local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, Tela.Y - Tamanho.Y)

                                            Bolinha.AnchorPoint = Vector2.new(0, 0)
                                            Bolinha.Position = UDim2.fromOffset(X, Y)
                                        end
                                    end)

                                    UserInputService.InputEnded:Connect(function(Input)
                                        if not Arrastando or Input ~= EntradaAtiva then return end

                                        Arrastando = false

                                        if not FoiArrastada then
                                            Janela.Visible = true
                                            Bolinha.Visible = false
                                        end

                                        EntradaAtiva = nil
                                        MovimentoInicial = nil
                                        PosicaoInicial = nil
                                    end)

                                    Sistema.Bolinha = Bolinha
                                    Sistema.Botao = Botao

                                    return Sistema
                                end

                                return Minimizar

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Panels/Estrutura/Painel.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                local Painel = {}

                                function Painel.Criar(PlayerGui, Cores)
                                    local UserInputService = game:GetService("UserInputService")
                                    local TweenService = game:GetService("TweenService")

                                    local ScreenGui = Instance.new("ScreenGui")
                                    ScreenGui.Name = "TheEminence"
                                    ScreenGui.ResetOnSpawn = false
                                    ScreenGui.IgnoreGuiInset = true
                                    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                                    ScreenGui.Parent = PlayerGui

                                    local Janela = Instance.new("Frame")
                                    Janela.Name = "JanelaPrincipal"
                                    Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                                    Janela.BackgroundColor3 = Color3.fromRGB(9, 9, 13)
                                    Janela.BorderSizePixel = 0
                                    Janela.ClipsDescendants = true
                                    Janela.Parent = ScreenGui

                                    Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 10)
                                    local Borda = Instance.new("UIStroke", Janela)
                                    Borda.Name = "BordaNeon"
                                    Borda.Color = Cores.RoxoNeon
                                    Borda.Thickness = 1.5

                                    -- Dois pontos de luz percorrem o contorno do painel.
                                    local function CriarLuzBorda(Atraso)
                                        local Luz = Instance.new("Frame")
                                        Luz.Name = "LuzNeonMovel"
                                        Luz.Size = UDim2.fromOffset(8, 8)
                                        Luz.AnchorPoint = Vector2.new(0.5, 0.5)
                                        Luz.Position = UDim2.fromOffset(8, 8)
                                        Luz.BackgroundColor3 = Cores.Lavanda
                                        Luz.BorderSizePixel = 0
                                        Luz.ZIndex = 20
                                        Luz.Parent = Janela
                                        Instance.new("UICorner", Luz).CornerRadius = UDim.new(1, 0)
                                        local Brilho = Instance.new("UIStroke", Luz)
                                        Brilho.Color = Cores.RoxoNeon
                                        Brilho.Thickness = 2

                                        task.spawn(function()
                                            task.wait(Atraso)
                                            while Luz.Parent do
                                                local Largura, Altura = Janela.AbsoluteSize.X, Janela.AbsoluteSize.Y
                                                local Pontos = {
                                                    UDim2.fromOffset(Largura - 8, 8),
                                                    UDim2.fromOffset(Largura - 8, Altura - 8),
                                                    UDim2.fromOffset(8, Altura - 8),
                                                    UDim2.fromOffset(8, 8)
                                                }
                                                for _, Destino in ipairs(Pontos) do
                                                    if not Luz.Parent then break end
                                                    local Movimento = TweenService:Create(
                                                        Luz,
                                                        TweenInfo.new(1.35, Enum.EasingStyle.Linear),
                                                        {Position = Destino}
                                                    )
                                                    Movimento:Play()
                                                    Movimento.Completed:Wait()
                                                end
                                            end
                                        end)
                                    end

                                    CriarLuzBorda(0)
                                    CriarLuzBorda(1.35)

                                    -- Layout proporcional: sidebar, cabeçalho e conteúdo acompanham a janela.
                                    local function AtualizarTamanho()
                                        local Camera = workspace.CurrentCamera
                                        if not Camera then return end
                                        local Tela = Camera.ViewportSize
                                        local largura, altura

                                        if Tela.X > Tela.Y then
                                            -- Paisagem: painel compacto e centralizado.
                                            largura = math.min(Tela.X * 0.46, 760)
                                            altura = math.min(Tela.Y * 0.68, 500)
                                        else
                                            -- Retrato: usa mais largura, mas reduz bastante a altura.
                                            largura = Tela.X * 0.86
                                            altura = Tela.Y * 0.64
                                        end

                                        Janela.Size = UDim2.fromOffset(math.floor(largura), math.floor(altura))
                                        if Janela.AnchorPoint == Vector2.new(0.5, 0.5) then
                                            Janela.Position = UDim2.fromScale(0.5, 0.5)
                                        end
                                    end

                                    AtualizarTamanho()
                                    local Camera = workspace.CurrentCamera
                                    if Camera then
                                        Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
                                    end

                                    local Cabecalho = Instance.new("Frame")
                                    Cabecalho.Name = "Cabecalho"
                                    Cabecalho.Size = UDim2.new(0.77, 0, 0, 48)
                                    Cabecalho.Position = UDim2.new(0.23, 0, 0, 0)
                                    Cabecalho.BackgroundTransparency = 1
                                    Cabecalho.BorderSizePixel = 0
                                    Cabecalho.Active = true
                                    Cabecalho.Parent = Janela

                                    local Titulo = Instance.new("TextLabel")
                                    Titulo.Name = "Titulo"
                                    Titulo.Size = UDim2.new(1, -58, 1, 0)
                                    Titulo.Position = UDim2.fromOffset(8, 0)
                                    Titulo.BackgroundTransparency = 1
                                    Titulo.Text = "THE EMINENCE"
                                    Titulo.TextColor3 = Cores.Lavanda
                                    Titulo.TextScaled = true
                                    Titulo.Font = Enum.Font.GothamBold
                                    Titulo.Parent = Cabecalho

                                    local LimiteTitulo = Instance.new("UITextSizeConstraint")
                                    LimiteTitulo.MinTextSize = 13
                                    LimiteTitulo.MaxTextSize = 22
                                    LimiteTitulo.Parent = Titulo

                                    local Linha = Instance.new("Frame")
                                    Linha.Name = "LinhaCabecalho"
                                    Linha.Size = UDim2.new(1, -10, 0, 1)
                                    Linha.Position = UDim2.new(0, 5, 1, -1)
                                    Linha.BackgroundColor3 = Cores.RoxoEscuro
                                    Linha.BackgroundTransparency = 0.25
                                    Linha.BorderSizePixel = 0
                                    Linha.Parent = Cabecalho

                                    local Arrastando, EntradaAtiva, PosicaoInicial, MovimentoInicial = false, nil, nil, nil
                                    Cabecalho.InputBegan:Connect(function(Input)
                                        if Input.UserInputType == Enum.UserInputType.MouseButton1
                                        or Input.UserInputType == Enum.UserInputType.Touch then
                                            Arrastando = true
                                            EntradaAtiva = Input
                                            MovimentoInicial = Input.Position
                                            PosicaoInicial = Janela.AbsolutePosition
                                            Janela.AnchorPoint = Vector2.new(0, 0)
                                        end
                                    end)

                                    UserInputService.InputChanged:Connect(function(Input)
                                        if not Arrastando or not MovimentoInicial then return end
                                        if Input.UserInputType ~= Enum.UserInputType.MouseMovement
                                        and Input.UserInputType ~= Enum.UserInputType.Touch then return end
                                        local Delta = Input.Position - MovimentoInicial
                                        local CameraAtual = workspace.CurrentCamera
                                        if not CameraAtual then return end
                                        local Tela = CameraAtual.ViewportSize
                                        local Tamanho = Janela.AbsoluteSize
                                        local X = math.clamp(PosicaoInicial.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                                        local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                                        Janela.Position = UDim2.fromOffset(X, Y)
                                    end)

                                    UserInputService.InputEnded:Connect(function(Input)
                                        if Arrastando and (Input == EntradaAtiva or Input.UserInputType == Enum.UserInputType.MouseButton1) then
                                            Arrastando, EntradaAtiva, MovimentoInicial, PosicaoInicial = false, nil, nil, nil
                                        end
                                    end)

                                    local Conteudo = Instance.new("Frame")
                                    Conteudo.Name = "Conteudo"
                                    Conteudo.Size = UDim2.new(0.75, -8, 1, -58)
                                    Conteudo.Position = UDim2.new(0.24, 4, 0, 52)
                                    Conteudo.BackgroundTransparency = 1
                                    Conteudo.BorderSizePixel = 0
                                    Conteudo.ClipsDescendants = true
                                    Conteudo.Parent = Janela

                                    Painel.ScreenGui = ScreenGui
                                    Painel.Janela = Janela
                                    Painel.Cabecalho = Cabecalho
                                    Painel.Titulo = Titulo
                                    Painel.Conteudo = Conteudo
                                    return Painel
                                end

                                return Painel
                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Panels/Estrutura/Sidebar.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                local Sidebar = {}

                                function Sidebar.Criar(Painel, Cores)
                                    local Barra = Instance.new("Frame")
                                    Barra.Name = "Sidebar"
                                    Barra.Size = UDim2.new(0.23, 0, 1, 0)
                                    Barra.Position = UDim2.new(0, 0, 0, 0)
                                    Barra.BackgroundColor3 = Color3.fromRGB(17, 16, 22)
                                    Barra.BorderSizePixel = 0
                                    Barra.ClipsDescendants = true
                                    Barra.Parent = Painel
                                    Instance.new("UICorner", Barra).CornerRadius = UDim.new(0, 10)

                                    local Imagem = Instance.new("ImageLabel")
                                    Imagem.Name = "ImagemLogo"
                                    Imagem.Size = UDim2.new(0.48, 0, 0, 0)
                                    Imagem.Position = UDim2.new(0.26, 0, 0, 12)
                                    Imagem.BackgroundTransparency = 1
                                    Imagem.Image = "rbxassetid://16372539870"
                                    Imagem.ScaleType = Enum.ScaleType.Fit
                                    Imagem.Parent = Barra
                                    local Proporcao = Instance.new("UIAspectRatioConstraint")
                                    Proporcao.AspectRatio = 1
                                    Proporcao.Parent = Imagem

                                    local Nome = Instance.new("TextLabel")
                                    Nome.Name = "NomeLogo"
                                    Nome.Size = UDim2.new(1, -8, 0, 26)
                                    Nome.Position = UDim2.new(0, 4, 0, 0.0)
                                    Nome.BackgroundTransparency = 1
                                    Nome.Text = "SHADOW GARDEN"
                                    Nome.TextColor3 = Cores.Lavanda
                                    Nome.TextScaled = true
                                    Nome.Font = Enum.Font.GothamBold
                                    Nome.Parent = Barra
                                    local LimiteNome = Instance.new("UITextSizeConstraint")
                                    LimiteNome.MinTextSize = 8
                                    LimiteNome.MaxTextSize = 13
                                    LimiteNome.Parent = Nome

                                    local Separador = Instance.new("Frame")
                                    Separador.Name = "Separador"
                                    Separador.Size = UDim2.new(0.8, 0, 0, 1)
                                    Separador.Position = UDim2.new(0.1, 0, 0, 0)
                                    Separador.BackgroundColor3 = Cores.RoxoEscuro
                                    Separador.BorderSizePixel = 0
                                    Separador.Parent = Barra

                                    local Lista = Instance.new("ScrollingFrame")
                                    Lista.Name = "ListaCategorias"
                                    Lista.Size = UDim2.new(1, -10, 1, -8)
                                    Lista.Position = UDim2.new(0, 5, 0, 4)
                                    Lista.BackgroundTransparency = 1
                                    Lista.BorderSizePixel = 0
                                    Lista.ScrollingDirection = Enum.ScrollingDirection.Y
                                    Lista.ScrollBarThickness = 3
                                    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                                    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                                    Lista.Parent = Barra

                                    -- O topo da lista acompanha o espaço usado pela identidade visual.
                                    local function AtualizarSidebar()
                                        local largura = Barra.AbsoluteSize.X
                                        local escala = math.clamp(largura / 155, 0.72, 1.25)
                                        local lado = math.floor(largura * 0.48)
                                        Imagem.Size = UDim2.fromOffset(lado, lado)
                                        Imagem.Position = UDim2.new(0.5, -lado / 2, 0, math.floor(12 * escala))
                                        Nome.Position = UDim2.new(0, 4, 0, math.floor((12 + lado + 5) * escala))
                                        Nome.Size = UDim2.new(1, -8, 0, math.floor(25 * escala))
                                        Separador.Position = UDim2.new(0.1, 0, 0, math.floor((42 + lado) * escala))
                                        Lista.Position = UDim2.new(0, 5, 0, math.floor((48 + lado) * escala))
                                        Lista.Size = UDim2.new(1, -10, 1, -math.floor((54 + lado) * escala))
                                    end
                                    Barra:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarSidebar)
                                    AtualizarSidebar()

                                    Sidebar.Barra = Barra
                                    Sidebar.Imagem = Imagem
                                    Sidebar.Nome = Nome
                                    Sidebar.Lista = Lista
                                    return Sidebar
                                end

                                return Sidebar
                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Scripts/Automacao/AutoMaterial.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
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

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Scripts/Automacao/Farmador.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                local Players = game:GetService("Players")
                                local TweenService = game:GetService("TweenService")

                                local MapaDrops = {
                                    ["Raw Metal"]    = "Marine",
                                    ["Hemp Rope"]    = "Marine",
                                    ["Canvas Scrap"] = "Marine",
                                    ["Pine Tar"]     = "Marine",
                                    ["Seashell"]     = "Marine",
                                }
                                local LocalPlayer = Players.LocalPlayer

                                local Farmador = {}

                                local Config = {
                                    VelocidadeVoo = 80,
                                    DistanciaAtaque = 10,
                                    AlturaVoo = 5,
                                    TempoMaxFarm = 45,
                                    IntervaloAtaque = 0.3,
                                    RaioProcuraNPC = 500,
                                }

                                local Voo = {
                                    Ativo = false,
                                    HRP = nil,
                                    Tween = nil,
                                }

                                local EmExecucao = false

                                function Farmador.IniciarVoo()
                                    if Voo.Ativo then return true end

                                    local char = LocalPlayer.Character
                                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                                    if not hrp then return false end

                                    local humanoid = char:FindFirstChildOfClass("Humanoid")
                                    if humanoid then
                                        humanoid.PlatformStand = true
                                    end

                                    Voo.Ativo = true
                                    Voo.HRP = hrp
                                    return true
                                end

                                function Farmador.PararVoo()
                                    Voo.Ativo = false

                                    if Voo.Tween then
                                        Voo.Tween:Cancel()
                                        Voo.Tween = nil
                                    end

                                    Voo.HRP = nil

                                    local char = LocalPlayer.Character
                                    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
                                    if humanoid then
                                        humanoid.PlatformStand = false
                                    end
                                end

                                function Farmador.VoarPara(Posicao)
                                    if not Voo.Ativo or not Voo.HRP or not Voo.HRP.Parent then return end

                                    local distancia = (Voo.HRP.Position - Posicao).Magnitude
                                    if distancia < 2 then return end

                                    if Voo.Tween then
                                        Voo.Tween:Cancel()
                                    end

                                    local tempo = distancia / Config.VelocidadeVoo
                                    Voo.Tween = TweenService:Create(
                                        Voo.HRP,
                                        TweenInfo.new(tempo, Enum.EasingStyle.Linear),
                                        { CFrame = CFrame.new(Posicao) }
                                    )
                                    Voo.Tween:Play()
                                end

                                function Farmador.AcharNPC(NomeMaterial)
                                    local prefixo = MapaDrops.ObterNPC(NomeMaterial)
                                    if not prefixo then return nil end

                                    local playability = workspace:FindFirstChild("Playability")
                                    local pastaInimigos = playability and playability:FindFirstChild("Enemys")
                                    if not pastaInimigos then return nil end

                                    local char = LocalPlayer.Character
                                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                                    if not hrp then return nil end

                                    local melhorNPC, menorDistancia = nil, math.huge

                                    for _, obj in ipairs(pastaInimigos:GetChildren()) do
                                        if MapaDrops.CombinaNome(obj.Name, prefixo) then
                                            local humanoid = obj:FindFirstChildOfClass("Humanoid")
                                            local hrpNPC = obj:FindFirstChild("HumanoidRootPart")

                                            if humanoid and hrpNPC and humanoid.Health > 0 then
                                                local distancia = (hrp.Position - hrpNPC.Position).Magnitude
                                                if distancia < menorDistancia and distancia <= Config.RaioProcuraNPC then
                                                    menorDistancia = distancia
                                                    melhorNPC = obj
                                                end
                                            end
                                        end
                                    end

                                    return melhorNPC
                                end

                                local function Atacar()
                                    local char = LocalPlayer.Character
                                    if not char then return end

                                    local ferramenta = char:FindFirstChildWhichIsA("Tool")
                                    if ferramenta then
                                        pcall(function()
                                            ferramenta:Activate()
                                        end)
                                    end
                                end

                                function Farmador.Farmar(NomeMaterial)
                                    if EmExecucao then return end

                                    local NPC = Farmador.AcharNPC(NomeMaterial)
                                    if not NPC then
                                        warn("[Farmador] Nenhum NPC encontrado para: " .. tostring(NomeMaterial))
                                        return
                                    end

                                    if not Farmador.IniciarVoo() then
                                        warn("[Farmador] Personagem ou HumanoidRootPart não encontrado.")
                                        return
                                    end

                                    EmExecucao = true
                                    print("[Farmador] Indo atrás de: " .. NPC.Name)

                                    local inicio = os.clock()
                                    local morreu = false

                                    while EmExecucao and os.clock() - inicio < Config.TempoMaxFarm do
                                        if not NPC.Parent then
                                            morreu = true
                                            break
                                        end

                                        local humanoid = NPC:FindFirstChildOfClass("Humanoid")
                                        local hrpNPC = NPC:FindFirstChild("HumanoidRootPart")

                                        if not humanoid or humanoid.Health <= 0 then
                                            morreu = true
                                            break
                                        end

                                        local char = LocalPlayer.Character
                                        local hrp = char and char:FindFirstChild("HumanoidRootPart")

                                        if not hrp then
                                            break
                                        elseif hrpNPC then
                                            local distancia = (hrp.Position - hrpNPC.Position).Magnitude

                                            if distancia > Config.DistanciaAtaque then
                                                Farmador.VoarPara(hrpNPC.Position + Vector3.new(0, Config.AlturaVoo, 0))
                                            else
                                                Atacar()
                                                task.wait(Config.IntervaloAtaque)
                                            end
                                        end

                                        task.wait(0.1)
                                    end

                                    EmExecucao = false
                                    Farmador.PararVoo()

                                    if morreu then
                                        print("[Farmador] NPC derrotado ou removido.")
                                    end
                                end

                                function Farmador.Parar()
                                    EmExecucao = false
                                    Farmador.PararVoo()
                                end

                                return Farmador

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Scripts/Automacao/MapaDrops.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                -- MapaDrops.lua
                                -- Mapeia: "Nome do material" -> "Prefixo do nome do NPC"
                                -- O script procura qualquer inimigo cujo nome COMECE com esse prefixo.

                                local MapaDrops = {
                                    -- ===== SOLMAR ISLAND =====
                                    ["Raw Metal"]    = "Marine Recruit",
                                    ["Hemp Rope"]    = "Marine Recruit",
                                    ["Canvas Scrap"] = "Marine Recruit",
                                    ["Pine Tar"]     = "Marine Recruit",
                                    ["Seashell"]     = "Marine Recruit",

                                    -- Adicione conforme for descobrindo outros NPCs:
                                    -- ["Iron Rivets"] = "Marine Corporal",
                                    -- ["Wood"]        = "Forest Spirit",
                                    -- etc...
                                }

                                -- Retorna o prefixo de NPC que dropa o material, ou nil
                                function MapaDrops.ObterNPC(NomeMaterial)
                                    return MapaDrops[NomeMaterial]
                                end

                                -- Verifica se um objeto do workspace é o NPC desejado
                                function MapaDrops.CombinaNome(NomeObjeto, Prefixo)
                                    if not NomeObjeto or not Prefixo then return false end
                                    -- "Marine Recruit_397" começa com "Marine Recruit"
                                    return string.sub(NomeObjeto, 1, #Prefixo) == Prefixo
                                end

                                return MapaDrops

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Scripts/Personalizados/AutoFarm.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                --[[
                                    SHADOW GARDEN - ESPAÇO PARA SEU AUTO FARM

                                    Este arquivo é apenas um modelo vazio.
                                    Nenhuma automação é executada por ele ainda.

                                    Quando você adicionar seu script, mantenha este formato de módulo:
                                    
                                    local AutoFarm = {}

                                    function AutoFarm.Iniciar()
                                        -- Coloque aqui a inicialização do seu script.
                                    end

                                    function AutoFarm.Parar()
                                        -- Coloque aqui a rotina para parar o script.
                                    end

                                    return AutoFarm

                                    Depois será necessário conectar o módulo ao Main.lua.
                                ]]

                                local AutoFarm = {}

                                function AutoFarm.Iniciar()
                                    warn("AutoFarm ainda não foi configurado.")
                                end

                                function AutoFarm.Parar()
                                    -- Adicione aqui a rotina de parada quando criar seu script.
                                end

                                return AutoFarm

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Sistemas/Configuracoes.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                local Configuracoes = {}

                                function Configuracoes.Criar(Pagina, Cores, Janela)

                                    local Sistema = {}
                                    local Camera = workspace.CurrentCamera
                                    local TamanhoAtual = "Grande"

                                    local Titulo = Instance.new("TextLabel")
                                    Titulo.Name = "TituloConfiguracoes"
                                    Titulo.Size = UDim2.new(1, -20, 0, 40)
                                    Titulo.Position = UDim2.new(0, 10, 0, 5)
                                    Titulo.BackgroundTransparency = 1
                                    Titulo.Text = "CONFIGURAÇÕES"
                                    Titulo.TextColor3 = Cores.Lavanda
                                    Titulo.TextSize = 20
                                    Titulo.Font = Enum.Font.GothamBold
                                    Titulo.TextXAlignment = Enum.TextXAlignment.Left
                                    Titulo.Parent = Pagina

                                    local Lista = Instance.new("ScrollingFrame")
                                    Lista.Name = "ListaOpcoes"
                                    Lista.Size = UDim2.new(1, -20, 1, -60)
                                    Lista.Position = UDim2.new(0, 10, 0, 50)
                                    Lista.BackgroundTransparency = 1
                                    Lista.BorderSizePixel = 0
                                    Lista.ScrollBarThickness = 3
                                    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                                    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                                    Lista.Parent = Pagina

                                    local Layout = Instance.new("UIListLayout")
                                    Layout.Padding = UDim.new(0, 10)
                                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                    Layout.Parent = Lista

                                    local function CriarCartao(Nome, Altura, Ordem)
                                        local Cartao = Instance.new("Frame")
                                        Cartao.Name = Nome
                                        Cartao.Size = UDim2.new(1, -5, 0, Altura)
                                        Cartao.BackgroundColor3 = Cores.FundoSecundario
                                        Cartao.BorderSizePixel = 0
                                        Cartao.LayoutOrder = Ordem
                                        Cartao.Parent = Lista
                                        Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                                        local Borda = Instance.new("UIStroke")
                                        Borda.Color = Cores.RoxoEscuro
                                        Borda.Thickness = 1
                                        Borda.Transparency = 0.45
                                        Borda.Parent = Cartao
                                        return Cartao
                                    end

                                    local CartaoTamanho = CriarCartao("TamanhoDoPainel", 112, 1)

                                    local NomeTamanho = Instance.new("TextLabel")
                                    NomeTamanho.Size = UDim2.new(1, -20, 0, 25)
                                    NomeTamanho.Position = UDim2.fromOffset(12, 8)
                                    NomeTamanho.BackgroundTransparency = 1
                                    NomeTamanho.Text = "Tamanho do painel"
                                    NomeTamanho.TextColor3 = Cores.TextoPrincipal
                                    NomeTamanho.TextSize = 14
                                    NomeTamanho.Font = Enum.Font.GothamBold
                                    NomeTamanho.TextXAlignment = Enum.TextXAlignment.Left
                                    NomeTamanho.Parent = CartaoTamanho

                                    local BotoesTamanho = Instance.new("Frame")
                                    BotoesTamanho.Size = UDim2.new(1, -20, 0, 42)
                                    BotoesTamanho.Position = UDim2.fromOffset(10, 54)
                                    BotoesTamanho.BackgroundTransparency = 1
                                    BotoesTamanho.Parent = CartaoTamanho

                                    local LinhaBotoes = Instance.new("UIListLayout")
                                    LinhaBotoes.FillDirection = Enum.FillDirection.Horizontal
                                    LinhaBotoes.HorizontalAlignment = Enum.HorizontalAlignment.Left
                                    LinhaBotoes.VerticalAlignment = Enum.VerticalAlignment.Center
                                    LinhaBotoes.Padding = UDim.new(0, 8)
                                    LinhaBotoes.Parent = BotoesTamanho

                                    local Botoes = {}

                                    local function AplicarTamanho(Nome)
                                        Camera = workspace.CurrentCamera
                                        if not Camera or not Janela then return end

                                        local Tela = Camera.ViewportSize
                                        local FatorLargura, FatorAltura

                                        if Tela.X < 800 then
                                            if Nome == "Grande" then
                                                FatorLargura, FatorAltura = 0.96, 0.82
                                            elseif Nome == "Médio" then
                                                FatorLargura, FatorAltura = 0.88, 0.74
                                            else
                                                FatorLargura, FatorAltura = 0.78, 0.66
                                            end
                                        else
                                            if Nome == "Grande" then
                                                FatorLargura, FatorAltura = math.min(0.58, 900 / Tela.X), math.min(0.70, 620 / Tela.Y)
                                            elseif Nome == "Médio" then
                                                FatorLargura, FatorAltura = 0.48, 0.58
                                            else
                                                FatorLargura, FatorAltura = 0.40, 0.48
                                            end
                                        end

                                        Janela.Size = UDim2.fromOffset(
                                            math.floor(Tela.X * FatorLargura),
                                            math.floor(Tela.Y * FatorAltura)
                                        )
                                        Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                                        Janela.Position = UDim2.fromScale(0.5, 0.5)
                                        TamanhoAtual = Nome
                                    end

                                    local function AtualizarBotoes()
                                        for Nome, Botao in pairs(Botoes) do
                                            local Selecionado = Nome == TamanhoAtual
                                            Botao.BackgroundColor3 = Selecionado and Cores.RoxoNeon or Cores.FundoPainel
                                            Botao.TextColor3 = Cores.TextoPrincipal
                                        end
                                    end

                                    for _, Nome in ipairs({"Grande", "Médio", "Pequeno"}) do
                                        local Botao = Instance.new("TextButton")
                                        Botao.Name = "Tamanho" .. Nome
                                        Botao.Size = UDim2.new(1/3, -6, 1, 0)
                                        Botao.BackgroundColor3 = Nome == TamanhoAtual and Cores.RoxoNeon or Cores.FundoPainel
                                        Botao.Text = Nome
                                        Botao.TextColor3 = Cores.TextoPrincipal
                                        Botao.TextScaled = true
                                        Botao.Font = Enum.Font.GothamBold
                                        local LimiteTexto = Instance.new("UITextSizeConstraint")
                                        LimiteTexto.MinTextSize = 9
                                        LimiteTexto.MaxTextSize = 13
                                        LimiteTexto.Parent = Botao
                                        Botao.AutoButtonColor = true
                                        Botao.Parent = BotoesTamanho
                                        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
                                        Botoes[Nome] = Botao

                                        Botao.Activated:Connect(function()
                                            AplicarTamanho(Nome)
                                            AtualizarBotoes()
                                        end)
                                    end

                                    local Opcoes = {
                                        {Nome = "Idioma", Descricao = "Idioma da interface", Simbolo = "A"},
                                        {Nome = "Tema", Descricao = "Personalização visual", Simbolo = "✦"},
                                        {Nome = "Efeitos", Descricao = "Efeitos visuais do painel", Simbolo = "✧"}
                                    }

                                    for Ordem, Dados in ipairs(Opcoes) do
                                        local Cartao = CriarCartao(Dados.Nome, 65, Ordem + 1)

                                        local Icone = Instance.new("TextLabel")
                                        Icone.Size = UDim2.fromOffset(36, 36)
                                        Icone.Position = UDim2.new(0, 12, 0.5, -18)
                                        Icone.BackgroundColor3 = Cores.FundoPainel
                                        Icone.Text = Dados.Simbolo
                                        Icone.TextColor3 = Cores.RoxoNeon
                                        Icone.TextSize = 19
                                        Icone.Font = Enum.Font.GothamBold
                                        Icone.Parent = Cartao
                                        Instance.new("UICorner", Icone).CornerRadius = UDim.new(0, 8)

                                        local Texto = Instance.new("TextLabel")
                                        Texto.Size = UDim2.new(1, -85, 0, 25)
                                        Texto.Position = UDim2.new(0, 60, 0, 9)
                                        Texto.BackgroundTransparency = 1
                                        Texto.Text = Dados.Nome
                                        Texto.TextColor3 = Cores.TextoPrincipal
                                        Texto.TextSize = 14
                                        Texto.Font = Enum.Font.GothamBold
                                        Texto.TextXAlignment = Enum.TextXAlignment.Left
                                        Texto.Parent = Cartao

                                        local Subtexto = Instance.new("TextLabel")
                                        Subtexto.Size = UDim2.new(1, -85, 0, 20)
                                        Subtexto.Position = UDim2.new(0, 60, 0, 34)
                                        Subtexto.BackgroundTransparency = 1
                                        Subtexto.Text = Dados.Descricao
                                        Subtexto.TextColor3 = Cores.TextoSecundario
                                        Subtexto.TextSize = 11
                                        Subtexto.Font = Enum.Font.Gotham
                                        Subtexto.TextXAlignment = Enum.TextXAlignment.Left
                                        Subtexto.Parent = Cartao
                                    end

                                    Sistema.AplicarTamanho = AplicarTamanho
                                    Sistema.TamanhoAtual = function() return TamanhoAtual end

                                    return Sistema
                                end

                                return Configuracoes

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Sistemas/Navegacao.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                local Navegacao = {}

                                function Navegacao.Criar(Conteudo, Cores)

                                    local Sistema = {}

                                    Sistema.Paginas = {}
                                    Sistema.PaginaAtual = nil

                                    -- CATEGORIAS VISÍVEIS NA BARRA LATERAL.
                                    -- Farm e Teleporte ficam ocultos temporariamente;
                                    -- suas páginas e módulos continuam preservados no projeto.

                                    Sistema.Categorias = {
                                        "Inicio",
                                        "AutoFarm",
                                        "Farm",
                                        "Combate",
                                        "Inventario",
                                        "Missoes",
                                        "Configuracoes"
                                    }

                                    -- TODAS AS PÁGINAS, INCLUSIVE AS TEMPORARIAMENTE OCULTAS.
                                    Sistema.PaginasInternas = {
                                        "Inicio",
                                        "AutoFarm",
                                        "Farm",
                                        "Combate",
                                        "Teleporte",
                                        "Inventario",
                                        "Missoes",
                                        "Configuracoes"
                                    }

                                    -- CRIAR PÁGINA

                                    function Sistema.CriarPagina(Nome)

                                        if Sistema.Paginas[Nome] then
                                            warn("Página já existe: " .. Nome)
                                            return Sistema.Paginas[Nome]
                                        end

                                        local Pagina = Instance.new("Frame")
                                        Pagina.Name = Nome .. "Frame"
                                        Pagina.Size = UDim2.new(1, 0, 1, 0)
                                        Pagina.Position = UDim2.new(0, 0, 0, 0)
                                        Pagina.BackgroundTransparency = 1
                                        Pagina.BorderSizePixel = 0
                                        Pagina.Visible = false
                                        Pagina.Parent = Conteudo

                                        Sistema.Paginas[Nome] = Pagina

                                        return Pagina
                                    end

                                    -- TROCAR PÁGINA

                                    function Sistema.TrocarPagina(Nome)

                                        local Pagina = Sistema.Paginas[Nome]

                                        if not Pagina then
                                            warn("Página não encontrada: " .. tostring(Nome))
                                            return
                                        end

                                        for _, OutraPagina in pairs(Sistema.Paginas) do
                                            OutraPagina.Visible = false
                                        end

                                        Pagina.Visible = true
                                        Sistema.PaginaAtual = Nome

                                        return Pagina
                                    end

                                    -- CRIAR TODAS AS PÁGINAS.
                                    -- A barra lateral usa somente Sistema.Categorias.

                                    for _, Nome in ipairs(Sistema.PaginasInternas) do
                                        Sistema.CriarPagina(Nome)
                                    end

                                    -- PÁGINA INICIAL

                                    Sistema.TrocarPagina("Inicio")

                                    return Sistema
                                end

                                return Navegacao

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Sistemas/Notificacoes.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)
                                local Notificacoes = {}

                                function Notificacoes.Criar(ScreenGui, Cores)

                                    local Sistema = {}
                                    local TweenService = game:GetService("TweenService")
                                    local Debris = game:GetService("Debris")

                                    local Container = Instance.new("Frame")
                                    Container.Name = "CentralNotificacoes"
                                    Container.Size = UDim2.fromOffset(300, 360)
                                    Container.Position = UDim2.new(1, -316, 0, 18)
                                    Container.BackgroundTransparency = 1
                                    Container.BorderSizePixel = 0
                                    Container.Parent = ScreenGui

                                    local Lista = Instance.new("UIListLayout")
                                    Lista.Padding = UDim.new(0, 8)
                                    Lista.SortOrder = Enum.SortOrder.LayoutOrder
                                    Lista.VerticalAlignment = Enum.VerticalAlignment.Top
                                    Lista.Parent = Container

                                    local Icones = {
                                        Sucesso = "rbxassetid://6031094676",
                                        Alerta = "rbxassetid://14457900265",
                                        Erro = "rbxassetid://2592670449",
                                        Info = "rbxassetid://6031075931"
                                    }

                                    function Sistema.Enviar(Mensagem, Tipo)
                                        Tipo = Tipo or "Info"

                                        local Cartao = Instance.new("Frame")
                                        Cartao.Name = "Notificacao"
                                        Cartao.Size = UDim2.new(1, 0, 0, 66)
                                        Cartao.BackgroundColor3 = Cores.FundoPainel
                                        Cartao.BackgroundTransparency = 0.08
                                        Cartao.BorderSizePixel = 0
                                        Cartao.ClipsDescendants = true
                                        Cartao.Parent = Container
                                        Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                                        local Borda = Instance.new("UIStroke")
                                        Borda.Color = Tipo == "Erro" and Color3.fromRGB(210, 65, 75)
                                            or (Tipo == "Alerta" and Color3.fromRGB(225, 160, 65) or Cores.RoxoNeon)
                                        Borda.Thickness = 1.2
                                        Borda.Parent = Cartao

                                        local Imagem = Instance.new("ImageLabel")
                                        Imagem.Name = "ImagemAlerta"
                                        Imagem.Size = UDim2.fromOffset(38, 38)
                                        Imagem.Position = UDim2.new(0, 12, 0.5, -19)
                                        Imagem.BackgroundTransparency = 1
                                        Imagem.Image = Icones[Tipo] or Icones.Info
                                        Imagem.ScaleType = Enum.ScaleType.Fit
                                        Imagem.Parent = Cartao

                                        local Texto = Instance.new("TextLabel")
                                        Texto.Name = "Mensagem"
                                        Texto.Size = UDim2.new(1, -64, 1, -12)
                                        Texto.Position = UDim2.fromOffset(58, 6)
                                        Texto.BackgroundTransparency = 1
                                        Texto.Text = tostring(Mensagem)
                                        Texto.TextColor3 = Cores.TextoPrincipal
                                        Texto.TextSize = 13
                                        Texto.Font = Enum.Font.GothamBold
                                        Texto.TextWrapped = true
                                        Texto.TextXAlignment = Enum.TextXAlignment.Left
                                        Texto.TextYAlignment = Enum.TextYAlignment.Center
                                        Texto.Parent = Cartao

                                        Cartao.BackgroundTransparency = 1
                                        Borda.Transparency = 1
                                        Imagem.ImageTransparency = 1
                                        Texto.TextTransparency = 1

                                        TweenService:Create(Cartao, TweenInfo.new(0.2), {
                                            BackgroundTransparency = 0.08
                                        }):Play()
                                        TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 0}):Play()
                                        TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 0}):Play()
                                        TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 0}):Play()

                                        task.delay(3.8, function()
                                            if not Cartao.Parent then return end
                                            local Saida = TweenService:Create(Cartao, TweenInfo.new(0.2), {
                                                BackgroundTransparency = 1
                                            })
                                            TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 1}):Play()
                                            TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 1}):Play()
                                            TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
                                            Saida:Play()
                                            Saida.Completed:Wait()
                                            Cartao:Destroy()
                                        end)

                                        Debris:AddItem(Cartao, 5)
                                        return Cartao
                                    end

                                    Sistema.Container = Container
                                    return Sistema
                                end

                                return Notificacoes

                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['bundle_final.lua'] = {
                            cached = false,
                            value = nil,
                            load = function()
                              return (function(...)

                                return (function(oldRequire, ...)
                                  local _vararg = { ... }
                                  local _modules = {}

                                  local require = function(path)
                                    if _modules[path] == nil then
                                      local fallback
                                      pcall(function()
                                        fallback = oldRequire(path)
                                      end)
                                      if typeof(fallback) ~= 'nil' then
                                        return fallback
                                      end
                                      error('[bundler] module not found: ' .. path)
                                    end

                                    local mod = _modules[path]
                                    if mod.cached then
                                      return mod.value
                                    end

                                    mod.value = mod.load()
                                    mod.cached = true
                                    return mod.value
                                  end

                                  _modules['Animacoes/Botoes.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        
                                        local Botoes = {}
                                        
                                        local TweenService = game:GetService("TweenService")
                                        
                                        function Botoes.Aplicar(Botao, Cores)
                                        
                                            local Original = Botao.BackgroundColor3
                                        
                                            local Entrar = TweenService:Create(
                                                Botao,
                                                TweenInfo.new(0.18),
                                                {
                                                    BackgroundColor3 = Cores.RoxoEscuro
                                                }
                                            )
                                        
                                            local Sair = TweenService:Create(
                                                Botao,
                                                TweenInfo.new(0.18),
                                                {
                                                    BackgroundColor3 = Original
                                                }
                                            )
                                        
                                            Botao.MouseEnter:Connect(function()
                                                Entrar:Play()
                                            end)
                                        
                                            Botao.MouseLeave:Connect(function()
                                                Sair:Play()
                                            end)
                                        
                                            Botao.MouseButton1Down:Connect(function()
                                                Botao.Size = UDim2.new(
                                                    Botao.Size.X.Scale,
                                                    Botao.Size.X.Offset - 2,
                                                    Botao.Size.Y.Scale,
                                                    Botao.Size.Y.Offset - 2
                                                )
                                            end)
                                        
                                            Botao.MouseButton1Up:Connect(function()
                                                Botao.Size = UDim2.new(
                                                    Botao.Size.X.Scale,
                                                    Botao.Size.X.Offset + 2,
                                                    Botao.Size.Y.Scale,
                                                    Botao.Size.Y.Offset + 2
                                                )
                                            end)
                                        end
                                        
                                        return Botoes

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Animacoes/Entrada.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        
                                        local Entrada = {}
                                        
                                        local TweenService = game:GetService("TweenService")
                                        
                                        function Entrada.Executar(Janela)
                                        
                                            Janela.Visible = true
                                        
                                            local TamanhoOriginal = Janela.Size
                                            local PosicaoOriginal = Janela.Position
                                        
                                            Janela.Size = UDim2.new(
                                                TamanhoOriginal.X.Scale,
                                                TamanhoOriginal.X.Offset - 40,
                                                TamanhoOriginal.Y.Scale,
                                                TamanhoOriginal.Y.Offset - 40
                                            )
                                        
                                            Janela.Position = UDim2.new(
                                                PosicaoOriginal.X.Scale,
                                                PosicaoOriginal.X.Offset + 20,
                                                PosicaoOriginal.Y.Scale,
                                                PosicaoOriginal.Y.Offset + 20
                                            )
                                        
                                            Janela.BackgroundTransparency = 1
                                        
                                            local Animacao = TweenService:Create(
                                                Janela,
                                                TweenInfo.new(
                                                    0.45,
                                                    Enum.EasingStyle.Quint,
                                                    Enum.EasingDirection.Out
                                                ),
                                                {
                                                    Size = TamanhoOriginal,
                                                    Position = PosicaoOriginal,
                                                    BackgroundTransparency = 0
                                                }
                                            )
                                        
                                            Animacao:Play()
                                        
                                            return Animacao
                                        end
                                        
                                        return Entrada

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Animacoes/Saida.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        
                                        local Saida = {}
                                        
                                        local TweenService = game:GetService("TweenService")
                                        
                                        function Saida.Executar(Janela)
                                        
                                            local TamanhoOriginal = Janela.Size
                                        
                                            local Animacao = TweenService:Create(
                                                Janela,
                                                TweenInfo.new(
                                                    0.35,
                                                    Enum.EasingStyle.Quint,
                                                    Enum.EasingDirection.In
                                                ),
                                                {
                                                    Size = UDim2.new(
                                                        TamanhoOriginal.X.Scale,
                                                        TamanhoOriginal.X.Offset - 30,
                                                        TamanhoOriginal.Y.Scale,
                                                        TamanhoOriginal.Y.Offset - 30
                                                    ),
                                                    BackgroundTransparency = 1
                                                }
                                            )
                                        
                                            Animacao:Play()
                                        
                                            Animacao.Completed:Connect(function()
                                                Janela.Visible = false
                                                Janela.Size = TamanhoOriginal
                                                Janela.BackgroundTransparency = 0
                                            end)
                                        
                                            return Animacao
                                        end
                                        
                                        return Saida

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Animacoes/Transicoes.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        
                                        local Transicoes = {}
                                        
                                        local TweenService = game:GetService("TweenService")
                                        
                                        local Duracao = 0.22
                                        local EmTransicao = false
                                        
                                        function Transicoes.Executar(PaginaAntiga, PaginaNova)
                                        
                                            if EmTransicao then
                                                return
                                            end
                                        
                                            if not PaginaNova or PaginaAntiga == PaginaNova then
                                                return
                                            end
                                        
                                            EmTransicao = true
                                        
                                            local Info = TweenInfo.new(
                                                Duracao,
                                                Enum.EasingStyle.Quint,
                                                Enum.EasingDirection.Out
                                            )
                                        
                                            -- SAÍDA DA PÁGINA ATUAL
                                        
                                            if PaginaAntiga then
                                        
                                                local PosicaoOriginal = PaginaAntiga.Position
                                        
                                                local Saida = TweenService:Create(
                                                    PaginaAntiga,
                                                    Info,
                                                    {
                                                        Position = PosicaoOriginal + UDim2.fromOffset(-18, 0)
                                                    }
                                                )
                                        
                                                Saida:Play()
                                                Saida.Completed:Wait()
                                        
                                                PaginaAntiga.Visible = false
                                                PaginaAntiga.Position = PosicaoOriginal
                                            end
                                        
                                            -- ENTRADA DA NOVA PÁGINA
                                        
                                            local PosicaoOriginal = PaginaNova.Position
                                        
                                            PaginaNova.Position = PosicaoOriginal + UDim2.fromOffset(18, 0)
                                            PaginaNova.Visible = true
                                        
                                            local Entrada = TweenService:Create(
                                                PaginaNova,
                                                Info,
                                                {
                                                    Position = PosicaoOriginal
                                                }
                                            )
                                        
                                            Entrada:Play()
                                            Entrada.Completed:Wait()
                                        
                                            EmTransicao = false
                                        end
                                        
                                        return Transicoes

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Config/Cores.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        
                                        local Cores = {
                                        
                                            -- Fundos
                                            FundoPrincipal = Color3.fromRGB(9, 9, 11),
                                            FundoSecundario = Color3.fromRGB(15, 15, 20),
                                            FundoPainel = Color3.fromRGB(18, 18, 25),
                                        
                                            -- Roxos
                                            RoxoNeon = Color3.fromRGB(168, 85, 247),
                                            RoxoEscuro = Color3.fromRGB(107, 33, 168),
                                            Lavanda = Color3.fromRGB(233, 213, 255),
                                        
                                            -- Textos
                                            TextoPrincipal = Color3.fromRGB(255, 255, 255),
                                            TextoSecundario = Color3.fromRGB(170, 170, 180),
                                        
                                            -- Bordas e destaques
                                            Borda = Color3.fromRGB(90, 35, 130),
                                            Destaque = Color3.fromRGB(190, 100, 255),
                                        
                                        }
                                        
                                        return Cores

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Main.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        -- SHADOW GARDEN
                                        -- Ponto de entrada da interface modular.

                                        local Players = game:GetService("Players")
                                        local Player = Players.LocalPlayer
                                        if not Player then
                                            error("SHADOW GARDEN precisa ser iniciado por um LocalScript.")
                                        end

                                        local PlayerGui = Player:WaitForChild("PlayerGui")

                                        -- CONFIGURAÇÕES
                                        local Cores = require("Config/Cores")

                                        -- INTERFACE
                                        local Painel = require("Panels/Estrutura/Painel")
                                        local Sidebar = require("Panels/Estrutura/Sidebar")
                                        local CriadorBotoes = require("Panels/Componentes/Botoes")
                                        local Minimizar = require("Panels/Estrutura/Minimizar")
                                        local SeletorMateriais = require("Panels/Componentes/SeletorMateriais")
                                        local SeletorIlhas = require("Panels/Componentes/SeletorIlhas")

                                        -- AUTOMAÇÃO
                                        local Farmador = require("Scripts/Automacao/Farmador")
                                        local AutoMaterial = require("Scripts/Automacao/AutoMaterial")

                                        -- SISTEMAS
                                        local Navegacao = require("Sistemas/Navegacao")
                                        local Configuracoes = require("Sistemas/Configuracoes")
                                        local Notificacoes = require("Sistemas/Notificacoes")

                                        -- ANIMAÇÕES
                                        local Entrada = require("Animacoes/Entrada")
                                        local Transicoes = require("Animacoes/Transicoes")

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
                                        CriarApresentacao(Paginas.Farm, "Farm", "Materiais e experiência.")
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
                                        BotaoAuto.Size = UDim2.new(0.68, 0, 0, 40)
                                        BotaoAuto.Position = UDim2.new(0, 10, 0, 240) -- Fica abaixo do seletor
                                        BotaoAuto.TextScaled = true
                                        local LimiteBotaoAuto = Instance.new("UITextSizeConstraint")
                                        LimiteBotaoAuto.MinTextSize = 10
                                        LimiteBotaoAuto.MaxTextSize = 14
                                        LimiteBotaoAuto.Parent = BotaoAuto
                                        BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
                                        BotaoAuto.TextColor3 = Color3.new(1, 1, 1)
                                        BotaoAuto.TextSize = 14
                                        BotaoAuto.Font = Enum.Font.GothamBold
                                        BotaoAuto.Text = "LIGAR AUTO FARM"
                                        BotaoAuto.Parent = Paginas.Farm
                                        Instance.new("UICorner", BotaoAuto).CornerRadius = UDim.new(0, 6)

                                        -- Botão X de Emergência
                                        local BotaoX = Instance.new("TextButton")
                                        BotaoX.Size = UDim2.new(0.16, 0, 0, 40)
                                        BotaoX.Position = UDim2.new(0.72, 0, 0, 240)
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
                                                BotaoAuto.Text = "DESLIGAR AUTO"
                                                BotaoAuto.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
                                                SistemaNotificacoes.Enviar("Auto Farm Ligado", "Sucesso")
                                            else
                                                BotaoAuto.Text = "LIGAR AUTO FARM"
                                                BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
                                                if Farmador.Parar then Farmador.Parar() end
                                                SistemaNotificacoes.Enviar("Auto Farm Desligado", "Info")
                                            end
                                        end)

                                        BotaoX.Activated:Connect(function()
                                            PararTudo()
                                            BotaoAuto.Text = "LIGAR AUTO FARM"
                                            BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
                                        end)

                                        -- MINIMIZAR E ANIMAÇÃO
                                        Minimizar.Criar(ScreenGui, Janela, Cores)
                                        Entrada.Executar(Janela)

                                        print("SHADOW GARDEN carregado com sucesso!")

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Panels/Componentes/Botoes.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        local Botoes = {}

                                        function Botoes.Criar(Lista, Cores, Categorias, Callback)
                                            local Sistema = {Botoes = {}, Selecionado = nil}
                                            local CorNormal = Color3.fromRGB(23, 18, 31)
                                            local CorSelecionada = Color3.fromRGB(91, 33, 182)

                                            -- Organiza os botões em coluna para que não fiquem sobrepostos.
                                            local Layout = Instance.new("UIListLayout")
                                            Layout.Name = "LayoutCategorias"
                                            Layout.FillDirection = Enum.FillDirection.Vertical
                                            Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                                            Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                            Layout.Padding = UDim.new(0, 6)
                                            Layout.Parent = Lista

                                            for Ordem, Nome in ipairs(Categorias) do
                                                local Botao = Instance.new("TextButton")
                                                Botao.Name = Nome .. "Button"
                                                Botao.Size = UDim2.new(1, 0, 0, 36)
                                                Botao.BackgroundColor3 = CorNormal
                                                Botao.BorderSizePixel = 0
                                                Botao.Text = Nome
                                                Botao.TextColor3 = Cores.Lavanda
                                                Botao.TextScaled = true
                                                Botao.Font = Enum.Font.GothamMedium
                                                Botao.LayoutOrder = Ordem
                                                Botao.AutoButtonColor = false
                                                Botao.Parent = Lista

                                                local Limite = Instance.new("UITextSizeConstraint")
                                                Limite.MinTextSize = 9
                                                Limite.MaxTextSize = 13
                                                Limite.Parent = Botao

                                                Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                                                local function AtualizarAltura()
                                                    local escala = math.clamp(Lista.AbsoluteSize.X / 143, 0.72, 1.12)
                                                    Botao.Size = UDim2.new(1, 0, 0, math.floor(36 * escala))
                                                end
                                                Lista:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarAltura)
                                                AtualizarAltura()

                                                Botao.MouseEnter:Connect(function()
                                                    if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = Color3.fromRGB(40, 28, 55) end
                                                end)
                                                Botao.MouseLeave:Connect(function()
                                                    if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = CorNormal end
                                                end)
                                                Botao.Activated:Connect(function()
                                                    Sistema.Selecionar(Nome)
                                                    if Callback then Callback(Nome) end
                                                end)
                                                Sistema.Botoes[Nome] = Botao
                                            end

                                            function Sistema.Selecionar(Nome)
                                                if not Sistema.Botoes[Nome] then return end
                                                Sistema.Selecionado = Nome
                                                for NomeBotao, Botao in pairs(Sistema.Botoes) do
                                                    Botao.BackgroundColor3 = NomeBotao == Nome and CorSelecionada or CorNormal
                                                end
                                            end
                                            return Sistema
                                        end

                                        return Botoes

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Panels/Componentes/ControlesFarm.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)

                                        local ControlesFarm = {}

                                        function ControlesFarm.Criar(Pagina, Cores)

                                            local Sistema = {
                                                Estados = {}
                                            }

                                            local Painel = Instance.new("Frame")
                                            Painel.Name = "ControlesFarm"
                                            Painel.Size = UDim2.fromOffset(260, 112)
                                            Painel.Position = UDim2.fromOffset(10, 340)
                                            Painel.BackgroundColor3 = Cores.FundoSecundario
                                            Painel.BorderSizePixel = 0
                                            Painel.Parent = Pagina

                                            local Canto = Instance.new("UICorner")
                                            Canto.CornerRadius = UDim.new(0, 8)
                                            Canto.Parent = Painel

                                            local Borda = Instance.new("UIStroke")
                                            Borda.Color = Cores.Borda
                                            Borda.Thickness = 1
                                            Borda.Parent = Painel

                                            local function CriarInterruptor(Nome, Ordem)

                                                Sistema.Estados[Nome] = false

                                                local Linha = Instance.new("Frame")
                                                Linha.Name = Nome
                                                Linha.Size = UDim2.new(1, -16, 0, 42)
                                                Linha.Position = UDim2.fromOffset(8, 8 + ((Ordem - 1) * 48))
                                                Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                                Linha.BorderSizePixel = 0
                                                Linha.Parent = Painel

                                                local CantoLinha = Instance.new("UICorner")
                                                CantoLinha.CornerRadius = UDim.new(0, 6)
                                                CantoLinha.Parent = Linha

                                                local Texto = Instance.new("TextLabel")
                                                Texto.Size = UDim2.new(1, -75, 1, 0)
                                                Texto.Position = UDim2.fromOffset(10, 0)
                                                Texto.BackgroundTransparency = 1
                                                Texto.Text = Nome
                                                Texto.TextColor3 = Cores.Lavanda
                                                Texto.TextSize = 12
                                                Texto.Font = Enum.Font.GothamSemibold
                                                Texto.TextXAlignment = Enum.TextXAlignment.Left
                                                Texto.Parent = Linha

                                                local Botao = Instance.new("TextButton")
                                                Botao.Size = UDim2.fromOffset(48, 25)
                                                Botao.Position = UDim2.new(1, -58, 0.5, -12)
                                                Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                                Botao.BorderSizePixel = 0
                                                Botao.Text = "OFF"
                                                Botao.TextColor3 = Color3.new(1, 1, 1)
                                                Botao.TextSize = 10
                                                Botao.Font = Enum.Font.GothamBold
                                                Botao.Parent = Linha

                                                local CantoBotao = Instance.new("UICorner")
                                                CantoBotao.CornerRadius = UDim.new(1, 0)
                                                CantoBotao.Parent = Botao

                                                Botao.Activated:Connect(function()

                                                    Sistema.Estados[Nome] = not Sistema.Estados[Nome]

                                                    if Sistema.Estados[Nome] then
                                                        Botao.Text = "ON"
                                                        Botao.BackgroundColor3 = Cores.RoxoNeon
                                                    else
                                                        Botao.Text = "OFF"
                                                        Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                                    end

                                                    print(Nome, Sistema.Estados[Nome])

                                                end)
                                            end

                                            CriarInterruptor("Farm Materiais", 1)
                                            CriarInterruptor("Farm LV", 2)

                                            Sistema.Painel = Painel

                                            return Sistema
                                        end

                                        return ControlesFarm

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Panels/Componentes/Dropdown.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        
                                        local Dropdown = {}
                                        
                                        local TweenService = game:GetService("TweenService")
                                        
                                        function Dropdown.Criar(Pai, Cores, Nome, Opcoes, Callback)
                                        
                                            local Selecionado = nil
                                            local Aberto = false
                                        
                                            -- CONTAINER
                                            local Container = Instance.new("Frame")
                                            Container.Name = "Dropdown_" .. Nome
                                            Container.Size = UDim2.new(1, 0, 0, 42)
                                            Container.BackgroundTransparency = 1
                                            Container.ClipsDescendants = false
                                            Container.Parent = Pai
                                        
                                            -- BOTÃO PRINCIPAL
                                            local Botao = Instance.new("TextButton")
                                            Botao.Name = "BotaoDropdown"
                                            Botao.Size = UDim2.new(1, 0, 0, 42)
                                            Botao.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
                                            Botao.BorderSizePixel = 0
                                            Botao.Text = ""
                                            Botao.AutoButtonColor = false
                                            Botao.Parent = Container
                                        
                                            local Cantos = Instance.new("UICorner")
                                            Cantos.CornerRadius = UDim.new(0, 8)
                                            Cantos.Parent = Botao
                                        
                                            local Borda = Instance.new("UIStroke")
                                            Borda.Color = Cores.RoxoEscuro
                                            Borda.Thickness = 1
                                            Borda.Transparency = 0.35
                                            Borda.Parent = Botao
                                        
                                            -- TEXTO
                                            local Texto = Instance.new("TextLabel")
                                            Texto.Name = "TextoSelecionado"
                                            Texto.Size = UDim2.new(1, -55, 1, 0)
                                            Texto.Position = UDim2.new(0, 14, 0, 0)
                                            Texto.BackgroundTransparency = 1
                                            Texto.Text = Nome
                                            Texto.TextColor3 = Cores.Lavanda
                                            Texto.TextSize = 13
                                            Texto.Font = Enum.Font.GothamSemibold
                                            Texto.TextXAlignment = Enum.TextXAlignment.Left
                                            Texto.Parent = Botao
                                        
                                            -- SETA
                                            local Seta = Instance.new("TextLabel")
                                            Seta.Size = UDim2.fromOffset(30, 42)
                                            Seta.Position = UDim2.new(1, -35, 0, 0)
                                            Seta.BackgroundTransparency = 1
                                            Seta.Text = "▼"
                                            Seta.TextColor3 = Cores.RoxoNeon
                                            Seta.TextSize = 13
                                            Seta.Font = Enum.Font.GothamBold
                                            Seta.Parent = Botao
                                        
                                            -- LISTA
                                            local Lista = Instance.new("Frame")
                                            Lista.Name = "ListaOpcoes"
                                            Lista.Size = UDim2.new(1, 0, 0, 0)
                                            Lista.Position = UDim2.new(0, 0, 0, 47)
                                            Lista.BackgroundColor3 = Color3.fromRGB(17, 13, 23)
                                            Lista.BorderSizePixel = 0
                                            Lista.ClipsDescendants = true
                                            Lista.Visible = true
                                            Lista.Parent = Container
                                        
                                            local ListaCantos = Instance.new("UICorner")
                                            ListaCantos.CornerRadius = UDim.new(0, 8)
                                            ListaCantos.Parent = Lista
                                        
                                            local ListaBorda = Instance.new("UIStroke")
                                            ListaBorda.Color = Cores.RoxoEscuro
                                            ListaBorda.Thickness = 1
                                            ListaBorda.Transparency = 0.4
                                            ListaBorda.Parent = Lista
                                        
                                            local Layout = Instance.new("UIListLayout")
                                            Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                            Layout.Parent = Lista
                                        
                                            -- ATUALIZAR
                                            local function Atualizar()
                                        
                                                local Altura = Aberto and (#Opcoes * 36) or 0
                                        
                                                local Tamanho = Aberto and (47 + Altura) or 42
                                        
                                                TweenService:Create(
                                                    Container,
                                                    TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                                                    {
                                                        Size = UDim2.new(1, 0, 0, Tamanho)
                                                    }
                                                ):Play()
                                        
                                                TweenService:Create(
                                                    Lista,
                                                    TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                                                    {
                                                        Size = UDim2.new(1, 0, 0, Altura)
                                                    }
                                                ):Play()
                                        
                                                Seta.Text = Aberto and "▲" or "▼"
                                        
                                                if Selecionado then
                                                    Texto.Text = Selecionado
                                                else
                                                    Texto.Text = Nome
                                                end
                                            end
                                        
                                            -- CRIAR OPÇÕES
                                            for Indice, Opcao in ipairs(Opcoes) do
                                        
                                                local Item = Instance.new("TextButton")
                                                Item.Name = "Opcao_" .. tostring(Indice)
                                                Item.Size = UDim2.new(1, 0, 0, 36)
                                                Item.BackgroundColor3 = Lista.BackgroundColor3
                                                Item.BorderSizePixel = 0
                                                Item.AutoButtonColor = false
                                                Item.Text = "   " .. tostring(Opcao)
                                                Item.TextColor3 = Cores.TextoPrincipal
                                                Item.TextSize = 12
                                                Item.Font = Enum.Font.Gotham
                                                Item.TextXAlignment = Enum.TextXAlignment.Left
                                                Item.LayoutOrder = Indice
                                                Item.Parent = Lista
                                        
                                                Item.MouseEnter:Connect(function()
                                                    TweenService:Create(
                                                        Item,
                                                        TweenInfo.new(0.15),
                                                        {
                                                            BackgroundColor3 = Cores.RoxoEscuro
                                                        }
                                                    ):Play()
                                                end)
                                        
                                                Item.MouseLeave:Connect(function()
                                                    TweenService:Create(
                                                        Item,
                                                        TweenInfo.new(0.15),
                                                        {
                                                            BackgroundColor3 = Lista.BackgroundColor3
                                                        }
                                                    ):Play()
                                                end)
                                        
                                                Item.MouseButton1Click:Connect(function()
                                        
                                                    Selecionado = tostring(Opcao)
                                                    Aberto = false
                                        
                                                    Atualizar()
                                        
                                                    if Callback then
                                                        Callback(Opcao)
                                                    end
                                                end)
                                            end
                                        
                                            -- ABRIR E FECHAR
                                            Botao.MouseButton1Click:Connect(function()
                                                Aberto = not Aberto
                                                Atualizar()
                                            end)
                                        
                                            return {
                                                Container = Container,
                                                Botao = Botao,
                                        
                                                GetSelecionado = function()
                                                    return Selecionado
                                                end
                                            }
                                        end
                                        
                                        return Dropdown

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Panels/Componentes/SeletorIlhas.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)

                                        local SeletorIlhas = {}

                                        SeletorIlhas.Ilhas = {
                                            "Harbor Island",
                                            "Solmar Island",
                                            "Forbidden Island",
                                            "Circus Town",
                                            "Golden Dunes",
                                            "Frost Island",
                                            "Skull Island",
                                            "Shark Park",
                                            "Rustfall",
                                            "Prison",
                                            "Valoria",
                                            "Windhaven",
                                            "Volcano Island (Vulcan Island)",
                                            "Ashforge Bastion",
                                            "Bastion Reach (Marine Ford)",
                                            "Nerivia (Nerúvia)",
                                            "Wandering Bastille",
                                            "Heavenstep Mountain",
                                            "Dark Arena",
                                            "Kraken's Rest"
                                        }

                                        function SeletorIlhas.Criar(Pagina, Cores, CallbackSelecao, CallbackInterruptor)

                                            local Sistema = {}

                                            Sistema.IlhaSelecionada = nil
                                            Sistema.TeleporteAtivo = false
                                            Sistema.Botoes = {}

                                            local Painel = Instance.new("Frame")
                                            Painel.Name = "PainelTeleporte"
                                            Painel.Size = UDim2.new(1, -20, 0, 150)
                                            Painel.Position = UDim2.fromOffset(10, 110)
                                            Painel.BackgroundColor3 = Cores.FundoSecundario
                                            Painel.BorderSizePixel = 0
                                            Painel.Parent = Pagina

                                            local Canto = Instance.new("UICorner")
                                            Canto.CornerRadius = UDim.new(0, 8)
                                            Canto.Parent = Painel

                                            local Borda = Instance.new("UIStroke")
                                            Borda.Color = Cores.Borda
                                            Borda.Thickness = 1
                                            Borda.Parent = Painel

                                            local Titulo = Instance.new("TextLabel")
                                            Titulo.Size = UDim2.new(1, -20, 0, 25)
                                            Titulo.Position = UDim2.fromOffset(10, 7)
                                            Titulo.BackgroundTransparency = 1
                                            Titulo.Text = "Selecionar Ilha"
                                            Titulo.TextColor3 = Cores.Lavanda
                                            Titulo.TextSize = 14
                                            Titulo.Font = Enum.Font.GothamBold
                                            Titulo.TextXAlignment = Enum.TextXAlignment.Left
                                            Titulo.Parent = Painel

                                            local BotaoIlha = Instance.new("TextButton")
                                            BotaoIlha.Name = "BotaoSelecionarIlha"
                                            BotaoIlha.Size = UDim2.new(1, -20, 0, 36)
                                            BotaoIlha.Position = UDim2.fromOffset(10, 42)
                                            BotaoIlha.BackgroundColor3 = Color3.fromRGB(32, 24, 43)
                                            BotaoIlha.BorderSizePixel = 0
                                            BotaoIlha.Text = "Escolher ilha     ▼"
                                            BotaoIlha.TextColor3 = Cores.TextoPrincipal
                                            BotaoIlha.TextScaled = true
                                            local LimiteTextoIlha = Instance.new("UITextSizeConstraint")
                                            LimiteTextoIlha.MinTextSize = 9
                                            LimiteTextoIlha.MaxTextSize = 12
                                            LimiteTextoIlha.Parent = BotaoIlha
                                            BotaoIlha.Font = Enum.Font.GothamMedium
                                            BotaoIlha.Parent = Painel

                                            local CantoIlha = Instance.new("UICorner")
                                            CantoIlha.CornerRadius = UDim.new(0, 6)
                                            CantoIlha.Parent = BotaoIlha

                                            -- INTERRUPTOR

                                            local Linha = Instance.new("Frame")
                                            Linha.Name = "ControleTeleporte"
                                            Linha.Size = UDim2.new(1, -20, 0, 38)
                                            Linha.Position = UDim2.fromOffset(10, 88)
                                            Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                            Linha.BorderSizePixel = 0
                                            Linha.Parent = Painel

                                            local CantoLinha = Instance.new("UICorner")
                                            CantoLinha.CornerRadius = UDim.new(0, 6)
                                            CantoLinha.Parent = Linha

                                            local Texto = Instance.new("TextLabel")
                                            Texto.Size = UDim2.new(1, -65, 1, 0)
                                            Texto.Position = UDim2.fromOffset(10, 0)
                                            Texto.BackgroundTransparency = 1
                                            Texto.Text = "Teleporte"
                                            Texto.TextColor3 = Cores.Lavanda
                                            Texto.TextSize = 12
                                            Texto.Font = Enum.Font.GothamSemibold
                                            Texto.TextXAlignment = Enum.TextXAlignment.Left
                                            Texto.Parent = Linha

                                            local Interruptor = Instance.new("TextButton")
                                            Interruptor.Size = UDim2.fromOffset(45, 24)
                                            Interruptor.Position = UDim2.new(1, -55, 0.5, -12)
                                            Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                            Interruptor.BorderSizePixel = 0
                                            Interruptor.Text = "OFF"
                                            Interruptor.TextColor3 = Color3.new(1, 1, 1)
                                            Interruptor.TextSize = 10
                                            Interruptor.Font = Enum.Font.GothamBold
                                            Interruptor.Parent = Linha

                                            local CantoInterruptor = Instance.new("UICorner")
                                            CantoInterruptor.CornerRadius = UDim.new(1, 0)
                                            CantoInterruptor.Parent = Interruptor

                                            -- LISTA DE ILHAS

                                            local Lista = Instance.new("ScrollingFrame")
                                            Lista.Name = "ListaIlhas"
                                            Lista.Size = UDim2.new(1, -20, 0, 120)
                                            Lista.Position = UDim2.fromOffset(10, 132)
                                            Lista.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
                                            Lista.BorderSizePixel = 0
                                            Lista.ScrollBarThickness = 3
                                            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                                            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                                            Lista.Visible = false
                                            Lista.ZIndex = 5
                                            Lista.Parent = Painel

                                            local Layout = Instance.new("UIListLayout")
                                            Layout.Padding = UDim.new(0, 4)
                                            Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                            Layout.Parent = Lista

                                            local ListaAberta = false

                                            local function CriarBotaoIlha(Nome, Ordem)

                                                local Item = Instance.new("TextButton")
                                                Item.Name = "Ilha_" .. Ordem
                                                Item.Size = UDim2.new(1, -6, 0, 30)
                                                Item.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                                Item.BorderSizePixel = 0
                                                Item.Text = Nome
                                                Item.TextColor3 = Cores.TextoPrincipal
                                                Item.TextSize = 11
                                                Item.Font = Enum.Font.GothamMedium
                                                Item.LayoutOrder = Ordem
                                                Item.ZIndex = 6
                                                Item.Parent = Lista

                                                local CantoItem = Instance.new("UICorner")
                                                CantoItem.CornerRadius = UDim.new(0, 5)
                                                CantoItem.Parent = Item

                                                Item.Activated:Connect(function()

                                                    Sistema.IlhaSelecionada = Nome
                                                    BotaoIlha.Text = Nome .. "     ▼"

                                                    ListaAberta = false
                                                    Lista.Visible = false
                                                    Painel.Size = UDim2.new(1, -20, 0, 150)

                                                    if CallbackSelecao then
                                                        CallbackSelecao(Nome)
                                                    end

                                                end)

                                                Sistema.Botoes[Nome] = Item
                                            end

                                            for Ordem, Nome in ipairs(SeletorIlhas.Ilhas) do
                                                CriarBotaoIlha(Nome, Ordem)
                                            end

                                            BotaoIlha.Activated:Connect(function()

                                                ListaAberta = not ListaAberta
                                                Lista.Visible = ListaAberta

                                                if ListaAberta then
                                                    Painel.Size = UDim2.new(1, -20, 0, 260)
                                                    BotaoIlha.Text = "Escolher ilha     ▲"
                                                else
                                                    Painel.Size = UDim2.new(1, -20, 0, 150)
                                                    BotaoIlha.Text =
                                                        (Sistema.IlhaSelecionada or "Escolher ilha") .. "     ▼"
                                                end

                                            end)

                                            Interruptor.Activated:Connect(function()

                                                Sistema.TeleporteAtivo = not Sistema.TeleporteAtivo

                                                if Sistema.TeleporteAtivo then
                                                    Interruptor.Text = "ON"
                                                    Interruptor.BackgroundColor3 = Cores.RoxoNeon
                                                else
                                                    Interruptor.Text = "OFF"
                                                    Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                                end

                                                if CallbackInterruptor then
                                                    CallbackInterruptor(Sistema.TeleporteAtivo)
                                                end

                                            end)

                                            Sistema.Painel = Painel
                                            Sistema.Lista = Lista
                                            Sistema.Interruptor = Interruptor
                                            Sistema.BotaoIlha = BotaoIlha

                                            return Sistema
                                        end

                                        return SeletorIlhas

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Panels/Componentes/SeletorMateriais.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        local SeletorMateriais = {}

                                        SeletorMateriais.Materiais = {
                                            -- COMUNS
                                            "Raw Metal", "Hemp Rope", "Canvas Scrap", "Pine Tar", "Seashell",
                                            -- INCOMUNS
                                            "Coral Bead", "Frostforged Iron", "Gold Leaf", "Haunted Alloy",
                                            "Salted Sharkskin", "Sun-Etched Tablet", "Tempered Glass",

                                            -- RAROS
                                            "Arena Token Shard", "Bone Glue", "Bronze Fittings", "Champion Leather",
                                            "Cloud Weave", "Forge Ember", "Sky Alloy", "Steel Plate",

                                            -- ÉPICOS
                                            "Blessed Water", "Brimstone Compound", "Charged Alloy", "Gladiator Steel",
                                            "Gladiator's Mastery Scroll", "Marble Mosaic", "Naval Shot",
                                            "Obsidian Plate", "Officer's Braid", "Storm Silk",

                                            -- LENDÁRIO
                                            "Colossus Core",
                                        }

                                        local COR_ITEM_NORMAL = Color3.fromRGB(29, 23, 38)

                                        function SeletorMateriais.Criar(Pagina, Cores, Callback)

                                            -- =========================================================
                                            -- ESTADO DO SISTEMA
                                            -- =========================================================
                                            local Sistema = {
                                                Selecionado = nil,   -- nome do material escolhido (ou nil)
                                                Botoes      = {},    -- [nome] = TextButton
                                                Aberta      = false, -- dropdown aberto?
                                                Callback    = Callback,
                                            }

                                            -- =========================================================
                                            -- CONSTRUÇÃO DA UI
                                            -- =========================================================
                                            local Painel = Instance.new("Frame")
                                            Painel.Name                   = "PainelMateriais"
                                            Painel.Size                   = UDim2.new(1, -20, 0, 100)
                                            Painel.Position               = UDim2.new(0, 10, 0, 110)
                                            Painel.BackgroundColor3       = Cores.FundoSecundario
                                            Painel.BorderSizePixel        = 0
                                            Painel.Parent                 = Pagina

                                            Instance.new("UICorner", Painel).CornerRadius = UDim.new(0, 8)
                                            local Borda = Instance.new("UIStroke", Painel)
                                            Borda.Color     = Cores.Borda
                                            Borda.Thickness = 1

                                            local Titulo = Instance.new("TextLabel")
                                            Titulo.Size                   = UDim2.new(1, -20, 0, 25)
                                            Titulo.Position               = UDim2.fromOffset(10, 7)
                                            Titulo.BackgroundTransparency = 1
                                            Titulo.Text                   = "Materiais"
                                            Titulo.TextColor3             = Cores.Lavanda
                                            Titulo.TextSize               = 14
                                            Titulo.Font                   = Enum.Font.GothamBold
                                            Titulo.TextXAlignment         = Enum.TextXAlignment.Left
                                            Titulo.Parent                 = Painel

                                            local Botao = Instance.new("TextButton")
                                            Botao.Name              = "AbrirLista"
                                            Botao.Size              = UDim2.new(1, -20, 0, 38)
                                            Botao.Position          = UDim2.fromOffset(10, 42)
                                            Botao.BackgroundColor3  = Color3.fromRGB(32, 24, 43)
                                            Botao.BorderSizePixel   = 0
                                            Botao.TextColor3        = Cores.TextoPrincipal
                                            Botao.TextScaled         = true
                                            local LimiteTextoBotao = Instance.new("UITextSizeConstraint")
                                            LimiteTextoBotao.MinTextSize = 9
                                            LimiteTextoBotao.MaxTextSize = 12
                                            LimiteTextoBotao.Parent = Botao
                                            Botao.Font              = Enum.Font.GothamMedium
                                            Botao.Text              = "Selecionar material     ▼"
                                            Botao.Parent            = Painel

                                            Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                                            local Lista = Instance.new("ScrollingFrame")
                                            Lista.Name                  = "ListaMateriais"
                                            Lista.Size                  = UDim2.new(1, -20, 0, 120)
                                            Lista.Position              = UDim2.fromOffset(10, 85)
                                            Lista.BackgroundColor3      = Color3.fromRGB(20, 16, 27)
                                            Lista.BorderSizePixel       = 0
                                            Lista.ScrollBarThickness    = 3
                                            Lista.ScrollBarImageColor3  = Cores.RoxoNeon
                                            Lista.CanvasSize            = UDim2.new(0, 0, 0, 0)
                                            Lista.AutomaticCanvasSize   = Enum.AutomaticSize.Y
                                            Lista.ClipsDescendants      = true   -- NOVO: evita itens vazando
                                            Lista.Visible               = false
                                            Lista.Parent                = Painel

                                            Instance.new("UICorner", Lista).CornerRadius = UDim.new(0, 6)

                                            local Layout = Instance.new("UIListLayout")
                                            Layout.Padding   = UDim.new(0, 4)
                                            Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                            Layout.Parent    = Lista

                                            -- =========================================================
                                            -- FUNÇÕES INTERNAS
                                            -- =========================================================

                                            -- Texto do botão principal, sempre consistente
                                            local function AtualizarTextoBotao()
                                                local Base = Sistema.Selecionado or "Selecionar material"
                                                local Seta = Sistema.Aberta and "▲" or "▼"
                                                Botao.Text = Base .. "     " .. Seta
                                            end

                                            -- Aplica seleção visual + lógica (usado pelo clique E pela API pública)
                                            local function AplicarSelecao(Nome)
                                                Sistema.Selecionado = Nome

                                                for NomeMat, Btn in pairs(Sistema.Botoes) do
                                                    Btn.BackgroundColor3 = (NomeMat == Nome)
                                                        and Cores.RoxoEscuro
                                                        or  COR_ITEM_NORMAL
                                                end

                                                Sistema.Aberta = false
                                                Lista.Visible  = false
                                                Painel.Size    = UDim2.new(1, -20, 0, 100)
                                                AtualizarTextoBotao()

                                                if Sistema.Callback then
                                                    Sistema.Callback(Nome)
                                                end
                                            end

                                            -- =========================================================
                                            -- CRIAÇÃO DOS BOTÕES DE MATERIAL
                                            -- =========================================================
                                            for Ordem, Nome in ipairs(SeletorMateriais.Materiais) do
                                                local Item = Instance.new("TextButton")
                                                Item.Name              = "Material_" .. Ordem
                                                Item.Size              = UDim2.new(1, -6, 0, 30)
                                                Item.BackgroundColor3  = COR_ITEM_NORMAL
                                                Item.BorderSizePixel   = 0
                                                Item.Text              = Nome
                                                Item.TextColor3        = Cores.TextoPrincipal
                                                Item.TextSize          = 11
                                                Item.Font              = Enum.Font.GothamMedium
                                                Item.LayoutOrder       = Ordem
                                                Item.Parent            = Lista

                                                Instance.new("UICorner", Item).CornerRadius = UDim.new(0, 5)

                                                Item.Activated:Connect(function()
                                                    AplicarSelecao(Nome)
                                                end)

                                                Sistema.Botoes[Nome] = Item
                                            end

                                            -- =========================================================
                                            -- ABRIR / FECHAR LISTA
                                            -- =========================================================
                                            Botao.Activated:Connect(function()
                                                Sistema.Aberta = not Sistema.Aberta
                                                Lista.Visible  = Sistema.Aberta

                                                Painel.Size = Sistema.Aberta
                                                    and UDim2.new(1, -20, 0, 215)
                                                    or  UDim2.new(1, -20, 0, 100)

                                                AtualizarTextoBotao()
                                            end)

                                            -- =========================================================
                                            -- API PÚBLICA
                                            -- =========================================================

                                            -- Seleciona um material por nome (usado pelo AutoMaterial depois)
                                            function Sistema.Selecionar(Nome)
                                                if Sistema.Botoes[Nome] then
                                                    AplicarSelecao(Nome)
                                                    return true
                                                end
                                                return false
                                            end

                                            -- Remove a seleção atual
                                            function Sistema.Limpar()
                                                AplicarSelecao(nil)
                                                Botao.Text = "Selecionar material     ▼"
                                            end

                                            -- Retorna a lista de nomes (para debug / auto)
                                            function Sistema.Listar()
                                                local T = {}
                                                for Nome in pairs(Sistema.Botoes) do
                                                    table.insert(T, Nome)
                                                end
                                                table.sort(T)
                                                return T
                                            end

                                            -- Referências externas
                                            Sistema.Painel = Painel
                                            Sistema.Lista  = Lista
                                            Sistema.Botao  = Botao

                                            return Sistema
                                        end

                                        return SeletorMateriais

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Panels/Estrutura/Minimizar.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        local Minimizar = {}

                                        function Minimizar.Criar(ScreenGui, Janela, Cores)

                                            local Sistema = {}
                                            local UserInputService = game:GetService("UserInputService")

                                            local Botao = Instance.new("TextButton")
                                            Botao.Name = "BotaoMinimizar"
                                            Botao.Size = UDim2.fromOffset(32, 32)
                                            Botao.Position = UDim2.new(1, -45, 0, 12)
                                            Botao.BackgroundColor3 = Cores.FundoSecundario
                                            Botao.Text = "—"
                                            Botao.TextColor3 = Cores.RoxoNeon
                                            Botao.TextSize = 20
                                            Botao.Font = Enum.Font.GothamBold
                                            Botao.AutoButtonColor = true
                                            Botao.Parent = Janela

                                            Instance.new("UICorner", Botao).CornerRadius = UDim.new(1, 0)

                                            -- A BOLINHA COMEÇA NO CANTO INFERIOR DIREITO, NÃO NO CENTRO.
                                            -- A posição não é redefinida ao minimizar/abrir o painel.

                                            local Bolinha = Instance.new("ImageButton")
                                            Bolinha.Name = "BotaoRetomarPainel"
                                            Bolinha.Size = UDim2.fromOffset(58, 58)
                                            Bolinha.AnchorPoint = Vector2.new(1, 1)
                                            Bolinha.Position = UDim2.new(1, -18, 1, -90)
                                            Bolinha.BackgroundColor3 = Cores.FundoPrincipal
                                            Bolinha.BorderSizePixel = 0
                                            Bolinha.Image = "rbxassetid://16372539870"
                                            Bolinha.ScaleType = Enum.ScaleType.Fit
                                            Bolinha.Visible = false
                                            Bolinha.AutoButtonColor = false
                                            Bolinha.Parent = ScreenGui

                                            Instance.new("UICorner", Bolinha).CornerRadius = UDim.new(1, 0)

                                            local Borda = Instance.new("UIStroke")
                                            Borda.Color = Cores.RoxoNeon
                                            Borda.Thickness = 2
                                            Borda.Parent = Bolinha

                                            Botao.Activated:Connect(function()
                                                Janela.Visible = false
                                                Bolinha.Visible = true
                                            end)

                                            local Arrastando = false
                                            local FoiArrastada = false
                                            local EntradaAtiva
                                            local PosicaoInicial
                                            local MovimentoInicial

                                            Bolinha.InputBegan:Connect(function(Input)
                                                if Input.UserInputType == Enum.UserInputType.MouseButton1
                                                or Input.UserInputType == Enum.UserInputType.Touch then
                                                    Arrastando = true
                                                    FoiArrastada = false
                                                    EntradaAtiva = Input
                                                    MovimentoInicial = Input.Position
                                                    PosicaoInicial = Bolinha.AbsolutePosition
                                                end
                                            end)

                                            UserInputService.InputChanged:Connect(function(Input)
                                                if not Arrastando or not MovimentoInicial then return end

                                                local MovimentoValido =
                                                    Input.UserInputType == Enum.UserInputType.MouseMovement
                                                    or Input.UserInputType == Enum.UserInputType.Touch

                                                if MovimentoValido then
                                                    local Delta = Input.Position - MovimentoInicial
                                                    if Delta.Magnitude > 5 then FoiArrastada = true end

                                                    local Camera = workspace.CurrentCamera
                                                    if not Camera then return end

                                                    local Tela = Camera.ViewportSize
                                                    local Tamanho = Bolinha.AbsoluteSize
                                                    local X = math.clamp(PosicaoInicial.X + Delta.X, 0, Tela.X - Tamanho.X)
                                                    local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, Tela.Y - Tamanho.Y)

                                                    Bolinha.AnchorPoint = Vector2.new(0, 0)
                                                    Bolinha.Position = UDim2.fromOffset(X, Y)
                                                end
                                            end)

                                            UserInputService.InputEnded:Connect(function(Input)
                                                if not Arrastando or Input ~= EntradaAtiva then return end

                                                Arrastando = false

                                                if not FoiArrastada then
                                                    Janela.Visible = true
                                                    Bolinha.Visible = false
                                                end

                                                EntradaAtiva = nil
                                                MovimentoInicial = nil
                                                PosicaoInicial = nil
                                            end)

                                            Sistema.Bolinha = Bolinha
                                            Sistema.Botao = Botao

                                            return Sistema
                                        end

                                        return Minimizar

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Panels/Estrutura/Painel.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        local Painel = {}

                                        function Painel.Criar(PlayerGui, Cores)
                                            local UserInputService = game:GetService("UserInputService")

                                            local ScreenGui = Instance.new("ScreenGui")
                                            ScreenGui.Name = "TheEminence"
                                            ScreenGui.ResetOnSpawn = false
                                            ScreenGui.IgnoreGuiInset = true
                                            ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                                            ScreenGui.Parent = PlayerGui

                                            local Janela = Instance.new("Frame")
                                            Janela.Name = "JanelaPrincipal"
                                            Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                                            Janela.BackgroundColor3 = Color3.fromRGB(9, 9, 13)
                                            Janela.BorderSizePixel = 0
                                            Janela.ClipsDescendants = true
                                            Janela.Parent = ScreenGui

                                            Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 10)
                                            local Borda = Instance.new("UIStroke", Janela)
                                            Borda.Name = "BordaNeon"
                                            Borda.Color = Cores.RoxoNeon
                                            Borda.Thickness = 1.5

                                            -- Layout proporcional: sidebar, cabeçalho e conteúdo acompanham a janela.
                                            local function AtualizarTamanho()
                                                local Camera = workspace.CurrentCamera
                                                if not Camera then return end
                                                local Tela = Camera.ViewportSize
                                                local largura, altura

                                                if Tela.X < 800 then
                                                    largura = Tela.X * 0.96
                                                    altura = Tela.Y * 0.82
                                                else
                                                    largura = math.min(Tela.X * 0.52, 900)
                                                    altura = math.min(Tela.Y * 0.66, 620)
                                                end

                                                Janela.Size = UDim2.fromOffset(math.floor(largura), math.floor(altura))
                                                if Janela.AnchorPoint == Vector2.new(0.5, 0.5) then
                                                    Janela.Position = UDim2.fromScale(0.5, 0.5)
                                                end
                                            end

                                            AtualizarTamanho()
                                            local Camera = workspace.CurrentCamera
                                            if Camera then
                                                Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
                                            end

                                            local Cabecalho = Instance.new("Frame")
                                            Cabecalho.Name = "Cabecalho"
                                            Cabecalho.Size = UDim2.new(0.77, 0, 0, 48)
                                            Cabecalho.Position = UDim2.new(0.23, 0, 0, 0)
                                            Cabecalho.BackgroundTransparency = 1
                                            Cabecalho.BorderSizePixel = 0
                                            Cabecalho.Active = true
                                            Cabecalho.Parent = Janela

                                            local Titulo = Instance.new("TextLabel")
                                            Titulo.Name = "Titulo"
                                            Titulo.Size = UDim2.new(1, -58, 1, 0)
                                            Titulo.Position = UDim2.fromOffset(8, 0)
                                            Titulo.BackgroundTransparency = 1
                                            Titulo.Text = "THE EMINENCE"
                                            Titulo.TextColor3 = Cores.Lavanda
                                            Titulo.TextScaled = true
                                            Titulo.Font = Enum.Font.GothamBold
                                            Titulo.Parent = Cabecalho

                                            local LimiteTitulo = Instance.new("UITextSizeConstraint")
                                            LimiteTitulo.MinTextSize = 13
                                            LimiteTitulo.MaxTextSize = 22
                                            LimiteTitulo.Parent = Titulo

                                            local Linha = Instance.new("Frame")
                                            Linha.Name = "LinhaCabecalho"
                                            Linha.Size = UDim2.new(1, -10, 0, 1)
                                            Linha.Position = UDim2.new(0, 5, 1, -1)
                                            Linha.BackgroundColor3 = Cores.RoxoEscuro
                                            Linha.BackgroundTransparency = 0.25
                                            Linha.BorderSizePixel = 0
                                            Linha.Parent = Cabecalho

                                            local Arrastando, EntradaAtiva, PosicaoInicial, MovimentoInicial = false, nil, nil, nil
                                            Cabecalho.InputBegan:Connect(function(Input)
                                                if Input.UserInputType == Enum.UserInputType.MouseButton1
                                                or Input.UserInputType == Enum.UserInputType.Touch then
                                                    Arrastando = true
                                                    EntradaAtiva = Input
                                                    MovimentoInicial = Input.Position
                                                    PosicaoInicial = Janela.AbsolutePosition
                                                    Janela.AnchorPoint = Vector2.new(0, 0)
                                                end
                                            end)

                                            UserInputService.InputChanged:Connect(function(Input)
                                                if not Arrastando or not MovimentoInicial then return end
                                                if Input.UserInputType ~= Enum.UserInputType.MouseMovement
                                                and Input.UserInputType ~= Enum.UserInputType.Touch then return end
                                                local Delta = Input.Position - MovimentoInicial
                                                local CameraAtual = workspace.CurrentCamera
                                                if not CameraAtual then return end
                                                local Tela = CameraAtual.ViewportSize
                                                local Tamanho = Janela.AbsoluteSize
                                                local X = math.clamp(PosicaoInicial.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                                                local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                                                Janela.Position = UDim2.fromOffset(X, Y)
                                            end)

                                            UserInputService.InputEnded:Connect(function(Input)
                                                if Arrastando and (Input == EntradaAtiva or Input.UserInputType == Enum.UserInputType.MouseButton1) then
                                                    Arrastando, EntradaAtiva, MovimentoInicial, PosicaoInicial = false, nil, nil, nil
                                                end
                                            end)

                                            local Conteudo = Instance.new("Frame")
                                            Conteudo.Name = "Conteudo"
                                            Conteudo.Size = UDim2.new(0.75, -8, 1, -58)
                                            Conteudo.Position = UDim2.new(0.24, 4, 0, 52)
                                            Conteudo.BackgroundTransparency = 1
                                            Conteudo.BorderSizePixel = 0
                                            Conteudo.ClipsDescendants = true
                                            Conteudo.Parent = Janela

                                            Painel.ScreenGui = ScreenGui
                                            Painel.Janela = Janela
                                            Painel.Cabecalho = Cabecalho
                                            Painel.Titulo = Titulo
                                            Painel.Conteudo = Conteudo
                                            return Painel
                                        end

                                        return Painel
                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Panels/Estrutura/Sidebar.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        local Sidebar = {}

                                        function Sidebar.Criar(Painel, Cores)
                                            local Barra = Instance.new("Frame")
                                            Barra.Name = "Sidebar"
                                            Barra.Size = UDim2.new(0.23, 0, 1, 0)
                                            Barra.Position = UDim2.new(0, 0, 0, 0)
                                            Barra.BackgroundColor3 = Color3.fromRGB(17, 16, 22)
                                            Barra.BorderSizePixel = 0
                                            Barra.ClipsDescendants = true
                                            Barra.Parent = Painel
                                            Instance.new("UICorner", Barra).CornerRadius = UDim.new(0, 10)

                                            local Imagem = Instance.new("ImageLabel")
                                            Imagem.Name = "ImagemLogo"
                                            Imagem.Size = UDim2.new(0.48, 0, 0, 0)
                                            Imagem.Position = UDim2.new(0.26, 0, 0, 12)
                                            Imagem.BackgroundTransparency = 1
                                            Imagem.Image = "rbxassetid://16372539870"
                                            Imagem.ScaleType = Enum.ScaleType.Fit
                                            Imagem.Parent = Barra
                                            local Proporcao = Instance.new("UIAspectRatioConstraint")
                                            Proporcao.AspectRatio = 1
                                            Proporcao.Parent = Imagem

                                            local Nome = Instance.new("TextLabel")
                                            Nome.Name = "NomeLogo"
                                            Nome.Size = UDim2.new(1, -8, 0, 26)
                                            Nome.Position = UDim2.new(0, 4, 0, 0.0)
                                            Nome.BackgroundTransparency = 1
                                            Nome.Text = "SHADOW GARDEN"
                                            Nome.TextColor3 = Cores.Lavanda
                                            Nome.TextScaled = true
                                            Nome.Font = Enum.Font.GothamBold
                                            Nome.Parent = Barra
                                            local LimiteNome = Instance.new("UITextSizeConstraint")
                                            LimiteNome.MinTextSize = 8
                                            LimiteNome.MaxTextSize = 13
                                            LimiteNome.Parent = Nome

                                            local Separador = Instance.new("Frame")
                                            Separador.Name = "Separador"
                                            Separador.Size = UDim2.new(0.8, 0, 0, 1)
                                            Separador.Position = UDim2.new(0.1, 0, 0, 0)
                                            Separador.BackgroundColor3 = Cores.RoxoEscuro
                                            Separador.BorderSizePixel = 0
                                            Separador.Parent = Barra

                                            local Lista = Instance.new("ScrollingFrame")
                                            Lista.Name = "ListaCategorias"
                                            Lista.Size = UDim2.new(1, -10, 1, -8)
                                            Lista.Position = UDim2.new(0, 5, 0, 4)
                                            Lista.BackgroundTransparency = 1
                                            Lista.BorderSizePixel = 0
                                            Lista.ScrollingDirection = Enum.ScrollingDirection.Y
                                            Lista.ScrollBarThickness = 3
                                            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                                            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                                            Lista.Parent = Barra

                                            -- O topo da lista acompanha o espaço usado pela identidade visual.
                                            local function AtualizarSidebar()
                                                local largura = Barra.AbsoluteSize.X
                                                local escala = math.clamp(largura / 155, 0.72, 1.25)
                                                local lado = math.floor(largura * 0.48)
                                                Imagem.Size = UDim2.fromOffset(lado, lado)
                                                Imagem.Position = UDim2.new(0.5, -lado / 2, 0, math.floor(12 * escala))
                                                Nome.Position = UDim2.new(0, 4, 0, math.floor((12 + lado + 5) * escala))
                                                Nome.Size = UDim2.new(1, -8, 0, math.floor(25 * escala))
                                                Separador.Position = UDim2.new(0.1, 0, 0, math.floor((42 + lado) * escala))
                                                Lista.Position = UDim2.new(0, 5, 0, math.floor((48 + lado) * escala))
                                                Lista.Size = UDim2.new(1, -10, 1, -math.floor((54 + lado) * escala))
                                            end
                                            Barra:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarSidebar)
                                            AtualizarSidebar()

                                            Sidebar.Barra = Barra
                                            Sidebar.Imagem = Imagem
                                            Sidebar.Nome = Nome
                                            Sidebar.Lista = Lista
                                            return Sidebar
                                        end

                                        return Sidebar
                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Scripts/Automacao/AutoMaterial.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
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

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Scripts/Automacao/Farmador.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        local Players = game:GetService("Players")
                                        local TweenService = game:GetService("TweenService")

                                        local MapaDrops = {
                                            ["Raw Metal"]    = "Marine",
                                            ["Hemp Rope"]    = "Marine",
                                            ["Canvas Scrap"] = "Marine",
                                            ["Pine Tar"]     = "Marine",
                                            ["Seashell"]     = "Marine",
                                        }
                                        local LocalPlayer = Players.LocalPlayer

                                        local Farmador = {}

                                        local Config = {
                                            VelocidadeVoo = 80,
                                            DistanciaAtaque = 10,
                                            AlturaVoo = 5,
                                            TempoMaxFarm = 45,
                                            IntervaloAtaque = 0.3,
                                            RaioProcuraNPC = 500,
                                        }

                                        local Voo = {
                                            Ativo = false,
                                            HRP = nil,
                                            Tween = nil,
                                        }

                                        local EmExecucao = false

                                        function Farmador.IniciarVoo()
                                            if Voo.Ativo then return true end

                                            local char = LocalPlayer.Character
                                            local hrp = char and char:FindFirstChild("HumanoidRootPart")
                                            if not hrp then return false end

                                            local humanoid = char:FindFirstChildOfClass("Humanoid")
                                            if humanoid then
                                                humanoid.PlatformStand = true
                                            end

                                            Voo.Ativo = true
                                            Voo.HRP = hrp
                                            return true
                                        end

                                        function Farmador.PararVoo()
                                            Voo.Ativo = false

                                            if Voo.Tween then
                                                Voo.Tween:Cancel()
                                                Voo.Tween = nil
                                            end

                                            Voo.HRP = nil

                                            local char = LocalPlayer.Character
                                            local humanoid = char and char:FindFirstChildOfClass("Humanoid")
                                            if humanoid then
                                                humanoid.PlatformStand = false
                                            end
                                        end

                                        function Farmador.VoarPara(Posicao)
                                            if not Voo.Ativo or not Voo.HRP or not Voo.HRP.Parent then return end

                                            local distancia = (Voo.HRP.Position - Posicao).Magnitude
                                            if distancia < 2 then return end

                                            if Voo.Tween then
                                                Voo.Tween:Cancel()
                                            end

                                            local tempo = distancia / Config.VelocidadeVoo
                                            Voo.Tween = TweenService:Create(
                                                Voo.HRP,
                                                TweenInfo.new(tempo, Enum.EasingStyle.Linear),
                                                { CFrame = CFrame.new(Posicao) }
                                            )
                                            Voo.Tween:Play()
                                        end

                                        function Farmador.AcharNPC(NomeMaterial)
                                            local prefixo = MapaDrops.ObterNPC(NomeMaterial)
                                            if not prefixo then return nil end

                                            local playability = workspace:FindFirstChild("Playability")
                                            local pastaInimigos = playability and playability:FindFirstChild("Enemys")
                                            if not pastaInimigos then return nil end

                                            local char = LocalPlayer.Character
                                            local hrp = char and char:FindFirstChild("HumanoidRootPart")
                                            if not hrp then return nil end

                                            local melhorNPC, menorDistancia = nil, math.huge

                                            for _, obj in ipairs(pastaInimigos:GetChildren()) do
                                                if MapaDrops.CombinaNome(obj.Name, prefixo) then
                                                    local humanoid = obj:FindFirstChildOfClass("Humanoid")
                                                    local hrpNPC = obj:FindFirstChild("HumanoidRootPart")

                                                    if humanoid and hrpNPC and humanoid.Health > 0 then
                                                        local distancia = (hrp.Position - hrpNPC.Position).Magnitude
                                                        if distancia < menorDistancia and distancia <= Config.RaioProcuraNPC then
                                                            menorDistancia = distancia
                                                            melhorNPC = obj
                                                        end
                                                    end
                                                end
                                            end

                                            return melhorNPC
                                        end

                                        local function Atacar()
                                            local char = LocalPlayer.Character
                                            if not char then return end

                                            local ferramenta = char:FindFirstChildWhichIsA("Tool")
                                            if ferramenta then
                                                pcall(function()
                                                    ferramenta:Activate()
                                                end)
                                            end
                                        end

                                        function Farmador.Farmar(NomeMaterial)
                                            if EmExecucao then return end

                                            local NPC = Farmador.AcharNPC(NomeMaterial)
                                            if not NPC then
                                                warn("[Farmador] Nenhum NPC encontrado para: " .. tostring(NomeMaterial))
                                                return
                                            end

                                            if not Farmador.IniciarVoo() then
                                                warn("[Farmador] Personagem ou HumanoidRootPart não encontrado.")
                                                return
                                            end

                                            EmExecucao = true
                                            print("[Farmador] Indo atrás de: " .. NPC.Name)

                                            local inicio = os.clock()
                                            local morreu = false

                                            while EmExecucao and os.clock() - inicio < Config.TempoMaxFarm do
                                                if not NPC.Parent then
                                                    morreu = true
                                                    break
                                                end

                                                local humanoid = NPC:FindFirstChildOfClass("Humanoid")
                                                local hrpNPC = NPC:FindFirstChild("HumanoidRootPart")

                                                if not humanoid or humanoid.Health <= 0 then
                                                    morreu = true
                                                    break
                                                end

                                                local char = LocalPlayer.Character
                                                local hrp = char and char:FindFirstChild("HumanoidRootPart")

                                                if not hrp then
                                                    break
                                                elseif hrpNPC then
                                                    local distancia = (hrp.Position - hrpNPC.Position).Magnitude

                                                    if distancia > Config.DistanciaAtaque then
                                                        Farmador.VoarPara(hrpNPC.Position + Vector3.new(0, Config.AlturaVoo, 0))
                                                    else
                                                        Atacar()
                                                        task.wait(Config.IntervaloAtaque)
                                                    end
                                                end

                                                task.wait(0.1)
                                            end

                                            EmExecucao = false
                                            Farmador.PararVoo()

                                            if morreu then
                                                print("[Farmador] NPC derrotado ou removido.")
                                            end
                                        end

                                        function Farmador.Parar()
                                            EmExecucao = false
                                            Farmador.PararVoo()
                                        end

                                        return Farmador

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Scripts/Automacao/MapaDrops.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        -- MapaDrops.lua
                                        -- Mapeia: "Nome do material" -> "Prefixo do nome do NPC"
                                        -- O script procura qualquer inimigo cujo nome COMECE com esse prefixo.

                                        local MapaDrops = {
                                            -- ===== SOLMAR ISLAND =====
                                            ["Raw Metal"]    = "Marine Recruit",
                                            ["Hemp Rope"]    = "Marine Recruit",
                                            ["Canvas Scrap"] = "Marine Recruit",
                                            ["Pine Tar"]     = "Marine Recruit",
                                            ["Seashell"]     = "Marine Recruit",

                                            -- Adicione conforme for descobrindo outros NPCs:
                                            -- ["Iron Rivets"] = "Marine Corporal",
                                            -- ["Wood"]        = "Forest Spirit",
                                            -- etc...
                                        }

                                        -- Retorna o prefixo de NPC que dropa o material, ou nil
                                        function MapaDrops.ObterNPC(NomeMaterial)
                                            return MapaDrops[NomeMaterial]
                                        end

                                        -- Verifica se um objeto do workspace é o NPC desejado
                                        function MapaDrops.CombinaNome(NomeObjeto, Prefixo)
                                            if not NomeObjeto or not Prefixo then return false end
                                            -- "Marine Recruit_397" começa com "Marine Recruit"
                                            return string.sub(NomeObjeto, 1, #Prefixo) == Prefixo
                                        end

                                        return MapaDrops

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Sistemas/Configuracoes.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        local Configuracoes = {}

                                        function Configuracoes.Criar(Pagina, Cores, Janela)

                                            local Sistema = {}
                                            local Camera = workspace.CurrentCamera
                                            local TamanhoAtual = "Grande"

                                            local Titulo = Instance.new("TextLabel")
                                            Titulo.Name = "TituloConfiguracoes"
                                            Titulo.Size = UDim2.new(1, -20, 0, 40)
                                            Titulo.Position = UDim2.new(0, 10, 0, 5)
                                            Titulo.BackgroundTransparency = 1
                                            Titulo.Text = "CONFIGURAÇÕES"
                                            Titulo.TextColor3 = Cores.Lavanda
                                            Titulo.TextSize = 20
                                            Titulo.Font = Enum.Font.GothamBold
                                            Titulo.TextXAlignment = Enum.TextXAlignment.Left
                                            Titulo.Parent = Pagina

                                            local Lista = Instance.new("ScrollingFrame")
                                            Lista.Name = "ListaOpcoes"
                                            Lista.Size = UDim2.new(1, -20, 1, -60)
                                            Lista.Position = UDim2.new(0, 10, 0, 50)
                                            Lista.BackgroundTransparency = 1
                                            Lista.BorderSizePixel = 0
                                            Lista.ScrollBarThickness = 3
                                            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                                            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                                            Lista.Parent = Pagina

                                            local Layout = Instance.new("UIListLayout")
                                            Layout.Padding = UDim.new(0, 10)
                                            Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                            Layout.Parent = Lista

                                            local function CriarCartao(Nome, Altura, Ordem)
                                                local Cartao = Instance.new("Frame")
                                                Cartao.Name = Nome
                                                Cartao.Size = UDim2.new(1, -5, 0, Altura)
                                                Cartao.BackgroundColor3 = Cores.FundoSecundario
                                                Cartao.BorderSizePixel = 0
                                                Cartao.LayoutOrder = Ordem
                                                Cartao.Parent = Lista
                                                Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                                                local Borda = Instance.new("UIStroke")
                                                Borda.Color = Cores.RoxoEscuro
                                                Borda.Thickness = 1
                                                Borda.Transparency = 0.45
                                                Borda.Parent = Cartao
                                                return Cartao
                                            end

                                            local CartaoTamanho = CriarCartao("TamanhoDoPainel", 112, 1)

                                            local NomeTamanho = Instance.new("TextLabel")
                                            NomeTamanho.Size = UDim2.new(1, -20, 0, 25)
                                            NomeTamanho.Position = UDim2.fromOffset(12, 8)
                                            NomeTamanho.BackgroundTransparency = 1
                                            NomeTamanho.Text = "Tamanho do painel"
                                            NomeTamanho.TextColor3 = Cores.TextoPrincipal
                                            NomeTamanho.TextSize = 14
                                            NomeTamanho.Font = Enum.Font.GothamBold
                                            NomeTamanho.TextXAlignment = Enum.TextXAlignment.Left
                                            NomeTamanho.Parent = CartaoTamanho

                                            local BotoesTamanho = Instance.new("Frame")
                                            BotoesTamanho.Size = UDim2.new(1, -20, 0, 42)
                                            BotoesTamanho.Position = UDim2.fromOffset(10, 54)
                                            BotoesTamanho.BackgroundTransparency = 1
                                            BotoesTamanho.Parent = CartaoTamanho

                                            local LinhaBotoes = Instance.new("UIListLayout")
                                            LinhaBotoes.FillDirection = Enum.FillDirection.Horizontal
                                            LinhaBotoes.HorizontalAlignment = Enum.HorizontalAlignment.Left
                                            LinhaBotoes.VerticalAlignment = Enum.VerticalAlignment.Center
                                            LinhaBotoes.Padding = UDim.new(0, 8)
                                            LinhaBotoes.Parent = BotoesTamanho

                                            local Botoes = {}

                                            local function AplicarTamanho(Nome)
                                                Camera = workspace.CurrentCamera
                                                if not Camera or not Janela then return end

                                                local Tela = Camera.ViewportSize
                                                local FatorLargura, FatorAltura

                                                if Tela.X < 800 then
                                                    if Nome == "Grande" then
                                                        FatorLargura, FatorAltura = 0.96, 0.82
                                                    elseif Nome == "Médio" then
                                                        FatorLargura, FatorAltura = 0.88, 0.74
                                                    else
                                                        FatorLargura, FatorAltura = 0.78, 0.66
                                                    end
                                                else
                                                    if Nome == "Grande" then
                                                        FatorLargura, FatorAltura = math.min(0.58, 900 / Tela.X), math.min(0.70, 620 / Tela.Y)
                                                    elseif Nome == "Médio" then
                                                        FatorLargura, FatorAltura = 0.48, 0.58
                                                    else
                                                        FatorLargura, FatorAltura = 0.40, 0.48
                                                    end
                                                end

                                                Janela.Size = UDim2.fromOffset(
                                                    math.floor(Tela.X * FatorLargura),
                                                    math.floor(Tela.Y * FatorAltura)
                                                )
                                                Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                                                Janela.Position = UDim2.fromScale(0.5, 0.5)
                                                TamanhoAtual = Nome
                                            end

                                            local function AtualizarBotoes()
                                                for Nome, Botao in pairs(Botoes) do
                                                    local Selecionado = Nome == TamanhoAtual
                                                    Botao.BackgroundColor3 = Selecionado and Cores.RoxoNeon or Cores.FundoPainel
                                                    Botao.TextColor3 = Cores.TextoPrincipal
                                                end
                                            end

                                            for _, Nome in ipairs({"Grande", "Médio", "Pequeno"}) do
                                                local Botao = Instance.new("TextButton")
                                                Botao.Name = "Tamanho" .. Nome
                                                Botao.Size = UDim2.new(1/3, -6, 1, 0)
                                                Botao.BackgroundColor3 = Nome == TamanhoAtual and Cores.RoxoNeon or Cores.FundoPainel
                                                Botao.Text = Nome
                                                Botao.TextColor3 = Cores.TextoPrincipal
                                                Botao.TextScaled = true
                                                Botao.Font = Enum.Font.GothamBold
                                                local LimiteTexto = Instance.new("UITextSizeConstraint")
                                                LimiteTexto.MinTextSize = 9
                                                LimiteTexto.MaxTextSize = 13
                                                LimiteTexto.Parent = Botao
                                                Botao.AutoButtonColor = true
                                                Botao.Parent = BotoesTamanho
                                                Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
                                                Botoes[Nome] = Botao

                                                Botao.Activated:Connect(function()
                                                    AplicarTamanho(Nome)
                                                    AtualizarBotoes()
                                                end)
                                            end

                                            local Opcoes = {
                                                {Nome = "Idioma", Descricao = "Idioma da interface", Simbolo = "A"},
                                                {Nome = "Tema", Descricao = "Personalização visual", Simbolo = "✦"},
                                                {Nome = "Efeitos", Descricao = "Efeitos visuais do painel", Simbolo = "✧"}
                                            }

                                            for Ordem, Dados in ipairs(Opcoes) do
                                                local Cartao = CriarCartao(Dados.Nome, 65, Ordem + 1)

                                                local Icone = Instance.new("TextLabel")
                                                Icone.Size = UDim2.fromOffset(36, 36)
                                                Icone.Position = UDim2.new(0, 12, 0.5, -18)
                                                Icone.BackgroundColor3 = Cores.FundoPainel
                                                Icone.Text = Dados.Simbolo
                                                Icone.TextColor3 = Cores.RoxoNeon
                                                Icone.TextSize = 19
                                                Icone.Font = Enum.Font.GothamBold
                                                Icone.Parent = Cartao
                                                Instance.new("UICorner", Icone).CornerRadius = UDim.new(0, 8)

                                                local Texto = Instance.new("TextLabel")
                                                Texto.Size = UDim2.new(1, -85, 0, 25)
                                                Texto.Position = UDim2.new(0, 60, 0, 9)
                                                Texto.BackgroundTransparency = 1
                                                Texto.Text = Dados.Nome
                                                Texto.TextColor3 = Cores.TextoPrincipal
                                                Texto.TextSize = 14
                                                Texto.Font = Enum.Font.GothamBold
                                                Texto.TextXAlignment = Enum.TextXAlignment.Left
                                                Texto.Parent = Cartao

                                                local Subtexto = Instance.new("TextLabel")
                                                Subtexto.Size = UDim2.new(1, -85, 0, 20)
                                                Subtexto.Position = UDim2.new(0, 60, 0, 34)
                                                Subtexto.BackgroundTransparency = 1
                                                Subtexto.Text = Dados.Descricao
                                                Subtexto.TextColor3 = Cores.TextoSecundario
                                                Subtexto.TextSize = 11
                                                Subtexto.Font = Enum.Font.Gotham
                                                Subtexto.TextXAlignment = Enum.TextXAlignment.Left
                                                Subtexto.Parent = Cartao
                                            end

                                            Sistema.AplicarTamanho = AplicarTamanho
                                            Sistema.TamanhoAtual = function() return TamanhoAtual end

                                            return Sistema
                                        end

                                        return Configuracoes

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Sistemas/Navegacao.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        local Navegacao = {}

                                        function Navegacao.Criar(Conteudo, Cores)

                                            local Sistema = {}

                                            Sistema.Paginas = {}
                                            Sistema.PaginaAtual = nil

                                            -- CATEGORIAS VISÍVEIS NA BARRA LATERAL.
                                            -- Farm e Teleporte ficam ocultos temporariamente;
                                            -- suas páginas e módulos continuam preservados no projeto.

                                            Sistema.Categorias = {
                                                "Inicio",
                                                "Farm",
                                                "Combate",
                                                "Inventario",
                                                "Missoes",
                                                "Configuracoes"
                                            }

                                            -- TODAS AS PÁGINAS, INCLUSIVE AS TEMPORARIAMENTE OCULTAS.
                                            Sistema.PaginasInternas = {
                                                "Inicio",
                                                "Farm",
                                                "Combate",
                                                "Teleporte",
                                                "Inventario",
                                                "Missoes",
                                                "Configuracoes"
                                            }

                                            -- CRIAR PÁGINA

                                            function Sistema.CriarPagina(Nome)

                                                if Sistema.Paginas[Nome] then
                                                    warn("Página já existe: " .. Nome)
                                                    return Sistema.Paginas[Nome]
                                                end

                                                local Pagina = Instance.new("Frame")
                                                Pagina.Name = Nome .. "Frame"
                                                Pagina.Size = UDim2.new(1, 0, 1, 0)
                                                Pagina.Position = UDim2.new(0, 0, 0, 0)
                                                Pagina.BackgroundTransparency = 1
                                                Pagina.BorderSizePixel = 0
                                                Pagina.Visible = false
                                                Pagina.Parent = Conteudo

                                                Sistema.Paginas[Nome] = Pagina

                                                return Pagina
                                            end

                                            -- TROCAR PÁGINA

                                            function Sistema.TrocarPagina(Nome)

                                                local Pagina = Sistema.Paginas[Nome]

                                                if not Pagina then
                                                    warn("Página não encontrada: " .. tostring(Nome))
                                                    return
                                                end

                                                for _, OutraPagina in pairs(Sistema.Paginas) do
                                                    OutraPagina.Visible = false
                                                end

                                                Pagina.Visible = true
                                                Sistema.PaginaAtual = Nome

                                                return Pagina
                                            end

                                            -- CRIAR TODAS AS PÁGINAS.
                                            -- A barra lateral usa somente Sistema.Categorias.

                                            for _, Nome in ipairs(Sistema.PaginasInternas) do
                                                Sistema.CriarPagina(Nome)
                                            end

                                            -- PÁGINA INICIAL

                                            Sistema.TrocarPagina("Inicio")

                                            return Sistema
                                        end

                                        return Navegacao

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Sistemas/Notificacoes.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)
                                        local Notificacoes = {}

                                        function Notificacoes.Criar(ScreenGui, Cores)

                                            local Sistema = {}
                                            local TweenService = game:GetService("TweenService")
                                            local Debris = game:GetService("Debris")

                                            local Container = Instance.new("Frame")
                                            Container.Name = "CentralNotificacoes"
                                            Container.Size = UDim2.fromOffset(300, 360)
                                            Container.Position = UDim2.new(1, -316, 0, 18)
                                            Container.BackgroundTransparency = 1
                                            Container.BorderSizePixel = 0
                                            Container.Parent = ScreenGui

                                            local Lista = Instance.new("UIListLayout")
                                            Lista.Padding = UDim.new(0, 8)
                                            Lista.SortOrder = Enum.SortOrder.LayoutOrder
                                            Lista.VerticalAlignment = Enum.VerticalAlignment.Top
                                            Lista.Parent = Container

                                            local Icones = {
                                                Sucesso = "rbxassetid://6031094676",
                                                Alerta = "rbxassetid://14457900265",
                                                Erro = "rbxassetid://2592670449",
                                                Info = "rbxassetid://6031075931"
                                            }

                                            function Sistema.Enviar(Mensagem, Tipo)
                                                Tipo = Tipo or "Info"

                                                local Cartao = Instance.new("Frame")
                                                Cartao.Name = "Notificacao"
                                                Cartao.Size = UDim2.new(1, 0, 0, 66)
                                                Cartao.BackgroundColor3 = Cores.FundoPainel
                                                Cartao.BackgroundTransparency = 0.08
                                                Cartao.BorderSizePixel = 0
                                                Cartao.ClipsDescendants = true
                                                Cartao.Parent = Container
                                                Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                                                local Borda = Instance.new("UIStroke")
                                                Borda.Color = Tipo == "Erro" and Color3.fromRGB(210, 65, 75)
                                                    or (Tipo == "Alerta" and Color3.fromRGB(225, 160, 65) or Cores.RoxoNeon)
                                                Borda.Thickness = 1.2
                                                Borda.Parent = Cartao

                                                local Imagem = Instance.new("ImageLabel")
                                                Imagem.Name = "ImagemAlerta"
                                                Imagem.Size = UDim2.fromOffset(38, 38)
                                                Imagem.Position = UDim2.new(0, 12, 0.5, -19)
                                                Imagem.BackgroundTransparency = 1
                                                Imagem.Image = Icones[Tipo] or Icones.Info
                                                Imagem.ScaleType = Enum.ScaleType.Fit
                                                Imagem.Parent = Cartao

                                                local Texto = Instance.new("TextLabel")
                                                Texto.Name = "Mensagem"
                                                Texto.Size = UDim2.new(1, -64, 1, -12)
                                                Texto.Position = UDim2.fromOffset(58, 6)
                                                Texto.BackgroundTransparency = 1
                                                Texto.Text = tostring(Mensagem)
                                                Texto.TextColor3 = Cores.TextoPrincipal
                                                Texto.TextSize = 13
                                                Texto.Font = Enum.Font.GothamBold
                                                Texto.TextWrapped = true
                                                Texto.TextXAlignment = Enum.TextXAlignment.Left
                                                Texto.TextYAlignment = Enum.TextYAlignment.Center
                                                Texto.Parent = Cartao

                                                Cartao.BackgroundTransparency = 1
                                                Borda.Transparency = 1
                                                Imagem.ImageTransparency = 1
                                                Texto.TextTransparency = 1

                                                TweenService:Create(Cartao, TweenInfo.new(0.2), {
                                                    BackgroundTransparency = 0.08
                                                }):Play()
                                                TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 0}):Play()
                                                TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 0}):Play()
                                                TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 0}):Play()

                                                task.delay(3.8, function()
                                                    if not Cartao.Parent then return end
                                                    local Saida = TweenService:Create(Cartao, TweenInfo.new(0.2), {
                                                        BackgroundTransparency = 1
                                                    })
                                                    TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 1}):Play()
                                                    TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 1}):Play()
                                                    TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
                                                    Saida:Play()
                                                    Saida.Completed:Wait()
                                                    Cartao:Destroy()
                                                end)

                                                Debris:AddItem(Cartao, 5)
                                                return Cartao
                                            end

                                            Sistema.Container = Container
                                            return Sistema
                                        end

                                        return Notificacoes

                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['bundle_final.lua'] = {
                                    cached = false,
                                    value = nil,
                                    load = function()
                                      return (function(...)

                                        return (function(oldRequire, ...)
                                          local _vararg = { ... }
                                          local _modules = {}

                                          local require = function(path)
                                            if _modules[path] == nil then
                                              local fallback
                                              pcall(function()
                                                fallback = oldRequire(path)
                                              end)
                                              if typeof(fallback) ~= 'nil' then
                                                return fallback
                                              end
                                              error('[bundler] module not found: ' .. path)
                                            end

                                            local mod = _modules[path]
                                            if mod.cached then
                                              return mod.value
                                            end

                                            mod.value = mod.load()
                                            mod.cached = true
                                            return mod.value
                                          end

                                          _modules['Animacoes/Botoes.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                
                                                local Botoes = {}
                                                
                                                local TweenService = game:GetService("TweenService")
                                                
                                                function Botoes.Aplicar(Botao, Cores)
                                                
                                                    local Original = Botao.BackgroundColor3
                                                
                                                    local Entrar = TweenService:Create(
                                                        Botao,
                                                        TweenInfo.new(0.18),
                                                        {
                                                            BackgroundColor3 = Cores.RoxoEscuro
                                                        }
                                                    )
                                                
                                                    local Sair = TweenService:Create(
                                                        Botao,
                                                        TweenInfo.new(0.18),
                                                        {
                                                            BackgroundColor3 = Original
                                                        }
                                                    )
                                                
                                                    Botao.MouseEnter:Connect(function()
                                                        Entrar:Play()
                                                    end)
                                                
                                                    Botao.MouseLeave:Connect(function()
                                                        Sair:Play()
                                                    end)
                                                
                                                    Botao.MouseButton1Down:Connect(function()
                                                        Botao.Size = UDim2.new(
                                                            Botao.Size.X.Scale,
                                                            Botao.Size.X.Offset - 2,
                                                            Botao.Size.Y.Scale,
                                                            Botao.Size.Y.Offset - 2
                                                        )
                                                    end)
                                                
                                                    Botao.MouseButton1Up:Connect(function()
                                                        Botao.Size = UDim2.new(
                                                            Botao.Size.X.Scale,
                                                            Botao.Size.X.Offset + 2,
                                                            Botao.Size.Y.Scale,
                                                            Botao.Size.Y.Offset + 2
                                                        )
                                                    end)
                                                end
                                                
                                                return Botoes

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Animacoes/Entrada.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                
                                                local Entrada = {}
                                                
                                                local TweenService = game:GetService("TweenService")
                                                
                                                function Entrada.Executar(Janela)
                                                
                                                    Janela.Visible = true
                                                
                                                    local TamanhoOriginal = Janela.Size
                                                    local PosicaoOriginal = Janela.Position
                                                
                                                    Janela.Size = UDim2.new(
                                                        TamanhoOriginal.X.Scale,
                                                        TamanhoOriginal.X.Offset - 40,
                                                        TamanhoOriginal.Y.Scale,
                                                        TamanhoOriginal.Y.Offset - 40
                                                    )
                                                
                                                    Janela.Position = UDim2.new(
                                                        PosicaoOriginal.X.Scale,
                                                        PosicaoOriginal.X.Offset + 20,
                                                        PosicaoOriginal.Y.Scale,
                                                        PosicaoOriginal.Y.Offset + 20
                                                    )
                                                
                                                    Janela.BackgroundTransparency = 1
                                                
                                                    local Animacao = TweenService:Create(
                                                        Janela,
                                                        TweenInfo.new(
                                                            0.45,
                                                            Enum.EasingStyle.Quint,
                                                            Enum.EasingDirection.Out
                                                        ),
                                                        {
                                                            Size = TamanhoOriginal,
                                                            Position = PosicaoOriginal,
                                                            BackgroundTransparency = 0
                                                        }
                                                    )
                                                
                                                    Animacao:Play()
                                                
                                                    return Animacao
                                                end
                                                
                                                return Entrada

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Animacoes/Saida.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                
                                                local Saida = {}
                                                
                                                local TweenService = game:GetService("TweenService")
                                                
                                                function Saida.Executar(Janela)
                                                
                                                    local TamanhoOriginal = Janela.Size
                                                
                                                    local Animacao = TweenService:Create(
                                                        Janela,
                                                        TweenInfo.new(
                                                            0.35,
                                                            Enum.EasingStyle.Quint,
                                                            Enum.EasingDirection.In
                                                        ),
                                                        {
                                                            Size = UDim2.new(
                                                                TamanhoOriginal.X.Scale,
                                                                TamanhoOriginal.X.Offset - 30,
                                                                TamanhoOriginal.Y.Scale,
                                                                TamanhoOriginal.Y.Offset - 30
                                                            ),
                                                            BackgroundTransparency = 1
                                                        }
                                                    )
                                                
                                                    Animacao:Play()
                                                
                                                    Animacao.Completed:Connect(function()
                                                        Janela.Visible = false
                                                        Janela.Size = TamanhoOriginal
                                                        Janela.BackgroundTransparency = 0
                                                    end)
                                                
                                                    return Animacao
                                                end
                                                
                                                return Saida

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Animacoes/Transicoes.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                
                                                local Transicoes = {}
                                                
                                                local TweenService = game:GetService("TweenService")
                                                
                                                local Duracao = 0.22
                                                local EmTransicao = false
                                                
                                                function Transicoes.Executar(PaginaAntiga, PaginaNova)
                                                
                                                    if EmTransicao then
                                                        return
                                                    end
                                                
                                                    if not PaginaNova or PaginaAntiga == PaginaNova then
                                                        return
                                                    end
                                                
                                                    EmTransicao = true
                                                
                                                    local Info = TweenInfo.new(
                                                        Duracao,
                                                        Enum.EasingStyle.Quint,
                                                        Enum.EasingDirection.Out
                                                    )
                                                
                                                    -- SAÍDA DA PÁGINA ATUAL
                                                
                                                    if PaginaAntiga then
                                                
                                                        local PosicaoOriginal = PaginaAntiga.Position
                                                
                                                        local Saida = TweenService:Create(
                                                            PaginaAntiga,
                                                            Info,
                                                            {
                                                                Position = PosicaoOriginal + UDim2.fromOffset(-18, 0)
                                                            }
                                                        )
                                                
                                                        Saida:Play()
                                                        Saida.Completed:Wait()
                                                
                                                        PaginaAntiga.Visible = false
                                                        PaginaAntiga.Position = PosicaoOriginal
                                                    end
                                                
                                                    -- ENTRADA DA NOVA PÁGINA
                                                
                                                    local PosicaoOriginal = PaginaNova.Position
                                                
                                                    PaginaNova.Position = PosicaoOriginal + UDim2.fromOffset(18, 0)
                                                    PaginaNova.Visible = true
                                                
                                                    local Entrada = TweenService:Create(
                                                        PaginaNova,
                                                        Info,
                                                        {
                                                            Position = PosicaoOriginal
                                                        }
                                                    )
                                                
                                                    Entrada:Play()
                                                    Entrada.Completed:Wait()
                                                
                                                    EmTransicao = false
                                                end
                                                
                                                return Transicoes

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Config/Cores.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                
                                                local Cores = {
                                                
                                                    -- Fundos
                                                    FundoPrincipal = Color3.fromRGB(9, 9, 11),
                                                    FundoSecundario = Color3.fromRGB(15, 15, 20),
                                                    FundoPainel = Color3.fromRGB(18, 18, 25),
                                                
                                                    -- Roxos
                                                    RoxoNeon = Color3.fromRGB(168, 85, 247),
                                                    RoxoEscuro = Color3.fromRGB(107, 33, 168),
                                                    Lavanda = Color3.fromRGB(233, 213, 255),
                                                
                                                    -- Textos
                                                    TextoPrincipal = Color3.fromRGB(255, 255, 255),
                                                    TextoSecundario = Color3.fromRGB(170, 170, 180),
                                                
                                                    -- Bordas e destaques
                                                    Borda = Color3.fromRGB(90, 35, 130),
                                                    Destaque = Color3.fromRGB(190, 100, 255),
                                                
                                                }
                                                
                                                return Cores

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Main.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                -- SHADOW GARDEN
                                                -- Ponto de entrada da interface modular.

                                                local Players = game:GetService("Players")
                                                local Player = Players.LocalPlayer
                                                if not Player then
                                                    error("SHADOW GARDEN precisa ser iniciado por um LocalScript.")
                                                end

                                                local PlayerGui = Player:WaitForChild("PlayerGui")

                                                -- CONFIGURAÇÕES
                                                local Cores = require("Config/Cores")

                                                -- INTERFACE
                                                local Painel = require("Panels/Estrutura/Painel")
                                                local Sidebar = require("Panels/Estrutura/Sidebar")
                                                local CriadorBotoes = require("Panels/Componentes/Botoes")
                                                local Minimizar = require("Panels/Estrutura/Minimizar")
                                                local SeletorMateriais = require("Panels/Componentes/SeletorMateriais")
                                                local SeletorIlhas = require("Panels/Componentes/SeletorIlhas")

                                                -- AUTOMAÇÃO
                                                local Farmador = require("Scripts/Automacao/Farmador")
                                                local AutoMaterial = require("Scripts/Automacao/AutoMaterial")

                                                -- SISTEMAS
                                                local Navegacao = require("Sistemas/Navegacao")
                                                local Configuracoes = require("Sistemas/Configuracoes")
                                                local Notificacoes = require("Sistemas/Notificacoes")

                                                -- ANIMAÇÕES
                                                local Entrada = require("Animacoes/Entrada")
                                                local Transicoes = require("Animacoes/Transicoes")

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
                                                CriarApresentacao(Paginas.Farm, "Farm", "Materiais e experiência.")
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
                                                BotaoAuto.Size = UDim2.new(0.68, 0, 0, 40)
                                                BotaoAuto.Position = UDim2.new(0, 10, 0, 240) -- Fica abaixo do seletor
                                                BotaoAuto.TextScaled = true
                                                local LimiteBotaoAuto = Instance.new("UITextSizeConstraint")
                                                LimiteBotaoAuto.MinTextSize = 10
                                                LimiteBotaoAuto.MaxTextSize = 14
                                                LimiteBotaoAuto.Parent = BotaoAuto
                                                BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
                                                BotaoAuto.TextColor3 = Color3.new(1, 1, 1)
                                                BotaoAuto.TextSize = 14
                                                BotaoAuto.Font = Enum.Font.GothamBold
                                                BotaoAuto.Text = "LIGAR AUTO FARM"
                                                BotaoAuto.Parent = Paginas.Farm
                                                Instance.new("UICorner", BotaoAuto).CornerRadius = UDim.new(0, 6)

                                                -- Botão X de Emergência
                                                local BotaoX = Instance.new("TextButton")
                                                BotaoX.Size = UDim2.new(0.16, 0, 0, 40)
                                                BotaoX.Position = UDim2.new(0.72, 0, 0, 240)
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
                                                        BotaoAuto.Text = "DESLIGAR AUTO"
                                                        BotaoAuto.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
                                                        SistemaNotificacoes.Enviar("Auto Farm Ligado", "Sucesso")
                                                    else
                                                        BotaoAuto.Text = "LIGAR AUTO FARM"
                                                        BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
                                                        if Farmador.Parar then Farmador.Parar() end
                                                        SistemaNotificacoes.Enviar("Auto Farm Desligado", "Info")
                                                    end
                                                end)

                                                BotaoX.Activated:Connect(function()
                                                    PararTudo()
                                                    BotaoAuto.Text = "LIGAR AUTO FARM"
                                                    BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
                                                end)

                                                -- MINIMIZAR E ANIMAÇÃO
                                                Minimizar.Criar(ScreenGui, Janela, Cores)
                                                Entrada.Executar(Janela)

                                                print("SHADOW GARDEN carregado com sucesso!")

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Panels/Componentes/Botoes.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                local Botoes = {}

                                                function Botoes.Criar(Lista, Cores, Categorias, Callback)
                                                    local Sistema = {Botoes = {}, Selecionado = nil}
                                                    local CorNormal = Color3.fromRGB(23, 18, 31)
                                                    local CorSelecionada = Color3.fromRGB(91, 33, 182)

                                                    for Ordem, Nome in ipairs(Categorias) do
                                                        local Botao = Instance.new("TextButton")
                                                        Botao.Name = Nome .. "Button"
                                                        Botao.Size = UDim2.new(1, 0, 0, 36)
                                                        Botao.BackgroundColor3 = CorNormal
                                                        Botao.BorderSizePixel = 0
                                                        Botao.Text = Nome
                                                        Botao.TextColor3 = Cores.Lavanda
                                                        Botao.TextScaled = true
                                                        Botao.Font = Enum.Font.GothamMedium
                                                        Botao.LayoutOrder = Ordem
                                                        Botao.AutoButtonColor = false
                                                        Botao.Parent = Lista

                                                        local Limite = Instance.new("UITextSizeConstraint")
                                                        Limite.MinTextSize = 9
                                                        Limite.MaxTextSize = 13
                                                        Limite.Parent = Botao

                                                        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                                                        local function AtualizarAltura()
                                                            local escala = math.clamp(Lista.AbsoluteSize.X / 143, 0.72, 1.12)
                                                            Botao.Size = UDim2.new(1, 0, 0, math.floor(36 * escala))
                                                        end
                                                        Lista:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarAltura)
                                                        AtualizarAltura()

                                                        Botao.MouseEnter:Connect(function()
                                                            if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = Color3.fromRGB(40, 28, 55) end
                                                        end)
                                                        Botao.MouseLeave:Connect(function()
                                                            if Sistema.Selecionado ~= Nome then Botao.BackgroundColor3 = CorNormal end
                                                        end)
                                                        Botao.Activated:Connect(function()
                                                            Sistema.Selecionar(Nome)
                                                            if Callback then Callback(Nome) end
                                                        end)
                                                        Sistema.Botoes[Nome] = Botao
                                                    end

                                                    function Sistema.Selecionar(Nome)
                                                        if not Sistema.Botoes[Nome] then return end
                                                        Sistema.Selecionado = Nome
                                                        for NomeBotao, Botao in pairs(Sistema.Botoes) do
                                                            Botao.BackgroundColor3 = NomeBotao == Nome and CorSelecionada or CorNormal
                                                        end
                                                    end
                                                    return Sistema
                                                end

                                                return Botoes
                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Panels/Componentes/ControlesFarm.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)

                                                local ControlesFarm = {}

                                                function ControlesFarm.Criar(Pagina, Cores)

                                                    local Sistema = {
                                                        Estados = {}
                                                    }

                                                    local Painel = Instance.new("Frame")
                                                    Painel.Name = "ControlesFarm"
                                                    Painel.Size = UDim2.fromOffset(260, 112)
                                                    Painel.Position = UDim2.fromOffset(10, 340)
                                                    Painel.BackgroundColor3 = Cores.FundoSecundario
                                                    Painel.BorderSizePixel = 0
                                                    Painel.Parent = Pagina

                                                    local Canto = Instance.new("UICorner")
                                                    Canto.CornerRadius = UDim.new(0, 8)
                                                    Canto.Parent = Painel

                                                    local Borda = Instance.new("UIStroke")
                                                    Borda.Color = Cores.Borda
                                                    Borda.Thickness = 1
                                                    Borda.Parent = Painel

                                                    local function CriarInterruptor(Nome, Ordem)

                                                        Sistema.Estados[Nome] = false

                                                        local Linha = Instance.new("Frame")
                                                        Linha.Name = Nome
                                                        Linha.Size = UDim2.new(1, -16, 0, 42)
                                                        Linha.Position = UDim2.fromOffset(8, 8 + ((Ordem - 1) * 48))
                                                        Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                                        Linha.BorderSizePixel = 0
                                                        Linha.Parent = Painel

                                                        local CantoLinha = Instance.new("UICorner")
                                                        CantoLinha.CornerRadius = UDim.new(0, 6)
                                                        CantoLinha.Parent = Linha

                                                        local Texto = Instance.new("TextLabel")
                                                        Texto.Size = UDim2.new(1, -75, 1, 0)
                                                        Texto.Position = UDim2.fromOffset(10, 0)
                                                        Texto.BackgroundTransparency = 1
                                                        Texto.Text = Nome
                                                        Texto.TextColor3 = Cores.Lavanda
                                                        Texto.TextSize = 12
                                                        Texto.Font = Enum.Font.GothamSemibold
                                                        Texto.TextXAlignment = Enum.TextXAlignment.Left
                                                        Texto.Parent = Linha

                                                        local Botao = Instance.new("TextButton")
                                                        Botao.Size = UDim2.fromOffset(48, 25)
                                                        Botao.Position = UDim2.new(1, -58, 0.5, -12)
                                                        Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                                        Botao.BorderSizePixel = 0
                                                        Botao.Text = "OFF"
                                                        Botao.TextColor3 = Color3.new(1, 1, 1)
                                                        Botao.TextSize = 10
                                                        Botao.Font = Enum.Font.GothamBold
                                                        Botao.Parent = Linha

                                                        local CantoBotao = Instance.new("UICorner")
                                                        CantoBotao.CornerRadius = UDim.new(1, 0)
                                                        CantoBotao.Parent = Botao

                                                        Botao.Activated:Connect(function()

                                                            Sistema.Estados[Nome] = not Sistema.Estados[Nome]

                                                            if Sistema.Estados[Nome] then
                                                                Botao.Text = "ON"
                                                                Botao.BackgroundColor3 = Cores.RoxoNeon
                                                            else
                                                                Botao.Text = "OFF"
                                                                Botao.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                                            end

                                                            print(Nome, Sistema.Estados[Nome])

                                                        end)
                                                    end

                                                    CriarInterruptor("Farm Materiais", 1)
                                                    CriarInterruptor("Farm LV", 2)

                                                    Sistema.Painel = Painel

                                                    return Sistema
                                                end

                                                return ControlesFarm

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Panels/Componentes/Dropdown.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                
                                                local Dropdown = {}
                                                
                                                local TweenService = game:GetService("TweenService")
                                                
                                                function Dropdown.Criar(Pai, Cores, Nome, Opcoes, Callback)
                                                
                                                    local Selecionado = nil
                                                    local Aberto = false
                                                
                                                    -- CONTAINER
                                                    local Container = Instance.new("Frame")
                                                    Container.Name = "Dropdown_" .. Nome
                                                    Container.Size = UDim2.new(1, 0, 0, 42)
                                                    Container.BackgroundTransparency = 1
                                                    Container.ClipsDescendants = false
                                                    Container.Parent = Pai
                                                
                                                    -- BOTÃO PRINCIPAL
                                                    local Botao = Instance.new("TextButton")
                                                    Botao.Name = "BotaoDropdown"
                                                    Botao.Size = UDim2.new(1, 0, 0, 42)
                                                    Botao.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
                                                    Botao.BorderSizePixel = 0
                                                    Botao.Text = ""
                                                    Botao.AutoButtonColor = false
                                                    Botao.Parent = Container
                                                
                                                    local Cantos = Instance.new("UICorner")
                                                    Cantos.CornerRadius = UDim.new(0, 8)
                                                    Cantos.Parent = Botao
                                                
                                                    local Borda = Instance.new("UIStroke")
                                                    Borda.Color = Cores.RoxoEscuro
                                                    Borda.Thickness = 1
                                                    Borda.Transparency = 0.35
                                                    Borda.Parent = Botao
                                                
                                                    -- TEXTO
                                                    local Texto = Instance.new("TextLabel")
                                                    Texto.Name = "TextoSelecionado"
                                                    Texto.Size = UDim2.new(1, -55, 1, 0)
                                                    Texto.Position = UDim2.new(0, 14, 0, 0)
                                                    Texto.BackgroundTransparency = 1
                                                    Texto.Text = Nome
                                                    Texto.TextColor3 = Cores.Lavanda
                                                    Texto.TextSize = 13
                                                    Texto.Font = Enum.Font.GothamSemibold
                                                    Texto.TextXAlignment = Enum.TextXAlignment.Left
                                                    Texto.Parent = Botao
                                                
                                                    -- SETA
                                                    local Seta = Instance.new("TextLabel")
                                                    Seta.Size = UDim2.fromOffset(30, 42)
                                                    Seta.Position = UDim2.new(1, -35, 0, 0)
                                                    Seta.BackgroundTransparency = 1
                                                    Seta.Text = "▼"
                                                    Seta.TextColor3 = Cores.RoxoNeon
                                                    Seta.TextSize = 13
                                                    Seta.Font = Enum.Font.GothamBold
                                                    Seta.Parent = Botao
                                                
                                                    -- LISTA
                                                    local Lista = Instance.new("Frame")
                                                    Lista.Name = "ListaOpcoes"
                                                    Lista.Size = UDim2.new(1, 0, 0, 0)
                                                    Lista.Position = UDim2.new(0, 0, 0, 47)
                                                    Lista.BackgroundColor3 = Color3.fromRGB(17, 13, 23)
                                                    Lista.BorderSizePixel = 0
                                                    Lista.ClipsDescendants = true
                                                    Lista.Visible = true
                                                    Lista.Parent = Container
                                                
                                                    local ListaCantos = Instance.new("UICorner")
                                                    ListaCantos.CornerRadius = UDim.new(0, 8)
                                                    ListaCantos.Parent = Lista
                                                
                                                    local ListaBorda = Instance.new("UIStroke")
                                                    ListaBorda.Color = Cores.RoxoEscuro
                                                    ListaBorda.Thickness = 1
                                                    ListaBorda.Transparency = 0.4
                                                    ListaBorda.Parent = Lista
                                                
                                                    local Layout = Instance.new("UIListLayout")
                                                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                                    Layout.Parent = Lista
                                                
                                                    -- ATUALIZAR
                                                    local function Atualizar()
                                                
                                                        local Altura = Aberto and (#Opcoes * 36) or 0
                                                
                                                        local Tamanho = Aberto and (47 + Altura) or 42
                                                
                                                        TweenService:Create(
                                                            Container,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                                                            {
                                                                Size = UDim2.new(1, 0, 0, Tamanho)
                                                            }
                                                        ):Play()
                                                
                                                        TweenService:Create(
                                                            Lista,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quint),
                                                            {
                                                                Size = UDim2.new(1, 0, 0, Altura)
                                                            }
                                                        ):Play()
                                                
                                                        Seta.Text = Aberto and "▲" or "▼"
                                                
                                                        if Selecionado then
                                                            Texto.Text = Selecionado
                                                        else
                                                            Texto.Text = Nome
                                                        end
                                                    end
                                                
                                                    -- CRIAR OPÇÕES
                                                    for Indice, Opcao in ipairs(Opcoes) do
                                                
                                                        local Item = Instance.new("TextButton")
                                                        Item.Name = "Opcao_" .. tostring(Indice)
                                                        Item.Size = UDim2.new(1, 0, 0, 36)
                                                        Item.BackgroundColor3 = Lista.BackgroundColor3
                                                        Item.BorderSizePixel = 0
                                                        Item.AutoButtonColor = false
                                                        Item.Text = "   " .. tostring(Opcao)
                                                        Item.TextColor3 = Cores.TextoPrincipal
                                                        Item.TextSize = 12
                                                        Item.Font = Enum.Font.Gotham
                                                        Item.TextXAlignment = Enum.TextXAlignment.Left
                                                        Item.LayoutOrder = Indice
                                                        Item.Parent = Lista
                                                
                                                        Item.MouseEnter:Connect(function()
                                                            TweenService:Create(
                                                                Item,
                                                                TweenInfo.new(0.15),
                                                                {
                                                                    BackgroundColor3 = Cores.RoxoEscuro
                                                                }
                                                            ):Play()
                                                        end)
                                                
                                                        Item.MouseLeave:Connect(function()
                                                            TweenService:Create(
                                                                Item,
                                                                TweenInfo.new(0.15),
                                                                {
                                                                    BackgroundColor3 = Lista.BackgroundColor3
                                                                }
                                                            ):Play()
                                                        end)
                                                
                                                        Item.MouseButton1Click:Connect(function()
                                                
                                                            Selecionado = tostring(Opcao)
                                                            Aberto = false
                                                
                                                            Atualizar()
                                                
                                                            if Callback then
                                                                Callback(Opcao)
                                                            end
                                                        end)
                                                    end
                                                
                                                    -- ABRIR E FECHAR
                                                    Botao.MouseButton1Click:Connect(function()
                                                        Aberto = not Aberto
                                                        Atualizar()
                                                    end)
                                                
                                                    return {
                                                        Container = Container,
                                                        Botao = Botao,
                                                
                                                        GetSelecionado = function()
                                                            return Selecionado
                                                        end
                                                    }
                                                end
                                                
                                                return Dropdown

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Panels/Componentes/SeletorIlhas.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)

                                                local SeletorIlhas = {}

                                                SeletorIlhas.Ilhas = {
                                                    "Harbor Island",
                                                    "Solmar Island",
                                                    "Forbidden Island",
                                                    "Circus Town",
                                                    "Golden Dunes",
                                                    "Frost Island",
                                                    "Skull Island",
                                                    "Shark Park",
                                                    "Rustfall",
                                                    "Prison",
                                                    "Valoria",
                                                    "Windhaven",
                                                    "Volcano Island (Vulcan Island)",
                                                    "Ashforge Bastion",
                                                    "Bastion Reach (Marine Ford)",
                                                    "Nerivia (Nerúvia)",
                                                    "Wandering Bastille",
                                                    "Heavenstep Mountain",
                                                    "Dark Arena",
                                                    "Kraken's Rest"
                                                }

                                                function SeletorIlhas.Criar(Pagina, Cores, CallbackSelecao, CallbackInterruptor)

                                                    local Sistema = {}

                                                    Sistema.IlhaSelecionada = nil
                                                    Sistema.TeleporteAtivo = false
                                                    Sistema.Botoes = {}

                                                    local Painel = Instance.new("Frame")
                                                    Painel.Name = "PainelTeleporte"
                                                    Painel.Size = UDim2.new(1, -20, 0, 150)
                                                    Painel.Position = UDim2.fromOffset(10, 110)
                                                    Painel.BackgroundColor3 = Cores.FundoSecundario
                                                    Painel.BorderSizePixel = 0
                                                    Painel.Parent = Pagina

                                                    local Canto = Instance.new("UICorner")
                                                    Canto.CornerRadius = UDim.new(0, 8)
                                                    Canto.Parent = Painel

                                                    local Borda = Instance.new("UIStroke")
                                                    Borda.Color = Cores.Borda
                                                    Borda.Thickness = 1
                                                    Borda.Parent = Painel

                                                    local Titulo = Instance.new("TextLabel")
                                                    Titulo.Size = UDim2.new(1, -20, 0, 25)
                                                    Titulo.Position = UDim2.fromOffset(10, 7)
                                                    Titulo.BackgroundTransparency = 1
                                                    Titulo.Text = "Selecionar Ilha"
                                                    Titulo.TextColor3 = Cores.Lavanda
                                                    Titulo.TextSize = 14
                                                    Titulo.Font = Enum.Font.GothamBold
                                                    Titulo.TextXAlignment = Enum.TextXAlignment.Left
                                                    Titulo.Parent = Painel

                                                    local BotaoIlha = Instance.new("TextButton")
                                                    BotaoIlha.Name = "BotaoSelecionarIlha"
                                                    BotaoIlha.Size = UDim2.new(1, -20, 0, 36)
                                                    BotaoIlha.Position = UDim2.fromOffset(10, 42)
                                                    BotaoIlha.BackgroundColor3 = Color3.fromRGB(32, 24, 43)
                                                    BotaoIlha.BorderSizePixel = 0
                                                    BotaoIlha.Text = "Escolher ilha     ▼"
                                                    BotaoIlha.TextColor3 = Cores.TextoPrincipal
                                                    BotaoIlha.TextScaled = true
                                                    local LimiteTextoIlha = Instance.new("UITextSizeConstraint")
                                                    LimiteTextoIlha.MinTextSize = 9
                                                    LimiteTextoIlha.MaxTextSize = 12
                                                    LimiteTextoIlha.Parent = BotaoIlha
                                                    BotaoIlha.Font = Enum.Font.GothamMedium
                                                    BotaoIlha.Parent = Painel

                                                    local CantoIlha = Instance.new("UICorner")
                                                    CantoIlha.CornerRadius = UDim.new(0, 6)
                                                    CantoIlha.Parent = BotaoIlha

                                                    -- INTERRUPTOR

                                                    local Linha = Instance.new("Frame")
                                                    Linha.Name = "ControleTeleporte"
                                                    Linha.Size = UDim2.new(1, -20, 0, 38)
                                                    Linha.Position = UDim2.fromOffset(10, 88)
                                                    Linha.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                                    Linha.BorderSizePixel = 0
                                                    Linha.Parent = Painel

                                                    local CantoLinha = Instance.new("UICorner")
                                                    CantoLinha.CornerRadius = UDim.new(0, 6)
                                                    CantoLinha.Parent = Linha

                                                    local Texto = Instance.new("TextLabel")
                                                    Texto.Size = UDim2.new(1, -65, 1, 0)
                                                    Texto.Position = UDim2.fromOffset(10, 0)
                                                    Texto.BackgroundTransparency = 1
                                                    Texto.Text = "Teleporte"
                                                    Texto.TextColor3 = Cores.Lavanda
                                                    Texto.TextSize = 12
                                                    Texto.Font = Enum.Font.GothamSemibold
                                                    Texto.TextXAlignment = Enum.TextXAlignment.Left
                                                    Texto.Parent = Linha

                                                    local Interruptor = Instance.new("TextButton")
                                                    Interruptor.Size = UDim2.fromOffset(45, 24)
                                                    Interruptor.Position = UDim2.new(1, -55, 0.5, -12)
                                                    Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                                    Interruptor.BorderSizePixel = 0
                                                    Interruptor.Text = "OFF"
                                                    Interruptor.TextColor3 = Color3.new(1, 1, 1)
                                                    Interruptor.TextSize = 10
                                                    Interruptor.Font = Enum.Font.GothamBold
                                                    Interruptor.Parent = Linha

                                                    local CantoInterruptor = Instance.new("UICorner")
                                                    CantoInterruptor.CornerRadius = UDim.new(1, 0)
                                                    CantoInterruptor.Parent = Interruptor

                                                    -- LISTA DE ILHAS

                                                    local Lista = Instance.new("ScrollingFrame")
                                                    Lista.Name = "ListaIlhas"
                                                    Lista.Size = UDim2.new(1, -20, 0, 120)
                                                    Lista.Position = UDim2.fromOffset(10, 132)
                                                    Lista.BackgroundColor3 = Color3.fromRGB(20, 16, 27)
                                                    Lista.BorderSizePixel = 0
                                                    Lista.ScrollBarThickness = 3
                                                    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                                                    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                                    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                                                    Lista.Visible = false
                                                    Lista.ZIndex = 5
                                                    Lista.Parent = Painel

                                                    local Layout = Instance.new("UIListLayout")
                                                    Layout.Padding = UDim.new(0, 4)
                                                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                                    Layout.Parent = Lista

                                                    local ListaAberta = false

                                                    local function CriarBotaoIlha(Nome, Ordem)

                                                        local Item = Instance.new("TextButton")
                                                        Item.Name = "Ilha_" .. Ordem
                                                        Item.Size = UDim2.new(1, -6, 0, 30)
                                                        Item.BackgroundColor3 = Color3.fromRGB(29, 23, 38)
                                                        Item.BorderSizePixel = 0
                                                        Item.Text = Nome
                                                        Item.TextColor3 = Cores.TextoPrincipal
                                                        Item.TextSize = 11
                                                        Item.Font = Enum.Font.GothamMedium
                                                        Item.LayoutOrder = Ordem
                                                        Item.ZIndex = 6
                                                        Item.Parent = Lista

                                                        local CantoItem = Instance.new("UICorner")
                                                        CantoItem.CornerRadius = UDim.new(0, 5)
                                                        CantoItem.Parent = Item

                                                        Item.Activated:Connect(function()

                                                            Sistema.IlhaSelecionada = Nome
                                                            BotaoIlha.Text = Nome .. "     ▼"

                                                            ListaAberta = false
                                                            Lista.Visible = false
                                                            Painel.Size = UDim2.new(1, -20, 0, 150)

                                                            if CallbackSelecao then
                                                                CallbackSelecao(Nome)
                                                            end

                                                        end)

                                                        Sistema.Botoes[Nome] = Item
                                                    end

                                                    for Ordem, Nome in ipairs(SeletorIlhas.Ilhas) do
                                                        CriarBotaoIlha(Nome, Ordem)
                                                    end

                                                    BotaoIlha.Activated:Connect(function()

                                                        ListaAberta = not ListaAberta
                                                        Lista.Visible = ListaAberta

                                                        if ListaAberta then
                                                            Painel.Size = UDim2.new(1, -20, 0, 260)
                                                            BotaoIlha.Text = "Escolher ilha     ▲"
                                                        else
                                                            Painel.Size = UDim2.new(1, -20, 0, 150)
                                                            BotaoIlha.Text =
                                                                (Sistema.IlhaSelecionada or "Escolher ilha") .. "     ▼"
                                                        end

                                                    end)

                                                    Interruptor.Activated:Connect(function()

                                                        Sistema.TeleporteAtivo = not Sistema.TeleporteAtivo

                                                        if Sistema.TeleporteAtivo then
                                                            Interruptor.Text = "ON"
                                                            Interruptor.BackgroundColor3 = Cores.RoxoNeon
                                                        else
                                                            Interruptor.Text = "OFF"
                                                            Interruptor.BackgroundColor3 = Color3.fromRGB(65, 65, 70)
                                                        end

                                                        if CallbackInterruptor then
                                                            CallbackInterruptor(Sistema.TeleporteAtivo)
                                                        end

                                                    end)

                                                    Sistema.Painel = Painel
                                                    Sistema.Lista = Lista
                                                    Sistema.Interruptor = Interruptor
                                                    Sistema.BotaoIlha = BotaoIlha

                                                    return Sistema
                                                end

                                                return SeletorIlhas

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Panels/Componentes/SeletorMateriais.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                local SeletorMateriais = {}

                                                SeletorMateriais.Materiais = {
                                                    -- COMUNS
                                                    "Raw Metal", "Hemp Rope", "Canvas Scrap", "Pine Tar", "Seashell",
                                                    -- INCOMUNS
                                                    "Coral Bead", "Frostforged Iron", "Gold Leaf", "Haunted Alloy",
                                                    "Salted Sharkskin", "Sun-Etched Tablet", "Tempered Glass",

                                                    -- RAROS
                                                    "Arena Token Shard", "Bone Glue", "Bronze Fittings", "Champion Leather",
                                                    "Cloud Weave", "Forge Ember", "Sky Alloy", "Steel Plate",

                                                    -- ÉPICOS
                                                    "Blessed Water", "Brimstone Compound", "Charged Alloy", "Gladiator Steel",
                                                    "Gladiator's Mastery Scroll", "Marble Mosaic", "Naval Shot",
                                                    "Obsidian Plate", "Officer's Braid", "Storm Silk",

                                                    -- LENDÁRIO
                                                    "Colossus Core",
                                                }

                                                local COR_ITEM_NORMAL = Color3.fromRGB(29, 23, 38)

                                                function SeletorMateriais.Criar(Pagina, Cores, Callback)

                                                    -- =========================================================
                                                    -- ESTADO DO SISTEMA
                                                    -- =========================================================
                                                    local Sistema = {
                                                        Selecionado = nil,   -- nome do material escolhido (ou nil)
                                                        Botoes      = {},    -- [nome] = TextButton
                                                        Aberta      = false, -- dropdown aberto?
                                                        Callback    = Callback,
                                                    }

                                                    -- =========================================================
                                                    -- CONSTRUÇÃO DA UI
                                                    -- =========================================================
                                                    local Painel = Instance.new("Frame")
                                                    Painel.Name                   = "PainelMateriais"
                                                    Painel.Size                   = UDim2.new(1, -20, 0, 100)
                                                    Painel.Position               = UDim2.new(0, 10, 0, 110)
                                                    Painel.BackgroundColor3       = Cores.FundoSecundario
                                                    Painel.BorderSizePixel        = 0
                                                    Painel.Parent                 = Pagina

                                                    Instance.new("UICorner", Painel).CornerRadius = UDim.new(0, 8)
                                                    local Borda = Instance.new("UIStroke", Painel)
                                                    Borda.Color     = Cores.Borda
                                                    Borda.Thickness = 1

                                                    local Titulo = Instance.new("TextLabel")
                                                    Titulo.Size                   = UDim2.new(1, -20, 0, 25)
                                                    Titulo.Position               = UDim2.fromOffset(10, 7)
                                                    Titulo.BackgroundTransparency = 1
                                                    Titulo.Text                   = "Materiais"
                                                    Titulo.TextColor3             = Cores.Lavanda
                                                    Titulo.TextSize               = 14
                                                    Titulo.Font                   = Enum.Font.GothamBold
                                                    Titulo.TextXAlignment         = Enum.TextXAlignment.Left
                                                    Titulo.Parent                 = Painel

                                                    local Botao = Instance.new("TextButton")
                                                    Botao.Name              = "AbrirLista"
                                                    Botao.Size              = UDim2.new(1, -20, 0, 38)
                                                    Botao.Position          = UDim2.fromOffset(10, 42)
                                                    Botao.BackgroundColor3  = Color3.fromRGB(32, 24, 43)
                                                    Botao.BorderSizePixel   = 0
                                                    Botao.TextColor3        = Cores.TextoPrincipal
                                                    Botao.TextScaled         = true
                                                    local LimiteTextoBotao = Instance.new("UITextSizeConstraint")
                                                    LimiteTextoBotao.MinTextSize = 9
                                                    LimiteTextoBotao.MaxTextSize = 12
                                                    LimiteTextoBotao.Parent = Botao
                                                    Botao.Font              = Enum.Font.GothamMedium
                                                    Botao.Text              = "Selecionar material     ▼"
                                                    Botao.Parent            = Painel

                                                    Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 6)

                                                    local Lista = Instance.new("ScrollingFrame")
                                                    Lista.Name                  = "ListaMateriais"
                                                    Lista.Size                  = UDim2.new(1, -20, 0, 120)
                                                    Lista.Position              = UDim2.fromOffset(10, 85)
                                                    Lista.BackgroundColor3      = Color3.fromRGB(20, 16, 27)
                                                    Lista.BorderSizePixel       = 0
                                                    Lista.ScrollBarThickness    = 3
                                                    Lista.ScrollBarImageColor3  = Cores.RoxoNeon
                                                    Lista.CanvasSize            = UDim2.new(0, 0, 0, 0)
                                                    Lista.AutomaticCanvasSize   = Enum.AutomaticSize.Y
                                                    Lista.ClipsDescendants      = true   -- NOVO: evita itens vazando
                                                    Lista.Visible               = false
                                                    Lista.Parent                = Painel

                                                    Instance.new("UICorner", Lista).CornerRadius = UDim.new(0, 6)

                                                    local Layout = Instance.new("UIListLayout")
                                                    Layout.Padding   = UDim.new(0, 4)
                                                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                                    Layout.Parent    = Lista

                                                    -- =========================================================
                                                    -- FUNÇÕES INTERNAS
                                                    -- =========================================================

                                                    -- Texto do botão principal, sempre consistente
                                                    local function AtualizarTextoBotao()
                                                        local Base = Sistema.Selecionado or "Selecionar material"
                                                        local Seta = Sistema.Aberta and "▲" or "▼"
                                                        Botao.Text = Base .. "     " .. Seta
                                                    end

                                                    -- Aplica seleção visual + lógica (usado pelo clique E pela API pública)
                                                    local function AplicarSelecao(Nome)
                                                        Sistema.Selecionado = Nome

                                                        for NomeMat, Btn in pairs(Sistema.Botoes) do
                                                            Btn.BackgroundColor3 = (NomeMat == Nome)
                                                                and Cores.RoxoEscuro
                                                                or  COR_ITEM_NORMAL
                                                        end

                                                        Sistema.Aberta = false
                                                        Lista.Visible  = false
                                                        Painel.Size    = UDim2.new(1, -20, 0, 100)
                                                        AtualizarTextoBotao()

                                                        if Sistema.Callback then
                                                            Sistema.Callback(Nome)
                                                        end
                                                    end

                                                    -- =========================================================
                                                    -- CRIAÇÃO DOS BOTÕES DE MATERIAL
                                                    -- =========================================================
                                                    for Ordem, Nome in ipairs(SeletorMateriais.Materiais) do
                                                        local Item = Instance.new("TextButton")
                                                        Item.Name              = "Material_" .. Ordem
                                                        Item.Size              = UDim2.new(1, -6, 0, 30)
                                                        Item.BackgroundColor3  = COR_ITEM_NORMAL
                                                        Item.BorderSizePixel   = 0
                                                        Item.Text              = Nome
                                                        Item.TextColor3        = Cores.TextoPrincipal
                                                        Item.TextSize          = 11
                                                        Item.Font              = Enum.Font.GothamMedium
                                                        Item.LayoutOrder       = Ordem
                                                        Item.Parent            = Lista

                                                        Instance.new("UICorner", Item).CornerRadius = UDim.new(0, 5)

                                                        Item.Activated:Connect(function()
                                                            AplicarSelecao(Nome)
                                                        end)

                                                        Sistema.Botoes[Nome] = Item
                                                    end

                                                    -- =========================================================
                                                    -- ABRIR / FECHAR LISTA
                                                    -- =========================================================
                                                    Botao.Activated:Connect(function()
                                                        Sistema.Aberta = not Sistema.Aberta
                                                        Lista.Visible  = Sistema.Aberta

                                                        Painel.Size = Sistema.Aberta
                                                            and UDim2.new(1, -20, 0, 215)
                                                            or  UDim2.new(1, -20, 0, 100)

                                                        AtualizarTextoBotao()
                                                    end)

                                                    -- =========================================================
                                                    -- API PÚBLICA
                                                    -- =========================================================

                                                    -- Seleciona um material por nome (usado pelo AutoMaterial depois)
                                                    function Sistema.Selecionar(Nome)
                                                        if Sistema.Botoes[Nome] then
                                                            AplicarSelecao(Nome)
                                                            return true
                                                        end
                                                        return false
                                                    end

                                                    -- Remove a seleção atual
                                                    function Sistema.Limpar()
                                                        AplicarSelecao(nil)
                                                        Botao.Text = "Selecionar material     ▼"
                                                    end

                                                    -- Retorna a lista de nomes (para debug / auto)
                                                    function Sistema.Listar()
                                                        local T = {}
                                                        for Nome in pairs(Sistema.Botoes) do
                                                            table.insert(T, Nome)
                                                        end
                                                        table.sort(T)
                                                        return T
                                                    end

                                                    -- Referências externas
                                                    Sistema.Painel = Painel
                                                    Sistema.Lista  = Lista
                                                    Sistema.Botao  = Botao

                                                    return Sistema
                                                end

                                                return SeletorMateriais

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Panels/Estrutura/Minimizar.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                local Minimizar = {}

                                                function Minimizar.Criar(ScreenGui, Janela, Cores)

                                                    local Sistema = {}
                                                    local UserInputService = game:GetService("UserInputService")

                                                    local Botao = Instance.new("TextButton")
                                                    Botao.Name = "BotaoMinimizar"
                                                    Botao.Size = UDim2.fromOffset(32, 32)
                                                    Botao.Position = UDim2.new(1, -45, 0, 12)
                                                    Botao.BackgroundColor3 = Cores.FundoSecundario
                                                    Botao.Text = "—"
                                                    Botao.TextColor3 = Cores.RoxoNeon
                                                    Botao.TextSize = 20
                                                    Botao.Font = Enum.Font.GothamBold
                                                    Botao.AutoButtonColor = true
                                                    Botao.Parent = Janela

                                                    Instance.new("UICorner", Botao).CornerRadius = UDim.new(1, 0)

                                                    -- A BOLINHA COMEÇA NO CANTO INFERIOR DIREITO, NÃO NO CENTRO.
                                                    -- A posição não é redefinida ao minimizar/abrir o painel.

                                                    local Bolinha = Instance.new("ImageButton")
                                                    Bolinha.Name = "BotaoRetomarPainel"
                                                    Bolinha.Size = UDim2.fromOffset(58, 58)
                                                    Bolinha.AnchorPoint = Vector2.new(1, 1)
                                                    Bolinha.Position = UDim2.new(1, -18, 1, -90)
                                                    Bolinha.BackgroundColor3 = Cores.FundoPrincipal
                                                    Bolinha.BorderSizePixel = 0
                                                    Bolinha.Image = "rbxassetid://16372539870"
                                                    Bolinha.ScaleType = Enum.ScaleType.Fit
                                                    Bolinha.Visible = false
                                                    Bolinha.AutoButtonColor = false
                                                    Bolinha.Parent = ScreenGui

                                                    Instance.new("UICorner", Bolinha).CornerRadius = UDim.new(1, 0)

                                                    local Borda = Instance.new("UIStroke")
                                                    Borda.Color = Cores.RoxoNeon
                                                    Borda.Thickness = 2
                                                    Borda.Parent = Bolinha

                                                    Botao.Activated:Connect(function()
                                                        Janela.Visible = false
                                                        Bolinha.Visible = true
                                                    end)

                                                    local Arrastando = false
                                                    local FoiArrastada = false
                                                    local EntradaAtiva
                                                    local PosicaoInicial
                                                    local MovimentoInicial

                                                    Bolinha.InputBegan:Connect(function(Input)
                                                        if Input.UserInputType == Enum.UserInputType.MouseButton1
                                                        or Input.UserInputType == Enum.UserInputType.Touch then
                                                            Arrastando = true
                                                            FoiArrastada = false
                                                            EntradaAtiva = Input
                                                            MovimentoInicial = Input.Position
                                                            PosicaoInicial = Bolinha.AbsolutePosition
                                                        end
                                                    end)

                                                    UserInputService.InputChanged:Connect(function(Input)
                                                        if not Arrastando or not MovimentoInicial then return end

                                                        local MovimentoValido =
                                                            Input.UserInputType == Enum.UserInputType.MouseMovement
                                                            or Input.UserInputType == Enum.UserInputType.Touch

                                                        if MovimentoValido then
                                                            local Delta = Input.Position - MovimentoInicial
                                                            if Delta.Magnitude > 5 then FoiArrastada = true end

                                                            local Camera = workspace.CurrentCamera
                                                            if not Camera then return end

                                                            local Tela = Camera.ViewportSize
                                                            local Tamanho = Bolinha.AbsoluteSize
                                                            local X = math.clamp(PosicaoInicial.X + Delta.X, 0, Tela.X - Tamanho.X)
                                                            local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, Tela.Y - Tamanho.Y)

                                                            Bolinha.AnchorPoint = Vector2.new(0, 0)
                                                            Bolinha.Position = UDim2.fromOffset(X, Y)
                                                        end
                                                    end)

                                                    UserInputService.InputEnded:Connect(function(Input)
                                                        if not Arrastando or Input ~= EntradaAtiva then return end

                                                        Arrastando = false

                                                        if not FoiArrastada then
                                                            Janela.Visible = true
                                                            Bolinha.Visible = false
                                                        end

                                                        EntradaAtiva = nil
                                                        MovimentoInicial = nil
                                                        PosicaoInicial = nil
                                                    end)

                                                    Sistema.Bolinha = Bolinha
                                                    Sistema.Botao = Botao

                                                    return Sistema
                                                end

                                                return Minimizar

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Panels/Estrutura/Painel.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                local Painel = {}

                                                function Painel.Criar(PlayerGui, Cores)
                                                    local UserInputService = game:GetService("UserInputService")

                                                    local ScreenGui = Instance.new("ScreenGui")
                                                    ScreenGui.Name = "TheEminence"
                                                    ScreenGui.ResetOnSpawn = false
                                                    ScreenGui.IgnoreGuiInset = true
                                                    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                                                    ScreenGui.Parent = PlayerGui

                                                    local Janela = Instance.new("Frame")
                                                    Janela.Name = "JanelaPrincipal"
                                                    Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                                                    Janela.BackgroundColor3 = Color3.fromRGB(9, 9, 13)
                                                    Janela.BorderSizePixel = 0
                                                    Janela.ClipsDescendants = true
                                                    Janela.Parent = ScreenGui

                                                    Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 10)
                                                    local Borda = Instance.new("UIStroke", Janela)
                                                    Borda.Name = "BordaNeon"
                                                    Borda.Color = Cores.RoxoNeon
                                                    Borda.Thickness = 1.5

                                                    -- Layout proporcional: sidebar, cabeçalho e conteúdo acompanham a janela.
                                                    local function AtualizarTamanho()
                                                        local Camera = workspace.CurrentCamera
                                                        if not Camera then return end
                                                        local Tela = Camera.ViewportSize
                                                        local largura, altura

                                                        if Tela.X < 800 then
                                                            largura = Tela.X * 0.96
                                                            altura = Tela.Y * 0.82
                                                        else
                                                            largura = math.min(Tela.X * 0.52, 900)
                                                            altura = math.min(Tela.Y * 0.66, 620)
                                                        end

                                                        Janela.Size = UDim2.fromOffset(math.floor(largura), math.floor(altura))
                                                        if Janela.AnchorPoint == Vector2.new(0.5, 0.5) then
                                                            Janela.Position = UDim2.fromScale(0.5, 0.5)
                                                        end
                                                    end

                                                    AtualizarTamanho()
                                                    local Camera = workspace.CurrentCamera
                                                    if Camera then
                                                        Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
                                                    end

                                                    local Cabecalho = Instance.new("Frame")
                                                    Cabecalho.Name = "Cabecalho"
                                                    Cabecalho.Size = UDim2.new(0.77, 0, 0, 48)
                                                    Cabecalho.Position = UDim2.new(0.23, 0, 0, 0)
                                                    Cabecalho.BackgroundTransparency = 1
                                                    Cabecalho.BorderSizePixel = 0
                                                    Cabecalho.Active = true
                                                    Cabecalho.Parent = Janela

                                                    local Titulo = Instance.new("TextLabel")
                                                    Titulo.Name = "Titulo"
                                                    Titulo.Size = UDim2.new(1, -58, 1, 0)
                                                    Titulo.Position = UDim2.fromOffset(8, 0)
                                                    Titulo.BackgroundTransparency = 1
                                                    Titulo.Text = "THE EMINENCE"
                                                    Titulo.TextColor3 = Cores.Lavanda
                                                    Titulo.TextScaled = true
                                                    Titulo.Font = Enum.Font.GothamBold
                                                    Titulo.Parent = Cabecalho

                                                    local LimiteTitulo = Instance.new("UITextSizeConstraint")
                                                    LimiteTitulo.MinTextSize = 13
                                                    LimiteTitulo.MaxTextSize = 22
                                                    LimiteTitulo.Parent = Titulo

                                                    local Linha = Instance.new("Frame")
                                                    Linha.Name = "LinhaCabecalho"
                                                    Linha.Size = UDim2.new(1, -10, 0, 1)
                                                    Linha.Position = UDim2.new(0, 5, 1, -1)
                                                    Linha.BackgroundColor3 = Cores.RoxoEscuro
                                                    Linha.BackgroundTransparency = 0.25
                                                    Linha.BorderSizePixel = 0
                                                    Linha.Parent = Cabecalho

                                                    local Arrastando, EntradaAtiva, PosicaoInicial, MovimentoInicial = false, nil, nil, nil
                                                    Cabecalho.InputBegan:Connect(function(Input)
                                                        if Input.UserInputType == Enum.UserInputType.MouseButton1
                                                        or Input.UserInputType == Enum.UserInputType.Touch then
                                                            Arrastando = true
                                                            EntradaAtiva = Input
                                                            MovimentoInicial = Input.Position
                                                            PosicaoInicial = Janela.AbsolutePosition
                                                            Janela.AnchorPoint = Vector2.new(0, 0)
                                                        end
                                                    end)

                                                    UserInputService.InputChanged:Connect(function(Input)
                                                        if not Arrastando or not MovimentoInicial then return end
                                                        if Input.UserInputType ~= Enum.UserInputType.MouseMovement
                                                        and Input.UserInputType ~= Enum.UserInputType.Touch then return end
                                                        local Delta = Input.Position - MovimentoInicial
                                                        local CameraAtual = workspace.CurrentCamera
                                                        if not CameraAtual then return end
                                                        local Tela = CameraAtual.ViewportSize
                                                        local Tamanho = Janela.AbsoluteSize
                                                        local X = math.clamp(PosicaoInicial.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                                                        local Y = math.clamp(PosicaoInicial.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                                                        Janela.Position = UDim2.fromOffset(X, Y)
                                                    end)

                                                    UserInputService.InputEnded:Connect(function(Input)
                                                        if Arrastando and (Input == EntradaAtiva or Input.UserInputType == Enum.UserInputType.MouseButton1) then
                                                            Arrastando, EntradaAtiva, MovimentoInicial, PosicaoInicial = false, nil, nil, nil
                                                        end
                                                    end)

                                                    local Conteudo = Instance.new("Frame")
                                                    Conteudo.Name = "Conteudo"
                                                    Conteudo.Size = UDim2.new(0.75, -8, 1, -58)
                                                    Conteudo.Position = UDim2.new(0.24, 4, 0, 52)
                                                    Conteudo.BackgroundTransparency = 1
                                                    Conteudo.BorderSizePixel = 0
                                                    Conteudo.ClipsDescendants = true
                                                    Conteudo.Parent = Janela

                                                    Painel.ScreenGui = ScreenGui
                                                    Painel.Janela = Janela
                                                    Painel.Cabecalho = Cabecalho
                                                    Painel.Titulo = Titulo
                                                    Painel.Conteudo = Conteudo
                                                    return Painel
                                                end

                                                return Painel
                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Panels/Estrutura/Sidebar.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                local Sidebar = {}

                                                function Sidebar.Criar(Painel, Cores)
                                                    local Barra = Instance.new("Frame")
                                                    Barra.Name = "Sidebar"
                                                    Barra.Size = UDim2.new(0.23, 0, 1, 0)
                                                    Barra.Position = UDim2.new(0, 0, 0, 0)
                                                    Barra.BackgroundColor3 = Color3.fromRGB(17, 16, 22)
                                                    Barra.BorderSizePixel = 0
                                                    Barra.ClipsDescendants = true
                                                    Barra.Parent = Painel
                                                    Instance.new("UICorner", Barra).CornerRadius = UDim.new(0, 10)

                                                    local Imagem = Instance.new("ImageLabel")
                                                    Imagem.Name = "ImagemLogo"
                                                    Imagem.Size = UDim2.new(0.48, 0, 0, 0)
                                                    Imagem.Position = UDim2.new(0.26, 0, 0, 12)
                                                    Imagem.BackgroundTransparency = 1
                                                    Imagem.Image = "rbxassetid://16372539870"
                                                    Imagem.ScaleType = Enum.ScaleType.Fit
                                                    Imagem.Parent = Barra
                                                    local Proporcao = Instance.new("UIAspectRatioConstraint")
                                                    Proporcao.AspectRatio = 1
                                                    Proporcao.Parent = Imagem

                                                    local Nome = Instance.new("TextLabel")
                                                    Nome.Name = "NomeLogo"
                                                    Nome.Size = UDim2.new(1, -8, 0, 26)
                                                    Nome.Position = UDim2.new(0, 4, 0, 0.0)
                                                    Nome.BackgroundTransparency = 1
                                                    Nome.Text = "SHADOW GARDEN"
                                                    Nome.TextColor3 = Cores.Lavanda
                                                    Nome.TextScaled = true
                                                    Nome.Font = Enum.Font.GothamBold
                                                    Nome.Parent = Barra
                                                    local LimiteNome = Instance.new("UITextSizeConstraint")
                                                    LimiteNome.MinTextSize = 8
                                                    LimiteNome.MaxTextSize = 13
                                                    LimiteNome.Parent = Nome

                                                    local Separador = Instance.new("Frame")
                                                    Separador.Name = "Separador"
                                                    Separador.Size = UDim2.new(0.8, 0, 0, 1)
                                                    Separador.Position = UDim2.new(0.1, 0, 0, 0)
                                                    Separador.BackgroundColor3 = Cores.RoxoEscuro
                                                    Separador.BorderSizePixel = 0
                                                    Separador.Parent = Barra

                                                    local Lista = Instance.new("ScrollingFrame")
                                                    Lista.Name = "ListaCategorias"
                                                    Lista.Size = UDim2.new(1, -10, 1, -8)
                                                    Lista.Position = UDim2.new(0, 5, 0, 4)
                                                    Lista.BackgroundTransparency = 1
                                                    Lista.BorderSizePixel = 0
                                                    Lista.ScrollingDirection = Enum.ScrollingDirection.Y
                                                    Lista.ScrollBarThickness = 3
                                                    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                                                    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                                    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                                                    Lista.Parent = Barra

                                                    -- O topo da lista acompanha o espaço usado pela identidade visual.
                                                    local function AtualizarSidebar()
                                                        local largura = Barra.AbsoluteSize.X
                                                        local escala = math.clamp(largura / 155, 0.72, 1.25)
                                                        local lado = math.floor(largura * 0.48)
                                                        Imagem.Size = UDim2.fromOffset(lado, lado)
                                                        Imagem.Position = UDim2.new(0.5, -lado / 2, 0, math.floor(12 * escala))
                                                        Nome.Position = UDim2.new(0, 4, 0, math.floor((12 + lado + 5) * escala))
                                                        Nome.Size = UDim2.new(1, -8, 0, math.floor(25 * escala))
                                                        Separador.Position = UDim2.new(0.1, 0, 0, math.floor((42 + lado) * escala))
                                                        Lista.Position = UDim2.new(0, 5, 0, math.floor((48 + lado) * escala))
                                                        Lista.Size = UDim2.new(1, -10, 1, -math.floor((54 + lado) * escala))
                                                    end
                                                    Barra:GetPropertyChangedSignal("AbsoluteSize"):Connect(AtualizarSidebar)
                                                    AtualizarSidebar()

                                                    Sidebar.Barra = Barra
                                                    Sidebar.Imagem = Imagem
                                                    Sidebar.Nome = Nome
                                                    Sidebar.Lista = Lista
                                                    return Sidebar
                                                end

                                                return Sidebar
                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Scripts/Automacao/AutoMaterial.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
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

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Scripts/Automacao/Farmador.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                local Players = game:GetService("Players")
                                                local TweenService = game:GetService("TweenService")

                                                local MapaDrops = {
                                                    ["Raw Metal"]    = "Marine",
                                                    ["Hemp Rope"]    = "Marine",
                                                    ["Canvas Scrap"] = "Marine",
                                                    ["Pine Tar"]     = "Marine",
                                                    ["Seashell"]     = "Marine",
                                                }
                                                local LocalPlayer = Players.LocalPlayer

                                                local Farmador = {}

                                                local Config = {
                                                    VelocidadeVoo = 80,
                                                    DistanciaAtaque = 10,
                                                    AlturaVoo = 5,
                                                    TempoMaxFarm = 45,
                                                    IntervaloAtaque = 0.3,
                                                    RaioProcuraNPC = 500,
                                                }

                                                local Voo = {
                                                    Ativo = false,
                                                    HRP = nil,
                                                    Tween = nil,
                                                }

                                                local EmExecucao = false

                                                function Farmador.IniciarVoo()
                                                    if Voo.Ativo then return true end

                                                    local char = LocalPlayer.Character
                                                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                                                    if not hrp then return false end

                                                    local humanoid = char:FindFirstChildOfClass("Humanoid")
                                                    if humanoid then
                                                        humanoid.PlatformStand = true
                                                    end

                                                    Voo.Ativo = true
                                                    Voo.HRP = hrp
                                                    return true
                                                end

                                                function Farmador.PararVoo()
                                                    Voo.Ativo = false

                                                    if Voo.Tween then
                                                        Voo.Tween:Cancel()
                                                        Voo.Tween = nil
                                                    end

                                                    Voo.HRP = nil

                                                    local char = LocalPlayer.Character
                                                    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
                                                    if humanoid then
                                                        humanoid.PlatformStand = false
                                                    end
                                                end

                                                function Farmador.VoarPara(Posicao)
                                                    if not Voo.Ativo or not Voo.HRP or not Voo.HRP.Parent then return end

                                                    local distancia = (Voo.HRP.Position - Posicao).Magnitude
                                                    if distancia < 2 then return end

                                                    if Voo.Tween then
                                                        Voo.Tween:Cancel()
                                                    end

                                                    local tempo = distancia / Config.VelocidadeVoo
                                                    Voo.Tween = TweenService:Create(
                                                        Voo.HRP,
                                                        TweenInfo.new(tempo, Enum.EasingStyle.Linear),
                                                        { CFrame = CFrame.new(Posicao) }
                                                    )
                                                    Voo.Tween:Play()
                                                end

                                                function Farmador.AcharNPC(NomeMaterial)
                                                    local prefixo = MapaDrops.ObterNPC(NomeMaterial)
                                                    if not prefixo then return nil end

                                                    local playability = workspace:FindFirstChild("Playability")
                                                    local pastaInimigos = playability and playability:FindFirstChild("Enemys")
                                                    if not pastaInimigos then return nil end

                                                    local char = LocalPlayer.Character
                                                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                                                    if not hrp then return nil end

                                                    local melhorNPC, menorDistancia = nil, math.huge

                                                    for _, obj in ipairs(pastaInimigos:GetChildren()) do
                                                        if MapaDrops.CombinaNome(obj.Name, prefixo) then
                                                            local humanoid = obj:FindFirstChildOfClass("Humanoid")
                                                            local hrpNPC = obj:FindFirstChild("HumanoidRootPart")

                                                            if humanoid and hrpNPC and humanoid.Health > 0 then
                                                                local distancia = (hrp.Position - hrpNPC.Position).Magnitude
                                                                if distancia < menorDistancia and distancia <= Config.RaioProcuraNPC then
                                                                    menorDistancia = distancia
                                                                    melhorNPC = obj
                                                                end
                                                            end
                                                        end
                                                    end

                                                    return melhorNPC
                                                end

                                                local function Atacar()
                                                    local char = LocalPlayer.Character
                                                    if not char then return end

                                                    local ferramenta = char:FindFirstChildWhichIsA("Tool")
                                                    if ferramenta then
                                                        pcall(function()
                                                            ferramenta:Activate()
                                                        end)
                                                    end
                                                end

                                                function Farmador.Farmar(NomeMaterial)
                                                    if EmExecucao then return end

                                                    local NPC = Farmador.AcharNPC(NomeMaterial)
                                                    if not NPC then
                                                        warn("[Farmador] Nenhum NPC encontrado para: " .. tostring(NomeMaterial))
                                                        return
                                                    end

                                                    if not Farmador.IniciarVoo() then
                                                        warn("[Farmador] Personagem ou HumanoidRootPart não encontrado.")
                                                        return
                                                    end

                                                    EmExecucao = true
                                                    print("[Farmador] Indo atrás de: " .. NPC.Name)

                                                    local inicio = os.clock()
                                                    local morreu = false

                                                    while EmExecucao and os.clock() - inicio < Config.TempoMaxFarm do
                                                        if not NPC.Parent then
                                                            morreu = true
                                                            break
                                                        end

                                                        local humanoid = NPC:FindFirstChildOfClass("Humanoid")
                                                        local hrpNPC = NPC:FindFirstChild("HumanoidRootPart")

                                                        if not humanoid or humanoid.Health <= 0 then
                                                            morreu = true
                                                            break
                                                        end

                                                        local char = LocalPlayer.Character
                                                        local hrp = char and char:FindFirstChild("HumanoidRootPart")

                                                        if not hrp then
                                                            break
                                                        elseif hrpNPC then
                                                            local distancia = (hrp.Position - hrpNPC.Position).Magnitude

                                                            if distancia > Config.DistanciaAtaque then
                                                                Farmador.VoarPara(hrpNPC.Position + Vector3.new(0, Config.AlturaVoo, 0))
                                                            else
                                                                Atacar()
                                                                task.wait(Config.IntervaloAtaque)
                                                            end
                                                        end

                                                        task.wait(0.1)
                                                    end

                                                    EmExecucao = false
                                                    Farmador.PararVoo()

                                                    if morreu then
                                                        print("[Farmador] NPC derrotado ou removido.")
                                                    end
                                                end

                                                function Farmador.Parar()
                                                    EmExecucao = false
                                                    Farmador.PararVoo()
                                                end

                                                return Farmador

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Scripts/Automacao/MapaDrops.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                -- MapaDrops.lua
                                                -- Mapeia: "Nome do material" -> "Prefixo do nome do NPC"
                                                -- O script procura qualquer inimigo cujo nome COMECE com esse prefixo.

                                                local MapaDrops = {
                                                    -- ===== SOLMAR ISLAND =====
                                                    ["Raw Metal"]    = "Marine Recruit",
                                                    ["Hemp Rope"]    = "Marine Recruit",
                                                    ["Canvas Scrap"] = "Marine Recruit",
                                                    ["Pine Tar"]     = "Marine Recruit",
                                                    ["Seashell"]     = "Marine Recruit",

                                                    -- Adicione conforme for descobrindo outros NPCs:
                                                    -- ["Iron Rivets"] = "Marine Corporal",
                                                    -- ["Wood"]        = "Forest Spirit",
                                                    -- etc...
                                                }

                                                -- Retorna o prefixo de NPC que dropa o material, ou nil
                                                function MapaDrops.ObterNPC(NomeMaterial)
                                                    return MapaDrops[NomeMaterial]
                                                end

                                                -- Verifica se um objeto do workspace é o NPC desejado
                                                function MapaDrops.CombinaNome(NomeObjeto, Prefixo)
                                                    if not NomeObjeto or not Prefixo then return false end
                                                    -- "Marine Recruit_397" começa com "Marine Recruit"
                                                    return string.sub(NomeObjeto, 1, #Prefixo) == Prefixo
                                                end

                                                return MapaDrops

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Sistemas/Configuracoes.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                local Configuracoes = {}

                                                function Configuracoes.Criar(Pagina, Cores, Janela)

                                                    local Sistema = {}
                                                    local Camera = workspace.CurrentCamera
                                                    local TamanhoAtual = "Grande"

                                                    local Titulo = Instance.new("TextLabel")
                                                    Titulo.Name = "TituloConfiguracoes"
                                                    Titulo.Size = UDim2.new(1, -20, 0, 40)
                                                    Titulo.Position = UDim2.new(0, 10, 0, 5)
                                                    Titulo.BackgroundTransparency = 1
                                                    Titulo.Text = "CONFIGURAÇÕES"
                                                    Titulo.TextColor3 = Cores.Lavanda
                                                    Titulo.TextSize = 20
                                                    Titulo.Font = Enum.Font.GothamBold
                                                    Titulo.TextXAlignment = Enum.TextXAlignment.Left
                                                    Titulo.Parent = Pagina

                                                    local Lista = Instance.new("ScrollingFrame")
                                                    Lista.Name = "ListaOpcoes"
                                                    Lista.Size = UDim2.new(1, -20, 1, -60)
                                                    Lista.Position = UDim2.new(0, 10, 0, 50)
                                                    Lista.BackgroundTransparency = 1
                                                    Lista.BorderSizePixel = 0
                                                    Lista.ScrollBarThickness = 3
                                                    Lista.ScrollBarImageColor3 = Cores.RoxoNeon
                                                    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                                    Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
                                                    Lista.Parent = Pagina

                                                    local Layout = Instance.new("UIListLayout")
                                                    Layout.Padding = UDim.new(0, 10)
                                                    Layout.SortOrder = Enum.SortOrder.LayoutOrder
                                                    Layout.Parent = Lista

                                                    local function CriarCartao(Nome, Altura, Ordem)
                                                        local Cartao = Instance.new("Frame")
                                                        Cartao.Name = Nome
                                                        Cartao.Size = UDim2.new(1, -5, 0, Altura)
                                                        Cartao.BackgroundColor3 = Cores.FundoSecundario
                                                        Cartao.BorderSizePixel = 0
                                                        Cartao.LayoutOrder = Ordem
                                                        Cartao.Parent = Lista
                                                        Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                                                        local Borda = Instance.new("UIStroke")
                                                        Borda.Color = Cores.RoxoEscuro
                                                        Borda.Thickness = 1
                                                        Borda.Transparency = 0.45
                                                        Borda.Parent = Cartao
                                                        return Cartao
                                                    end

                                                    local CartaoTamanho = CriarCartao("TamanhoDoPainel", 112, 1)

                                                    local NomeTamanho = Instance.new("TextLabel")
                                                    NomeTamanho.Size = UDim2.new(1, -20, 0, 25)
                                                    NomeTamanho.Position = UDim2.fromOffset(12, 8)
                                                    NomeTamanho.BackgroundTransparency = 1
                                                    NomeTamanho.Text = "Tamanho do painel"
                                                    NomeTamanho.TextColor3 = Cores.TextoPrincipal
                                                    NomeTamanho.TextSize = 14
                                                    NomeTamanho.Font = Enum.Font.GothamBold
                                                    NomeTamanho.TextXAlignment = Enum.TextXAlignment.Left
                                                    NomeTamanho.Parent = CartaoTamanho

                                                    local BotoesTamanho = Instance.new("Frame")
                                                    BotoesTamanho.Size = UDim2.new(1, -20, 0, 42)
                                                    BotoesTamanho.Position = UDim2.fromOffset(10, 54)
                                                    BotoesTamanho.BackgroundTransparency = 1
                                                    BotoesTamanho.Parent = CartaoTamanho

                                                    local LinhaBotoes = Instance.new("UIListLayout")
                                                    LinhaBotoes.FillDirection = Enum.FillDirection.Horizontal
                                                    LinhaBotoes.HorizontalAlignment = Enum.HorizontalAlignment.Left
                                                    LinhaBotoes.VerticalAlignment = Enum.VerticalAlignment.Center
                                                    LinhaBotoes.Padding = UDim.new(0, 8)
                                                    LinhaBotoes.Parent = BotoesTamanho

                                                    local Botoes = {}

                                                    local function AplicarTamanho(Nome)
                                                        Camera = workspace.CurrentCamera
                                                        if not Camera or not Janela then return end

                                                        local Tela = Camera.ViewportSize
                                                        local FatorLargura, FatorAltura

                                                        if Tela.X < 800 then
                                                            if Nome == "Grande" then
                                                                FatorLargura, FatorAltura = 0.96, 0.82
                                                            elseif Nome == "Médio" then
                                                                FatorLargura, FatorAltura = 0.88, 0.74
                                                            else
                                                                FatorLargura, FatorAltura = 0.78, 0.66
                                                            end
                                                        else
                                                            if Nome == "Grande" then
                                                                FatorLargura, FatorAltura = math.min(0.58, 900 / Tela.X), math.min(0.70, 620 / Tela.Y)
                                                            elseif Nome == "Médio" then
                                                                FatorLargura, FatorAltura = 0.48, 0.58
                                                            else
                                                                FatorLargura, FatorAltura = 0.40, 0.48
                                                            end
                                                        end

                                                        Janela.Size = UDim2.fromOffset(
                                                            math.floor(Tela.X * FatorLargura),
                                                            math.floor(Tela.Y * FatorAltura)
                                                        )
                                                        Janela.AnchorPoint = Vector2.new(0.5, 0.5)
                                                        Janela.Position = UDim2.fromScale(0.5, 0.5)
                                                        TamanhoAtual = Nome
                                                    end

                                                    local function AtualizarBotoes()
                                                        for Nome, Botao in pairs(Botoes) do
                                                            local Selecionado = Nome == TamanhoAtual
                                                            Botao.BackgroundColor3 = Selecionado and Cores.RoxoNeon or Cores.FundoPainel
                                                            Botao.TextColor3 = Cores.TextoPrincipal
                                                        end
                                                    end

                                                    for _, Nome in ipairs({"Grande", "Médio", "Pequeno"}) do
                                                        local Botao = Instance.new("TextButton")
                                                        Botao.Name = "Tamanho" .. Nome
                                                        Botao.Size = UDim2.new(1/3, -6, 1, 0)
                                                        Botao.BackgroundColor3 = Nome == TamanhoAtual and Cores.RoxoNeon or Cores.FundoPainel
                                                        Botao.Text = Nome
                                                        Botao.TextColor3 = Cores.TextoPrincipal
                                                        Botao.TextScaled = true
                                                        Botao.Font = Enum.Font.GothamBold
                                                        local LimiteTexto = Instance.new("UITextSizeConstraint")
                                                        LimiteTexto.MinTextSize = 9
                                                        LimiteTexto.MaxTextSize = 13
                                                        LimiteTexto.Parent = Botao
                                                        Botao.AutoButtonColor = true
                                                        Botao.Parent = BotoesTamanho
                                                        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
                                                        Botoes[Nome] = Botao

                                                        Botao.Activated:Connect(function()
                                                            AplicarTamanho(Nome)
                                                            AtualizarBotoes()
                                                        end)
                                                    end

                                                    local Opcoes = {
                                                        {Nome = "Idioma", Descricao = "Idioma da interface", Simbolo = "A"},
                                                        {Nome = "Tema", Descricao = "Personalização visual", Simbolo = "✦"},
                                                        {Nome = "Efeitos", Descricao = "Efeitos visuais do painel", Simbolo = "✧"}
                                                    }

                                                    for Ordem, Dados in ipairs(Opcoes) do
                                                        local Cartao = CriarCartao(Dados.Nome, 65, Ordem + 1)

                                                        local Icone = Instance.new("TextLabel")
                                                        Icone.Size = UDim2.fromOffset(36, 36)
                                                        Icone.Position = UDim2.new(0, 12, 0.5, -18)
                                                        Icone.BackgroundColor3 = Cores.FundoPainel
                                                        Icone.Text = Dados.Simbolo
                                                        Icone.TextColor3 = Cores.RoxoNeon
                                                        Icone.TextSize = 19
                                                        Icone.Font = Enum.Font.GothamBold
                                                        Icone.Parent = Cartao
                                                        Instance.new("UICorner", Icone).CornerRadius = UDim.new(0, 8)

                                                        local Texto = Instance.new("TextLabel")
                                                        Texto.Size = UDim2.new(1, -85, 0, 25)
                                                        Texto.Position = UDim2.new(0, 60, 0, 9)
                                                        Texto.BackgroundTransparency = 1
                                                        Texto.Text = Dados.Nome
                                                        Texto.TextColor3 = Cores.TextoPrincipal
                                                        Texto.TextSize = 14
                                                        Texto.Font = Enum.Font.GothamBold
                                                        Texto.TextXAlignment = Enum.TextXAlignment.Left
                                                        Texto.Parent = Cartao

                                                        local Subtexto = Instance.new("TextLabel")
                                                        Subtexto.Size = UDim2.new(1, -85, 0, 20)
                                                        Subtexto.Position = UDim2.new(0, 60, 0, 34)
                                                        Subtexto.BackgroundTransparency = 1
                                                        Subtexto.Text = Dados.Descricao
                                                        Subtexto.TextColor3 = Cores.TextoSecundario
                                                        Subtexto.TextSize = 11
                                                        Subtexto.Font = Enum.Font.Gotham
                                                        Subtexto.TextXAlignment = Enum.TextXAlignment.Left
                                                        Subtexto.Parent = Cartao
                                                    end

                                                    Sistema.AplicarTamanho = AplicarTamanho
                                                    Sistema.TamanhoAtual = function() return TamanhoAtual end

                                                    return Sistema
                                                end

                                                return Configuracoes

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Sistemas/Navegacao.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                local Navegacao = {}

                                                function Navegacao.Criar(Conteudo, Cores)

                                                    local Sistema = {}

                                                    Sistema.Paginas = {}
                                                    Sistema.PaginaAtual = nil

                                                    -- CATEGORIAS VISÍVEIS NA BARRA LATERAL.
                                                    -- Farm e Teleporte ficam ocultos temporariamente;
                                                    -- suas páginas e módulos continuam preservados no projeto.

                                                    Sistema.Categorias = {
                                                        "Inicio",
                                                        "Farm",
                                                        "Combate",
                                                        "Inventario",
                                                        "Missoes",
                                                        "Configuracoes"
                                                    }

                                                    -- TODAS AS PÁGINAS, INCLUSIVE AS TEMPORARIAMENTE OCULTAS.
                                                    Sistema.PaginasInternas = {
                                                        "Inicio",
                                                        "Farm",
                                                        "Combate",
                                                        "Teleporte",
                                                        "Inventario",
                                                        "Missoes",
                                                        "Configuracoes"
                                                    }

                                                    -- CRIAR PÁGINA

                                                    function Sistema.CriarPagina(Nome)

                                                        if Sistema.Paginas[Nome] then
                                                            warn("Página já existe: " .. Nome)
                                                            return Sistema.Paginas[Nome]
                                                        end

                                                        local Pagina = Instance.new("Frame")
                                                        Pagina.Name = Nome .. "Frame"
                                                        Pagina.Size = UDim2.new(1, 0, 1, 0)
                                                        Pagina.Position = UDim2.new(0, 0, 0, 0)
                                                        Pagina.BackgroundTransparency = 1
                                                        Pagina.BorderSizePixel = 0
                                                        Pagina.Visible = false
                                                        Pagina.Parent = Conteudo

                                                        Sistema.Paginas[Nome] = Pagina

                                                        return Pagina
                                                    end

                                                    -- TROCAR PÁGINA

                                                    function Sistema.TrocarPagina(Nome)

                                                        local Pagina = Sistema.Paginas[Nome]

                                                        if not Pagina then
                                                            warn("Página não encontrada: " .. tostring(Nome))
                                                            return
                                                        end

                                                        for _, OutraPagina in pairs(Sistema.Paginas) do
                                                            OutraPagina.Visible = false
                                                        end

                                                        Pagina.Visible = true
                                                        Sistema.PaginaAtual = Nome

                                                        return Pagina
                                                    end

                                                    -- CRIAR TODAS AS PÁGINAS.
                                                    -- A barra lateral usa somente Sistema.Categorias.

                                                    for _, Nome in ipairs(Sistema.PaginasInternas) do
                                                        Sistema.CriarPagina(Nome)
                                                    end

                                                    -- PÁGINA INICIAL

                                                    Sistema.TrocarPagina("Inicio")

                                                    return Sistema
                                                end

                                                return Navegacao

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Sistemas/Notificacoes.lua'] = {
                                            cached = false,
                                            value = nil,
                                            load = function()
                                              return (function(...)
                                                local Notificacoes = {}

                                                function Notificacoes.Criar(ScreenGui, Cores)

                                                    local Sistema = {}
                                                    local TweenService = game:GetService("TweenService")
                                                    local Debris = game:GetService("Debris")

                                                    local Container = Instance.new("Frame")
                                                    Container.Name = "CentralNotificacoes"
                                                    Container.Size = UDim2.fromOffset(300, 360)
                                                    Container.Position = UDim2.new(1, -316, 0, 18)
                                                    Container.BackgroundTransparency = 1
                                                    Container.BorderSizePixel = 0
                                                    Container.Parent = ScreenGui

                                                    local Lista = Instance.new("UIListLayout")
                                                    Lista.Padding = UDim.new(0, 8)
                                                    Lista.SortOrder = Enum.SortOrder.LayoutOrder
                                                    Lista.VerticalAlignment = Enum.VerticalAlignment.Top
                                                    Lista.Parent = Container

                                                    local Icones = {
                                                        Sucesso = "rbxassetid://6031094676",
                                                        Alerta = "rbxassetid://14457900265",
                                                        Erro = "rbxassetid://2592670449",
                                                        Info = "rbxassetid://6031075931"
                                                    }

                                                    function Sistema.Enviar(Mensagem, Tipo)
                                                        Tipo = Tipo or "Info"

                                                        local Cartao = Instance.new("Frame")
                                                        Cartao.Name = "Notificacao"
                                                        Cartao.Size = UDim2.new(1, 0, 0, 66)
                                                        Cartao.BackgroundColor3 = Cores.FundoPainel
                                                        Cartao.BackgroundTransparency = 0.08
                                                        Cartao.BorderSizePixel = 0
                                                        Cartao.ClipsDescendants = true
                                                        Cartao.Parent = Container
                                                        Instance.new("UICorner", Cartao).CornerRadius = UDim.new(0, 9)

                                                        local Borda = Instance.new("UIStroke")
                                                        Borda.Color = Tipo == "Erro" and Color3.fromRGB(210, 65, 75)
                                                            or (Tipo == "Alerta" and Color3.fromRGB(225, 160, 65) or Cores.RoxoNeon)
                                                        Borda.Thickness = 1.2
                                                        Borda.Parent = Cartao

                                                        local Imagem = Instance.new("ImageLabel")
                                                        Imagem.Name = "ImagemAlerta"
                                                        Imagem.Size = UDim2.fromOffset(38, 38)
                                                        Imagem.Position = UDim2.new(0, 12, 0.5, -19)
                                                        Imagem.BackgroundTransparency = 1
                                                        Imagem.Image = Icones[Tipo] or Icones.Info
                                                        Imagem.ScaleType = Enum.ScaleType.Fit
                                                        Imagem.Parent = Cartao

                                                        local Texto = Instance.new("TextLabel")
                                                        Texto.Name = "Mensagem"
                                                        Texto.Size = UDim2.new(1, -64, 1, -12)
                                                        Texto.Position = UDim2.fromOffset(58, 6)
                                                        Texto.BackgroundTransparency = 1
                                                        Texto.Text = tostring(Mensagem)
                                                        Texto.TextColor3 = Cores.TextoPrincipal
                                                        Texto.TextSize = 13
                                                        Texto.Font = Enum.Font.GothamBold
                                                        Texto.TextWrapped = true
                                                        Texto.TextXAlignment = Enum.TextXAlignment.Left
                                                        Texto.TextYAlignment = Enum.TextYAlignment.Center
                                                        Texto.Parent = Cartao

                                                        Cartao.BackgroundTransparency = 1
                                                        Borda.Transparency = 1
                                                        Imagem.ImageTransparency = 1
                                                        Texto.TextTransparency = 1

                                                        TweenService:Create(Cartao, TweenInfo.new(0.2), {
                                                            BackgroundTransparency = 0.08
                                                        }):Play()
                                                        TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 0}):Play()
                                                        TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 0}):Play()
                                                        TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 0}):Play()

                                                        task.delay(3.8, function()
                                                            if not Cartao.Parent then return end
                                                            local Saida = TweenService:Create(Cartao, TweenInfo.new(0.2), {
                                                                BackgroundTransparency = 1
                                                            })
                                                            TweenService:Create(Borda, TweenInfo.new(0.2), {Transparency = 1}):Play()
                                                            TweenService:Create(Imagem, TweenInfo.new(0.2), {ImageTransparency = 1}):Play()
                                                            TweenService:Create(Texto, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
                                                            Saida:Play()
                                                            Saida.Completed:Wait()
                                                            Cartao:Destroy()
                                                        end)

                                                        Debris:AddItem(Cartao, 5)
                                                        return Cartao
                                                    end

                                                    Sistema.Container = Container
                                                    return Sistema
                                                end

                                                return Notificacoes

                                              end)(unpack(_vararg))
                                            end,
                                          }

                                          _modules['Animacoes/Botoes'] = _modules['Animacoes/Botoes.lua']
                                          _modules['Animacoes/Entrada'] = _modules['Animacoes/Entrada.lua']
                                          _modules['Animacoes/Saida'] = _modules['Animacoes/Saida.lua']
                                          _modules['Animacoes/Transicoes'] = _modules['Animacoes/Transicoes.lua']
                                          _modules['Config/Cores'] = _modules['Config/Cores.lua']
                                          _modules['Main'] = _modules['Main.lua']
                                          _modules['Panels/Componentes/Botoes'] = _modules['Panels/Componentes/Botoes.lua']
                                          _modules['Panels/Componentes/ControlesFarm'] = _modules['Panels/Componentes/ControlesFarm.lua']
                                          _modules['Panels/Componentes/Dropdown'] = _modules['Panels/Componentes/Dropdown.lua']
                                          _modules['Panels/Componentes/SeletorIlhas'] = _modules['Panels/Componentes/SeletorIlhas.lua']
                                          _modules['Panels/Componentes/SeletorMateriais'] = _modules['Panels/Componentes/SeletorMateriais.lua']
                                          _modules['Panels/Estrutura/Minimizar'] = _modules['Panels/Estrutura/Minimizar.lua']
                                          _modules['Panels/Estrutura/Painel'] = _modules['Panels/Estrutura/Painel.lua']
                                          _modules['Panels/Estrutura/Sidebar'] = _modules['Panels/Estrutura/Sidebar.lua']
                                          _modules['Scripts/Automacao/AutoMaterial'] = _modules['Scripts/Automacao/AutoMaterial.lua']
                                          _modules['Scripts/Automacao/Farmador'] = _modules['Scripts/Automacao/Farmador.lua']
                                          _modules['Scripts/Automacao/MapaDrops'] = _modules['Scripts/Automacao/MapaDrops.lua']
                                          _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
                                          _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
                                          _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']

                                          return require('Main')
                                        end)(require or function()
                                        end, ...)
                                      end)(unpack(_vararg))
                                    end,
                                  }

                                  _modules['Animacoes/Botoes'] = _modules['Animacoes/Botoes.lua']
                                  _modules['Animacoes/Entrada'] = _modules['Animacoes/Entrada.lua']
                                  _modules['Animacoes/Saida'] = _modules['Animacoes/Saida.lua']
                                  _modules['Animacoes/Transicoes'] = _modules['Animacoes/Transicoes.lua']
                                  _modules['Config/Cores'] = _modules['Config/Cores.lua']
                                  _modules['Main'] = _modules['Main.lua']
                                  _modules['Panels/Componentes/Botoes'] = _modules['Panels/Componentes/Botoes.lua']
                                  _modules['Panels/Componentes/ControlesFarm'] = _modules['Panels/Componentes/ControlesFarm.lua']
                                  _modules['Panels/Componentes/Dropdown'] = _modules['Panels/Componentes/Dropdown.lua']
                                  _modules['Panels/Componentes/SeletorIlhas'] = _modules['Panels/Componentes/SeletorIlhas.lua']
                                  _modules['Panels/Componentes/SeletorMateriais'] = _modules['Panels/Componentes/SeletorMateriais.lua']
                                  _modules['Panels/Estrutura/Minimizar'] = _modules['Panels/Estrutura/Minimizar.lua']
                                  _modules['Panels/Estrutura/Painel'] = _modules['Panels/Estrutura/Painel.lua']
                                  _modules['Panels/Estrutura/Sidebar'] = _modules['Panels/Estrutura/Sidebar.lua']
                                  _modules['Scripts/Automacao/AutoMaterial'] = _modules['Scripts/Automacao/AutoMaterial.lua']
                                  _modules['Scripts/Automacao/Farmador'] = _modules['Scripts/Automacao/Farmador.lua']
                                  _modules['Scripts/Automacao/MapaDrops'] = _modules['Scripts/Automacao/MapaDrops.lua']
                                  _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
                                  _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
                                  _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']
                                  _modules['bundle_final'] = _modules['bundle_final.lua']

                                  return require('Main')
                                end)(require or function()
                                end, ...)
                              end)(unpack(_vararg))
                            end,
                          }

                          _modules['Animacoes/Botoes'] = _modules['Animacoes/Botoes.lua']
                          _modules['Animacoes/Entrada'] = _modules['Animacoes/Entrada.lua']
                          _modules['Animacoes/Saida'] = _modules['Animacoes/Saida.lua']
                          _modules['Animacoes/Transicoes'] = _modules['Animacoes/Transicoes.lua']
                          _modules['Config/Cores'] = _modules['Config/Cores.lua']
                          _modules['Main'] = _modules['Main.lua']
                          _modules['Panels/Componentes/Botoes'] = _modules['Panels/Componentes/Botoes.lua']
                          _modules['Panels/Componentes/ControlesFarm'] = _modules['Panels/Componentes/ControlesFarm.lua']
                          _modules['Panels/Componentes/Dropdown'] = _modules['Panels/Componentes/Dropdown.lua']
                          _modules['Panels/Componentes/SeletorIlhas'] = _modules['Panels/Componentes/SeletorIlhas.lua']
                          _modules['Panels/Componentes/SeletorMateriais'] = _modules['Panels/Componentes/SeletorMateriais.lua']
                          _modules['Panels/Estrutura/Minimizar'] = _modules['Panels/Estrutura/Minimizar.lua']
                          _modules['Panels/Estrutura/Painel'] = _modules['Panels/Estrutura/Painel.lua']
                          _modules['Panels/Estrutura/Sidebar'] = _modules['Panels/Estrutura/Sidebar.lua']
                          _modules['Scripts/Automacao/AutoMaterial'] = _modules['Scripts/Automacao/AutoMaterial.lua']
                          _modules['Scripts/Automacao/Farmador'] = _modules['Scripts/Automacao/Farmador.lua']
                          _modules['Scripts/Automacao/MapaDrops'] = _modules['Scripts/Automacao/MapaDrops.lua']
                          _modules['Scripts/Personalizados/AutoFarm'] = _modules['Scripts/Personalizados/AutoFarm.lua']
                          _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
                          _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
                          _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']
                          _modules['bundle_final'] = _modules['bundle_final.lua']

                          return require('Main')
                        end)(require or function()
                        end, ...)
                      end)(unpack(_vararg))
                    end,
                  }

                  _modules['Animacoes/Botoes'] = _modules['Animacoes/Botoes.lua']
                  _modules['Animacoes/Entrada'] = _modules['Animacoes/Entrada.lua']
                  _modules['Animacoes/Saida'] = _modules['Animacoes/Saida.lua']
                  _modules['Animacoes/Transicoes'] = _modules['Animacoes/Transicoes.lua']
                  _modules['Config/Cores'] = _modules['Config/Cores.lua']
                  _modules['Main'] = _modules['Main.lua']
                  _modules['Panels/Componentes/Botoes'] = _modules['Panels/Componentes/Botoes.lua']
                  _modules['Panels/Componentes/ControlesFarm'] = _modules['Panels/Componentes/ControlesFarm.lua']
                  _modules['Panels/Componentes/Dropdown'] = _modules['Panels/Componentes/Dropdown.lua']
                  _modules['Panels/Componentes/SeletorIlhas'] = _modules['Panels/Componentes/SeletorIlhas.lua']
                  _modules['Panels/Componentes/SeletorMateriais'] = _modules['Panels/Componentes/SeletorMateriais.lua']
                  _modules['Panels/Estrutura/Minimizar'] = _modules['Panels/Estrutura/Minimizar.lua']
                  _modules['Panels/Estrutura/Painel'] = _modules['Panels/Estrutura/Painel.lua']
                  _modules['Panels/Estrutura/Sidebar'] = _modules['Panels/Estrutura/Sidebar.lua']
                  _modules['Scripts/Automacao/AutoMaterial'] = _modules['Scripts/Automacao/AutoMaterial.lua']
                  _modules['Scripts/Automacao/Farmador'] = _modules['Scripts/Automacao/Farmador.lua']
                  _modules['Scripts/Automacao/MapaDrops'] = _modules['Scripts/Automacao/MapaDrops.lua']
                  _modules['Scripts/Personalizados/AutoFarm'] = _modules['Scripts/Personalizados/AutoFarm.lua']
                  _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
                  _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
                  _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']
                  _modules['bundle_final'] = _modules['bundle_final.lua']

                  return require('Main')
                end)(require or function()
                end, ...)
              end)(unpack(_vararg))
            end,
          }

          _modules['Animacoes/Botoes'] = _modules['Animacoes/Botoes.lua']
          _modules['Animacoes/Entrada'] = _modules['Animacoes/Entrada.lua']
          _modules['Animacoes/Saida'] = _modules['Animacoes/Saida.lua']
          _modules['Animacoes/Transicoes'] = _modules['Animacoes/Transicoes.lua']
          _modules['Config/Cores'] = _modules['Config/Cores.lua']
          _modules['Main'] = _modules['Main.lua']
          _modules['Panels/Componentes/Botoes'] = _modules['Panels/Componentes/Botoes.lua']
          _modules['Panels/Componentes/ControlesFarm'] = _modules['Panels/Componentes/ControlesFarm.lua']
          _modules['Panels/Componentes/Dropdown'] = _modules['Panels/Componentes/Dropdown.lua']
          _modules['Panels/Componentes/SeletorIlhas'] = _modules['Panels/Componentes/SeletorIlhas.lua']
          _modules['Panels/Componentes/SeletorMateriais'] = _modules['Panels/Componentes/SeletorMateriais.lua']
          _modules['Panels/Estrutura/Minimizar'] = _modules['Panels/Estrutura/Minimizar.lua']
          _modules['Panels/Estrutura/Painel'] = _modules['Panels/Estrutura/Painel.lua']
          _modules['Panels/Estrutura/Sidebar'] = _modules['Panels/Estrutura/Sidebar.lua']
          _modules['Scripts/Automacao/AutoMaterial'] = _modules['Scripts/Automacao/AutoMaterial.lua']
          _modules['Scripts/Automacao/Farmador'] = _modules['Scripts/Automacao/Farmador.lua']
          _modules['Scripts/Automacao/MapaDrops'] = _modules['Scripts/Automacao/MapaDrops.lua']
          _modules['Scripts/Personalizados/AutoFarm'] = _modules['Scripts/Personalizados/AutoFarm.lua']
          _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
          _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
          _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']
          _modules['bundle_final'] = _modules['bundle_final.lua']

          return require('Main')
        end)(require or function()
        end, ...)
      end)(unpack(_vararg))
    end,
  }

  _modules['Animacoes/Botoes'] = _modules['Animacoes/Botoes.lua']
  _modules['Animacoes/Entrada'] = _modules['Animacoes/Entrada.lua']
  _modules['Animacoes/Saida'] = _modules['Animacoes/Saida.lua']
  _modules['Animacoes/Transicoes'] = _modules['Animacoes/Transicoes.lua']
  _modules['Config/Cores'] = _modules['Config/Cores.lua']
  _modules['Main'] = _modules['Main.lua']
  _modules['Panels/Componentes/Botoes'] = _modules['Panels/Componentes/Botoes.lua']
  _modules['Panels/Componentes/ControlesFarm'] = _modules['Panels/Componentes/ControlesFarm.lua']
  _modules['Panels/Componentes/Dropdown'] = _modules['Panels/Componentes/Dropdown.lua']
  _modules['Panels/Componentes/SeletorIlhas'] = _modules['Panels/Componentes/SeletorIlhas.lua']
  _modules['Panels/Componentes/SeletorMateriais'] = _modules['Panels/Componentes/SeletorMateriais.lua']
  _modules['Panels/Estrutura/Minimizar'] = _modules['Panels/Estrutura/Minimizar.lua']
  _modules['Panels/Estrutura/Painel'] = _modules['Panels/Estrutura/Painel.lua']
  _modules['Panels/Estrutura/Sidebar'] = _modules['Panels/Estrutura/Sidebar.lua']
  _modules['Scripts/Automacao/AutoMaterial'] = _modules['Scripts/Automacao/AutoMaterial.lua']
  _modules['Scripts/Automacao/Farmador'] = _modules['Scripts/Automacao/Farmador.lua']
  _modules['Scripts/Automacao/MapaDrops'] = _modules['Scripts/Automacao/MapaDrops.lua']
  _modules['Scripts/Personalizados/AutoFarm'] = _modules['Scripts/Personalizados/AutoFarm.lua']
  _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
  _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
  _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']
  _modules['bundle_final'] = _modules['bundle_final.lua']

  return require('Main')
end)(require or function()
end, ...)