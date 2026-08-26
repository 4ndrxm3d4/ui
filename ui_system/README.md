# Sistema de UI para Jogo de Simulação - Estilo Farming Simulator

Este é um sistema de interface do usuário (UI) inspirado no sistema utilizado pela **Giants Software** no **Farming Simulator**, desenvolvido para jogos de simulação Android usando **XML** para definição da estrutura e **Lua** para a lógica.

## 🎯 Visão Geral

O sistema segue a arquitetura:
- **XML**: Define a estrutura, layout e propriedades visuais dos elementos da UI
- **Lua**: Gerencia a lógica, eventos, callbacks e atualizações dinâmicas

## 📁 Estrutura do Projeto

```
ui_system/
├── xml/
│   └── main_ui.xml      # Definição da interface em XML
├── lua/
│   └── ui_system.lua    # Lógica do sistema em Lua
├── assets/              # Recursos (imagens, ícones, fontes)
└── screenshots/         # Capturas de tela (para documentação)
```

## 🚀 Funcionalidades

### Elementos de UI Suportados

- **Screen**: Telas principais (menu, jogo, etc.)
- **HUD**: Heads-Up Display com informações em tempo real
- **Panel**: Painéis para agrupar elementos
- **Button**: Botões interativos com callbacks
- **Text**: Textos formatados
- **ProgressBar**: Barras de progresso (combustível, saúde, etc.)
- **Window**: Janelas modais arrastáveis
- **List**: Listas de itens (inventário, loja)
- **TabContainer**: Container com abas
- **Image**: Imagens e ícones

### Sistema de Callbacks

Os elementos XML podem definir callbacks que são executados no Lua:

```xml
<Button id="btnInventory" onClick="openInventory"/>
```

```lua
function UI:openInventory()
    -- Lógica para abrir inventário
end
```

## 💻 Como Usar

### 1. Inicialização

```lua
-- Carrega o sistema
dofile('lua/ui_system.lua')

-- Inicializa a UI
local ui = initUI()
```

### 2. Atualização de Dados

```lua
-- Atualizar dinheiro
ui:updateMoney(175500.50)

-- Atualizar tempo do jogo
ui:updateTime(5, 14, 30)  -- Dia 5, 14:30

-- Atualizar informações do veículo
ui:updateVehicleInfo("John Deere 8R", 85, 100)
```

### 3. Gerenciamento de Janelas

```lua
-- Abrir/fechar inventário
ui:openInventory()
ui:closeInventory()

-- Abrir/fechar loja
ui:openShop()
ui:closeShop()
```

### 4. Input de Toque (Android)

```lua
-- Handle touch events
ui:handleTouch(x, y, "pressed")   -- Quando toca
ui:handleTouch(x, y, "released")  -- Quando solta
ui:handleTouch(x, y, "moved")     -- Quando arrasta
```

### 5. Executar Testes

```lua
-- Executa suite de testes
runTests()
```

## 🧪 Testando

No terminal, navegue até a pasta do projeto e execute:

```bash
cd ui_system
lua5.3 -e "dofile('lua/ui_system.lua'); runTests()"
```

## 📱 Adaptação para Android

O sistema inclui adaptação automática de resolução:

```lua
-- Adapta para qualquer resolução de tela
ui:adaptToScreen(screenWidth, screenHeight)
```

Isso calcula automaticamente o fator de escala baseado na resolução do dispositivo.

## 🎨 Exemplo de Definição XML

```xml
<Screen id="mainGameScreen" visible="true">
    <HUD position="0,0" size="1920,1080">
        <!-- Barra Superior -->
        <Panel id="topBar" position="0,0" size="1920,80">
            <Text id="moneyDisplay" text="$ 150.000"/>
            <Text id="timeDisplay" text="Dia 1 - 08:00"/>
        </Panel>
        
        <!-- Menu de Ações -->
        <Panel id="leftMenu" position="0,80" size="200,500">
            <Button id="btnInventory" text="Inventário" onClick="openInventory"/>
            <Button id="btnShop" text="Loja" onClick="openShop"/>
        </Panel>
    </HUD>
    
    <!-- Janela Modal -->
    <Window id="inventoryWindow" visible="false" draggable="true">
        <TitleBar>
            <Text text="Inventário"/>
            <Button text="X" onClick="closeInventory"/>
        </TitleBar>
        <Content>
            <List id="inventoryList"/>
        </Content>
    </Window>
</Screen>
```

## 🔧 Métodos Principais

| Método | Descrição |
|--------|-----------|
| `initUI()` | Inicializa o sistema de UI |
| `updateMoney(amount)` | Atualiza display de dinheiro |
| `updateTime(day, hour, minute)` | Atualiza display de tempo |
| `updateVehicleInfo(name, fuel, health)` | Atualiza info do veículo |
| `openInventory()` / `closeInventory()` | Gerencia janela de inventário |
| `openShop()` / `closeShop()` | Gerencia janela da loja |
| `selectTool(toolId)` | Seleciona ferramenta |
| `handleTouch(x, y, type)` | Processa input de toque |
| `render()` | Renderiza a UI atual |
| `setScaleFactor(scale)` | Ajusta fator de escala |
| `adaptToScreen(width, height)` | Adapta à resolução da tela |

## 📝 Próximos Passos

Para integrar em um projeto Android real:

1. **Integrar com Love2D ou Corona SDK** para renderização gráfica
2. **Adicionar parser XML real** (luaxml, expat, ou similar)
3. **Implementar sistema de temas** para customização visual
4. **Adicionar animações** para transições suaves
5. **Criar sistema de localização** para múltiplos idiomas
6. **Implementar salvamento** de configurações de UI

## 📄 Licença

Este projeto é um exemplo educacional inspirado nos sistemas de UI do Farming Simulator.

---

**Desenvolvido para validação de conceito de sistema de UI para jogos de simulação Android.**
