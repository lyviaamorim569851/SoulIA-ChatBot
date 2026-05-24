# Soul AI App

Projeto academico com duas frentes:

- **SoulIA**, um assistente conversacional em Node-RED integrado a Telegram, IBM Watson e SQLite.
- **SoulAI/SoulUp Website**, um site institucional em HTML, CSS e JavaScript para apresentar a proposta do avatar inteligente.

A documentacao tecnica completa esta em [docs/DOCUMENTACAO.md](/Users/rodrigopaixao/Projects/Lyvia/SoulAiApp/docs/DOCUMENTACAO.md). Ela explica stack, funcionalidades, arquitetura, banco de dados e o fluxo Node-RED em detalhes.

## Stack

| Camada | Tecnologia |
|---|---|
| Automacao | `node-red` |
| Telegram | `node-red-contrib-telegrambot` |
| IBM Watson Assistant/STT/TTS | `node-red-node-watson` |
| Banco de dados | `node-red-node-sqlite` + SQLite |
| Conversao de audio | FFmpeg |
| Container | Docker + Docker Compose |
| Website | HTML5, CSS3 e JavaScript puro |

## Estrutura principal

```text
node-red/              Fluxos, settings e schema SQLite
website/               Site institucional SoulAI/SoulUp
workspace/             Banco SQLite persistido localmente
data/tmp/              Audios temporarios do Telegram
docker/entrypoint.sh   Inicializacao do container
DOCUMENTACAO.md        Documentacao tecnica completa
```

## Pre-requisitos

Para rodar com Docker:

- Docker
- Docker Compose

Para rodar localmente sem Docker:

- Node.js 18 ou superior
- npm
- FFmpeg instalado no sistema
- SQLite, opcional para inspecionar/inicializar banco manualmente

## Configuracao

Crie o arquivo `.env` a partir do exemplo:

```bash
cp .env.example .env
```

Depois preencha as credenciais:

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

O fluxo Node-RED usa essas variaveis para Watson Assistant, Speech-to-Text e Text-to-Speech. O token do Telegram tambem deve ficar fora do `flows.json`; configure o bot node pelo editor do Node-RED usando `TELEGRAM_BOT_TOKEN`/credencial do ambiente, mantendo `NODE_RED_CREDENTIAL_SECRET` definido para criptografar credenciais.

## Rodando com Docker

Este e o modo recomendado, porque a imagem ja inclui FFmpeg, SQLite e dependencias nativas.

```bash
npm run docker:build
npm run docker:up
```

Abra o Node-RED em:

```text
http://127.0.0.1:1880
```

Para parar:

```bash
npm run docker:down
```

No primeiro start, o container cria `/workspace/database.db` usando `node-red/schema.sql`, caso o banco ainda nao exista.

## Rodando localmente

Instale as dependencias:

```bash
npm install --unsafe-perm
```

Garanta que o FFmpeg esteja disponivel:

```bash
ffmpeg -version
```

Se ainda nao existir banco local, inicialize com:

```bash
mkdir -p workspace
sqlite3 workspace/database.db < node-red/schema.sql
```

Importante: o fluxo Node-RED esta configurado para usar estes caminhos de container:

```text
/workspace/database.db
/data/tmp/
```

Ao rodar localmente, voce pode:

- ajustar os caminhos em `node-red/flows/flows.json` para apontar para `workspace/database.db` e `data/tmp`; ou
- criar caminhos equivalentes no sistema local, se preferir manter a configuracao igual ao Docker.

Depois inicie o Node-RED:

```bash
npm start
```

Abra:

```text
http://127.0.0.1:1880
```

## Rodando o website

O site e estatico. Para abrir diretamente no navegador:

```text
website/index.html
```

Opcionalmente, sirva a pasta com um servidor local:

```bash
python3 -m http.server 4173 --directory website
```

Depois acesse:

```text
http://127.0.0.1:4173
```

## Fluxo Node-RED resumido

```text
Telegram
-> identifica texto ou audio
-> texto vai direto para Watson Assistant
-> audio e baixado, convertido com FFmpeg e transcrito com Watson STT
-> Watson Assistant interpreta a intencao
-> Node-RED interpreta context.acao/context.template_resposta
-> Node-RED consulta ou atualiza o SQLite quando necessario
-> Node-RED substitui variaveis do template vindo do Watson
-> gera audio com Watson TTS
-> envia texto e audio pelo Telegram para o chatId original
```

O fluxo aceita mensagens de texto e voz. Voz do Telegram costuma chegar em OGG/Opus; a imagem Docker ja inclui FFmpeg e converte o audio para WAV antes de enviar ao Watson Speech-to-Text.

