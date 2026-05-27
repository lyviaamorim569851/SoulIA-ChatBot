// SoulAI Chat Widget - Tema Dark (igual ao Watson Assistant)
const NODERED_URL = "https://reacquire-osmosis-skid.ngrok-free.dev/webchat/message";
let sessionId = "web-" + Math.random().toString(36).substring(2, 10);

function criarWidget() {
  const widget = document.createElement("div");
  widget.id = "soulai-widget";
  widget.innerHTML = `
    <div id="soulai-chat">
      <div id="soulai-header">
        <img src="./assets/media/icone.png" alt="SoulAI" id="soulai-avatar" />
        <span id="soulai-nome">SoulIA</span>
        <button id="soulai-fechar" aria-label="Fechar chat">▼</button>
      </div>

      <div id="soulai-messages"></div>

      <div id="soulai-input-area">
        <input
          type="text"
          id="soulai-input"
          placeholder="Type something..."
          aria-label="Campo de mensagem"
          maxlength="300"
        />
        <button id="soulai-send" aria-label="Enviar mensagem">
          <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
            <line x1="22" y1="2" x2="11" y2="13"></line>
            <polygon points="22 2 15 22 11 13 2 9 22 2"></polygon>
          </svg>
        </button>
      </div>

      <div id="soulai-footer">Built with Node-RED + Watson</div>
    </div>

    <button id="soulai-toggle" aria-label="Abrir chat SoulAI">
      <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
        <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
      </svg>
    </button>
  `;
  document.body.appendChild(widget);
  injetarEstilos();
  bindEventos();
  mostrarBoasVindas();
}

function injetarEstilos() {
  const style = document.createElement("style");
  style.textContent = `
    #soulai-widget {
      position: fixed;
      bottom: 24px;
      right: 24px;
      z-index: 9999;
      font-family: 'IBM Plex Sans', 'Inter', sans-serif;
      display: flex;
      flex-direction: column;
      align-items: flex-end;
      gap: 12px;
    }

    /* Botão flutuante */
    #soulai-toggle {
      width: 56px;
      height: 56px;
      border-radius: 50%;
      background: #9699f3;
      border: none;
      cursor: pointer;
      display: flex;
      align-items: center;
      justify-content: center;
      box-shadow: 0 4px 16px rgba(150, 153, 243, 0.5);
      transition: transform 0.2s, box-shadow 0.2s;
      flex-shrink: 0;
    }
    #soulai-toggle:hover {
      transform: scale(1.07);
      box-shadow: 0 6px 24px rgba(150, 153, 243, 0.65);
    }

    /* Janela do chat */
    #soulai-chat {
      display: none;
      flex-direction: column;
      width: 380px;
      height: 540px;
      border-radius: 8px;
      overflow: hidden;
      box-shadow: 0 8px 40px rgba(0,0,0,0.45);
      animation: slideUp 0.22s ease;
    }
    #soulai-widget.aberto #soulai-chat {
      display: flex;
    }

    @keyframes slideUp {
      from { opacity: 0; transform: translateY(16px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    /* Header roxo claro */
    #soulai-header {
      background: #d3b5f7;
      padding: 10px 14px;
      display: flex;
      align-items: center;
      gap: 8px;
      min-height: 44px;
    }
    #soulai-avatar {
      width: 28px;
      height: 28px;
      border-radius: 50%;
      object-fit: cover;
    }
    #soulai-nome {
      flex: 1;
      font-size: 14px;
      font-weight: 600;
      color: #1a1a2e;
    }
    #soulai-fechar {
      background: none;
      border: none;
      cursor: pointer;
      font-size: 14px;
      color: #1a1a2e;
      padding: 2px 6px;
      border-radius: 4px;
      transition: background 0.15s;
    }
    #soulai-fechar:hover { background: rgba(0,0,0,0.1); }

    /* Área de mensagens - fundo escuro */
    #soulai-messages {
      flex: 1;
      overflow-y: auto;
      padding: 20px 16px;
      display: flex;
      flex-direction: column;
      gap: 12px;
      background: #1c1c2e;
    }
    #soulai-messages::-webkit-scrollbar { width: 4px; }
    #soulai-messages::-webkit-scrollbar-thumb { background: #444; border-radius: 4px; }

    /* Tela de boas vindas */
    #soulai-boas-vindas {
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      gap: 16px;
      padding: 12px 0;
    }
    #soulai-boas-vindas img {
      width: 64px;
      height: 64px;
      object-fit: contain;
    }
    #soulai-boas-vindas p {
      color: white;
      font-size: 22px;
      font-weight: 400;
      line-height: 1.4;
      margin: 0;
    }

    /* Mensagens */
    .soulai-msg-row {
      display: flex;
      flex-direction: column;
      gap: 2px;
    }
    .soulai-msg-row.user {
      align-items: flex-end;
    }
    .soulai-msg-row.bot {
      align-items: flex-start;
    }
    .soulai-msg-meta {
      font-size: 11px;
      color: #888;
      padding: 0 4px;
    }
    .soulai-msg-bot-header {
      display: flex;
      align-items: center;
      gap: 6px;
      margin-bottom: 2px;
    }
    .soulai-msg-bot-header img {
      width: 24px;
      height: 24px;
      border-radius: 50%;
      object-fit: cover;
    }
    .soulai-msg-bot-header span {
      font-size: 11px;
      color: #888;
    }

    .soulai-msg {
      max-width: 85%;
      padding: 10px 14px;
      font-size: 14px;
      line-height: 1.5;
      white-space: pre-wrap;
      word-break: break-word;
      animation: fadeIn 0.18s ease;
    }
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(4px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    .soulai-msg.bot {
      background: transparent;
      color: #e0e0e0;
      border-radius: 0;
      padding-left: 0;
    }
    .soulai-msg.user {
      background: #9699f3;
      color: white;
      border-radius: 16px 16px 4px 16px;
    }
    .soulai-msg.typing {
      color: #666;
      font-style: italic;
      font-size: 13px;
      background: transparent;
      padding-left: 0;
    }

    /* Input */
    #soulai-input-area {
      display: flex;
      align-items: center;
      padding: 10px 14px;
      background: #1c1c2e;
      border-top: 1px solid #2e2e45;
      gap: 8px;
    }
    #soulai-input {
      flex: 1;
      background: transparent;
      border: none;
      outline: none;
      font-size: 14px;
      color: #ccc;
      font-family: inherit;
      padding: 6px 0;
    }
    #soulai-input::placeholder { color: #666; }
    #soulai-send {
      background: none;
      border: none;
      cursor: pointer;
      color: #9699f3;
      display: flex;
      align-items: center;
      padding: 4px;
      transition: color 0.15s;
    }
    #soulai-send:hover { color: #b889f1; }
    #soulai-send:disabled { opacity: 0.3; cursor: not-allowed; }

    /* Footer */
    #soulai-footer {
      background: #1c1c2e;
      border-top: 1px solid #2e2e45;
      padding: 6px 14px;
      font-size: 11px;
      color: #555;
      text-align: center;
    }

    @media (max-width: 420px) {
      #soulai-chat { width: calc(100vw - 16px); }
      #soulai-widget { right: 8px; bottom: 8px; }
    }
  `;
  document.head.appendChild(style);
}

