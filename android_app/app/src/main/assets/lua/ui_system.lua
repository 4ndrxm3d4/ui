-- Sistema de UI para Jogo de Simulação Android
-- Inspirado no sistema da Giants Software (Farming Simulator)
-- Este arquivo Lua gerencia a lógica da interface definida em XML

-- ============================================================================
-- Módulo Principal de UI
-- ============================================================================

UI = {}
UI.__index = UI

-- Construtor do sistema de UI
function UI:new()
    local self = setmetatable({}, UI)
    
    -- Estado da UI
    self.currentScreen = nil
    self.windows = {}
    self.elements = {}
    self.callbacks = {}
    self.isInitialized = false
    
    -- Configurações
    self.screenWidth = 1920
    self.screenHeight = 1080
    self.scaleFactor = 1.0
    
    return self
end

-- Inicializa o sistema de UI carregando o XML
function UI:initialize(xmlPath)
    print("[UI] Inicializando sistema de UI...")
    
    -- Carrega e parseia o XML
    self:loadXML(xmlPath)
    
    -- Registra callbacks padrão
    self:registerDefaultCallbacks()
    
    self.isInitialized = true
    print("[UI] Sistema inicializado com sucesso!")
end

-- Carrega e parseia o arquivo XML
function UI:loadXML(xmlPath)
    print("[UI] Carregando XML: " .. xmlPath)
    
    -- Simulação de parsing do XML
    -- Na implementação real, usaria uma biblioteca como luaxml ou expat
    self.currentScreen = "mainGameScreen"
    
    -- Cria elementos da UI
    self:createElements()
end

-- Cria os elementos da UI baseados no XML
function UI:createElements()
    print("[UI] Criando elementos da interface...")
    
    -- Elementos do HUD
    self.elements.moneyDisplay = {
        id = "moneyDisplay",
        type = "Text",
        text = "$ 150.000",
        position = {x = 20, y = 20},
        size = {width = 300, height = 40},
        visible = true
    }
    
    self.elements.timeDisplay = {
        id = "timeDisplay",
        type = "Text",
        text = "Dia 1 - 08:00",
        position = {x = 1600, y = 20},
        size = {width = 300, height = 40},
        visible = true
    }
    
    -- Janelas modais
    self.windows.inventoryWindow = {
        id = "inventoryWindow",
        visible = false,
        draggable = true,
        position = {x = 460, y = 240},
        size = {width = 1000, height = 600}
    }
    
    self.windows.shopWindow = {
        id = "shopWindow",
        visible = false,
        draggable = true,
        position = {x = 360, y = 140},
        size = {width = 1200, height = 800}
    }
    
    -- Informações do veículo
    self.elements.vehicleInfo = {
        id = "vehicleInfo",
        type = "Panel",
        visible = false,
        vehicleName = "",
        fuel = 75,
        health = 100
    }
end

-- Registra callbacks padrão
function UI:registerDefaultCallbacks()
    print("[UI] Registrando callbacks...")
    
    -- Callbacks de menu
    self.callbacks.openInventory = function() self:openInventory() end
    self.callbacks.closeInventory = function() self:closeInventory() end
    self.callbacks.openShop = function() self:openShop() end
    self.callbacks.closeShop = function() self:closeShop() end
    self.callbacks.openStats = function() self:openStats() end
    self.callbacks.openSettings = function() self:openSettings() end
    
    -- Callbacks de ferramentas
    self.callbacks.selectTool1 = function() self:selectTool(1) end
    self.callbacks.selectTool2 = function() self:selectTool(2) end
    self.callbacks.selectTool3 = function() self:selectTool(3) end
    self.callbacks.selectTool4 = function() self:selectTool(4) end
    
    -- Callbacks do menu principal
    self.callbacks.startGame = function() self:startGame() end
    self.callbacks.loadGame = function() self:loadGame() end
    self.callbacks.showOptions = function() self:showOptions() end
    self.callbacks.quitGame = function() self:quitGame() end
end

-- ============================================================================
-- Métodos de Gerenciamento de Janelas
-- ============================================================================

function UI:openInventory()
    print("[UI] Abrindo inventário...")
    if self.windows.inventoryWindow then
        self.windows.inventoryWindow.visible = true
        self:updateInventoryList()
    end
end

function UI:closeInventory()
    print("[UI] Fechando inventário...")
    if self.windows.inventoryWindow then
        self.windows.inventoryWindow.visible = false
    end
end

function UI:openShop()
    print("[UI] Abrindo loja...")
    if self.windows.shopWindow then
        self.windows.shopWindow.visible = true
        self:loadShopItems()
    end
end

function UI:closeShop()
    print("[UI] Fechando loja...")
    if self.windows.shopWindow then
        self.windows.shopWindow.visible = false
    end
end

