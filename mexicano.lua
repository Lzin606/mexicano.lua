local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Variáveis de Controle
local pontoCaixa = nil
local pontoEntrega = nil
local farmAtivo = false
local velocidadeFarm = 0.1 

-- Interface Principal
local screenGui = Instance.new("ScreenGui", player.PlayerGui)
screenGui.Name = "MexicanoGui"
screenGui.ResetOnSpawn = false

-- BOTÃO EMOJI MÉXICO (ABRE/FECHA)
local openBtn = Instance.new("TextButton", screenGui)
openBtn.Name = "MexicanoBtn"
openBtn.Size = UDim2.new(0, 50, 0, 50)
openBtn.Position = UDim2.new(0.05, 0, 0.2, 0)
openBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
openBtn.BackgroundTransparency = 0.3
openBtn.Text = "🇲🇽"
openBtn.TextSize = 35
openBtn.Font = Enum.Font.GothamBold
openBtn.Draggable = true -- Você pode arrastar o emoji pela tela

local btnCorner = Instance.new("UICorner", openBtn)
btnCorner.CornerRadius = UDim.new(1, 0)

-- PAINEL PRINCIPAL
local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0, 220, 0, 260)
mainFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
mainFrame.BackgroundTransparency = 0.4
mainFrame.Visible = false -- Começa fechado
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel", mainFrame)
title.Text = "🇲🇽 MEXICANO"
title.Size = UDim2.new(1, 0, 0, 40)
title.TextColor3 = Color3.fromRGB(255, 200, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 18

-- Alternar Visibilidade
openBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
end)

local function createBtn(text, pos, color)
    local btn = Instance.new("TextButton", mainFrame)
    btn.Text = text
    btn.Size = UDim2.new(0.85, 0, 0, 35)
    btn.Position = pos
    btn.BackgroundColor3 = color
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    return btn
end

local btnCaixa = createBtn("📍 Marcar Spawn Caixa", UDim2.new(0.075, 0, 0.2, 0), Color3.fromRGB(50, 50, 50))
local btnEntrega = createBtn("📍 Marcar Entrega", UDim2.new(0.075, 0, 0.4, 0), Color3.fromRGB(50, 50, 50))
local btnStart = createBtn("ATIVAR TURBO", UDim2.new(0.075, 0, 0.7, 0), Color3.fromRGB(0, 180, 255))

-- Lógica de Marcação
btnCaixa.MouseButton1Click:Connect(function()
    pontoCaixa = rootPart.CFrame
    btnCaixa.Text = "✅ PONTO A OK"
end)

btnEntrega.MouseButton1Click:Connect(function()
    pontoEntrega = rootPart.CFrame
    btnEntrega.Text = "✅ PONTO B OK"
end)

-- Função de Interação
local function interagir()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("ProximityPrompt") then
            fireproximityprompt(v)
        end
    end
end

-- LOOP DE FARM
btnStart.MouseButton1Click:Connect(function()
    if not pontoCaixa or not pontoEntrega then return end
    farmAtivo = not farmAtivo
    
    if farmAtivo then
        btnStart.Text = "FARMANDO..."
        btnStart.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
        
        task.spawn(function()
            while farmAtivo do
                rootPart.CFrame = pontoCaixa
                task.wait(0.05)
                interagir()
                task.wait(velocidadeFarm) 
                
                rootPart.CFrame = pontoEntrega
                task.wait(0.05)
                interagir()
                task.wait(velocidadeFarm)
                
                if not character or not rootPart then
                    character = player.Character or player.CharacterAdded:Wait()
                    rootPart = character:WaitForChild("HumanoidRootPart")
                end
            end
        end)
    else
        btnStart.Text = "ATIVAR TURBO"
        btnStart.BackgroundColor3 = Color3.fromRGB(0, 180, 255)
    end
end)