function getHora() {
  const now = new Date();
  return now.getHours() + ":" + String(now.getMinutes()).padStart(2, "0");
}

function mostrarBoasVindas() {
  const messages = document.getElementById("soulai-messages");
  const bv = document.createElement("div");
  bv.id = "soulai-boas-vindas";
  bv.innerHTML = `
    <img src="./assets/media/icone.png" alt="SoulIA" />
    <p>Oi! Me chamo SoulIA.<br>Como posso ajudar?</p>
  `;
  messages.appendChild(bv);
}

function adicionarMensagem(tipo, texto) {
  const messages = document.getElementById("soulai-messages");

  // Remove boas vindas na primeira mensagem do bot depois da abertura
  const bv = document.getElementById("soulai-boas-vindas");

  const row = document.createElement("div");
  row.className = "soulai-msg-row " + tipo;

  if (tipo === "bot") {
    if (bv) bv.remove();
    row.innerHTML = `
      <div class="soulai-msg-bot-header">
        <img src="./assets/media/icone.png" alt="SoulIA" />
        <span>${getHora()}</span>
      </div>
      <div class="soulai-msg bot">${texto}</div>
    `;
  } else if (tipo === "user") {
    row.innerHTML = `
      <span class="soulai-msg-meta">You ${getHora()}</span>
      <div class="soulai-msg user">${texto}</div>
    `;
  } else {
    row.innerHTML = `<div class="soulai-msg typing">${texto}</div>`;
  }

  messages.appendChild(row);
  messages.scrollTop = messages.scrollHeight;
  return row;
}

function bindEventos() {
  const toggle = document.getElementById("soulai-toggle");
  const fechar = document.getElementById("soulai-fechar");
  const input = document.getElementById("soulai-input");
  const sendBtn = document.getElementById("soulai-send");
  const widget = document.getElementById("soulai-widget");

  toggle.addEventListener("click", () => {
    widget.classList.add("aberto");
    setTimeout(() => input.focus(), 250);
  });

  fechar.addEventListener("click", () => {
    widget.classList.remove("aberto");
  });

  sendBtn.addEventListener("click", enviarMensagem);
  input.addEventListener("keydown", (e) => {
    if (e.key === "Enter" && !e.shiftKey) { e.preventDefault(); enviarMensagem(); }
  });
}

async function enviarMensagem() {
  const input = document.getElementById("soulai-input");
  const sendBtn = document.getElementById("soulai-send");
  const texto = input.value.trim();
  if (!texto) return;

  adicionarMensagem("user", texto);
  input.value = "";
  sendBtn.disabled = true;

  const digitando = adicionarMensagem("typing", "SoulIA está digitando...");

  try {
    const response = await fetch(NODERED_URL, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "ngrok-skip-browser-warning": "true"
      },
      body: JSON.stringify({ sessionId, text: texto })
    });
    const data = await response.json();
    digitando.remove();
    adicionarMensagem("bot", data.reply || data.text || "Não entendi, pode repetir?");
  } catch (err) {
    digitando.remove();
    adicionarMensagem("bot", "⚠️ Não consegui conectar. Verifique se o Docker e o ngrok estão rodando.");
  }

  sendBtn.disabled = false;
  document.getElementById("soulai-input").focus();
}

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", criarWidget);
} else {
  criarWidget();
}