function UI:openStats()
    print("[UI] Abrindo estatísticas...")
    -- Implementação de estatísticas do jogador
end

function UI:openSettings()
    print("[UI] Abrindo configurações...")
    -- Implementação de configurações
end

-- ============================================================================
-- Métodos de Gerenciamento de Ferramentas
-- ============================================================================

function UI:selectTool(toolId)
    print("[UI] Selecionando ferramenta: " .. toolId)
    -- Lógica para selecionar ferramenta
    self:highlightSelectedTool(toolId)
end

function UI:highlightSelectedTool(toolId)
    -- Destaca a ferramenta selecionada
    print("[UI] Ferramenta " .. toolId .. " destacada")
end

-- ============================================================================
-- Métodos de Atualização de Dados
-- ============================================================================

function UI:updateMoney(amount)
    if self.elements.moneyDisplay then
        self.elements.moneyDisplay.text = string.format("$ %.3f", amount)
        print("[UI] Dinheiro atualizado: " .. self.elements.moneyDisplay.text)
    end
end

function UI:updateTime(day, hour, minute)
    if self.elements.timeDisplay then
        self.elements.timeDisplay.text = string.format("Dia %d - %02d:%02d", day, hour, minute)
    end
end

function UI:updateVehicleInfo(name, fuel, health)
    if self.elements.vehicleInfo then
        self.elements.vehicleInfo.vehicleName = name
        self.elements.vehicleInfo.fuel = fuel
        self.elements.vehicleInfo.health = health
        self.elements.vehicleInfo.visible = (name ~= "")
        
        print("[UI] Veículo: " .. name .. " | Combustível: " .. fuel .. "% | Saúde: " .. health .. "%")
    end
end

function UI:updateInventoryList()
    print("[UI] Atualizando lista do inventário...")
    -- Carrega itens do inventário do jogador
    local inventory = {
        {name = "Sementes de Trigo", quantity = 500, unit = "kg"},
        {name = "Sementes de Milho", quantity = 300, unit = "kg"},
        {name = "Fertilizante", quantity = 1000, unit = "kg"},
        {name = "Combustível Diesel", quantity = 200, unit = "L"}
    }
    
    for i, item in ipairs(inventory) do
        print("  - " .. item.name .. ": " .. item.quantity .. " " .. item.unit)
    end
end

function UI:loadShopItems()
    print("[UI] Carregando itens da loja...")
    -- Carrega itens disponíveis na loja
    local shopItems = {
        {category = "Tratores", name = "John Deere 8R", price = 250000},
        {category = "Tratores", name = "Case IH Magnum", price = 230000},
        {category = "Colheitadeiras", name = "Claas Lexion 780", price = 400000},
        {category = "Ferramentas", name = "Arado Reversível", price = 15000}
    }
    
    for i, item in ipairs(shopItems) do
        print("  [" .. item.category .. "] " .. item.name .. " - $" .. item.price)
    end
end

-- ============================================================================
-- Métodos do Menu Principal
-- ============================================================================

function UI:startGame()
    print("[UI] Iniciando novo jogo...")
    self:switchScreen("mainGameScreen")
end

function UI:loadGame()
    print("[UI] Carregando jogo salvo...")
    -- Lógica de carregamento de save
end

function UI:showOptions()
    print("[UI] Mostrando opções...")
    -- Mostra tela de opções
end

function UI:quitGame()
    print("[UI] Saindo do jogo...")
    -- Lógica de saída do jogo
end

function UI:switchScreen(screenId)
    print("[UI] Trocando tela para: " .. screenId)
    self.currentScreen = screenId
end

-- ============================================================================
-- Métodos de Renderização (Simulação)
-- ============================================================================

function UI:render()
    if not self.isInitialized then
        return
    end
    
    -- Renderiza a tela atual
    print("[UI] Renderizando tela: " .. self.currentScreen)
    
    -- Renderiza elementos visíveis
    for id, element in pairs(self.elements) do
        if element.visible then
            self:renderElement(element)
        end
    end
    
    -- Renderiza janelas visíveis
    for id, window in pairs(self.windows) do
        if window.visible then
            self:renderWindow(window)
        end
    end
end

function UI:renderElement(element)
    -- Simulação de renderização
    print("  [Render] " .. element.type .. ": " .. element.id)
end

function UI:renderWindow(window)
    -- Simulação de renderização de janela
    print("  [Render] Janela: " .. window.id)
end

-- ============================================================================
-- Métodos de Input (Toque/Clique)
-- ============================================================================

function UI:handleTouch(x, y, touchType)
    if touchType == "pressed" then
        print("[UI] Toque detectado em: (" .. x .. ", " .. y .. ")")
        self:checkElementClick(x, y)
    elseif touchType == "released" then
        print("[UI] Toque liberado")
    elseif touchType == "moved" then
        -- Verifica se está arrastando janela
        self:checkWindowDrag(x, y)
    end
