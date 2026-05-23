# Fluxos do projeto Java - SoulAI Challenge

Este documento descreve os fluxos encontrados no projeto Java em `apps/Challenge`.
A analise foi feita a partir de `Main.java` e das classes de dominio em `br.com.fiap.bean`.

## 1. Arquivos analisados

| Arquivo | Responsabilidade |
|---|---|
| `apps/Challenge/src/br/com/fiap/main/Main.java` | Orquestra a experiencia inteira via `JOptionPane`: cadastro inicial, login diario, menu principal, missoes, loja, avatar e encerramento. |
| `apps/Challenge/src/br/com/fiap/bean/Usuario.java` | Mantem nome, pontos, ofensiva/streak e data do ultimo login. Tambem controla ganho e gasto de pontos. |
| `apps/Challenge/src/br/com/fiap/bean/Avatar.java` | Mantem nome do avatar, felicidade e item equipado. Gera mensagens de interacao e motivacao. |
| `apps/Challenge/src/br/com/fiap/bean/Missao.java` | Representa uma missao com descricao, status de conclusao, data e pontos de recompensa. |
| `apps/Challenge/src/br/com/fiap/bean/Item.java` | Representa um item resgatavel com nome e preco em pontos. |
| `apps/Challenge/src/br/com/fiap/bean/Acessorio.java` | Especializa `Item` com categoria e permite equipar o item no avatar. |

## 2. Entidades e estados principais

### Usuario

Campos:

- `nome`
- `ponto`
- `streakAtual`
- `dataUltimoLogin`

Regras:

- `setPonto` aceita apenas valores maiores ou iguais a zero.
- `setStreakAtual` aceita apenas valores maiores ou iguais a zero.
- `ganharPonto(valor)` soma pontos apenas se `valor > 0`.
- `atualizarOfensiva()` sempre incrementa `streakAtual` em 1, atualiza `dataUltimoLogin` para a data atual e adiciona 1 ponto.
- `resgatarRecompensa(item)` desconta pontos se o usuario tiver saldo suficiente; caso contrario retorna `false`.

### Avatar

Campos:

- `nomeAvatar`
- `nivelFelicidade`
- `itemEquipado`

Estado inicial no `Main.java`:

- Nome: `SoulAI`
- Felicidade: `50`
- Item equipado: `Nenhum`

Regras:

- `setNivelFelicidade` aceita apenas valores de 0 a 100.
- `interagir(usuario)` aumenta a felicidade em 5, limitada a 100, e retorna uma mensagem motivacional.
- `motivar()` retorna uma mensagem com o item atualmente equipado.

### Missoes

Missoes criadas no inicio da sessao:

| Missao | Pontos |
|---|---:|
| Reciclar 3 itens | 5 |
| Compartilhar dica sustentavel | 3 |
| Economizar agua hoje | 4 |

Cada missao guarda:

- `descricao`
- `concluida`
- `data`
- `pontosRecompensa`

### Loja e acessorios

Itens criados no inicio da sessao:

| Opcao | Item | Categoria | Preco |
|---:|---|---|---:|
| 1 | Chapeu Verde | Cabeca | 7 |
| 2 | Camiseta Eco | Corpo | 9 |
| 3 | Mochila Sustentavel | Costas | 10 |
| 4 | Oculos Reciclado | Rosto | 12 |
| 5 | Pulseira Natural | Pulso | 6 |

Cada item tem uma flag booleana em memoria para controlar se ja foi resgatado.

## 3. Fluxo geral da aplicacao

```mermaid
flowchart TD
    A["Inicio da aplicacao"] --> B["Cadastro do nome do usuario"]
    B --> C["Criacao de Usuario, Avatar, Missoes e Itens"]
    C --> D["Login diario e atualizacao de ofensiva"]
    D --> E["Avatar envia mensagem inicial"]
    E --> F["Menu principal"]
    F --> G["1 - Ver missoes"]
    F --> H["2 - Acessar loja"]
    F --> I["3 - Interagir com avatar"]
    F --> J["0 ou cancelar - Sair"]
    G --> F
    H --> F
    I --> F
    J --> K["Resumo final da sessao"]
```

## 4. Fluxo de cadastro inicial do usuario

Origem: `Main.java`, inicio do metodo `main`.

1. O sistema exibe a mensagem de boas-vindas e pede o nome do usuario.
2. Se o usuario cancelar a janela, a aplicacao finaliza com `System.exit(0)`.
3. O nome e validado:
   - Deve ter de 3 a 20 caracteres.
   - Deve conter apenas letras e numeros.
   - Nao pode conter espacos ou simbolos.
