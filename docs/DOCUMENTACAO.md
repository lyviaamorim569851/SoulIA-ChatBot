# Documentacao tecnica - Soul AI App

## 1. Visao geral

O **Soul AI App** e um projeto academico que combina duas entregas principais:

- **Website institucional SoulAI/SoulUp**, feito com HTML, CSS e JavaScript puro, para apresentar a proposta do avatar inteligente, suas funcionalidades, integrantes, FAQ e contato.
- **Assistente conversacional SoulIA**, feito em Node-RED, integrado ao Telegram, IBM Watson Assistant, IBM Watson Speech to Text, IBM Watson Text to Speech e SQLite.

Na parte conversacional, o usuario interage pelo Telegram enviando texto ou audio. O Node-RED recebe a mensagem, identifica o tipo de entrada, envia o conteudo para o Watson Assistant, consulta o banco SQLite quando necessario e devolve somente os dados consultados. Saudacoes, explicacoes conversacionais e textos de atendimento devem ficar no Watson.

## 2. Objetivo do projeto

O projeto demonstra como uma solucao de assistente virtual pode:

- Receber mensagens de texto pelo Telegram.
- Receber mensagens de voz pelo Telegram.
- Converter audio do Telegram para um formato aceito pelo Watson.
- Transcrever audio para texto com IBM Watson Speech to Text.
- Interpretar a intencao do usuario com IBM Watson Assistant.
- Consultar dados de gamificacao em SQLite, como usuarios, missoes, acoes sustentaveis, recompensas, inventario, conversas e ofensivas.
- Responder o usuario por texto.
- Gerar resposta falada com IBM Watson Text to Speech.
- Centralizar o fluxo de automacao no Node-RED.

O website complementa a entrega explicando a proposta do SoulAI para a plataforma SoulUp: avatar inteligente, gamificacao, progresso, missoes, personalizacao e engajamento sustentavel.

## 3. Estrutura do repositorio

```text
SoulAiApp/
|-- Dockerfile
|-- docker-compose.yml
|-- package.json
|-- package-lock.json
|-- README.md
|-- DOCUMENTACAO.md
|-- .env.example
|-- docker/
|   `-- entrypoint.sh
|-- node-red/
|   |-- settings.js
|   |-- schema.sql
|   |-- flows_cred.json
|   `-- flows/
|       `-- flows.json
|-- workspace/
|   `-- database.db
|-- data/
|   `-- tmp/
|       |-- arquivos .oga temporarios
|       `-- arquivos .wav temporarios
|-- website/
|   |-- index.html
|   |-- README.md
|   |-- pages/
|   |   |-- sobre.html
|   |   |-- funcionalidades.html
|   |   |-- integrantes.html
|   |   |-- faq.html
|   |   `-- contato.html
|   `-- assets/
|       |-- css/
|       |-- js/
|       `-- media/
`-- entrega/
    |-- flows.json
    |-- membros.txt
    `-- script-video.txt