end

function UI:checkElementClick(x, y)
    -- Verifica se clicou em algum elemento interativo
    for id, callback in pairs(self.callbacks) do
        -- Lógica de detecção de clique
    end
end

function UI:checkWindowDrag(x, y)
    -- Verifica se está arrastando alguma janela
    for id, window in pairs(self.windows) do
        if window.visible and window.draggable then
            -- Lógica de arrastar janela
        end
    end
end

-- ============================================================================
-- Métodos Utilitários
-- ============================================================================

function UI:setScaleFactor(scale)
    self.scaleFactor = scale
    print("[UI] Fator de escala ajustado para: " .. scale)
end

function UI:adaptToScreen(width, height)
    self.screenWidth = width
    self.screenHeight = height
    self.scaleFactor = math.min(width / 1920, height / 1080)
    print("[UI] Adaptado para resolução: " .. width .. "x" .. height .. " (scale: " .. self.scaleFactor .. ")")
end

function UI:showMessage(message, messageType)
    messageType = messageType or "info"
    print("[UI][" .. messageType .. "] " .. message)
end

-- ============================================================================
-- Funções Globais de Callback (para chamar do XML)
-- ============================================================================

function openInventory()
    if UIInstance then
        UIInstance:openInventory()
    end
end

function closeInventory()
    if UIInstance then
        UIInstance:closeInventory()
    end
end

function openShop()
    if UIInstance then
        UIInstance:openShop()
    end
end

function closeShop()
    if UIInstance then
        UIInstance:closeShop()
    end
end

function openStats()
    if UIInstance then
        UIInstance:openStats()
    end
end

function openSettings()
    if UIInstance then
        UIInstance:openSettings()
    end
end

function selectTool1()
    if UIInstance then
        UIInstance:selectTool(1)
    end
end

function selectTool2()
    if UIInstance then
        UIInstance:selectTool(2)
    end
end

function selectTool3()
    if UIInstance then
        UIInstance:selectTool(3)
    end
end

function selectTool4()
    if UIInstance then
        UIInstance:selectTool(4)
    end
end

function startGame()
    if UIInstance then
        UIInstance:startGame()
    end
end

function loadGame()
    if UIInstance then
        UIInstance:loadGame()
    end
end

function showOptions()
    if UIInstance then
        UIInstance:showOptions()
    end
end

function quitGame()
    if UIInstance then
        UIInstance:quitGame()
    end
end

-- ============================================================================
-- Inicialização do Sistema
-- ============================================================================

-- Cria instância global do sistema de UI
UIInstance = nil

function initUI()
    print("==================================================")
    print("Sistema de UI - Farming Simulator Style")
    print("==================================================")
    
    UIInstance = UI:new()
    UIInstance:initialize("xml/main_ui.xml")
    
    -- Adapta para resolução Android típica
    UIInstance:adaptToScreen(1920, 1080)
    
    print("==================================================")
    print("UI pronta para uso!")
    print("==================================================")
    
    return UIInstance
end

-- ============================================================================
-- Exemplo de Uso / Testes
-- ============================================================================

function runTests()
    print("\n=== INICIANDO TESTES DO SISTEMA DE UI ===\n")
    
    -- Inicializa
    local ui = initUI()
    
    -- Testa atualização de dinheiro
    print("\n--- Teste: Atualizar Dinheiro ---")
    ui:updateMoney(175500.50)
    
    -- Testa atualização de tempo
    print("\n--- Teste: Atualizar Tempo ---")
    ui:updateTime(5, 14, 30)
    
    -- Testa abrir inventário
    print("\n--- Teste: Abrir Inventário ---")
    ui:openInventory()
    
    -- Testa abrir loja
    print("\n--- Teste: Abrir Loja ---")
    ui:openShop()
    
    -- Testa informações do veículo
    print("\n--- Teste: Informações do Veículo ---")
    ui:updateVehicleInfo("John Deere 8R", 85, 100)
    
    -- Testa seleção de ferramenta
    print("\n--- Teste: Selecionar Ferramenta ---")
    ui:selectTool(1)
    
    -- Testa renderização
    print("\n--- Teste: Renderização ---")
    ui:render()
    
    -- Testa input de toque
    print("\n--- Teste: Input de Toque ---")
    ui:handleTouch(100, 100, "pressed")
    
    print("\n=== TESTES CONCLUÍDOS ===\n")
end

-- Executa testes se este arquivo for executado diretamente
if arg and arg[0] and arg[0]:find("ui_system.lua$") then
    runTests()
end

print("\n[Sistema de UI carregado com sucesso!]")
print("Use initUI() para inicializar e runTests() para testar.")