O Telegram e o Webchat oficial usam pontos de entrada diferentes, mas devem seguir o mesmo contrato de conversa: o Watson identifica a intencao, envia `acao` e templates, e o Node-RED apenas executa banco/interpolacao. Quando uma acao nova for adicionada, mantenha o mesmo nome de `acao`, os mesmos placeholders e os mesmos templates nos dois caminhos.

As principais acoes que o Watson pode enviar em `context.acao` sao:

| Acao Watson | Responsabilidade no Node-RED |
|---|---|
| `identificar_usuario` | localizar usuario pelo identificador informado e guardar a sessao do chat |
| `cadastrar_usuario` | criar usuario por e-mail unico e inicializar avatar |
| `consultar_status` | buscar usuario, pontos/moedas, foguinho e avatar |
| `consultar_missoes` | listar missoes e progresso |
| `concluir_missao` | marcar missao como concluida e acumular XP, moedas e foguinho |
| `consultar_loja` | listar itens da loja e saldo |
| `resgatar_item` | comprar item de avatar usando moedas |
| `equipar_item` | comprar se necessario e equipar item no avatar |
| `consultar_inventario` | listar itens comprados |
| `consultar_avatar` | buscar avatar, humor e item equipado |
| `interagir_avatar` | atualizar relacionamento do avatar e concluir a missao relacionada |
| `consultar_recompensas` | listar recompensas e status de resgate |
| `resgatar_recompensa` | resgatar recompensa usando moedas |
| `consultar_dicas` | listar acoes sustentaveis disponiveis |
| `registrar_acao_sustentavel` | registrar acao sustentavel e acumular XP, moedas e foguinho |
| `consultar_ofensiva` | buscar login diario/foguinho |
| `encerrar_sessao` | limpar contexto local do chat |
| `reiniciar_conversa` | limpar contexto local e reiniciar a sessao do Watson |

Veja a explicacao completa em [DOCUMENTACAO.md](/Users/rodrigopaixao/Projects/Lyvia/SoulAiApp/docs/DOCUMENTACAO.md).

## Watson Dialog

O arquivo recomendado para importacao no Watson Assistant e:

```text
SoulIA-assistant-telegram-node-red-v1.json
```

Ele foi baseado no app Java em `apps/Challenge` e contem intents, entidades, templates e acoes para inicio de conversa, cadastro/identificacao, login diario, menu principal, missoes, loja, inventario, itens de avatar, recompensas, acoes sustentaveis, foguinho, status, reinicio e encerramento.

Para importar:

1. Abra o Watson Assistant.
2. Crie ou abra o Assistant usado pelo Node-RED.
3. Importe `SoulIA-assistant-telegram-node-red-v1.json`.
4. Publique a versao/ambiente do Assistant.
5. Copie o ID para `WATSON_ASSISTANT_ID` no `.env`.

Na base atual, o identificador de usuario ainda e o e-mail cadastrado no SQLite. Para teste rapido, use:

```text
lyvia@soulai.com
```

O Node-RED procura esse e-mail em `usuarios`, salva o `usuario_id` na sessao do chat e usa esse usuario nas consultas seguintes.

As respostas usam variaveis como:

```text
{{nome_usuario}}
{{missoes}}
{{moedas_usuario}}
{{itens_avatar}}
{{recompensas}}
{{acoes_sustentaveis}}
```

O Watson define a linguagem natural e o Node-RED apenas executa a consulta SQL indicada em `context.acao`, substituindo essas variaveis com os dados do SQLite.

## Telegram

O projeto usa `node-red-contrib-telegrambot`. Em desenvolvimento local, use polling pelo proprio node do Telegram. Para webhook em ambiente publico:

```bash
curl -s "https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/setWebhook?url=https://SEU_DOMINIO/telegram/webhook"
```

Confirme no editor do Node-RED qual endpoint esta configurado no receiver node antes de registrar o webhook. Se estiver usando polling, remova o webhook:

```bash
curl -s "https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/deleteWebhook"
```

## Watson Web Chat com Node-RED

Para o Watson Web Chat oficial usar o mesmo banco SQLite do Telegram, use este desenho:

```text
Widget oficial IBM -> Watson Assistant -> webhook main_webhook -> Node-RED -> SQLite -> Watson -> Widget
```

O arquivo `SoulIA-dialog-java-db-v2.json` ja esta preparado para isso. Os nos que precisam do banco chamam `main_webhook`, enviam os templates de resposta do proprio Watson e mostram para o usuario o campo `output_text` retornado pelo Node-RED.

Importante: o Node-RED nao deve definir a linguagem da conversa. Ele apenas consulta/altera o SQLite, monta listas e interpola variaveis em templates recebidos do Watson, como `{{nome_usuario}}`, `{{missoes}}` e `{{moedas_usuario}}`.

No Watson, configure o webhook principal do dialogo para chamar o endpoint do Node-RED:

```text
POST https://SEU_DOMINIO/watson/action
```

Em ambiente local:

