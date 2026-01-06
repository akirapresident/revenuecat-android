# Design Specification - RevenueCat Mobile App

## 🎨 Análise dos Screenshots

Baseado nos screenshots fornecidos, aqui está a especificação completa do design:

---

## 🌈 Paleta de Cores

### Cores Principais
- **Background Principal**: Preto/Cinza muito escuro (`#000000` ou `#0A0A0A`)
- **Cards/Containers**: Cinza escuro (`#1A1A1A` ou `#1E1E1E`)
- **Texto Principal**: Branco (`#FFFFFF`)
- **Texto Secundário**: Cinza claro (`#CCCCCC` ou `#999999`)

### Cores de Destaque
- **Vermelho/Primary**: `#FF0000` ou `#FF3B30` (iOS red)
  - Usado para: Seleção de projetos, tabs ativos, botões principais
- **Verde**: `#34C759` (iOS green)
  - Usado para: Métricas financeiras (MRR, Revenue), botões de Purchase
- **Azul**: `#007AFF` (iOS blue)
  - Usado para: Ícones de conversão, métricas de usuários
- **Laranja**: `#FF9500` (iOS orange)
  - Usado para: Active Trials, New Trials, ícones de relógio

### Cores de Status
- **Purchase**: Verde (`#34C759`)
- **Renewal**: Amarelo (`#FFCC00` ou `#FFD700`)
- **Refund**: Vermelho (assumido)

---

## 📐 Componentes de Design

### 1. Bottom Navigation Bar
- **Background**: Cinza escuro (`#1A1A1A`)
- **Altura**: ~60-70px
- **Ícones**: 
  - Overview: Grid de 4 quadrados
  - Transactions: Cards sobrepostos
  - Charts: Gráfico de linha
  - Settings: Engrenagem
- **Estado Ativo**: Ícone e texto em vermelho
- **Estado Inativo**: Ícone e texto em cinza

### 2. Project Filter Bar
- **Tipo**: Horizontal scrollable
- **Formato**: Pills arredondadas
- **Estado Selecionado**: 
  - Background: Vermelho
  - Texto: Branco
- **Estado Não Selecionado**:
  - Background: Cinza escuro
  - Texto: Branco
  - Ícone opcional (se aplicável)

### 3. Metric Cards
- **Layout**: Grid 2x2 ou lista vertical
- **Background**: Cinza escuro com bordas arredondadas
- **Estrutura**:
  - Ícone colorido (quadrado arredondado) à esquerda
  - Título em branco (pequeno)
  - Valor em branco (grande, bold)
  - Mudança percentual (se aplicável) com seta verde/vermelha

### 4. Transaction Cards
- **Layout**: Lista vertical
- **Agrupamento**: Por data (header com data)
- **Estrutura**:
  - Ícone do app (quadrado com ícone sobreposto)
  - Valor em destaque (branco, bold)
  - Bandeira do país + horário (cinza claro)
  - Product ID (cinza claro, menor)
  - Badge de tipo (Purchase/Renewal) + seta direita

### 5. Search Bar
- **Background**: Cinza escuro
- **Bordas**: Arredondadas
- **Ícone**: Lupa à esquerda (branco)
- **Placeholder**: "Search by User ID, Txn ID..." (cinza claro)

### 6. Time Period Selector
- **Tipo**: Segmented control ou pills
- **Opções**: Day, Week, Month, Quarter, Year
- **Estado Selecionado**: Background cinza, texto branco
- **Estado Não Selecionado**: Background transparente, texto cinza

---

## 📱 Telas Principais

### 1. Overview Screen (Home)

**Estrutura:**
```
┌─────────────────────────────────┐
│ Status Bar                      │
│ Overview                        │
│ [All Projects] [Dato] [Ikigai]  │ ← Project Filter
│                                 │
│ [Upgrade Banner] (opcional)  │
│                                 │
│ ┌─────────┐ ┌─────────┐        │
│ │ Active  │ │ Active  │        │ ← Metric Cards (2x2)
│ │ Trials  │ │ Subs    │        │
│ │    4    │ │   153   │        │
│ └─────────┘ └─────────┘        │
│ ┌─────────┐ ┌─────────┐        │
│ │   MRR   │ │ Active  │        │
│ │ R$1,579 │ │  Users  │        │
│ └─────────┘ └─────────┘        │
│                                 │
│ Key Metrics  [Last 28d][Month] │
│ ┌─────────────────────────┐    │
│ │ Revenue    R$6,601  ↑%  │    │
│ └─────────────────────────┘    │
│ ┌─────────────────────────┐    │
│ │ New Trials    19     ↑%  │    │
│ └─────────────────────────┘    │
│ ┌─────────────────────────┐    │
│ │ Installations 2,420  ↑%  │    │
│ └─────────────────────────┘    │
│                                 │
│ [Overview][Transactions][Charts][Settings]
└─────────────────────────────────┘
```