```

## 4. Stack tecnica

### Backend conversacional

| Camada | Tecnologia | Funcao |
|---|---|---|
| Automacao | Node-RED 4 | Orquestra todo o fluxo do bot |
| Runtime | Node.js 20 no Docker, Node >= 18 local | Executa Node-RED e dependencias |
| Mensageria | Telegram Bot API | Canal de entrada e saida do usuario |
| IA conversacional | IBM Watson Assistant V2 | Interpreta mensagens e retorna respostas/acoes |
| Voz para texto | IBM Watson Speech to Text | Transcreve audio enviado pelo usuario |
| Texto para voz | IBM Watson Text to Speech | Gera audio da resposta |
| Banco de dados | SQLite | Guarda dados de gamificacao, conversas e progresso do SoulAI |
| Audio | FFmpeg | Converte audio `.oga` do Telegram para `.wav` |
| Container | Docker e Docker Compose | Empacota ambiente, dependencias e volumes |

### Website

| Camada | Tecnologia | Funcao |
|---|---|---|
| Marcacao | HTML5 | Estrutura das paginas |
| Estilo | CSS3 | Layout, identidade visual e responsividade |
| Interacao | JavaScript puro | Menu mobile, slider, FAQ e validacao de formulario |
| Icones | Font Awesome | Iconografia da interface |
| Fonte | Google Fonts / Inter | Tipografia principal |
| Midia | Imagens e videos locais | Hero, mockup e fotos das integrantes |
| Chat web | Watson Assistant Web Chat | Widget do Watson embutido no site |

## 5. Dependencias Node.js

As dependencias principais estao em `package.json`:

```json
{
  "node-red": "^4.0.9",
  "node-red-contrib-telegrambot": "^17.1.3",
  "node-red-node-sqlite": "^1.1.0",
  "node-red-node-watson": "^0.10.4"
}
```

Scripts disponiveis:

| Script | Comando | Descricao |
|---|---|---|
| `npm start` | `node-red -u node-red` | Inicia o Node-RED usando a pasta `node-red` como userDir |
| `npm run dev` | `node-red -u node-red` | Mesmo comportamento do start |
| `npm run docker:build` | `docker compose build` | Constroi a imagem Docker |
| `npm run docker:up` | `docker compose up` | Sobe o container |
| `npm run docker:down` | `docker compose down` | Para e remove os containers do compose |

## 6. Configuracao de ambiente

O arquivo `.env.example` lista as variaveis esperadas:

```env
WATSON_ASSISTANT_APIKEY=
WATSON_ASSISTANT_URL=
WATSON_ASSISTANT_ID=
WATSON_STT_APIKEY=
WATSON_STT_URL=
WATSON_TTS_APIKEY=
WATSON_TTS_URL=
TELEGRAM_BOT_TOKEN=
NODE_RED_CREDENTIAL_SECRET=
PORT=1880
```

Observacoes importantes:

- As credenciais reais devem ficar no `.env`, nas credenciais do Node-RED ou em um mecanismo seguro de segredo.
- O arquivo `.env` nao deve ser commitado.
- O `NODE_RED_CREDENTIAL_SECRET` e usado para criptografar credenciais do Node-RED.
- O projeto tambem possui `node-red/flows_cred.json`, arquivo usado pelo Node-RED para credenciais dos nodes.

## 7. Como executar com Docker

O Docker e o caminho recomendado porque a imagem ja instala FFmpeg, SQLite e dependencias nativas.

```bash
cp .env.example .env
npm run docker:build
npm run docker:up
```

Depois, acesse:

```text
http://127.0.0.1:1880
```

O `docker-compose.yml` expoe a porta `${PORT:-1880}:1880`. Se `PORT` nao for definido, a porta local sera `1880`.

### Volumes Docker

| Origem | Destino no container | Finalidade |
|---|---|---|
| `./node-red/flows` | `/usr/src/app/node-red/flows` | Armazena `flows.json` |
| `./node-red/settings.js` | `/usr/src/app/node-red/settings.js` | Configuracao do Node-RED |
| `soulaiapp_cred` | `/usr/src/app/node-red/credentials` | Persiste `flows_cred.json` |
| `./data` | `/data` | Armazena arquivos temporarios de audio |
| `./workspace` | `/workspace` | Armazena o banco SQLite |

## 8. Como executar localmente

Para rodar fora do Docker:

```bash
cp .env.example .env
npm install --unsafe-perm
npm start
```

Requisitos locais:

- Node.js 18 ou superior.
- FFmpeg instalado no sistema.
- SQLite disponivel, se quiser inicializar/inspecionar o banco manualmente.
- Ajustar caminhos no fluxo se nao usar `/workspace/database.db` e `/data/tmp`.

## 9. Configuracao do Node-RED

O arquivo `node-red/settings.js` define:

| Configuracao | Valor | Descricao |
|---|---|---|
| `uiPort` | `process.env.PORT || 1880` | Porta do editor/runtime |
| `uiHost` | `NODE_RED_UI_HOST || "127.0.0.1"` | Host de bind |
| `flowFile` | `flows/flows.json` | Arquivo principal de fluxos |
| `flowFilePretty` | `true` | Mantem JSON formatado |
| `credentialSecret` | `NODE_RED_CREDENTIAL_SECRET || false` | Segredo de credenciais |
| `projects.enabled` | `false` | Recurso de projetos do Node-RED desativado |

No Docker, o compose define `NODE_RED_UI_HOST=0.0.0.0`, permitindo acesso ao editor de fora do container.

## 10. Banco de dados SQLite

O banco usado pelo fluxo fica em:

```text
/workspace/database.db
```

No host, esse arquivo e persistido em:

```text
workspace/database.db
```

O arquivo `node-red/schema.sql` foi atualizado a partir do DER em `docs/ER-banco.png`, com nomes traduzidos para portugues. Ele cria as seguintes tabelas:

```text
usuarios
avatares
acoes_sustentaveis
acoes_usuario
missoes
missoes_usuario
ofensivas_usuario
recompensas
recompensas_usuario
itens_avatar
inventario_usuario
conversas
mensagens_conversa
```

O schema tambem inclui dados demonstrativos:

```text
usuario-lyvia
usuario-demo-soulai
avatar-demo-soulai
missoes sustentaveis iniciais
acoes sustentaveis iniciais
itens de avatar iniciais
conversa demonstrativa
```

O usuario `Lyvia` foi populado com missoes, itens, recompensas, ofensiva e acoes realizadas. As acoes em `acoes_usuario` permitem calcular pontos, moedas e progresso de foguinho acumulados pelo usuario.

Principais relacionamentos:

| Origem | Relacionamento | Destino |
|---|---|---|
| `avatares.usuario_id` | pertence a | `usuarios.id` |
| `acoes_usuario.usuario_id` | pertence a | `usuarios.id` |
| `acoes_usuario.acao_sustentavel_id` | referencia | `acoes_sustentaveis.id` |
| `missoes_usuario.usuario_id` | pertence a | `usuarios.id` |
| `missoes_usuario.missao_id` | referencia | `missoes.id` |
| `ofensivas_usuario.usuario_id` | pertence a | `usuarios.id` |
| `conversas.usuario_id` | pertence a | `usuarios.id` |
| `mensagens_conversa.conversa_id` | pertence a | `conversas.id` |
| `recompensas_usuario.usuario_id` | pertence a | `usuarios.id` |
| `recompensas_usuario.recompensa_id` | referencia | `recompensas.id` |
| `inventario_usuario.usuario_id` | pertence a | `usuarios.id` |
| `inventario_usuario.item_avatar_id` | referencia | `itens_avatar.id` |

O `docker/entrypoint.sh` inicializa o banco automaticamente na primeira execucao, apenas se `/workspace/database.db` ainda nao existir.

## 11. Arquitetura geral do fluxo Node-RED

O fluxo principal esta em `node-red/flows/flows.json`, na aba:

```text
SoulIA - Telegram + Watson + BD + STT/TTS
```

Visao macro:

```mermaid
flowchart TD
    A[Telegram] --> B[Receber Telegram]
    B --> C{Tipo de mensagem}
    C -->|Texto| D[Entrada Texto]
    C -->|Audio| E[Entrada Audio]
    D --> F[Prepara Watson]
    E --> G[Baixar audio Telegram]
    G --> H[Salvar OGA temporario]
    H --> I[Converter OGA para WAV com FFmpeg]
    I --> J[Ler WAV convertido]
    J --> K[Watson Speech to Text]
    K --> L[Extrai texto do STT]
    L --> F
    F --> M[Watson Assistant V2]
    M --> N{Resposta tem acao?}
    N -->|Sim| O[Consultar SQLite]
    O --> P[Formata resposta BD]
    N -->|Nao| Q[Resposta direta do Watson]
    P --> R[Prepara TTS]
    Q --> R
    R --> S[Enviar texto Telegram]
    R --> T[Watson Text to Speech]
    T --> U[Montar audio Telegram]
    U --> V[Enviar audio Telegram]