```text
POST http://127.0.0.1:1880/watson/action
```

Envie no corpo JSON os campos que o Node-RED precisa executar:

```json
{
  "session_id": "<? $system.session_id ?>",
  "acao": "identificar_usuario",
  "texto_usuario": "<? input.text ?>",
  "email_usuario": "<? @sys-email.literal ?>",
  "template_resposta": "Achei seu perfil, {{nome_usuario}}...",
  "template_sem_resultado": "Não encontrei nenhum perfil para {{email_informado}}...",
  "template_email_invalido": "Não consegui reconhecer um e-mail válido..."
}
```

Para acoes autenticadas, mantenha o mesmo `session_id` e envie a acao:

```json
{
  "session_id": "<? $system.session_id ?>",
  "acao": "consultar_status"
}
```

Para equipar item, envie tambem o item reconhecido e o texto do usuario. O Node-RED usa o item da entidade quando vier preenchido, e tambem consegue extrair de frases como `quero equipar com Mochila digital`:

```json
{
  "session_id": "<? $system.session_id ?>",
  "acao": "equipar_item",
  "texto_usuario": "<? input.text ?>",
  "item_escolhido": "<? @item_avatar ?>",
  "item_escolhido_literal": "<? @item_avatar.literal ?>",
  "template_resposta": "Pronto, equipei {{item_nome}} no avatar {{avatar_nome}}.",
  "template_saldo_insuficiente": "Ainda não dá para equipar {{item_nome}}..."
}
```

O endpoint responde com `variables`, `context`, `output.generic` e `output_text`. No dialogo, a resposta dos nos de banco usa:

```text
<? $webhook_result_nome_do_no.output_text ?>
```

Se importar o JSON em outro Assistant, confirme depois da importacao que o webhook `main_webhook` continua apontando para sua URL publica do Node-RED.

### Webchat orquestrado pelo Node-RED

Se a ideia for usar exatamente o mesmo fluxo do Telegram, o canal web deve enviar mensagens para o Node-RED, e nao direto para o widget oficial da IBM. O endpoint criado para isso e:

```text
POST /webchat/message
```

Exemplo local:

```bash
curl -s -X POST http://127.0.0.1:1880/webchat/message \
  -H 'Content-Type: application/json' \
  -d '{"sessionId":"web-demo","text":"oi"}'
```

Resposta:

```json
{
  "sessionId": "web-demo",
  "reply": "Oi, eu sou a SoulIA...",
  "text": "Oi, eu sou a SoulIA...",
  "metadata": {},
  "variables": {}
}
```

Com ngrok, use a URL publica:

```text
https://SEU_NGROK.ngrok-free.dev/webchat/message
```

Esse caminho faz:

```text
Site/Webchat -> Node-RED -> Watson Assistant -> Node-RED -> SQLite -> Node-RED -> Site/Webchat
```

Assim, Telegram e Webchat compartilham a mesma orquestracao, sessoes, templates, acoes e banco de dados.

## Como testar

1. Suba o ambiente com `npm run docker:build` e `npm run docker:up`.
2. Abra `http://127.0.0.1:1880` e confirme que os nodes Watson/Telegram estao com credenciais preenchidas por ambiente.
3. Envie `/start` ou `reiniciar conversa` no Telegram.
4. Quando o Watson pedir identificacao, envie `lyvia@soulai.com`.
5. Teste texto com `ver missões`, `loja`, `inventário`, `ver meu status`, `interagir com avatar` e `encerrar`.
6. Teste voz enviando um audio curto no Telegram; o fluxo deve baixar o arquivo, converter com FFmpeg, transcrever com Watson STT, consultar o Assistant, gerar TTS e responder com texto e audio.

Se alguma etapa tecnica falhar, o fluxo tenta responder:

```text
Desculpe, tive um problema ao processar sua mensagem. Pode tentar novamente?
```

## Banco de dados

O banco foi atualizado a partir do DER em `docs/ER-banco.png`, com nomes traduzidos para portugues. O schema fica em `node-red/schema.sql` e o arquivo SQLite local fica em `workspace/database.db`.

Tabelas principais:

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

O schema inclui dados demonstrativos para:

```text
usuario-lyvia
usuario-demo-soulai
avatar-demo-soulai
missoes sustentaveis iniciais
itens de avatar iniciais
conversa demonstrativa
```

O usuario `Lyvia` possui missoes, inventario, recompensas, ofensiva e acoes realizadas populadas para permitir calculo de pontuacao e progresso no chat.

## Credenciais e seguranca

- Nao commite `.env`.
- Nao exponha tokens do Telegram ou API keys do Watson.
- Use `NODE_RED_CREDENTIAL_SECRET` para criptografar credenciais do Node-RED.
- Se alguma chave real tiver sido exposta, rotacione a chave no provedor.
