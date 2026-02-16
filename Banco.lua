local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

local scriptAtivo = false
local godModeAtivado = false

-- COFRES - Coordenadas para coletar
local cofres = {
    Vector3.new(-253.62, 14.00, -179.14),
    Vector3.new(1587.28, 122.00, 1679.60),
    Vector3.new(1574.83, 122.00, 1679.29),
    Vector3.new(1569.38, 122.00, 1675.40),
    Vector3.new(1569.66, 122.00, 1667.08),
    Vector3.new(1906.17, 170.73, 3463.13),
    Vector3.new(1910.97, 170.73, 3458.25),
    Vector3.new(-255.25, 14.00, -179.38),
    Vector3.new(-254.14, 14.00, -169.64),
    Vector3.new(-272.07, 14.00, -177.09),
    Vector3.new(-271.93, 14.00, -168.96),
    Vector3.new(870.30, 25.32, 200.04),
    Vector3.new(874.84, 25.32, 195.75)
}

-- ACAMPAMENTO - Coordenada de retorno
local acampamento = Vector3.new(-66.54, 75.44, 1287.72)

-- Criar GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutomacaoGUI"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false

-- Frame principal
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 180)
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -90)
mainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
mainFrame.Parent = screenGui

-- Adicionar arredondamento
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

-- Título
local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, 0, 0, 40)
titulo.Position = UDim2.new(0, 0, 0, 0)
titulo.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
titulo.BorderSizePixel = 0
titulo.Text = "Farm Automático"
titulo.TextColor3 = Color3.fromRGB(255, 255, 255)
titulo.TextSize = 20
titulo.Font = Enum.Font.GothamBold
titulo.Parent = mainFrame

local tituloCorner = Instance.new("UICorner")
tituloCorner.CornerRadius = UDim.new(0, 10)
tituloCorner.Parent = titulo

-- Status de God Mode
local statusGodMode = Instance.new("TextLabel")
statusGodMode.Size = UDim2.new(1, -20, 0, 25)
statusGodMode.Position = UDim2.new(0, 10, 0, 50)
statusGodMode.BackgroundTransparency = 1
statusGodMode.Text = "God Mod: Desativado"
statusGodMode.TextColor3 = Color3.fromRGB(255, 100, 100)
statusGodMode.TextSize = 14
statusGodMode.Font = Enum.Font.Gotham
statusGodMode.Parent = mainFrame

-- Status do progresso
local statusProgresso = Instance.new("TextLabel")
statusProgresso.Size = UDim2.new(1, -20, 0, 25)
statusProgresso.Position = UDim2.new(0, 10, 0, 80)
statusProgresso.BackgroundTransparency = 1
statusProgresso.Text = "Progresso: 0/" .. #cofres .. " cofres"
statusProgresso.TextColor3 = Color3.fromRGB(200, 200, 200)
statusProgresso.TextSize = 13
statusProgresso.Font = Enum.Font.Gotham
statusProgresso.Parent = mainFrame

-- Status da localização
local statusLocal = Instance.new("TextLabel")
statusLocal.Size = UDim2.new(1, -20, 0, 25)
statusLocal.Position = UDim2.new(0, 10, 0, 105)
statusLocal.BackgroundTransparency = 1
statusLocal.Text = "Local: Aguardando..."
statusLocal.TextColor3 = Color3.fromRGB(150, 150, 150)
statusLocal.TextSize = 12
statusLocal.Font = Enum.Font.Gotham
statusLocal.Parent = mainFrame

-- Botão Iniciar
local botaoIniciar = Instance.new("TextButton")
botaoIniciar.Size = UDim2.new(0, 120, 0, 35)
botaoIniciar.Position = UDim2.new(0, 15, 0, 135)
botaoIniciar.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
botaoIniciar.Text = "Iniciar"
botaoIniciar.TextColor3 = Color3.fromRGB(255, 255, 255)
botaoIniciar.TextSize = 16
botaoIniciar.Font = Enum.Font.GothamBold
botaoIniciar.Parent = mainFrame

local iniciarCorner = Instance.new("UICorner")
iniciarCorner.CornerRadius = UDim.new(0, 8)
iniciarCorner.Parent = botaoIniciar

-- Botão Parar
local botaoParar = Instance.new("TextButton")
botaoParar.Size = UDim2.new(0, 120, 0, 35)
botaoParar.Position = UDim2.new(0, 145, 0, 135)
botaoParar.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
botaoParar.Text = "Parar"
botaoParar.TextColor3 = Color3.fromRGB(255, 255, 255)
botaoParar.TextSize = 16
botaoParar.Font = Enum.Font.GothamBold
botaoParar.Parent = mainFrame

local pararCorner = Instance.new("UICorner")
pararCorner.CornerRadius = UDim.new(0, 8)
pararCorner.Parent = botaoParar

-- Função para ativar God Mode
local function ativarGodMode()
    if not godModeAtivado then
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
        
        -- Previne dano
        humanoid.HealthChanged:Connect(function(health)
            if godModeAtivado and health < humanoid.MaxHealth then
                humanoid.Health = humanoid.MaxHealth
            end
        end)
        
        godModeAtivado = true
        statusGodMode.Text = "God Mod: Ativado ✓"
        statusGodMode.TextColor3 = Color3.fromRGB(100, 255, 100)
        print("God Mod Executado")
        
        -- Criar notificação
        game.StarterGui:SetCore("SendNotification", {
            Title = "God Mode";
            Text = "God Mod Executado";
            Duration = 3;
        })
    end
end