```

## 12. Entrada pelo Telegram

### Node: `Receber Telegram`

Tipo: `telegram receiver`

Funcao:

- Recebe mensagens do bot Telegram chamado `SoulIA`.
- Esta configurado em modo `polling`.
- Pode receber entradas vindas diretamente do Telegram e tambem de um endpoint HTTP interno do proprio fluxo.

### Node: `Tipo de mensagem`

Tipo: `switch`

Regra:

- Se `msg.payload.type == "message"`, segue para fluxo de texto.
- Se `msg.payload.type == "voice"`, segue para fluxo de audio.

## 13. Fluxo de texto

### Node: `Entrada Texto`

Tipo: `function`

Responsabilidades:

- Copia `msg.payload.chatId` para `msg.chatId`.
- Extrai o texto de `msg.payload.content`.
- Usa `/start` como fallback tecnico quando o conteudo esta vazio.
- Encaminha a mensagem normalizada para o Watson.
- Nao envia saudacoes, confirmacoes ou textos proprios ao usuario.

### Node: `Prepara Watson`

Tipo: `function`

Responsabilidades:

- Garante que texto e audio entrem no Watson no mesmo formato.
- Mantem controle por chat usando chave `started:<chatId>` no contexto do fluxo.
- Marca se e a primeira interacao em `msg.isFirstInteraction`.
- Define `msg.payload` como texto limpo ou `/start`.

### Node: `Watson SoulIA`

Tipo: `watson-assistant-v2`

Responsabilidades:

- Envia a mensagem para o IBM Watson Assistant V2.
- Retorna texto, intents, contexto e campos `user_defined`.
- Usa multissessao ativada, permitindo conversas separadas por usuario/chat.

## 14. Fluxo de audio

### Node: `Entrada Audio`

Tipo: `function`

Responsabilidades:

- Identifica o `chatId`.
- Marca `msg.inputType = "audio"`.
- Cria caminhos temporarios baseados em chat e mensagem:

```text
/data/tmp/soulia_<chatId>_<messageId>.oga
/data/tmp/soulia_<chatId>_<messageId>.wav
```

- Usa `msg.payload.weblink` como URL de download do audio.
- Se nao houver URL, registra aviso tecnico e interrompe o ramo.
- Se houver URL, segue para baixar o audio sem enviar mensagem propria.

### Node: `Baixar Audio Telegram`

Tipo: `http request`

Responsabilidades:

- Faz `GET` na URL do audio.
- Retorna o conteudo como binario (`ret: bin`).

### Node: `Prepara Conversao WAV`

Tipo: `function`

Responsabilidades:

- Valida se o audio baixado e um `Buffer`.
- Define `msg.filename` com o caminho `.oga`.
- Monta argumentos do FFmpeg em `msg.ffmpegArgs`:

```bash
-nostdin -hide_banner -loglevel error -y -i "<arquivo.oga>" -ar 16000 -ac 1 "<arquivo.wav>"
```

Essa conversao gera WAV mono em 16 kHz, formato adequado para o STT.

### Node: `Salvar OGA temporario`

Tipo: `file`

Responsabilidades:

- Grava o binario baixado no caminho `msg.filename`.
- Cria diretorios se necessario.
- Sobrescreve arquivo existente.

### Node: `Converter OGA para WAV`

Tipo: `exec`

Responsabilidades:

- Executa `ffmpeg`.
- Recebe os argumentos de conversao via `msg.ffmpegArgs`.
- Envia stdout, stderr e codigo de retorno para saidas separadas.

### Node: `Valida Conversao WAV`

Tipo: `function`

Responsabilidades:

- Verifica `msg.rc.code`.
- Se o codigo for diferente de `0`, registra aviso tecnico e interrompe o ramo de audio.
- Se a conversao funcionou, define `msg.filename` para o `.wav`.

### Node: `Ler WAV convertido`

Tipo: `file in`

Responsabilidades:

- Le o arquivo WAV convertido como binario.
- Envia o buffer para preparacao do Watson STT.

### Node: `Prepara Audio Watson WAV`

Tipo: `function`

Responsabilidades:

- Valida se o WAV lido e um `Buffer`.
- Define header:

```json
{
  "Content-Type": "audio/wav"
}
```

- Se houver falha de leitura, responde pedindo novo envio ou texto.

### Node: `Speech to Text`

Tipo: `watson-speech-to-text`

Configuracao observada:

- Idioma: `pt-BR`.
- Modelo: broadband.
- Entrada: audio WAV.
- `payload-response: false`, ou seja, a transcricao pode vir em `msg.transcription` ou `msg.fullresult`.

### Node: `Extrai texto do STT`

Tipo: `function`

Responsabilidades:

- Tenta extrair a transcricao em varias estruturas possiveis:
  - `msg.transcription`
  - `msg.fullresult.results[0].alternatives[0].transcript`
  - `msg.payload.results[0].alternatives[0].transcript`
  - `msg.payload` como string
- Se nao conseguir entender, registra aviso tecnico e interrompe o ramo de audio.

- Se conseguir, coloca:

```text
msg.originalText = texto transcrito
msg.payload = texto transcrito
```

Depois disso, audio e texto seguem o mesmo caminho para o Watson Assistant.

## 15. Interpretacao da resposta do Watson

### Node: `Interpreta Resposta Watson`

Tipo: `function`

Esse e o node central da regra de negocio.

Responsabilidades:

1. Extrair textos retornados pelo Watson:

```js
watson.output.generic
```

Somente itens com `response_type === "text"` entram na resposta.

2. Extrair a acao definida no contexto do Watson, quando existir:

```js
context.skills[...].user_defined.acao_consulta
context.skills[...].user_defined.acao
context.skills[...].user_defined.action
```

3. Ler templates e acoes vindos do Watson.

O arquivo recomendado para importacao e `SoulIA-dialog-java-db.json`, criado a partir do app Java em `apps/Challenge`. Nele, cada dialogo que precisa de banco envia:

```json
{
  "acao": "consultar_missoes",
  "template_resposta": "Estas sao suas missoes:\\n{{missoes}}"
}
```

O Watson e responsavel pela linguagem natural. O Node-RED apenas executa o SQL correspondente e substitui variaveis no formato `{{nome_variavel}}`.

Ao iniciar, o dialogo de boas-vindas pede o e-mail cadastrado. Quando o usuario responde, por exemplo `lyvia@soulai.com`, o Watson aciona `identificar_usuario`. O Node-RED busca esse e-mail em `usuarios`, salva o `usuario_id` no contexto do chat e usa esse usuario nas proximas consultas.

Variaveis principais suportadas:

| Variavel | Origem |
|---|---|
| `{{nome_usuario}}` | `usuarios.nome` |
| `{{nivel_usuario}}` | `usuarios.nivel` |
| `{{xp_usuario}}` | `usuarios.xp` |
| `{{moedas_usuario}}` | `usuarios.moedas` |
| `{{dias_foguinho}}` | `ofensivas_usuario.dias_atuais` |
| `{{progresso_foguinho}}` | `ofensivas_usuario.progresso_diario` |
| `{{pontos_acoes}}` | soma de `acoes_usuario.xp_ganho` |
| `{{moedas_acoes}}` | soma de `acoes_usuario.moedas_ganhas` |
| `{{foguinho_acoes}}` | soma de `acoes_usuario.ofensiva_ganha` |
| `{{missoes}}` | lista formatada de `missoes` + `missoes_usuario` |
| `{{recompensas}}` | lista formatada de `recompensas` + `recompensas_usuario` |
| `{{itens_avatar}}` | lista formatada de `itens_avatar` + `inventario_usuario` |
| `{{item_equipado}}` | item equipado em `inventario_usuario` |
| `{{avatar_nome}}` | `avatares.nome` |
| `{{avatar_humor}}` | `avatares.humor` |
| `{{nivel_relacionamento}}` | `avatares.nivel_relacionamento` |
| `{{acoes_sustentaveis}}` | lista formatada de `acoes_sustentaveis` |

4. Quando o dialogo exportado nao envia `acao`, mapear o intent principal retornado pelo Watson:

| Intent Watson | Consulta no Node-RED | Fonte no banco |
|---|---|---|
| `#missoes` | `consultar_missoes` | `missoes` + `missoes_usuario` |
| `#recompensas` | `consultar_recompensas` | `recompensas` + `recompensas_usuario` + `usuarios` |
| `#streak_foguinho` | `consultar_ofensiva` | `ofensivas_usuario` + `usuarios` |
| `#personalizar_avatar` | `consultar_avatar` | `avatares` + `itens_avatar` + `inventario_usuario` |
| `#dicas_sustentabilidade` | `consultar_dicas` | `acoes_sustentaveis` |

