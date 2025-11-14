-- YOUR BIZARRE ADVENTURE - SCRIPT BÁSICO DE UTILIDADES
-- Execute este script em um executor (Synapse, KRNL, etc)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- CONFIGURAÇÕES
local Config = {
    WalkSpeed = 16, -- Velocidade padrão
    JumpPower = 50, -- Pulo padrão
    
    -- Features
    InfiniteStamina = false,
    AutoSprint = false,
    NoClip = false,
    FullBright = false,
    
    -- Visual
    ESPEnabled = false,
    ShowNPCs = true,
    ShowPlayers = false,
    ESPColor = Color3.fromRGB(0, 255, 0),
}

-- CRIAR GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "YBA_Utilities"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Proteção contra detecção
pcall(function()
    ScreenGui.Parent = game:GetService("CoreGui")
end)
if not ScreenGui.Parent then
    ScreenGui.Parent = player.PlayerGui
end

-- Frame Principal
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 400, 0, 500)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 10)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🎮 YBA Utilities"
Title.TextColor3 = Color3.fromRGB(0, 200, 255)
Title.TextSize = 22
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- Botão Fechar
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 40, 0, 40)
CloseButton.Position = UDim2.new(1, -45, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseButton.Text = "✕"
CloseButton.TextColor3 = Color3.new(1, 1, 1)
CloseButton.TextSize = 20
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseButton

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Scroll Frame para conteúdo
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -20, 1, -70)
ScrollFrame.Position = UDim2.new(0, 10, 0, 60)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 6
ScrollFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollFrame

-- FUNÇÃO PARA CRIAR SEÇÃO
local function createSection(name)
    local Section = Instance.new("Frame")
    Section.Size = UDim2.new(1, -10, 0, 30)
    Section.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    Section.BorderSizePixel = 0
    Section.Parent = ScrollFrame
    
    local SectionCorner = Instance.new("UICorner")
    SectionCorner.CornerRadius = UDim.new(0, 6)
    SectionCorner.Parent = Section
    
    local SectionLabel = Instance.new("TextLabel")
    SectionLabel.Size = UDim2.new(1, -10, 1, 0)
    SectionLabel.Position = UDim2.new(0, 10, 0, 0)
    SectionLabel.BackgroundTransparency = 1
    SectionLabel.Text = "━━━ " .. name .. " ━━━"
    SectionLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    SectionLabel.TextSize = 16
    SectionLabel.Font = Enum.Font.GothamBold
    SectionLabel.TextXAlignment = Enum.TextXAlignment.Center
    SectionLabel.Parent = Section
    
    return Section
end

-- FUNÇÃO PARA CRIAR TOGGLE
local function createToggle(name, callback)
    local Toggle = Instance.new("Frame")
    Toggle.Size = UDim2.new(1, -10, 0, 40)
    Toggle.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Toggle.BorderSizePixel = 0
    Toggle.Parent = ScrollFrame
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 8)
    ToggleCorner.Parent = Toggle
    
    local ToggleLabel = Instance.new("TextLabel")
    ToggleLabel.Size = UDim2.new(1, -80, 1, 0)
    ToggleLabel.Position = UDim2.new(0, 10, 0, 0)
    ToggleLabel.BackgroundTransparency = 1
    ToggleLabel.Text = name
    ToggleLabel.TextColor3 = Color3.new(1, 1, 1)
    ToggleLabel.TextSize = 15
    ToggleLabel.Font = Enum.Font.Gotham
    ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    ToggleLabel.Parent = Toggle
    
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Size = UDim2.new(0, 60, 0, 30)
    ToggleButton.Position = UDim2.new(1, -70, 0.5, -15)
    ToggleButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    ToggleButton.Text = "OFF"
    ToggleButton.TextColor3 = Color3.new(1, 1, 1)
    ToggleButton.TextSize = 14
    ToggleButton.Font = Enum.Font.GothamBold
    ToggleButton.Parent = Toggle
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 6)
    ButtonCorner.Parent = ToggleButton
    
    local enabled = false
    
    ToggleButton.MouseButton1Click:Connect(function()
        enabled = not enabled
        
        if enabled then
            ToggleButton.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
            ToggleButton.Text = "ON"
        else
            ToggleButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
            ToggleButton.Text = "OFF"
        end
        
        callback(enabled)
    end)
    
    return Toggle
end

