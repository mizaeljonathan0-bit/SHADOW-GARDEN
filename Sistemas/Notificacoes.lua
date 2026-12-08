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