As entidades do Watson tambem sao usadas como filtros seguros:

| Entidade Watson | Uso |
|---|---|
| `@tipo_missao` | Filtra missao diaria, semanal ou sustentavel |
| `@recompensa_tipo` | Filtra desconto, pontos ou item exclusivo |
| `@item_avatar` | Filtra acessorio, roupa ou skin |
| `@acao_sustentavel` | Filtra agua, energia, plantio ou reciclagem |

5. Normalizar a acao:

```text
"consultar missoes" -> "consultar_missoes"
```

6. Decidir o caminho:

- Se houve erro ou resposta vazia: registra aviso tecnico e nao cria texto proprio.
- Se ha uma acao: prepara consulta SQLite.
- Se nao ha acao: responde diretamente com o texto vindo do Watson.

### Acoes reconhecidas

O fluxo reconhece principalmente:

| Acao | Comportamento |
|---|---|
| `consultar_missoes` | Consulta missoes disponiveis e progresso do usuario |
| `consultar_recompensas` | Consulta recompensas disponiveis, saldo e itens ja resgatados |
| `consultar_avatar` | Consulta avatar, moedas, itens disponiveis e inventario |
| `consultar_dicas` | Consulta acoes sustentaveis cadastradas |
| `consultar_perfil` | Consulta perfil, XP, moedas e avatar do usuario |
| `consultar_ofensiva` | Consulta ofensiva e progresso diario |
| outra acao | Pode responder direto pelo Watson ou consultar uma visao especifica do modelo SoulAI |