4. Se o nome for invalido, o sistema mostra uma mensagem de erro e volta a pedir o nome.
5. Se ocorrer uma excecao, o sistema exibe `Erro ao ler o nome: ...` e mantem o loop.
6. Quando o nome e valido, o sistema cria o objeto `Usuario`.

Dados criados apos o cadastro:

- `Usuario(nomeUsuario.trim(), 0, 0, LocalDate.now().minusDays(1))`
- `Avatar("SoulAI", 50, "Nenhum")`
- Cinco acessorios da loja.
- Tres missoes.

## 5. Fluxo de login diario/ofensiva

Origem: chamada para `usuario.atualizarOfensiva()`.

1. O sistema incrementa `streakAtual` em 1.
2. Atualiza `dataUltimoLogin` para `LocalDate.now()`.
3. Adiciona 1 ponto ao usuario.
4. Exibe uma mensagem de sucesso com:
   - Nome do usuario.
   - Ofensiva atual.
   - Total de pontos.
5. Se ocorrer erro, exibe `Erro ao registrar login: ...`.

Observacao: o Java atual nao verifica se o usuario ja fez login no mesmo dia. Toda execucao chama `atualizarOfensiva()` e incrementa a ofensiva.

## 6. Fluxo de interacao inicial do avatar

Origem: chamada para `avatar.interagir(usuario)` logo apos o login diario.

1. O avatar aumenta `nivelFelicidade` em 5.
2. Se passar de 100, o valor e limitado a 100.
3. O sistema exibe a mensagem: `Ola, {nome}! Continue assim, voce esta indo muito bem!`
4. Se ocorrer erro, exibe `Erro na interacao com o avatar: ...`.

## 7. Menu principal

O menu principal fica em loop ate o usuario escolher `0` ou cancelar.

Opcoes:

| Opcao | Acao |
|---:|---|
| 1 | Ver missoes |
| 2 | Acessar a loja |
| 3 | Interagir com o avatar |
| 0 | Sair |

Informacoes exibidas no menu:

- Nome do usuario.
- Pontos atuais.
- Ofensiva atual em dias.

Tratamento de erro:

- Se a opcao nao for numerica: `Opcao invalida! Digite apenas numeros.`
- Se o numero nao estiver entre 0 e 3: `Opcao invalida! Digite um numero entre 0 e 3.`
- Se ocorrer excecao geral: `Erro no menu: ...`

## 8. Fluxo de missoes

Origem: opcao `1` do menu principal.

```mermaid
flowchart TD
    A["Usuario escolhe 1 - Ver missoes"] --> B["Sistema lista missoes"]
    B --> C{"Usuario escolhe missao?"}
    C -->|0 ou cancelar| Z["Volta ao menu principal"]
    C -->|Opcao invalida| E["Mostra erro e permanece no menu de missoes"]
    C -->|Missao valida| D{"Missao ja concluida?"}
    D -->|Sim| F["Mostra: Esta missao ja foi concluida"]
    D -->|Nao| G["Pede confirmacao para completar"]
    G -->|Nao| B
    G -->|Sim| H["Marca missao como concluida"]
    H --> I["Adiciona pontos da recompensa"]
    I --> J["Mostra total de pontos"]
    F --> B
    E --> B
    J --> B
```

Passos:

1. O sistema monta a lista de missoes com descricao, pontos e status.
2. O usuario escolhe uma missao ou `0` para voltar.
3. Se a missao ja estiver concluida, o sistema informa que ela ja foi concluida.
4. Se a missao ainda estiver pendente, o sistema pergunta se deseja completar.
5. Ao confirmar:
   - `setConcluida(true)`
   - `usuario.ganharPonto(pontosRecompensa)`
   - Exibe missao concluida, pontos ganhos e total de pontos.

Casos de erro:

- Opcao fora do intervalo: `Opcao invalida!`
- Entrada nao numerica: `Opcao invalida! Digite apenas numeros.`
- Excecao geral: `Erro nas missoes: ...`

## 9. Fluxo da loja

Origem: opcao `2` do menu principal.

O menu da loja fica em loop ate o usuario escolher `0` ou cancelar.

Opcoes:

| Opcao | Acao |
|---:|---|
| 1 | Resgatar Chapeu Verde |
| 2 | Resgatar Camiseta Eco |
| 3 | Resgatar Mochila Sustentavel |
| 4 | Resgatar Oculos Reciclado |
| 5 | Resgatar Pulseira Natural |
| 6 | Equipar acessorio no avatar |
| 0 | Voltar ao menu principal |

Informacoes exibidas:

- Pontos atuais do usuario.
- Nome e preco de cada item.
- Marcador de item ja resgatado.

### 9.1 Fluxo de resgate de item

