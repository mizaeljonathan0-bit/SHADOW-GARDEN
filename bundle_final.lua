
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

  _modules['Interface/AutoMaterial.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        -- AutoMaterial.lua
        -- Loop que escolhe um material no SeletorMateriais e chama a ação (Farmador)

        local AutoMaterial = {}

        -- =========================================================
        -- CONFIGURAÇÃO
        -- =========================================================
        local Config = {
            IntervaloAcao = 1.5,     -- segundos entre cada ciclo
            Rotacionar    = false,   -- false = prioridade | true = passa por todos

            -- Modo Prioridade: pega o primeiro desta lista que existir no seletor
            Prioridade = {
                "Raw Metal",
                "Hemp Rope",
                "Canvas Scrap",
                "Pine Tar",
                "Seashell",
            },

            -- Se nada da prioridade existir, pega o primeiro da lista alfabética
            FallbackPrimeiroDisponivel = true,
        }

        -- =========================================================
        -- ESTADO INTERNO
        -- =========================================================
        local Estado = {
            Ativo      = false,
            Sistema    = nil,   -- referência ao SeletorMateriais
            Acao       = nil,   -- função que o usuário fornece (Farmador.Farmar)
            Thread     = nil,
            IndiceRot  = 0,
            UltimoErro = nil,
        }

        -- =========================================================
        -- ESCOLHA DO MATERIAL
        -- =========================================================

        -- Modo prioridade
        local function EscolherPorPrioridade()
            local S = Estado.Sistema
            if not S then return nil end

            for _, Nome in ipairs(Config.Prioridade) do
                if S.Botoes[Nome] then
                    return Nome
                end
            end

            if Config.FallbackPrimeiroDisponivel then
                local Todos = S.Listar()
                return Todos[1]
            end

            return nil
        end

        -- Modo rotação
        local function EscolherPorRotacao()
            local S = Estado.Sistema
            if not S then return nil end

            local Todos = S.Listar()
            if #Todos == 0 then return nil end

            Estado.IndiceRot = (Estado.IndiceRot % #Todos) + 1
            return Todos[Estado.IndiceRot]
        end

        -- =========================================================
        -- LOOP PRINCIPAL
        -- =========================================================
        local function Loop()
            while Estado.Ativo do
                local Nome = Config.Rotacionar
                    and EscolherPorRotacao()
                    or  EscolherPorPrioridade()

                if Nome then
                    -- 1) Marca na UI (fecha lista, atualiza botão, chama Callback)
                    Estado.Sistema:Selecionar(Nome)

                    -- 2) Executa a ação (Farmador.Farmar)
                    if Estado.Acao then
                        local Ok, Erro = pcall(Estado.Acao, Nome)
                        if not Ok then
                            Estado.UltimoErro = tostring(Erro)
                            warn("[AutoMaterial] Erro na ação:", Erro)
                        end
                    end
                end

                task.wait(Config.IntervaloAcao)
            end
        end

        -- =========================================================
        -- API PÚBLICA
        -- =========================================================

        -- Chame UMA vez, depois de criar o Sistema (seletor)
        function AutoMaterial.Iniciar(SistemaSeletor, FuncaoAcao)
            assert(SistemaSeletor and SistemaSeletor.Selecionar,
                   "Sistema inválido — passe o retorno de SeletorMateriais.Criar()")
            Estado.Sistema = SistemaSeletor
            Estado.Acao    = FuncaoAcao
        end

        -- Ajusta config sem reiniciar
        function AutoMaterial.Configurar(NovaConfig)
            for K, V in pairs(NovaConfig) do
                Config[K] = V
            end
        end

        function AutoMaterial.Ativar()
            if Estado.Ativo then return end
            if not Estado.Sistema then
                warn("[AutoMaterial] Chame Iniciar() primeiro")
                return
            end
            Estado.Ativo  = true
            Estado.Thread = task.spawn(Loop)
            print("[AutoMaterial] ATIVADO (rotacao:", Config.Rotacionar, ")")
        end

        function AutoMaterial.Desativar()
            if not Estado.Ativo then return end
            Estado.Ativo = false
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

  _modules['Interface/Botoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)

        local Botoes = {}

        function Botoes.Criar(Lista, Cores, Categorias, Callback)

            local Sistema = {}

            Sistema.Botoes = {}
            Sistema.Selecionado = nil

            local CorNormal = Color3.fromRGB(23, 18, 31)
            local CorSelecionada = Color3.fromRGB(91, 33, 182)

            -- CRIAR BOTÕES

            for Ordem, Nome in ipairs(Categorias) do

                local Botao = Instance.new("TextButton")
                Botao.Name = Nome .. "Button"
                Botao.Size = UDim2.new(1, 0, 0, 36)
                Botao.BackgroundColor3 = CorNormal
                Botao.BorderSizePixel = 0
                Botao.Text = Nome
                Botao.TextColor3 = Cores.Lavanda
                Botao.TextSize = 12
                Botao.Font = Enum.Font.GothamMedium
                Botao.LayoutOrder = Ordem
                Botao.AutoButtonColor = false
                Botao.Parent = Lista

                -- CANTOS

                local Cantos = Instance.new("UICorner")
                Cantos.CornerRadius = UDim.new(0, 6)
                Cantos.Parent = Botao

                -- EFEITO DE HOVER

                Botao.MouseEnter:Connect(function()
                    if Sistema.Selecionado ~= Nome then
                        Botao.BackgroundColor3 = Color3.fromRGB(40, 28, 55)
                    end
                end)

                Botao.MouseLeave:Connect(function()
                    if Sistema.Selecionado ~= Nome then
                        Botao.BackgroundColor3 = CorNormal
                    end
                end)

                -- CLIQUE

                Botao.Activated:Connect(function()
                    Sistema.Selecionar(Nome)

                    if Callback then
                        Callback(Nome)
                    end
                end)

                Sistema.Botoes[Nome] = Botao
            end

            -- SELECIONAR CATEGORIA

            function Sistema.Selecionar(Nome)

                if not Sistema.Botoes[Nome] then
                    return
                end

                Sistema.Selecionado = Nome

                for NomeBotao, Botao in pairs(Sistema.Botoes) do

                    if NomeBotao == Nome then
                        Botao.BackgroundColor3 = CorSelecionada
                    else
                        Botao.BackgroundColor3 = CorNormal
                    end
                end
            end

            return Sistema
        end

        return Botoes

      end)(unpack(_vararg))
    end,
  }

  _modules['Interface/ControlesFarm.lua'] = {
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

  _modules['Interface/Farmador.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Players           = game:GetService("Players")
        local RunService        = game:GetService("RunService")
        local TweenService      = game:GetService("TweenService") -- NOVO: Voo Suave

        local MapaDrops = {
            ["Raw Metal"]    = "Marine Recruit",
            ["Hemp Rope"]    = "Marine Recruit",
            ["Canvas Scrap"] = "Marine Recruit",
            ["Pine Tar"]     = "Marine Recruit",
            ["Seashell"]     = "Marine Recruit",
        }

        local LocalPlayer = Players.LocalPlayer
        local Farmador = {}

        local Config = {
            VelocidadeVoo    = 80,
            DistanciaAtaque  = 10,
            AlturaVoo        = 5,
            TempoMaxFarm     = 45,
            IntervaloAtaque  = 0.3,
            RaioProcuraNPC   = 500,
        }

        local Voo = {
            Ativo   = false,
            HRP     = nil,
        }

        -- ===== VOO (SUAVE E ANTI-CHEAT) =====
        function Farmador.IniciarVoo()
            if Voo.Ativo then return end
            local char = LocalPlayer.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end

            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then humanoid.PlatformStand = true end -- Impede de cair

            Voo.Ativo = true
            Voo.HRP = hrp
        end

        function Farmador.PararVoo()
            Voo.Ativo = false
            Voo.HRP = nil
            local char = LocalPlayer.Character
            if char then
                local humanoid = char:FindFirstChildOfClass("Humanoid")
                if humanoid then humanoid.PlatformStand = false end
            end
        end

        function Farmador.VoarPara(Posicao)
            if not Voo.Ativo or not Voo.HRP then return end
            local Distancia = (Voo.HRP.Position - Posicao).Magnitude
            if Distancia < 2 then return end -- Se já está lá, não faz nada
            
            local Tempo = Distancia / Config.VelocidadeVoo
            local Tween = TweenService:Create(Voo.HRP, TweenInfo.new(Tempo, Enum.EasingStyle.Linear), {CFrame = CFrame.new(Posicao)})
            Tween:Play()
        end

        -- ===== ACHAR NPC =====
        function Farmador.AcharNPC(NomeMaterial)
            local Prefixo = MapaDrops.ObterNPC(NomeMaterial)
            if not Prefixo then return nil end

            local PastaEnemys = workspace:FindFirstChild("Playability") and workspace.Playability:FindFirstChild("Enemys")
            if not PastaEnemys then return nil end

            local char = LocalPlayer.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return nil end

            local MelhorNPC, MenorDist = nil, math.huge
            for _, obj in ipairs(PastaEnemys:GetChildren()) do
                if MapaDrops.CombinaNome(obj.Name, Prefixo) then
                    local humanoid = obj:FindFirstChildOfClass("Humanoid")
                    local hrpNPC   = obj:FindFirstChild("HumanoidRootPart")
                    if humanoid and hrpNPC and humanoid.Health > 0 then
                        local dist = (hrp.Position - hrpNPC.Position).Magnitude
                        if dist < MenorDist and dist <= Config.RaioProcuraNPC then
                            MenorDist = dist
                            MelhorNPC = obj
                        end
                    end
                end
            end
            return MelhorNPC
        end

        -- ===== ATAQUE =====
        local function Atacar()
            local char = LocalPlayer.Character
            if not char then return end
            local Tool = char:FindFirstChildWhichIsA("Tool")
            if Tool then
                pcall(function() Tool:Activate() end)
            end
        end

        -- ===== FARM COMPLETO =====
        function Farmador.Farmar(NomeMaterial)
            local NPC = Farmador.AcharNPC(NomeMaterial)
            if not NPC then
                print("[Farmador] Nenhum NPC encontrado para:", NomeMaterial)
                return
            end

            print("[Farmador] Indo atrás de:", NPC.Name)
            Farmador.IniciarVoo()

            local inicio = tick()
            local morreu = false

            while tick() - inicio < Config.TempoMaxFarm do
                if not NPC.Parent then morreu = true break end
                local humanoid = NPC:FindFirstChildOfClass("Humanoid")
                if not humanoid or humanoid.Health <= 0 then morreu = true break end

                local hrpNPC = NPC:FindFirstChild("HumanoidRootPart")
                if hrpNPC then
                    local char = LocalPlayer.Character
                    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local dist = (hrp.Position - hrpNPC.Position).Magnitude
                        if dist > Config.DistanciaAtaque then
                            Farmador.VoarPara(hrpNPC.Position + Vector3.new(0, Config.AlturaVoo, 0))
                        else
                            Atacar()
                            task.wait(Config.IntervaloAtaque)
                        end
                    end
                end
                task.wait(0.1)
            end

            Farmador.PararVoo()
            if morreu then
                print("[Farmador] NPC morto!")
            end
        end

        function Farmador.Parar()
            Farmador.PararVoo()
        end

        return Farmador

      end)(unpack(_vararg))
    end,
  }

  _modules['Interface/MapaDrops.lua'] = {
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
            Janela.BackgroundColor3 = Color3.fromRGB(9, 9, 13)
            Janela.BorderSizePixel = 0
            Janela.ClipsDescendants = true
            Janela.Parent = ScreenGui
        
            local Cantos = Instance.new("UICorner")
            Cantos.CornerRadius = UDim.new(0, 10)
            Cantos.Parent = Janela
        
            local Borda = Instance.new("UIStroke")
            Borda.Name = "BordaNeon"
            Borda.Color = Cores.RoxoNeon
            Borda.Thickness = 1.5
            Borda.Parent = Janela
        
            -- TAMANHO RESPONSIVO
        
            local Camera = workspace.CurrentCamera
        
            local function AtualizarTamanho()
        
                if not Camera then return end
        
                local Tela = Camera.ViewportSize
        
                local Largura
                local Altura
        
                if Tela.X < 800 then
                    Largura = Tela.X * 0.94
                    Altura = Tela.Y * 0.78
                else
                    Largura = math.min(Tela.X * 0.519, 900)
                    Altura = math.min(Tela.Y * 0.621, 600)
                end
        
                Janela.Size = UDim2.fromOffset(
                    math.floor(Largura),
                    math.floor(Altura)
                )
        
                Janela.Position = UDim2.fromScale(0.5, 0.5)
            end
        
            AtualizarTamanho()
        
            if Camera then
                Camera:GetPropertyChangedSignal("ViewportSize"):Connect(
                    AtualizarTamanho
                )
            end
        
            -- CABEÇALHO
        
            local Cabecalho = Instance.new("Frame")
            Cabecalho.Name = "Cabecalho"
            Cabecalho.Size = UDim2.new(1, -155, 0, 50)
            Cabecalho.Position = UDim2.new(0, 155, 0, 0)
            Cabecalho.BackgroundTransparency = 1
            Cabecalho.BorderSizePixel = 0
            Cabecalho.Parent = Janela
        
            local Titulo = Instance.new("TextLabel")
            Titulo.Name = "Titulo"
            Titulo.Size = UDim2.new(1, -20, 1, 0)
            Titulo.Position = UDim2.new(0, 10, 0, 0)
            Titulo.BackgroundTransparency = 1
            Titulo.Text = "THE EMINENCE"
            Titulo.TextColor3 = Cores.Lavanda
            Titulo.TextSize = 22
            Titulo.Font = Enum.Font.GothamBold
            Titulo.TextXAlignment = Enum.TextXAlignment.Center
            Titulo.Parent = Cabecalho
        
            -- LINHA DO CABEÇALHO
        
            local Linha = Instance.new("Frame")
            Linha.Name = "LinhaCabecalho"
            Linha.Size = UDim2.new(1, -10, 0, 1)
            Linha.Position = UDim2.new(0, 5, 1, -1)
            Linha.BackgroundColor3 = Cores.RoxoEscuro
            Linha.BackgroundTransparency = 0.25
            Linha.BorderSizePixel = 0
            Linha.Parent = Cabecalho
        
            -- AREA DE CONTEUDO
        
            local Conteudo = Instance.new("Frame")
            Conteudo.Name = "Conteudo"
            Conteudo.Size = UDim2.new(1, -175, 1, -55)
            Conteudo.Position = UDim2.new(0, 165, 0, 50)
            Conteudo.BackgroundTransparency = 1
            Conteudo.BorderSizePixel = 0
            Conteudo.ClipsDescendants = true
            Conteudo.Parent = Janela
        
            -- REFERENCIAS
        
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

  _modules['Interface/SeletorIlhas.lua'] = {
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
            Painel.Size = UDim2.fromOffset(260, 150)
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
            BotaoIlha.TextSize = 12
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
                    Painel.Size = UDim2.fromOffset(260, 150)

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
                    Painel.Size = UDim2.fromOffset(260, 260)
                    BotaoIlha.Text = "Escolher ilha     ▲"
                else
                    Painel.Size = UDim2.fromOffset(260, 150)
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

  _modules['Interface/SeletorMateriais.lua'] = {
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
            Painel.Size                   = UDim2.fromOffset(260, 100)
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
            Botao.TextSize          = 12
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
                Painel.Size    = UDim2.fromOffset(260, 100)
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
                    and UDim2.fromOffset(260, 215)
                    or  UDim2.fromOffset(260, 100)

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
            Barra.Size = UDim2.new(0, 155, 1, 0)
            Barra.Position = UDim2.new(0, 0, 0, 0)
            Barra.BackgroundColor3 = Color3.fromRGB(17, 16, 22)
            Barra.BorderSizePixel = 0
            Barra.ClipsDescendants = true
            Barra.Parent = Painel
        
            local Cantos = Instance.new("UICorner")
            Cantos.CornerRadius = UDim.new(0, 10)
            Cantos.Parent = Barra
        
            -- IMAGEM
        
            local Imagem = Instance.new("ImageLabel")
            Imagem.Name = "ImagemLogo"
            Imagem.Size = UDim2.fromOffset(75, 75)
            Imagem.Position = UDim2.new(0.5, -37.5, 0, 15)
            Imagem.BackgroundTransparency = 1
            Imagem.Image = "rbxassetid://16372539870"
            Imagem.ScaleType = Enum.ScaleType.Fit
            Imagem.Parent = Barra
        
            -- NOME
        
            local Nome = Instance.new("TextLabel")
            Nome.Name = "NomeLogo"
            Nome.Size = UDim2.new(1, -10, 0, 30)
            Nome.Position = UDim2.new(0, 5, 0, 95)
            Nome.BackgroundTransparency = 1
            Nome.Text = "SHADOW GARDEN"
            Nome.TextColor3 = Cores.Lavanda
            Nome.TextSize = 13
            Nome.Font = Enum.Font.GothamBold
            Nome.TextXAlignment = Enum.TextXAlignment.Center
            Nome.Parent = Barra
        
            -- LINHA DIVISORIA
        
            local Separador = Instance.new("Frame")
            Separador.Name = "Separador"
            Separador.Size = UDim2.new(0.8, 0, 0, 1)
            Separador.Position = UDim2.new(0.1, 0, 0, 135)
            Separador.BackgroundColor3 = Cores.RoxoEscuro
            Separador.BorderSizePixel = 0
            Separador.Parent = Barra
        
            -- AREA DAS CATEGORIAS
        
            local Lista = Instance.new("ScrollingFrame")
            Lista.Name = "ListaCategorias"
            Lista.Size = UDim2.new(1, -12, 1, -145)
            Lista.Position = UDim2.new(0, 6, 0, 140)
            Lista.BackgroundTransparency = 1
            Lista.BorderSizePixel = 0
            Lista.ScrollingDirection = Enum.ScrollingDirection.Y
            Lista.ScrollBarThickness = 3
            Lista.ScrollBarImageColor3 = Cores.RoxoNeon
            Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
            Lista.CanvasSize = UDim2.new(0, 0, 0, 0)
            Lista.Parent = Barra
        
            local Layout = Instance.new("UIListLayout")
            Layout.Name = "OrganizadorCategorias"
            Layout.Padding = UDim.new(0, 6)
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            Layout.Parent = Lista
        
            -- REFERENCIAS
        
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
        -- Arquivo principal
        
        local Players = game:GetService("Players")
        
        local Player = Players.LocalPlayer
        if not Player then
            error("THE EMINENCE precisa ser iniciado por um LocalScript.")
        end
        
        local PlayerGui = Player:WaitForChild("PlayerGui")
        
        -- CONFIGURAÇÕES
        local Cores = require("Config/Cores")
        
        -- INTERFACE
        local Painel = require("Interface/Painel")
        local Sidebar = require("Interface/Sidebar")
        local CriadorBotoes = require("Interface/Botoes")
        local Minimizar = require("Interface/Minimizar")
        local Farmador     = require("Interface/Farmador")
        local AutoMaterial = require("Interface/AutoMaterial")
        
        -- COMPONENTES
        local SeletorMateriais = require("Interface/SeletorMateriais")
        local ControlesFarm = require("Interface/ControlesFarm")
        local SeletorIlhas = require("Interface/SeletorIlhas")
        
        -- ⭐ NOVOS MÓDULOS DE AUTO MATERIAL
        local Farmador     = require("Interface/Farmador")
        local AutoMaterial = require("Interface/AutoMaterial")
        
        -- SISTEMAS
        local Navegacao = require("Sistemas/Navegacao")
        local Configuracoes = require("Sistemas/Configuracoes")
        
        -- ANIMAÇÕES
        local Entrada = require("Animacoes/Entrada")
        local Transicoes = require("Animacoes/Transicoes")
        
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
        
        -- ⭐ BOTÃO DE LIGAR/DESLIGAR NA TELA (Para Celular)
        local BotaoAuto = Instance.new("TextButton")
        BotaoAuto.Name = "BotaoLigarAuto"
        BotaoAuto.Size = UDim2.fromOffset(200, 40)
        BotaoAuto.Position = UDim2.new(0, 10, 0, 220) -- Fica logo abaixo do seletor
        BotaoAuto.BackgroundColor3 = Cores.RoxoNeon
        BotaoAuto.TextColor3 = Color3.new(1, 1, 1)
        BotaoAuto.TextSize = 14
        BotaoAuto.Font = Enum.Font.GothamBold
        BotaoAuto.Text = "LIGAR AUTO FARM"
        BotaoAuto.Parent = Paginas.Farm
        
        -- Função que muda a cor e o texto quando clica
        BotaoAuto.Activated:Connect(function()
            AutoMaterial.Alternar()
            
            if AutoMaterial.EstaAtivo() then
                BotaoAuto.Text = "DESLIGAR AUTO FARM"
                BotaoAuto.BackgroundColor3 = Color3.fromRGB(200, 50, 50) -- Vermelho
            else
                BotaoAuto.Text = "LIGAR AUTO FARM"
                BotaoAuto.BackgroundColor3 = Cores.RoxoNeon -- Roxo normal
                Farmador.Parar() -- Garante que para de voar se desligar
            end
        end)
        
        -- ANIMAÇÃO INICIAL
        Entrada.Executar(Janela)
        
        print("THE EMINENCE carregado com sucesso!")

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
        
            -- CATEGORIAS DO PAINEL
        
            Sistema.Categorias = {
                "Inicio",
                "Farm",
                "Combate",
                "Teleporte",
                "Inventario",
                "Missoes",
                "Configuracoes"
            }
        
            -- CRIAR PAGINA
        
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
        
            -- TROCAR PAGINA
        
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
        
            -- CRIAR TODAS AS PAGINAS
        
            for _, Nome in ipairs(Sistema.Categorias) do
                Sistema.CriarPagina(Nome)
            end
        
            -- PAGINA INICIAL
        
            Sistema.TrocarPagina("Inicio")
        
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
  _modules['Interface/AutoMaterial'] = _modules['Interface/AutoMaterial.lua']
  _modules['Interface/Botoes'] = _modules['Interface/Botoes.lua']
  _modules['Interface/ControlesFarm'] = _modules['Interface/ControlesFarm.lua']
  _modules['Interface/Dropdown'] = _modules['Interface/Dropdown.lua']
  _modules['Interface/Farmador'] = _modules['Interface/Farmador.lua']
  _modules['Interface/MapaDrops'] = _modules['Interface/MapaDrops.lua']
  _modules['Interface/Minimizar'] = _modules['Interface/Minimizar.lua']
  _modules['Interface/Painel'] = _modules['Interface/Painel.lua']
  _modules['Interface/SeletorIlhas'] = _modules['Interface/SeletorIlhas.lua']
  _modules['Interface/SeletorMateriais'] = _modules['Interface/SeletorMateriais.lua']
  _modules['Interface/Sidebar'] = _modules['Interface/Sidebar.lua']
  _modules['Main'] = _modules['Main.lua']
  _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
  _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']

  return require('Main')
end)(require or function()
end, ...)