### Consulta montada

Com o novo modelo, as consultas devem usar as tabelas traduzidas do DER. Exemplos:

```sql
SELECT titulo, descricao, recompensa_xp, recompensa_moedas
FROM missoes
WHERE ativa = 1;
```

```sql
SELECT u.nome, u.nivel, u.xp, u.moedas, a.nome AS avatar, a.humor
FROM usuarios u
LEFT JOIN avatares a ON a.usuario_id = u.id
WHERE u.id = 'usuario-demo-soulai';
```

O usuario demonstrativo criado pelo schema e `usuario-demo-soulai`.

## 16. Consulta ao banco e formatacao

### Node: `Consultar BD`

Tipo: `sqlite`

Configuracao:

- Banco: `/workspace/database.db`
- Modo: `RWC`
- Query: `msg.topic`

Funcao:

- Executa a query montada em `Interpreta Resposta Watson`.
- Retorna linhas em `msg.payload`.

### Node: `Formata Resposta BD`

Tipo: `function`

Responsabilidades:

- Verifica se `msg.payload` contem linhas.
- Formata os registros retornados do modelo SoulAI como dados.
- Para consulta de missoes, pode montar:

```text
missoes:
- titulo: <titulo>
  descricao: <descricao>
  recompensa_pontos: <recompensa_xp>
  recompensa_moedas: <recompensa_moedas>
```