**Elementos:**
- Título "Overview" grande, branco
- Project filter horizontal scrollable
- 4 metric cards em grid 2x2
- Key Metrics section com timeframe selector
- 3 metric cards verticais com percentual de mudança

### 2. Transactions Screen

**Estrutura:**
```
┌─────────────────────────────────┐
│ Status Bar                      │
│ Transactions                    │
│ [All Projects] [Dato] [Ikigai]  │
│ [🔍 Search by User ID...]       │
│                                 │
│ 06 JAN 26                       │ ← Date Header
│ [○] [○] [○] [○]                │ ← Filter pills
│ ┌───────────────────────────┐   │
│ │ [Icon] R$162.20           │   │
│ │         🇧🇷 12:19 PM      │   │
│ │         com.RodaDaVida... │   │
│ │              [Purchase] → │   │
│ └───────────────────────────┘   │
│                                 │
│ 05 JAN 26                       │
│ ...                             │
│                                 │
│ [Overview][Transactions][Charts][Settings]
└─────────────────────────────────┘
```

**Elementos:**
- Project filter
- Search bar
- Transações agrupadas por data
- Cada transação: ícone, valor, país, hora, product ID, tipo

### 3. Charts Screen

**Estrutura:**
```
┌─────────────────────────────────┐
│ Status Bar                      │
│ Charts                          │
│ [All Projects] [Dato] [Ikigai]  │
│                                 │
│ ┌───────────────────────────┐   │
│ │ [🟢] MRR              →   │   │
│ └───────────────────────────┘   │
│ ┌───────────────────────────┐   │
│ │ [🟢] MRR Movement     →   │   │
│ └───────────────────────────┘   │
│ ┌───────────────────────────┐   │
│ │ [🔵] Conversion to Paying → │   │
│ └───────────────────────────┘   │
│ ...                             │
│                                 │
│ [Overview][Transactions][Charts][Settings]
└─────────────────────────────────┘
```

**Elementos:**
- Project filter
- Lista de gráficos disponíveis
- Cada item: ícone colorido, título, seta direita

### 4. Chart Detail Screen (Active Subscriptions)

**Estrutura:**
```
┌─────────────────────────────────┐
│ ← Active Subscriptions          │
│ [Day][Week][Month][Quarter][Year]│
│ [📅 Last 28 days ▼] [Share]     │
│                                 │
│     [Line Graph]                │
│     140-153 range               │
│     Avg: 148                     │
│                                 │
│ Date    │ 09 Dec │ 10 Dec │ ... │
│ Actives │  151   │  151   │ ... │
│                                 │
│ Active Subscriptions            │
│ Definition text...              │
│                                 │
└─────────────────────────────────┘
```

**Elementos:**
- Back button + título
- Time period selector
- Date range picker
- Line graph com média
- Tabela de dados
- Texto explicativo

---

## 🎯 Especificações Técnicas

### Tipografia
- **Título Principal**: 24-28sp, Bold, Branco
- **Título de Seção**: 18-20sp, SemiBold, Branco
- **Texto de Card**: 16sp, Regular, Branco
- **Texto Secundário**: 14sp, Regular, Cinza claro
- **Texto Pequeno**: 12sp, Regular, Cinza claro

### Espaçamento
- **Padding de Cards**: 16px
- **Margin entre Cards**: 12-16px
- **Padding de Tela**: 16-20px
- **Altura de Bottom Nav**: 60-70px

### Bordas
- **Radius de Cards**: 12-16px
- **Radius de Pills**: 20-24px
- **Radius de Search Bar**: 12px

### Ícones
- **Tamanho**: 24x24px (padrão), 20x20px (pequeno)
- **Ícones Coloridos**: Dentro de quadrado arredondado 40x40px
- **Cores**: Verde (financeiro), Azul (conversões), Laranja (trials)

---

## 📋 Checklist de Implementação de Design

### Tema
- [ ] Criar tema dark mode
- [ ] Definir paleta de cores
- [ ] Configurar tipografia
- [ ] Criar constantes de espaçamento

### Componentes Base
- [ ] BottomNavigationBar customizado
- [ ] ProjectFilterBar (horizontal scrollable)
- [ ] MetricCard widget
- [ ] TransactionCard widget
- [ ] SearchBar widget
- [ ] TimePeriodSelector widget
- [ ] DateHeader widget

### Telas
- [ ] OverviewScreen
- [ ] TransactionsScreen
- [ ] ChartsScreen
- [ ] ChartDetailScreen
- [ ] SettingsScreen (futuro)

---

**Última atualização**: 2026-01-06

