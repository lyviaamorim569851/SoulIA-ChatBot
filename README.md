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

Tambem e possivel configurar credenciais diretamente pelo editor do Node-RED. Defina `NODE_RED_CREDENTIAL_SECRET` para criptografar credenciais do Node-RED.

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
-> Node-RED mapeia a intent para uma consulta SQLite
-> envia resposta em texto pelo Telegram
-> gera audio com Watson TTS
-> envia resposta em voz pelo Telegram
```

Mapeamento principal do `SoulIA-dialog.json`:

| Intent Watson | Consulta no banco |
|---|---|
| `#missoes` | Missoes disponiveis e progresso do usuario |
| `#recompensas` | Recompensas, saldo e resgates |
| `#streak_foguinho` | Ofensiva/foguinho e progresso diario |
| `#personalizar_avatar` | Avatar, itens disponiveis e inventario |
| `#dicas_sustentabilidade` | Acoes sustentaveis e dicas |

Veja a explicacao completa em [DOCUMENTACAO.md](/Users/rodrigopaixao/Projects/Lyvia/SoulAiApp/docs/DOCUMENTACAO.md).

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
usuario-demo-soulai
avatar-demo-soulai
missoes sustentaveis iniciais
itens de avatar iniciais
conversa demonstrativa
```

## Credenciais e seguranca

- Nao commite `.env`.
- Nao exponha tokens do Telegram ou API keys do Watson.
- Use `NODE_RED_CREDENTIAL_SECRET` para criptografar credenciais do Node-RED.
- Se alguma chave real tiver sido exposta, rotacione a chave no provedor.