-- Função para teleportar com delay para evitar bugs
local function teleportar(posicao, nomeLugar)
    if character and humanoidRootPart then
        -- Força o personagem a parar qualquer movimento
        humanoid.WalkSpeed = 0
        task.wait(0.1)
        
        -- Teleporta
        humanoidRootPart.CFrame = CFrame.new(posicao)
        humanoidRootPart.Anchored = true
        task.wait(0.2)
        humanoidRootPart.Anchored = false
        
        -- Restaura velocidade
        humanoid.WalkSpeed = 16
        
        print("✓ Teleportado para: " .. nomeLugar)
    end
end

-- Função para MANTER a tecla F PRESSIONADA por X segundos
local function manterFPressionada(segundos)
    local VirtualInputManager = game:GetService("VirtualInputManager")
    
    print("⌨️  Pressionando tecla F por " .. segundos .. " segundos...")
    
    local tempoInicio = tick()
    local tempoFim = tempoInicio + segundos
    
    -- PRESSIONA e MANTÉM a tecla F
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
    
    -- Aguarda o tempo especificado mantendo a tecla pressionada
    while tick() < tempoFim and scriptAtivo do
        -- Mantém a tecla pressionada continuamente
        task.wait(0.05)
    end
    
    -- SOLTA a tecla F
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
    
    print("✓ Tecla F solta!")
end

-- Função principal de execução
local function executarSequencia()
    scriptAtivo = true
    botaoIniciar.Text = "Executando..."
    botaoIniciar.BackgroundColor3 = Color3.fromRGB(150, 150, 0)
    
    print("========================================")
    print("🚀 INICIANDO FARM DE COFRES")
    print("Total de cofres: " .. #cofres)
    print("========================================")
    
    for indiceCofre = 1, #cofres do
        if not scriptAtivo then 
            print("⚠️  Script parado pelo usuário!")
            break 
        end
        
        local coordCofre = cofres[indiceCofre]
        
        print("\n📦 COFRE " .. indiceCofre .. "/" .. #cofres)
        print("────────────────────────────────────────")
        
        -- Atualiza status
        statusProgresso.Text = "Progresso: " .. (indiceCofre - 1) .. "/" .. #cofres .. " cofres"
        statusLocal.Text = "Local: Indo para Cofre #" .. indiceCofre
        
        -- Teleporta para o cofre
        teleportar(coordCofre, "Cofre #" .. indiceCofre)
        task.wait(1.5) -- Aguarda estabilizar após teleporte
        
        statusLocal.Text = "Local: Cofre #" .. indiceCofre .. " (Coletando...)"
        
        -- Pressiona F por 5 segundos
        manterFPressionada(5)
        
        -- Pausa de 2 segundos
        print("⏸️  Pausando por 2 segundos...")
        task.wait(1)
        
        -- Pressiona F por 10 segundos
        manterFPressionada(10)
        
        print("✓ Cofre #" .. indiceCofre .. " coletado!")
        
        -- Atualiza progresso
        statusProgresso.Text = "Progresso: " .. indiceCofre .. "/" .. #cofres .. " cofres"
        
        -- Teleporta de volta para o Acampamento
        print("🏕️  Voltando para o Acampamento...")
        statusLocal.Text = "Local: Voltando ao Acampamento..."
        
        teleportar(acampamento, "Acampamento")
        task.wait(1.5) -- Aguarda estabilizar no acampamento
        
        statusLocal.Text = "Local: Acampamento"
        
        print("✓ No Acampamento")
        print("────────────────────────────────────────")
    end
    
    -- Mensagem final
    if scriptAtivo then
        print("\n========================================")
        print("🎉 TODOS OS COFRES COLETADOS!")
        print("Total coletado: " .. #cofres .. " cofres")
        print("========================================\n")
        
        statusProgresso.Text = "Completo: " .. #cofres .. "/" .. #cofres .. " cofres ✓"
        statusProgresso.TextColor3 = Color3.fromRGB(100, 255, 100)
        statusLocal.Text = "Local: Farm Concluído!"
        
        game.StarterGui:SetCore("SendNotification", {
            Title = "Farm Completo!";
            Text = "Todos os " .. #cofres .. " cofres foram coletados!";
            Duration = 5;
        })
    end
    
    scriptAtivo = false
    botaoIniciar.Text = "Iniciar"
    botaoIniciar.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
end

-- Eventos dos botões
botaoIniciar.MouseButton1Click:Connect(function()
    if not scriptAtivo then
        -- Reseta o status visual
        statusProgresso.Text = "Progresso: 0/" .. #cofres .. " cofres"
        statusProgresso.TextColor3 = Color3.fromRGB(200, 200, 200)
        statusLocal.Text = "Local: Iniciando..."
        
        task.spawn(executarSequencia)
    end
end)

botaoParar.MouseButton1Click:Connect(function()
    if scriptAtivo then
        scriptAtivo = false
        botaoIniciar.Text = "Iniciar"
        botaoIniciar.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        statusLocal.Text = "Local: Farm Parado"
        
        print("\n⛔ SEQUÊNCIA PARADA PELO USUÁRIO!")
        
        game.StarterGui:SetCore("SendNotification", {
            Title = "Farm Parado";
            Text = "Automação interrompida";
            Duration = 3;
        })
    end
end)

-- Ativa God Mode ao carregar o script
ativarGodMode()

-- Torna a janela arrastável
local dragging
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

titulo.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

titulo.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

print("✓ Script de Farm carregado com sucesso!")
print("📦 Total de cofres configurados: " .. #cofres)
print("🏕️  Acampamento configurado")