```mermaid
flowchart TD
    A["Usuario escolhe item 1 a 5"] --> B{"Item ja resgatado?"}
    B -->|Sim| C["Mostra: Voce ja resgatou este item"]
    B -->|Nao| D["Pede confirmacao de resgate"]
    D -->|Nao| Z["Volta ao menu da loja"]
    D -->|Sim| E{"Usuario tem pontos suficientes?"}
    E -->|Sim| F["Desconta pontos"]
    F --> G["Marca item como resgatado"]
    G --> H["Mostra item resgatado e pontos restantes"]
    E -->|Nao| I["Mostra pontos insuficientes"]
```

Detalhes:

1. O sistema identifica o `Acessorio` escolhido.
2. Verifica se a flag de resgate do item ja esta `true`.
3. Se ja foi resgatado, exibe `Voce ja resgatou este item!`
4. Se ainda nao foi resgatado, mostra confirmacao com:
   - Nome do item.
   - Custo em pontos.
   - Pontos atuais do usuario.
5. Se o usuario confirmar, chama `usuario.resgatarRecompensa(itemEscolhido)`.
6. Se retornar `true`:
   - Marca a flag do item como resgatado.
   - Exibe item resgatado e pontos restantes.
7. Se retornar `false`:
   - Exibe mensagem de pontos insuficientes.
   - Informa pontos atuais, custo do item e orienta completar mais missoes.

### 9.2 Fluxo de equipar acessorio

Origem: opcao `6` do menu da loja.

```mermaid
flowchart TD
    A["Usuario escolhe 6 - Equipar acessorio"] --> B{"Existe item resgatado?"}
    B -->|Nao| C["Mostra que nao ha acessorios e orienta resgatar primeiro"]
    B -->|Sim| D["Lista apenas acessorios resgatados"]
    D --> E{"Usuario escolhe acessorio valido?"}
    E -->|Nao| F["Mostra opcao invalida ou acessorio nao resgatado"]
    E -->|Sim| G{"Avatar ja possui item equipado?"}
    G -->|Nao| I["Equipa acessorio"]
    G -->|Sim| H["Pergunta se deseja substituir"]
    H -->|Nao| Z["Volta ao menu da loja"]
    H -->|Sim| I
    I --> J["Mostra acessorio equipado"]
```

Detalhes:

1. O sistema verifica se existe pelo menos um item resgatado.
2. Se nao houver, exibe: `Voce ainda nao possui nenhum acessorio! Resgate um item na loja primeiro.`
3. Se houver, monta um menu apenas com os itens resgatados.
4. O usuario escolhe um item ou `0` para voltar.
5. Se a opcao nao corresponder a um item resgatado, exibe erro.
6. Se o avatar ja tiver item diferente de `Nenhum`, pede confirmacao para substituir.
7. Se confirmado, chama `acessorioEscolhido.equiparAvatar(avatar)`.
8. O metodo `equiparAvatar` atualiza `avatar.itemEquipado` com o nome do item.
9. O sistema exibe o item equipado.

Casos de erro da loja:

- Opcao fora de 0 a 6: `Opcao invalida! Digite um numero entre 0 e 6.`
- Entrada nao numerica: `Opcao invalida! Digite apenas numeros.`
- Excecao geral: `Erro na loja: ...`

## 10. Fluxo de avatar pelo menu principal

Origem: opcao `3` do menu principal.

1. O sistema chama `avatar.interagir(usuario)`.
2. A felicidade do avatar aumenta em 5, limitada a 100.
3. O sistema mostra a mensagem motivacional do avatar.
4. Em seguida mostra o estado do avatar:
   - Nome.
   - Felicidade em escala de 0 a 100.
   - Item equipado.
   - Mensagem de `avatar.motivar()`.
5. Se ocorrer erro, exibe `Erro na interacao com o avatar: ...`.

## 11. Fluxo de encerramento

Origem: escolha `0` ou cancelamento no menu principal.

1. O loop principal e encerrado.
2. O sistema exibe uma mensagem de despedida com:
   - Nome do usuario.
   - Ofensiva atual.
   - Pontos acumulados.
   - Item equipado.
   - Mensagem final de incentivo.
3. Se ocorrer erro, exibe `Erro ao exibir mensagem final: ...`.

## 12. Fluxos de consulta identificados

Embora o projeto Java seja local e em memoria, os menus representam consultas que podem ser traduzidas para Watson/Node-RED:

| Consulta | Origem no Java | Dados retornados |
|---|---|---|
| Consultar perfil/sessao | Menu principal e resumo final | Nome, pontos, ofensiva, item equipado |
| Consultar missoes | Menu de missoes | Lista de missoes, recompensa e status |
| Consultar loja | Menu da loja | Lista de itens, preco e status de resgate |
| Consultar inventario | Opcao equipar acessorio | Apenas itens ja resgatados |
| Consultar avatar | Opcao interagir com avatar | Nome, felicidade e item equipado |

## 13. Fluxos de cadastro/alteracao identificados

| Fluxo | Tipo | Alteracoes de estado |
|---|---|---|
| Cadastro inicial de usuario | Cadastro em memoria | Cria `Usuario` com nome, 0 pontos, 0 ofensiva e ultimo login como ontem |
| Login diario | Atualizacao | Incrementa ofensiva, atualiza data e adiciona 1 ponto |
| Concluir missao | Atualizacao | Marca missao como concluida e adiciona pontos ao usuario |
| Resgatar item | Atualizacao | Desconta pontos e marca item como resgatado |
| Equipar item | Atualizacao | Atualiza `avatar.itemEquipado` |
| Interagir com avatar | Atualizacao | Incrementa felicidade do avatar em 5 |

## 14. Regras e limitacoes importantes

- Todos os dados ficam em memoria durante a execucao; ao fechar a aplicacao, o estado e perdido.
- Nao ha login por e-mail ou senha no Java; existe apenas cadastro inicial por nome.
- Nao ha persistencia em banco de dados.
- A ofensiva aumenta sempre que a aplicacao inicia, sem validar se ja houve login no dia.
- Pontos e ofensiva nao aceitam valores negativos nos setters.
- A felicidade do avatar fica limitada entre 0 e 100 apenas quando usada via setter ou via `interagir`.
- O sistema nao possui classe `Recompensa`; o resgate usa diretamente `Item`/`Acessorio`.
- O termo usado no Java e `pontos`; no Node-RED/Watson do projeto tambem aparecem `moedas`. Para migracao conversacional, e preciso decidir se pontos e moedas serao o mesmo saldo ou saldos diferentes.

## 15. Intencoes conversacionais sugeridas a partir do Java

| Fluxo Java | Intent sugerida | Acao Node-RED/BD sugerida |
|---|---|---|
| Cadastro inicial por nome | `cadastro_nome` | Identificar ou criar usuario |
| Login diario/ofensiva | `login_diario` | Consultar/atualizar ofensiva |
| Menu principal | `menu_principal` | Consultar status geral |
| Ver missoes | `ver_missoes` | Consultar missoes |
| Completar missao | `concluir_missao` | Atualizar progresso/conclusao de missao |
| Acessar loja | `loja` | Consultar itens disponiveis |
| Resgatar item | `resgatar_item` | Validar saldo e inserir inventario |
| Equipar acessorio | `equipar_item` | Atualizar item equipado do avatar |
| Interagir com avatar | `interagir_avatar` | Consultar avatar e/ou atualizar felicidade |
| Sair | `despedida` | Exibir resumo final |

## 16. Resumo de menus

### Menu principal

```text
1 - Ver missoes
2 - Acessar a loja
3 - Interagir com o avatar
0 - Sair
```

### Menu de missoes

```text
1 - Reciclar 3 itens (5 pontos)
2 - Compartilhar dica sustentavel (3 pontos)
3 - Economizar agua hoje (4 pontos)
0 - Voltar
```

### Menu da loja

```text
1 - Chapeu Verde (7 pontos)
2 - Camiseta Eco (9 pontos)
3 - Mochila Sustentavel (10 pontos)
4 - Oculos Reciclado (12 pontos)
5 - Pulseira Natural (6 pontos)
6 - Equipar acessorio no avatar
0 - Voltar
```

### Menu de equipar acessorio

Este menu e dinamico. Ele lista somente itens ja resgatados:

```text
1 - Chapeu Verde (Cabeca)
2 - Camiseta Eco (Corpo)
3 - Mochila Sustentavel (Costas)
4 - Oculos Reciclado (Rosto)
5 - Pulseira Natural (Pulso)
0 - Voltar
```

## 17. Pontos de migracao para o fluxo conversacional

Para representar fielmente o projeto Java no Watson/Node-RED:

- As mensagens completas devem ficar no Watson.
- O Node-RED deve apenas consultar ou alterar dados e substituir variaveis no template do Watson.
- Os fluxos de menu podem virar intents e acoes.
- As confirmacoes do Java (`JOptionPane.YES_NO_OPTION`) podem virar perguntas do Watson antes de acionar alteracoes no banco.
- Os estados booleanos dos itens resgatados devem virar registros de inventario no banco.
- As missoes concluidas devem virar registros de progresso/conclusao por usuario.
- O resumo final pode ser uma intent de despedida que consulta status, avatar e inventario.