-- FUNÇÃO PARA CRIAR SLIDER
local function createSlider(name, min, max, default, callback)
    local Slider = Instance.new("Frame")
    Slider.Size = UDim2.new(1, -10, 0, 60)
    Slider.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Slider.BorderSizePixel = 0
    Slider.Parent = ScrollFrame
    
    local SliderCorner = Instance.new("UICorner")
    SliderCorner.CornerRadius = UDim.new(0, 8)
    SliderCorner.Parent = Slider
    
    local SliderLabel = Instance.new("TextLabel")
    SliderLabel.Size = UDim2.new(1, -20, 0, 25)
    SliderLabel.Position = UDim2.new(0, 10, 0, 5)
    SliderLabel.BackgroundTransparency = 1
    SliderLabel.Text = name .. ": " .. default
    SliderLabel.TextColor3 = Color3.new(1, 1, 1)
    SliderLabel.TextSize = 15
    SliderLabel.Font = Enum.Font.Gotham
    SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
    SliderLabel.Parent = Slider
    
    local SliderBar = Instance.new("Frame")
    SliderBar.Size = UDim2.new(1, -40, 0, 8)
    SliderBar.Position = UDim2.new(0, 20, 0, 35)
    SliderBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    SliderBar.BorderSizePixel = 0
    SliderBar.Parent = Slider
    
    local BarCorner = Instance.new("UICorner")
    BarCorner.CornerRadius = UDim.new(1, 0)
    BarCorner.Parent = SliderBar
    
    local SliderFill = Instance.new("Frame")
    SliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    SliderFill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    SliderFill.BorderSizePixel = 0
    SliderFill.Parent = SliderBar
    
    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(1, 0)
    FillCorner.Parent = SliderFill
    
    local SliderButton = Instance.new("TextButton")
    SliderButton.Size = UDim2.new(0, 20, 0, 20)
    SliderButton.Position = UDim2.new((default - min) / (max - min), -10, 0.5, -10)
    SliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SliderButton.Text = ""
    SliderButton.Parent = SliderBar
    
    local KnobCorner = Instance.new("UICorner")
    KnobCorner.CornerRadius = UDim.new(1, 0)
    KnobCorner.Parent = SliderButton
    
    local dragging = false
    
    SliderButton.MouseButton1Down:Connect(function()
        dragging = true
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    RunService.RenderStepped:Connect(function()
        if dragging then
            local mouse = UserInputService:GetMouseLocation()
            local barPos = SliderBar.AbsolutePosition.X
            local barSize = SliderBar.AbsoluteSize.X
            local relativePos = math.clamp(mouse.X - barPos, 0, barSize)
            local percentage = relativePos / barSize
            
            local value = math.floor(min + (max - min) * percentage)
            
            SliderFill.Size = UDim2.new(percentage, 0, 1, 0)
            SliderButton.Position = UDim2.new(percentage, -10, 0.5, -10)
            SliderLabel.Text = name .. ": " .. value
            
            callback(value)
        end
    end)
    
    return Slider
end

-- FUNÇÃO PARA CRIAR BOTÃO
local function createButton(name, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 40)
    Button.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    Button.BorderSizePixel = 0
    Button.Text = name
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextSize = 16
    Button.Font = Enum.Font.GothamBold
    Button.Parent = ScrollFrame
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 8)
    ButtonCorner.Parent = Button
    
    Button.MouseButton1Click:Connect(callback)
    
    Button.MouseEnter:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(0, 180, 255)
    end)
    
    Button.MouseLeave:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    end)
    
    return Button
end

-- ==================== SEÇÕES ====================

-- MOVIMENTO
createSection("⚡ Movimento")

createSlider("Velocidade", 16, 50, 16, function(value)
    Config.WalkSpeed = value
end)

createSlider("Pulo", 50, 80, 50, function(value)
    Config.JumpPower = value
end)

createToggle("Auto Sprint", function(enabled)
    Config.AutoSprint = enabled
end)

createToggle("NoClip (CTRL)", function(enabled)
    Config.NoClip = enabled
end)

-- VISUAL
createSection("👁️ Visual")

createToggle("Full Bright", function(enabled)
    Config.FullBright = enabled
    local lighting = game:GetService("Lighting")
    
    if enabled then
        lighting.Brightness = 2
        lighting.ClockTime = 14
        lighting.FogEnd = 100000
        lighting.GlobalShadows = false
        lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    else
        lighting.Brightness = 1
        lighting.ClockTime = 12
        lighting.FogEnd = 10000
        lighting.GlobalShadows = true
        lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
    end
end)

createToggle("ESP NPCs", function(enabled)
    Config.ESPEnabled = enabled
    Config.ShowNPCs = enabled
end)

-- UTILIDADES
createSection("🔧 Utilidades")

createButton("🔄 Reset Character", function()
    if character and character:FindFirstChild("Humanoid") then
        character.Humanoid.Health = 0
    end
end)

createButton("🗑️ Remover Fog", function()
    local lighting = game:GetService("Lighting")
    lighting.FogEnd = 100000
end)

createButton("💾 Copiar Posição", function()
    if rootPart then
        local pos = rootPart.Position
        setclipboard(tostring(pos))
        print("Posição copiada: " .. tostring(pos))
    end
end)

-- INFO
createSection("ℹ️ Informações")

local InfoLabel = Instance.new("TextLabel")
InfoLabel.Size = UDim2.new(1, -10, 0, 80)
InfoLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
InfoLabel.BorderSizePixel = 0
InfoLabel.Text = [[Script Básico YBA
Versão: 1.0
Criado com respeito aos jogadores

⚠️ Use com responsabilidade]]
InfoLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
InfoLabel.TextSize = 13
InfoLabel.Font = Enum.Font.Gotham
InfoLabel.TextWrapped = true
InfoLabel.Parent = ScrollFrame