- Para consulta de perfil, pode montar:

```text
usuario: <nome>
nivel: <nivel>
xp: <xp>
moedas: <moedas>
avatar_nome: <avatar>
avatar_humor: <humor>
```

- Se nada for encontrado, retorna um resultado vazio:

```text
resultado: []
```

## 17. Saida por texto e audio

### Node: `Prepara TTS`

Tipo: `function`

Responsabilidades:

- Garante um texto final em `msg.ttsText`.
- Cria duas mensagens:
  - Uma para envio imediato em texto.
  - Outra para gerar audio no Watson Text to Speech.

Saidas:

- Saida 1: `Enviar Texto Telegram`.
- Saida 2: `Text to Speech`.

### Node: `Enviar Texto Telegram`

Tipo: `telegram sender`

Responsabilidades:

- Envia mensagem de texto ao usuario.
- Recebe payload no formato:

```js
{
  chatId: msg.chatId,
  type: "message",
  content: "texto da resposta"
}
```

### Node: `Text to Speech`

Tipo: `watson-text-to-speech`

Configuracao observada:

- Idioma: `pt-BR`.
- Voz: `pt-BR_IsabelaV3Voice`.
- Formato: `audio/ogg;codecs=opus`.

Responsabilidades:

- Recebe o texto da resposta.
- Gera audio falado.

### Node: `Monta Saida Audio Telegram`

Tipo: `function`

Responsabilidades:

- Pega o audio gerado em `msg.speech`.
- Monta payload:

```js
{
  chatId: msg.chatId,
  type: "voice",
  content: msg.speech
}
```

### Node: `Enviar Audio Telegram`

Tipo: `telegram sender`

Responsabilidades:

- Envia a resposta em audio como mensagem de voz no Telegram.

## 18. Endpoint HTTP auxiliar

O fluxo tambem possui um endpoint:

```text
POST /telegram/updates
```

Nodes envolvidos:

