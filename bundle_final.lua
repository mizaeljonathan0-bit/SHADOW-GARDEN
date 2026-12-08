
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

  _modules['Interface/Dropdown.lua'] = {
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

  _modules['Interface/Minimizar.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Minimizar = {}
        
        function Minimizar.Criar(ScreenGui, Janela, Cores)
        
            local Sistema = {}
        
            local UserInputService = game:GetService("UserInputService")
        
            -- BOTÃO DE MINIMIZAR
        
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
        
            local BotaoCantos = Instance.new("UICorner")
            BotaoCantos.CornerRadius = UDim.new(1, 0)
            BotaoCantos.Parent = Botao
        
            -- BOLINHA FLUTUANTE
        
            local Bolinha = Instance.new("ImageButton")
            Bolinha.Name = "BotaoFlutuante"
            Bolinha.Size = UDim2.fromOffset(58, 58)
            Bolinha.Position = UDim2.new(0.5, -29, 0.5, -29)
            Bolinha.BackgroundColor3 = Cores.FundoPrincipal
            Bolinha.BorderSizePixel = 0
            Bolinha.Image = "rbxassetid://16372539870"
            Bolinha.Visible = false
            Bolinha.AutoButtonColor = false
            Bolinha.Parent = ScreenGui
        
            local BolinhaCantos = Instance.new("UICorner")
            BolinhaCantos.CornerRadius = UDim.new(1, 0)
            BolinhaCantos.Parent = Bolinha
        
            local Borda = Instance.new("UIStroke")
            Borda.Color = Cores.RoxoNeon
            Borda.Thickness = 2
            Borda.Parent = Bolinha
        
            -- LOGO TEMPORÁRIA
        
            local Logo = Instance.new("TextLabel")
            Logo.Name = "LogoTemporaria"
            Logo.Size = UDim2.new(1, 0, 1, 0)
            Logo.BackgroundTransparency = 1
            Logo.Text = "TE"
            Logo.TextColor3 = Cores.Lavanda
            Logo.TextSize = 19
            Logo.Font = Enum.Font.GothamBold
            Logo.Parent = Bolinha
        
            -- MINIMIZAR
        
            Botao.MouseButton1Click:Connect(function()
                Janela.Visible = false
                Bolinha.Visible = true
            end)
        
            -- SISTEMA DE ARRASTAR
        
            local Arrastando = false
            local FoiArrastada = false
        
            local EntradaAtiva = nil
            local PosicaoInicial = nil
            local MovimentoInicial = nil
        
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
        
                if not Arrastando or not MovimentoInicial then
                    return
                end
        
                local MovimentoValido =
                    Input.UserInputType == Enum.UserInputType.MouseMovement
                    or Input == EntradaAtiva
        
                if MovimentoValido then
        
                    local Delta = Input.Position - MovimentoInicial
        
                    if Delta.Magnitude > 5 then
                        FoiArrastada = true
                    end
        
                    local Camera = workspace.CurrentCamera
                    if not Camera then return end
        
                    local Tela = Camera.ViewportSize
                    local Tamanho = Bolinha.AbsoluteSize
        
                    local X = math.clamp(
                        PosicaoInicial.X + Delta.X,
                        0,
                        Tela.X - Tamanho.X
                    )
        
                    local Y = math.clamp(
                        PosicaoInicial.Y + Delta.Y,
                        0,
                        Tela.Y - Tamanho.Y
                    )
        
                    Bolinha.Position = UDim2.fromOffset(X, Y)
                end
            end)
        
            -- ABRIR OU FINALIZAR ARRASTO
        
            UserInputService.InputEnded:Connect(function(Input)
        
                if not Arrastando or Input ~= EntradaAtiva then
                    return
                end
        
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
            ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            ScreenGui.Parent = PlayerGui
        
            -- JANELA PRINCIPAL
            local Janela = Instance.new("Frame")
            Janela.Name = "JanelaPrincipal"
            Janela.AnchorPoint = Vector2.new(0.5, 0.5)
            Janela.BackgroundColor3 = Color3.fromRGB(9, 9, 11)
            Janela.BorderSizePixel = 0
            Janela.ClipsDescendants = true
            Janela.Parent = ScreenGui
        
            -- CANTOS
            local Cantos = Instance.new("UICorner")
            Cantos.CornerRadius = UDim.new(0, 12)
            Cantos.Parent = Janela
        
            -- BORDA NEON
            local Borda = Instance.new("UIStroke")
            Borda.Color = Cores.RoxoNeon
            Borda.Thickness = 1.5
            Borda.Transparency = 0.12
            Borda.Parent = Janela
        
            -- CABEÇALHO
            local Cabecalho = Instance.new("Frame")
            Cabecalho.Name = "Cabecalho"
            Cabecalho.Size = UDim2.new(1, -190, 0, 65)
            Cabecalho.Position = UDim2.new(0, 190, 0, 0)
            Cabecalho.BackgroundColor3 = Color3.fromRGB(9, 9, 11)
            Cabecalho.BorderSizePixel = 0
            Cabecalho.Parent = Janela
        
            -- TÍTULO
            local Titulo = Instance.new("TextLabel")
            Titulo.Name = "Titulo"
            Titulo.Size = UDim2.new(1, -80, 1, 0)
            Titulo.Position = UDim2.new(0, 15, 0, 0)
            Titulo.BackgroundTransparency = 1
            Titulo.Text = "THE EMINENCE"
            Titulo.TextColor3 = Cores.Lavanda
            Titulo.TextSize = 22
            Titulo.Font = Enum.Font.GothamBold
            Titulo.TextXAlignment = Enum.TextXAlignment.Center
            Titulo.Parent = Cabecalho
        
            -- LINHA DIVISÓRIA
            local Linha = Instance.new("Frame")
            Linha.Name = "LinhaTitulo"
            Linha.Size = UDim2.new(1, -15, 0, 1)
            Linha.Position = UDim2.new(0, 10, 1, -1)
            Linha.BackgroundColor3 = Cores.RoxoEscuro
            Linha.BackgroundTransparency = 0.2
            Linha.BorderSizePixel = 0
            Linha.Parent = Cabecalho
        
            -- ÁREA DE CONTEÚDO
            local Conteudo = Instance.new("Frame")
            Conteudo.Name = "Conteudo"
            Conteudo.Size = UDim2.new(1, -200, 1, -75)
            Conteudo.Position = UDim2.new(0, 190, 0, 70)
            Conteudo.BackgroundColor3 = Color3.fromRGB(9, 9, 11)
            Conteudo.BackgroundTransparency = 0
            Conteudo.BorderSizePixel = 0
            Conteudo.ClipsDescendants = true
            Conteudo.Parent = Janela
        
            -- ADAPTAÇÃO AUTOMÁTICA
            local Camera = workspace.CurrentCamera
        
            local function AtualizarTamanho()
        
                if not Camera then
                    return
                end
        
                local Tela = Camera.ViewportSize
        
                local Largura = math.floor(
                    math.min(Tela.X * 0.94, 900)
                )
        
                local Altura = math.floor(
                    math.min(Tela.Y * 0.78, 600)
                )
        
                Largura = math.max(300, Largura)
                Altura = math.max(260, Altura)
        
                Janela.Size = UDim2.fromOffset(Largura, Altura)
                Janela.Position = UDim2.fromScale(0.5, 0.5)
            end
        
            AtualizarTamanho()
        
            Camera:GetPropertyChangedSignal("ViewportSize"):Connect(
                AtualizarTamanho
            )
        
            -- REFERÊNCIAS DOS ELEMENTOS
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

  _modules['Interface/Sidebar.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        
        local Sidebar = {}
        
        function Sidebar.Criar(Painel, Cores)
        
            -- BARRA LATERAL
            local Barra = Instance.new("Frame")
            Barra.Name = "Sidebar"
            Barra.Size = UDim2.new(0, 175, 1, -10)
            Barra.Position = UDim2.new(0, 5, 0, 5)
            Barra.BackgroundColor3 = Color3.fromRGB(13, 11, 18)
            Barra.BorderSizePixel = 0
            Barra.Parent = Painel
        
            local Cantos = Instance.new("UICorner")
            Cantos.CornerRadius = UDim.new(0, 9)
            Cantos.Parent = Barra
        
            -- IMAGEM DO TOPO
            local Imagem = Instance.new("ImageLabel")
            Imagem.Name = "ImagemLogo"
            Imagem.Size = UDim2.fromOffset(88, 88)
            Imagem.Position = UDim2.new(0.5, -44, 0, 20)
            Imagem.BackgroundColor3 = Cores.FundoPainel
            Imagem.BackgroundTransparency = 0
            Imagem.Image = "rbxassetid://16372539870"
            Imagem.ScaleType = Enum.ScaleType.Crop
            Imagem.Parent = Barra
        
            local ImagemCantos = Instance.new("UICorner")
            ImagemCantos.CornerRadius = UDim.new(0, 9)
            ImagemCantos.Parent = Imagem
        
            -- NOME ABAIXO DA IMAGEM
            local Nome = Instance.new("TextLabel")
            Nome.Name = "NomeLogo"
            Nome.Size = UDim2.new(1, -12, 0, 28)
            Nome.Position = UDim2.new(0, 6, 0, 115)
            Nome.BackgroundTransparency = 1
            Nome.Text = "THE EMINENCE"
            Nome.TextColor3 = Cores.Lavanda
            Nome.TextSize = 12
            Nome.Font = Enum.Font.GothamBold
            Nome.TextXAlignment = Enum.TextXAlignment.Center
            Nome.Parent = Barra
        
            -- LINHA DIVISÓRIA
            local Separador = Instance.new("Frame")
            Separador.Name = "Separador"
            Separador.Size = UDim2.new(1, -24, 0, 1)
            Separador.Position = UDim2.new(0, 12, 0, 153)
            Separador.BackgroundColor3 = Cores.RoxoEscuro
            Separador.BackgroundTransparency = 0.1
            Separador.BorderSizePixel = 0
            Separador.Parent = Barra
        
            -- LISTA DE CATEGORIAS
            local Lista = Instance.new("ScrollingFrame")
            Lista.Name = "ListaCategorias"
            Lista.Size = UDim2.new(1, -16, 1, -170)
            Lista.Position = UDim2.new(0, 8, 0, 165)
            Lista.BackgroundTransparency = 1
            Lista.BorderSizePixel = 0
            Lista.ScrollBarThickness = 2
            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
            Lista.Parent = Barra
        
            local Layout = Instance.new("UIListLayout")
            Layout.Padding = UDim.new(0, 8)
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            Layout.Parent = Lista
        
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
        
            local Opcoes = {
                {
                    Nome = "Idioma",
                    Descricao = "Idioma da interface",
                    Simbolo = "A"
                },
                {
                    Nome = "Tema",
                    Descricao = "Personalização visual",
                    Simbolo = "✦"
                },
                {
                    Nome = "Efeitos",
                    Descricao = "Efeitos visuais do painel",
                    Simbolo = "✧"
                }
            }
        
            function Sistema.CriarOpcao(Nome, Descricao, Simbolo, Ordem)
        
                local Opcao = Instance.new("Frame")
                Opcao.Name = Nome
                Opcao.Size = UDim2.new(1, -5, 0, 65)
                Opcao.BackgroundColor3 = Cores.FundoSecundario
                Opcao.BorderSizePixel = 0
                Opcao.LayoutOrder = Ordem or 1
                Opcao.Parent = Lista
        
                local Cantos = Instance.new("UICorner")
                Cantos.CornerRadius = UDim.new(0, 9)
                Cantos.Parent = Opcao
        
                local Borda = Instance.new("UIStroke")
                Borda.Color = Cores.RoxoEscuro
                Borda.Thickness = 1
                Borda.Transparency = 0.55
                Borda.Parent = Opcao
        
                local Icone = Instance.new("TextLabel")
                Icone.Name = "Icone"
                Icone.Size = UDim2.fromOffset(36, 36)
                Icone.Position = UDim2.new(0, 12, 0.5, -18)
                Icone.BackgroundColor3 = Cores.FundoPainel
                Icone.Text = Simbolo or "✦"
                Icone.TextColor3 = Cores.RoxoNeon
                Icone.TextSize = 19
                Icone.Font = Enum.Font.GothamBold
                Icone.Parent = Opcao
        
                local IconeCantos = Instance.new("UICorner")
                IconeCantos.CornerRadius = UDim.new(0, 8)
                IconeCantos.Parent = Icone
        
                local Texto = Instance.new("TextLabel")
                Texto.Name = "NomeOpcao"
                Texto.Size = UDim2.new(1, -85, 0, 25)
                Texto.Position = UDim2.new(0, 60, 0, 9)
                Texto.BackgroundTransparency = 1
                Texto.Text = Nome
                Texto.TextColor3 = Cores.TextoPrincipal
                Texto.TextSize = 14
                Texto.Font = Enum.Font.GothamBold
                Texto.TextXAlignment = Enum.TextXAlignment.Left
                Texto.Parent = Opcao
        
                local Subtexto = Instance.new("TextLabel")
                Subtexto.Name = "Descricao"
                Subtexto.Size = UDim2.new(1, -85, 0, 20)
                Subtexto.Position = UDim2.new(0, 60, 0, 34)
                Subtexto.BackgroundTransparency = 1
                Subtexto.Text = Descricao
                Subtexto.TextColor3 = Cores.TextoSecundario
                Subtexto.TextSize = 11
                Subtexto.Font = Enum.Font.Gotham
                Subtexto.TextXAlignment = Enum.TextXAlignment.Left
                Subtexto.Parent = Opcao
        
                local Destaque = Instance.new("TextLabel")
                Destaque.Name = "Indicador"
                Destaque.Size = UDim2.fromOffset(20, 30)
                Destaque.Position = UDim2.new(1, -28, 0.5, -15)
                Destaque.BackgroundTransparency = 1
                Destaque.Text = "›"
                Destaque.TextColor3 = Cores.RoxoNeon
                Destaque.TextSize = 25
                Destaque.Font = Enum.Font.GothamBold
                Destaque.Parent = Opcao
        
                Opcao.MouseEnter:Connect(function()
                    Borda.Transparency = 0.15
                    Opcao.BackgroundColor3 = Cores.FundoPainel
                end)
        
                Opcao.MouseLeave:Connect(function()
                    Borda.Transparency = 0.55
                    Opcao.BackgroundColor3 = Cores.FundoSecundario
                end)
        
                return Opcao
            end
        
            for Ordem, Dados in ipairs(Opcoes) do
                Sistema.CriarOpcao(
                    Dados.Nome,
                    Dados.Descricao,
                    Dados.Simbolo,
                    Ordem
                )
            end
        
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