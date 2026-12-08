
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
        
        function Transicoes.Executar(PaginaAntiga, PaginaNova)
        
            if PaginaAntiga then
                local Saida = TweenService:Create(
                    PaginaAntiga,
                    TweenInfo.new(0.15),
                    {
                        BackgroundTransparency = 1
                    }
                )
        
                Saida:Play()
                Saida.Completed:Wait()
                PaginaAntiga.Visible = false
            end
        
            if PaginaNova then
                PaginaNova.Visible = true
                PaginaNova.BackgroundTransparency = 1
        
                local Entrada = TweenService:Create(
                    PaginaNova,
                    TweenInfo.new(0.2),
                    {
                        BackgroundTransparency = 0
                    }
                )
        
                Entrada:Play()
            end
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

  _modules['Interface/Dropdown.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Dropdown = {}
        
        function Dropdown.Criar(Pai, Cores, Nome, Opcoes, Callback)
        
            local Selecionado = nil
            local Aberto = false
        
            local Container = Instance.new("Frame")
            Container.Name = "Dropdown_" .. Nome
            Container.Size = UDim2.new(1, 0, 0, 42)
            Container.BackgroundTransparency = 1
            Container.ClipsDescendants = false
            Container.Parent = Pai
        
            local Botao = Instance.new("TextButton")
            Botao.Name = "BotaoDropdown"
            Botao.Size = UDim2.new(1, 0, 0, 42)
            Botao.BackgroundColor3 = Cores.FundoSecundario
            Botao.BorderSizePixel = 0
            Botao.Text = Nome .. "   ▼"
            Botao.TextColor3 = Cores.Lavanda
            Botao.TextSize = 13
            Botao.Font = Enum.Font.GothamBold
            Botao.Parent = Container
        
            local Cantos = Instance.new("UICorner")
            Cantos.CornerRadius = UDim.new(0, 8)
            Cantos.Parent = Botao
        
            local Lista = Instance.new("Frame")
            Lista.Name = "ListaOpcoes"
            Lista.Size = UDim2.new(1, 0, 0, 0)
            Lista.Position = UDim2.new(0, 0, 0, 47)
            Lista.BackgroundColor3 = Cores.FundoPainel
            Lista.BorderSizePixel = 0
            Lista.ClipsDescendants = true
            Lista.Parent = Container
        
            local ListaCantos = Instance.new("UICorner")
            ListaCantos.CornerRadius = UDim.new(0, 8)
            ListaCantos.Parent = Lista
        
            local Layout = Instance.new("UIListLayout")
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            Layout.Parent = Lista
        
            local function Atualizar()
                local Altura = Aberto and (#Opcoes * 34) or 0
                Lista.Size = UDim2.new(1, 0, 0, Altura)
                Container.Size = UDim2.new(1, 0, 0, Aberto and (47 + Altura) or 42)
                Botao.Text = Nome .. (Selecionado and ": " .. Selecionado or "") .. (Aberto and "   ▲" or "   ▼")
            end
        
            for _, Opcao in ipairs(Opcoes) do
                local Item = Instance.new("TextButton")
                Item.Name = "Opcao_" .. tostring(Opcao)
                Item.Size = UDim2.new(1, 0, 0, 34)
                Item.BackgroundColor3 = Cores.FundoPainel
                Item.BorderSizePixel = 0
                Item.Text = tostring(Opcao)
                Item.TextColor3 = Cores.TextoPrincipal
                Item.TextSize = 12
                Item.Font = Enum.Font.Gotham
                Item.Parent = Lista
        
                Item.MouseButton1Click:Connect(function()
                    Selecionado = tostring(Opcao)
                    Aberto = false
                    Atualizar()
        
                    if Callback then
                        Callback(Opcao)
                    end
                end)
            end
        
            Botao.MouseButton1Click:Connect(function()
                Aberto = not Aberto
                Atualizar()
            end)
        
            return {
                Container = Container,
        
                GetSelecionado = function()
                    return Selecionado
                end
            }
        end
        
        return Dropdown

      end)(unpack(_vararg))
    end,
  }

  _modules['Interface/Minimizar.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Minimizar = {}
        
        function Minimizar.Criar(ScreenGui, Janela, Cores)
        
            local Sistema = {}
        
            local Botao = Instance.new("TextButton")
            Botao.Name = "BotaoMinimizar"
            Botao.Size = UDim2.new(0, 32, 0, 32)
            Botao.Position = UDim2.new(1, -45, 0, 12)
            Botao.BackgroundColor3 = Cores.FundoSecundario
            Botao.Text = "—"
            Botao.TextColor3 = Cores.RoxoNeon
            Botao.TextSize = 20
            Botao.Font = Enum.Font.GothamBold
            Botao.Parent = Janela
        
            local BotaoCantos = Instance.new("UICorner")
            BotaoCantos.CornerRadius = UDim.new(1, 0)
            BotaoCantos.Parent = Botao
        
            local Bolinha = Instance.new("ImageButton")
            Bolinha.Name = "BotaoFlutuante"
            Bolinha.Size = UDim2.new(0, 58, 0, 58)
            Bolinha.Position = UDim2.new(0.5, -29, 0.5, -29)
            Bolinha.BackgroundColor3 = Cores.FundoPrincipal
            Bolinha.Image = ""
            Bolinha.Visible = false
            Bolinha.Parent = ScreenGui
        
            local BolinhaCantos = Instance.new("UICorner")
            BolinhaCantos.CornerRadius = UDim.new(1, 0)
            BolinhaCantos.Parent = Bolinha
        
            local Borda = Instance.new("UIStroke")
            Borda.Color = Cores.RoxoNeon
            Borda.Thickness = 2
            Borda.Parent = Bolinha
        
            local Logo = Instance.new("TextLabel")
            Logo.Size = UDim2.new(1, 0, 1, 0)
            Logo.BackgroundTransparency = 1
            Logo.Text = "TE"
            Logo.TextColor3 = Cores.Lavanda
            Logo.TextSize = 19
            Logo.Font = Enum.Font.GothamBold
            Logo.Parent = Bolinha
        
            local Arrastando = false
            local MovimentoInicial
            local PosicaoInicial
        
            Botao.MouseButton1Click:Connect(function()
                Janela.Visible = false
                Bolinha.Visible = true
            end)
        
            Bolinha.MouseButton1Click:Connect(function()
                if not Arrastando then
                    Janela.Visible = true
                    Bolinha.Visible = false
                end
            end)
        
            Bolinha.InputBegan:Connect(function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1
                or Input.UserInputType == Enum.UserInputType.Touch then
        
                    Arrastando = true
                    MovimentoInicial = Input.Position
                    PosicaoInicial = Bolinha.Position
        
                    Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            Arrastando = false
                        end
                    end)
                end
            end)
        
            Bolinha.InputChanged:Connect(function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement
                or Input.UserInputType == Enum.UserInputType.Touch then
        
                    MovimentoInicial = MovimentoInicial or Input.Position
                end
            end)
        
            game:GetService("UserInputService").InputChanged:Connect(function(Input)
                if Arrastando and MovimentoInicial and PosicaoInicial then
                    local Delta = Input.Position - MovimentoInicial
        
                    Bolinha.Position = UDim2.new(
                        PosicaoInicial.X.Scale,
                        PosicaoInicial.X.Offset + Delta.X,
                        PosicaoInicial.Y.Scale,
                        PosicaoInicial.Y.Offset + Delta.Y
                    )
                end
            end)
        
            Sistema.Bolinha = Bolinha
            Sistema.Botao = Botao
        
            return Sistema
        end
        
        return Minimizar

      end)(unpack(_vararg))
    end,
  }

  _modules['Interface/Painel.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Painel = {}
        
        function Painel.Criar(PlayerGui, Cores)
        
            local ScreenGui = Instance.new("ScreenGui")
            ScreenGui.Name = "TheEminence"
            ScreenGui.ResetOnSpawn = false
            ScreenGui.IgnoreGuiInset = true
            ScreenGui.Parent = PlayerGui
        
            local Janela = Instance.new("Frame")
            Janela.Name = "JanelaPrincipal"
            Janela.Size = UDim2.new(0, 720, 0, 460)
            Janela.Position = UDim2.new(0.5, -360, 0.5, -230)
            Janela.BackgroundColor3 = Cores.FundoPrincipal
            Janela.BorderSizePixel = 0
            Janela.Parent = ScreenGui
        
            local Limites = Instance.new("UISizeConstraint")
            Limites.MinSize = Vector2.new(340, 300)
            Limites.MaxSize = Vector2.new(900, 600)
            Limites.Parent = Janela
        
            local Cantos = Instance.new("UICorner")
            Cantos.CornerRadius = UDim.new(0, 12)
            Cantos.Parent = Janela
        
            local Borda = Instance.new("UIStroke")
            Borda.Color = Cores.RoxoNeon
            Borda.Thickness = 1.5
            Borda.Transparency = 0.1
            Borda.Parent = Janela
        
            local Titulo = Instance.new("TextLabel")
            Titulo.Name = "Titulo"
            Titulo.Size = UDim2.new(1, -30, 0, 55)
            Titulo.Position = UDim2.new(0, 20, 0, 5)
            Titulo.BackgroundTransparency = 1
            Titulo.Text = "THE EMINENCE"
            Titulo.TextColor3 = Cores.Lavanda
            Titulo.TextSize = 24
            Titulo.Font = Enum.Font.GothamBold
            Titulo.TextXAlignment = Enum.TextXAlignment.Left
            Titulo.Parent = Janela
        
            local Linha = Instance.new("Frame")
            Linha.Name = "LinhaTitulo"
            Linha.Size = UDim2.new(1, -30, 0, 1)
            Linha.Position = UDim2.new(0, 15, 0, 65)
            Linha.BackgroundColor3 = Cores.RoxoEscuro
            Linha.BorderSizePixel = 0
            Linha.Parent = Janela
        
            local Conteudo = Instance.new("Frame")
            Conteudo.Name = "Conteudo"
            Conteudo.Size = UDim2.new(1, -20, 1, -85)
            Conteudo.Position = UDim2.new(0, 10, 0, 75)
            Conteudo.BackgroundTransparency = 1
            Conteudo.Parent = Janela
        
            Painel.ScreenGui = ScreenGui
            Painel.Janela = Janela
            Painel.Conteudo = Conteudo
        
            return Painel
        end
        
        return Painel

      end)(unpack(_vararg))
    end,
  }

  _modules['Interface/Sidebar.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Sidebar = {}
        
        function Sidebar.Criar(Painel, Cores)
        
            local Barra = Instance.new("Frame")
            Barra.Name = "Sidebar"
            Barra.Size = UDim2.new(0, 175, 1, -10)
            Barra.Position = UDim2.new(0, 5, 0, 5)
            Barra.BackgroundColor3 = Cores.FundoSecundario
            Barra.BorderSizePixel = 0
            Barra.Parent = Painel
        
            local Cantos = Instance.new("UICorner")
            Cantos.CornerRadius = UDim.new(0, 10)
            Cantos.Parent = Barra
        
            local Separador = Instance.new("Frame")
            Separador.Name = "Separador"
            Separador.Size = UDim2.new(0, 1, 1, -20)
            Separador.Position = UDim2.new(1, 0, 0, 10)
            Separador.BackgroundColor3 = Cores.RoxoEscuro
            Separador.BorderSizePixel = 0
            Separador.Parent = Barra
        
            local Logo = Instance.new("TextLabel")
            Logo.Name = "Logo"
            Logo.Size = UDim2.new(1, -20, 0, 65)
            Logo.Position = UDim2.new(0, 10, 0, 10)
            Logo.BackgroundTransparency = 1
            Logo.Text = "THE\nEMINENCE"
            Logo.TextColor3 = Cores.Lavanda
            Logo.TextSize = 19
            Logo.Font = Enum.Font.GothamBold
            Logo.TextWrapped = true
            Logo.Parent = Barra
        
            local Lista = Instance.new("Frame")
            Lista.Name = "ListaCategorias"
            Lista.Size = UDim2.new(1, -20, 1, -100)
            Lista.Position = UDim2.new(0, 10, 0, 85)
            Lista.BackgroundTransparency = 1
            Lista.Parent = Barra
        
            local Layout = Instance.new("UIListLayout")
            Layout.Padding = UDim.new(0, 8)
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            Layout.Parent = Lista
        
            Sidebar.Barra = Barra
            Sidebar.Lista = Lista
        
            return Sidebar
        end
        
        return Sidebar

      end)(unpack(_vararg))
    end,
  }

  _modules['Main.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        -- THE EMINENCE
        -- Sistema principal
        
        local Players = game:GetService("Players")
        
        local Player = Players.LocalPlayer
        local PlayerGui = Player:WaitForChild("PlayerGui")
        
        -- CONFIGURAÇÕES
        local Cores = require("Config/Cores")
        
        -- INTERFACE
        local Painel = require("Interface/Painel")
        local Sidebar = require("Interface/Sidebar")
        local Dropdown = require("Interface/Dropdown")
        local Minimizar = require("Interface/Minimizar")
        
        -- SISTEMAS
        local Navegacao = require("Sistemas/Navegacao")
        local Configuracoes = require("Sistemas/Configuracoes")
        
        -- ANIMAÇÕES
        local Entrada = require("Animacoes/Entrada")
        local Saida = require("Animacoes/Saida")
        local Botoes = require("Animacoes/Botoes")
        local Transicoes = require("Animacoes/Transicoes")
        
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

      end)(unpack(_vararg))
    end,
  }

  _modules['Sistemas/Configuracoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Configuracoes = {}
        
        function Configuracoes.Criar(Pagina, Cores)
        
            local Sistema = {}
        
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
        
            local Lista = Instance.new("Frame")
            Lista.Name = "ListaOpcoes"
            Lista.Size = UDim2.new(1, -20, 1, -60)
            Lista.Position = UDim2.new(0, 10, 0, 50)
            Lista.BackgroundTransparency = 1
            Lista.Parent = Pagina
        
            local Layout = Instance.new("UIListLayout")
            Layout.Padding = UDim.new(0, 10)
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            Layout.Parent = Lista
        
            function Sistema.CriarOpcao(Nome, Descricao)
        
                local Opcao = Instance.new("Frame")
                Opcao.Name = Nome
                Opcao.Size = UDim2.new(1, 0, 0, 55)
                Opcao.BackgroundColor3 = Cores.FundoSecundario
                Opcao.BorderSizePixel = 0
                Opcao.Parent = Lista
        
                local Cantos = Instance.new("UICorner")
                Cantos.CornerRadius = UDim.new(0, 8)
                Cantos.Parent = Opcao
        
                local Texto = Instance.new("TextLabel")
                Texto.Size = UDim2.new(1, -20, 0, 25)
                Texto.Position = UDim2.new(0, 10, 0, 5)
                Texto.BackgroundTransparency = 1
                Texto.Text = Nome
                Texto.TextColor3 = Cores.TextoPrincipal
                Texto.TextSize = 14
                Texto.Font = Enum.Font.GothamBold
                Texto.TextXAlignment = Enum.TextXAlignment.Left
                Texto.Parent = Opcao
        
                local Subtexto = Instance.new("TextLabel")
                Subtexto.Size = UDim2.new(1, -20, 0, 18)
                Subtexto.Position = UDim2.new(0, 10, 0, 30)
                Subtexto.BackgroundTransparency = 1
                Subtexto.Text = Descricao
                Subtexto.TextColor3 = Cores.TextoSecundario
                Subtexto.TextSize = 11
                Subtexto.Font = Enum.Font.Gotham
                Subtexto.TextXAlignment = Enum.TextXAlignment.Left
                Subtexto.Parent = Opcao
        
                return Opcao
            end
        
            Sistema.CriarOpcao("Idioma", "Idioma da interface")
            Sistema.CriarOpcao("Tema", "Personalização visual")
            Sistema.CriarOpcao("Efeitos", "Efeitos visuais do painel")
        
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
        
            function Sistema.CriarPagina(Nome)
        
                local Pagina = Instance.new("Frame")
                Pagina.Name = Nome
                Pagina.Size = UDim2.new(1, 0, 1, 0)
                Pagina.BackgroundTransparency = 1
                Pagina.Visible = false
                Pagina.Parent = Conteudo
        
                Sistema.Paginas[Nome] = Pagina
        
                return Pagina
            end
        
            function Sistema.TrocarPagina(Nome)
        
                local Pagina = Sistema.Paginas[Nome]
        
                if not Pagina then
                    warn("Página não encontrada: " .. Nome)
                    return
                end
        
                for _, OutraPagina in pairs(Sistema.Paginas) do
                    OutraPagina.Visible = false
                end
        
                Pagina.Visible = true
                Sistema.PaginaAtual = Nome
            end
        
            Sistema.CriarPagina("Farm")
            Sistema.CriarPagina("Configuracoes")
        
            Sistema.TrocarPagina("Farm")
        
            return Sistema
        end
        
        return Navegacao

      end)(unpack(_vararg))
    end,
  }

  _modules['Animacoes/Botoes'] = _modules['Animacoes/Botoes.lua']
  _modules['Animacoes/Entrada'] = _modules['Animacoes/Entrada.lua']
  _modules['Animacoes/Saida'] = _modules['Animacoes/Saida.lua']
  _modules['Animacoes/Transicoes'] = _modules['Animacoes/Transicoes.lua']
  _modules['Config/Cores'] = _modules['Config/Cores.lua']
  _modules['Interface/Dropdown'] = _modules['Interface/Dropdown.lua']
  _modules['Interface/Minimizar'] = _modules['Interface/Minimizar.lua']
  _modules['Interface/Painel'] = _modules['Interface/Painel.lua']
  _modules['Interface/Sidebar'] = _modules['Interface/Sidebar.lua']
  _modules['Main'] = _modules['Main.lua']
  _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
  _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']

  return require('Main')
end)(require or function()
end, ...)