local InfoCorner = Instance.new("UICorner")
InfoCorner.CornerRadius = UDim.new(0, 8)
InfoCorner.Parent = InfoLabel

-- ==================== FUNCIONALIDADES ====================

-- Sistema Anti-Detecção para Velocidade/Pulo
local oldWalkSpeed = 16
local oldJumpPower = 50

-- Aplicar velocidade de forma suave e gradual
local function safeSetSpeed(target)
    if not character or not character:FindFirstChild("Humanoid") then return end
    
    local hum = character.Humanoid
    local current = hum.WalkSpeed
    
    -- Se a diferença for muito grande, aplicar gradualmente
    if math.abs(target - current) > 5 then
        local step = (target - current) / 10
        spawn(function()
            for i = 1, 10 do
                if character and character:FindFirstChild("Humanoid") then
                    character.Humanoid.WalkSpeed = current + (step * i)
                    wait(0.05)
                end
            end
        end)
    else
        hum.WalkSpeed = target
    end
end

local function safeSetJump(target)
    if not character or not character:FindFirstChild("Humanoid") then return end
    
    local hum = character.Humanoid
    local current = hum.JumpPower
    
    -- Se a diferença for muito grande, aplicar gradualmente
    if math.abs(target - current) > 10 then
        local step = (target - current) / 8
        spawn(function()
            for i = 1, 8 do
                if character and character:FindFirstChild("Humanoid") then
                    character.Humanoid.JumpPower = current + (step * i)
                    wait(0.05)
                end
            end
        end)
    else
        hum.JumpPower = target
    end
end

-- Monitorar e aplicar valores constantemente (bypassando reset do jogo)
local lastSpeedUpdate = 0
local lastJumpUpdate = 0

RunService.Heartbeat:Connect(function()
    local now = tick()
    
    if character and character:FindFirstChild("Humanoid") then
        local hum = character.Humanoid
        
        -- Atualizar velocidade a cada 0.1 segundos
        if now - lastSpeedUpdate > 0.1 then
            lastSpeedUpdate = now
            
            -- Se o jogo resetou a velocidade, reaplicar suavemente
            if math.abs(hum.WalkSpeed - Config.WalkSpeed) > 2 then
                safeSetSpeed(Config.WalkSpeed)
            end
        end
        
        -- Atualizar pulo a cada 0.1 segundos
        if now - lastJumpUpdate > 0.1 then
            lastJumpUpdate = now
            
            -- Se o jogo resetou o pulo, reaplicar suavemente
            if math.abs(hum.JumpPower - Config.JumpPower) > 5 then
                safeSetJump(Config.JumpPower)
            end
        end
    end
end)

-- Auto Sprint (não mexe em velocidade, só mantém correndo)
RunService.RenderStepped:Connect(function()
    if Config.AutoSprint and character and character:FindFirstChild("Humanoid") then
        -- Apenas mantém o estado, não força velocidade aqui
        if character.Humanoid.WalkSpeed < Config.WalkSpeed - 1 then
            safeSetSpeed(Config.WalkSpeed)
        end
    end
end)

-- NoClip
local noclipConnection
RunService.Stepped:Connect(function()
    if Config.NoClip and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- ESP Básico
local espFolder = Instance.new("Folder")
espFolder.Name = "ESP_Folder"
espFolder.Parent = game.CoreGui

local function createESP(target, color)
    if target:FindFirstChild("ESP_Highlight") then return end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "ESP_Highlight"
    highlight.Adornee = target
    highlight.FillColor = color
    highlight.OutlineColor = color
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.Parent = target
    
    return highlight
end

local function updateESP()
    if not Config.ESPEnabled then
        for _, obj in pairs(espFolder:GetChildren()) do
            obj:Destroy()
        end
        for _, npc in pairs(Workspace:GetDescendants()) do
            local esp = npc:FindFirstChild("ESP_Highlight")
            if esp then esp:Destroy() end
        end
        return
    end
    
    if Config.ShowNPCs then
        for _, npc in pairs(Workspace:GetDescendants()) do
            if npc:IsA("Model") and npc:FindFirstChild("Humanoid") and npc:FindFirstChild("HumanoidRootPart") then
                if not Players:GetPlayerFromCharacter(npc) then
                    createESP(npc, Config.ESPColor)
                end
            end
        end
    end
end

-- Atualizar ESP a cada 2 segundos
spawn(function()
    while wait(2) do
        updateESP()
    end
end)

-- Manter velocidade/pulo ao renascer
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoid = newChar:WaitForChild("Humanoid")
    rootPart = newChar:WaitForChild("HumanoidRootPart")
    
    -- Aguardar um pouco antes de aplicar (evita detecção no spawn)
    wait(1)
    
    safeSetSpeed(Config.WalkSpeed)
    safeSetJump(Config.JumpPower)
end)

-- Ajustar tamanho do ScrollFrame
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 10)
UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 10)
end)

print("✅ YBA Utilities carregado com sucesso!")
print("📌 Pressione DELETE para mostrar/ocultar o menu")

-- Toggle GUI com DELETE
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Delete then
        MainFrame.Visible = not MainFrame.Visible
    end
end)