- `Receber updates Express` (`http in`)
- `ACK Express` (`function`)
- `Responder Express` (`http response`)

Esse endpoint repassa o payload recebido para o node `Receber Telegram` e responde:

```json
{ "ok": true }
```

Na configuracao atual, o bot esta em modo `polling`; portanto, esse endpoint funciona como caminho auxiliar/integracao alternativa, nao como webhook principal.

## 19. Tratamento de erros e debug

### Node: `Capturar Erros`

Tipo: `catch`

Responsabilidades:

- Captura erros gerados em qualquer node do fluxo.
- Registra o erro para debug. O fluxo nao cria mensagem amigavel propria.

### Node: `Mensagem de Erro Amigavel`

Tipo: `function`

Apesar do nome historico do node, a funcao atual apenas registra o erro e retorna `null`. Ela nao envia texto ao Telegram.

### Nodes de debug

O fluxo contem debug para:

- Entrada Telegram.
- Request Watson.
- Retorno bruto Watson.
- Retorno SQLite.
- Saida texto.
- Saida audio.
- Audio baixado.
- Erros/saida do FFmpeg.
- Resultado do STT.

Esses nodes ajudam durante apresentacao, testes e manutencao.

## 20. Website institucional

O website fica na pasta `website/`.

### Paginas

| Arquivo | Funcao |
|---|---|
| `website/index.html` | Home com hero, video do avatar, resumo do projeto e cards |
| `website/pages/sobre.html` | Explica SoulUp + SoulAI, objetivo, solucao proposta e foguinho progressivo |
| `website/pages/funcionalidades.html` | Mostra fluxo de uso, missoes, acoes e progresso |
| `website/pages/integrantes.html` | Lista integrantes, RM, turma e links |
| `website/pages/faq.html` | Perguntas frequentes em formato interativo |
| `website/pages/contato.html` | Formulario de contato com validacao e modal |

### JavaScript do site

Arquivo:

```text
website/assets/js/script.js
```

Funcionalidades:

- Altera o fundo do cabecalho da home ao rolar a pagina.
- Abre e fecha o menu mobile.
- Controla o slider de cards da home.
- Controla as perguntas do FAQ.
- Valida formulario de contato:
  - nome obrigatorio;
  - e-mail com `@` e `.`;
  - assunto obrigatorio;
  - mensagem obrigatoria;
  - modal de sucesso com redirecionamento.

### Watson Web Chat no site

O `website/index.html` inclui configuracao do Watson Assistant Web Chat:

```js
window.watsonAssistantChatOptions = {
  integrationID: "...",
  region: "https://integrations.us-east.assistant.watson.appdomain.cloud",
  serviceInstanceID: "...",
  onLoad: async (instance) => {
    await instance.render();
  }
};
```

Esse chat web e separado do fluxo Telegram/Node-RED, mas usa Watson Assistant para oferecer uma experiencia de conversa dentro do site.

## 21. Fluxo de dados completo

### Texto

```text
Usuario no Telegram
-> Telegram Receiver
-> Switch: message
-> Entrada Texto
-> Prepara Watson
-> Watson Assistant
-> Interpreta Resposta Watson
-> Resposta direta ou SQLite
-> Prepara TTS
-> Telegram texto
-> Watson TTS
-> Telegram audio
```

### Audio

```text
Usuario envia voz no Telegram
-> Telegram Receiver
-> Switch: voice
-> Entrada Audio
-> HTTP Request baixa audio
-> Salva OGA
-> FFmpeg converte OGA para WAV 16 kHz mono
-> Le WAV
-> Watson STT transcreve
-> Extrai texto
-> Prepara Watson
-> Watson Assistant
-> Interpreta Resposta Watson
-> Resposta direta ou SQLite
-> Prepara TTS
-> Telegram texto
-> Watson TTS
-> Telegram audio
```

## 22. Funcionalidades implementadas

### No assistente SoulIA

- Atendimento via Telegram.
- Entrada de texto.
- Entrada de audio.
- Confirmacao imediata ao receber texto/audio.
- Conversao de audio com FFmpeg.
- Transcricao de voz em portugues brasileiro.
- Interpretacao de intencoes no Watson Assistant.
- Consulta de usuarios, XP, moedas e nivel.
- Consulta de missoes, progresso e recompensas.
- Consulta de acoes sustentaveis, itens de avatar, inventario e ofensivas.
- Resposta textual.
- Resposta em audio.
- Banco SQLite persistente.
- Inicializacao automatica de schema no Docker.
- Tratamento de erros.
- Debugs para desenvolvimento.

