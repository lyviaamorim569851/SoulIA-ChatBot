# Diagrama de fluxo de dados - Projeto Java

Este diagrama representa o fluxo de dados encontrado no projeto Java em `apps/Challenge`.
O sistema usa dados em memoria durante a execucao, sem persistencia em banco.

```mermaid
flowchart LR
    U["Usuario"] -->|Informa nome| C["Cadastro inicial"]
    C -->|Nome validado| US["Usuario em memoria\nnome, pontos, ofensiva, ultimo login"]
    C -->|Cria estado inicial| AV["Avatar em memoria\nnome, felicidade, item equipado"]
    C -->|Cria lista fixa| MS["Missoes em memoria\ndescricao, status, data, recompensa"]
    C -->|Cria lista fixa| LJ["Loja em memoria\nitens, categorias, precos"]
    C -->|Cria flags| INV["Inventario em memoria\nflags de itens resgatados"]

    US -->|Atualiza ofensiva e soma 1 ponto| LD["Login diario"]
    LD --> US
    LD -->|Mostra resumo| OUT["Mensagens JOptionPane"]

    AV -->|Interacao inicial aumenta felicidade| IA["Interagir com avatar"]
    US --> IA
    IA --> AV
    IA --> OUT

    U -->|Escolhe opcao| MP["Menu principal"]
    US -->|Nome, pontos, ofensiva| MP
    MP --> OUT

    MP -->|1 - Ver missoes| FM["Fluxo de missoes"]
    MS -->|Lista missoes e status| FM
    U -->|Seleciona missao e confirma| FM
    FM -->|Marca concluida| MS
    FM -->|Adiciona recompensa| US
    FM --> OUT

    MP -->|2 - Acessar loja| FL["Fluxo da loja"]
    US -->|Saldo de pontos| FL
    LJ -->|Itens e precos| FL
    INV -->|Itens ja resgatados| FL
    U -->|Seleciona item e confirma| FL
    FL -->|Desconta pontos se saldo suficiente| US
    FL -->|Marca item resgatado| INV
    FL --> OUT

    FL -->|6 - Equipar acessorio| FE["Fluxo de equipar item"]
    INV -->|Lista itens resgatados| FE
    U -->|Escolhe acessorio| FE
    FE -->|Atualiza item equipado| AV
    FE --> OUT

    MP -->|3 - Interagir com avatar| FA["Fluxo do avatar"]
    US --> FA
    AV -->|Nome, felicidade, item equipado| FA
    FA -->|Aumenta felicidade| AV
    FA --> OUT

    MP -->|0 ou cancelar| FS["Resumo final"]
    US -->|Pontos e ofensiva| FS
    AV -->|Item equipado| FS
    FS --> OUT
```

## Fluxos de dados principais

| Origem | Destino | Dados |
|---|---|---|
| Usuario | Cadastro inicial | Nome digitado |
| Cadastro inicial | Usuario em memoria | Nome, pontos iniciais, ofensiva inicial, data do ultimo login |
| Cadastro inicial | Avatar em memoria | Nome `SoulAI`, felicidade `50`, item `Nenhum` |
| Cadastro inicial | Missoes em memoria | Tres missoes fixas e suas recompensas |
| Cadastro inicial | Loja em memoria | Cinco acessorios fixos e seus precos |
| Login diario | Usuario em memoria | Incremento de ofensiva, data atual e +1 ponto |
| Fluxo de missoes | Missoes em memoria | Status de conclusao |
| Fluxo de missoes | Usuario em memoria | Pontos ganhos pela missao |
| Fluxo da loja | Usuario em memoria | Pontos descontados no resgate |
| Fluxo da loja | Inventario em memoria | Item marcado como resgatado |
| Fluxo de equipar item | Avatar em memoria | Nome do item equipado |
| Fluxo do avatar | Avatar em memoria | Felicidade incrementada |
| Menus e fluxos | Mensagens JOptionPane | Textos de feedback, menus, erros e resumo |

## Observacao para migracao

No Java, todos esses dados existem apenas em memoria. Em uma versao Node-RED/Watson com banco, os blocos `Usuario`, `Avatar`, `Missoes`, `Loja` e `Inventario` devem ser tabelas ou consultas persistidas, enquanto as mensagens completas devem continuar vindo do Watson.