### No website SoulAI

- Home institucional com hero em video.
- Menu responsivo.
- Pagina sobre a solucao.
- Pagina de funcionalidades.
- Cards/slider de experiencia.
- FAQ interativo.
- Pagina de integrantes.
- Pagina de contato.
- Validacao client-side do formulario.
- Modal de sucesso no contato.
- Widget do Watson Assistant Web Chat.
- Responsividade para diferentes tamanhos de tela.

## 23. Pontos de atencao tecnica

### Credenciais

O projeto depende de credenciais sensiveis do Telegram e IBM Watson. Elas devem ser protegidas:

- Nao commitar `.env`.
- Nao commitar tokens reais em `flows.json`.
- Preferir credenciais criptografadas pelo Node-RED.
- Definir `NODE_RED_CREDENTIAL_SECRET`.
- Rotacionar chaves se alguma credencial tiver sido exposta em historico Git.

### SQL

Em versoes produtivas, consultas montadas dinamicamente devem validar entradas do usuario ou usar parametros. Isso reduz risco de SQL injection e evita consultas fora do modelo esperado.

### Arquivos temporarios

Os audios ficam em `/data/tmp`. O fluxo cria `.oga` e `.wav`, mas nao remove automaticamente os arquivos antigos. Em producao, seria bom adicionar limpeza periodica.

### Separacao entre site e bot

O site usa Watson Web Chat diretamente. O bot Telegram usa Node-RED + Watson. Sao duas experiencias conversacionais relacionadas ao projeto, mas tecnicamente separadas.

## 24. Exemplo de demonstracao

1. Subir o projeto com Docker.
2. Abrir Node-RED em `http://127.0.0.1:1880`.
3. Conferir se o fluxo `SoulIA - Telegram + Watson + BD + STT/TTS` esta implantado.
4. Abrir conversa com o bot SoulIA no Telegram.
5. Enviar uma mensagem de texto, por exemplo:

```text
Quais missoes eu tenho hoje?
```

6. Verificar resposta com dados de missoes, perfil ou progresso do modelo SoulAI.
7. Enviar um audio perguntando por missoes, recompensas, avatar ou ofensiva.
8. Observar no Node-RED:
   - download do audio;
   - conversao com FFmpeg;
   - transcricao no STT;
   - envio ao Watson Assistant;
   - consulta SQLite;
   - resposta em texto e audio.

## 25. Arquivos principais para manutencao

| Arquivo | Quando mexer |
|---|---|
| `node-red/flows/flows.json` | Alterar fluxo do bot, nodes, regras e integracoes |
| `node-red/settings.js` | Alterar configuracao do Node-RED |
| `node-red/schema.sql` | Alterar estrutura inicial do banco |
| `docker/entrypoint.sh` | Alterar inicializacao do container |
| `docker-compose.yml` | Alterar portas, volumes e variaveis do container |
| `Dockerfile` | Alterar imagem, pacotes do sistema e build |
| `package.json` | Alterar scripts e dependencias Node |
| `website/index.html` | Alterar home |
| `website/pages/*.html` | Alterar paginas internas |
| `website/assets/css/*.css` | Alterar visual/responsividade |
| `website/assets/js/script.js` | Alterar interacoes do frontend |

## 26. Resumo final

O Soul AI App mostra uma arquitetura completa de assistente virtual academico:

- O **website** apresenta a proposta SoulAI/SoulUp para usuarios e avaliadores.
- O **Node-RED** orquestra o fluxo de conversa.
- O **Telegram** funciona como canal de atendimento.
- O **Watson Assistant** interpreta a intencao do usuario.
- O **Watson Speech to Text** permite entrada por voz.
- O **Watson Text to Speech** permite resposta falada.
- O **SQLite** guarda dados de usuarios, gamificacao, missoes, recompensas, inventario, ofensivas e conversas.
- O **Docker** facilita execucao e reproducibilidade.

Essa combinacao entrega uma prova de conceito funcional de chatbot multimodal, com texto, voz, inteligencia artificial, consulta a banco de dados e interface institucional de apoio.
