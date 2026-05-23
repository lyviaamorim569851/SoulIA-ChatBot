PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS mensagens_conversa;
DROP TABLE IF EXISTS conversas;
DROP TABLE IF EXISTS inventario_usuario;
DROP TABLE IF EXISTS recompensas_usuario;
DROP TABLE IF EXISTS ofensivas_usuario;
DROP TABLE IF EXISTS missoes_usuario;
DROP TABLE IF EXISTS avatares;
DROP TABLE IF EXISTS acoes_usuario;
DROP TABLE IF EXISTS itens_avatar;
DROP TABLE IF EXISTS recompensas;
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS missoes;
DROP TABLE IF EXISTS acoes_sustentaveis;
DROP TABLE IF EXISTS entity_synonyms;
DROP TABLE IF EXISTS entity_values;
DROP TABLE IF EXISTS entities;
DROP TABLE IF EXISTS intent_examples;
DROP TABLE IF EXISTS intents;
DROP TABLE IF EXISTS AlunosFaltas;

CREATE TABLE acoes_sustentaveis (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  titulo TEXT NOT NULL,
  categoria TEXT NOT NULL,
  valor_xp INTEGER NOT NULL DEFAULT 0 CHECK (valor_xp >= 0),
  valor_moedas INTEGER NOT NULL DEFAULT 0 CHECK (valor_moedas >= 0),
  valor_ofensiva INTEGER NOT NULL DEFAULT 0 CHECK (valor_ofensiva >= 0)
);

CREATE TABLE missoes (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  titulo TEXT NOT NULL,
  descricao TEXT NOT NULL,
  tipo TEXT NOT NULL,
  recompensa_xp INTEGER NOT NULL DEFAULT 0 CHECK (recompensa_xp >= 0),
  recompensa_moedas INTEGER NOT NULL DEFAULT 0 CHECK (recompensa_moedas >= 0),
  pontos_ofensiva INTEGER NOT NULL DEFAULT 0 CHECK (pontos_ofensiva >= 0),
  ativa INTEGER NOT NULL DEFAULT 1 CHECK (ativa IN (0, 1))
);

CREATE TABLE usuarios (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  nome TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  senha_hash TEXT NOT NULL,
  nivel INTEGER NOT NULL DEFAULT 1 CHECK (nivel >= 1),
  xp INTEGER NOT NULL DEFAULT 0 CHECK (xp >= 0),
  moedas INTEGER NOT NULL DEFAULT 0 CHECK (moedas >= 0),
  criado_em TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE recompensas (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  nome TEXT NOT NULL,
  tipo TEXT NOT NULL,
  custo INTEGER NOT NULL DEFAULT 0 CHECK (custo >= 0),
  descricao TEXT NOT NULL,
  ativa INTEGER NOT NULL DEFAULT 1 CHECK (ativa IN (0, 1))
);

CREATE TABLE itens_avatar (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  nome TEXT NOT NULL,
  tipo TEXT NOT NULL,
  raridade TEXT NOT NULL,
  preco INTEGER NOT NULL DEFAULT 0 CHECK (preco >= 0),
  url_recurso TEXT
);

CREATE TABLE acoes_usuario (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  usuario_id TEXT NOT NULL,
  acao_sustentavel_id TEXT NOT NULL,
  tipo_acao TEXT NOT NULL,
  xp_ganho INTEGER NOT NULL DEFAULT 0 CHECK (xp_ganho >= 0),
  moedas_ganhas INTEGER NOT NULL DEFAULT 0 CHECK (moedas_ganhas >= 0),
  ofensiva_ganha INTEGER NOT NULL DEFAULT 0 CHECK (ofensiva_ganha >= 0),
  criado_em TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
  FOREIGN KEY (acao_sustentavel_id) REFERENCES acoes_sustentaveis(id) ON DELETE RESTRICT
);

CREATE TABLE avatares (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  usuario_id TEXT NOT NULL UNIQUE,
  nome TEXT NOT NULL,
  humor TEXT NOT NULL DEFAULT 'neutro',
  nivel_relacionamento INTEGER NOT NULL DEFAULT 1 CHECK (nivel_relacionamento >= 1),
  criado_em TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

CREATE TABLE missoes_usuario (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  usuario_id TEXT NOT NULL,
  missao_id TEXT NOT NULL,
  progresso INTEGER NOT NULL DEFAULT 0 CHECK (progresso >= 0),
  concluida INTEGER NOT NULL DEFAULT 0 CHECK (concluida IN (0, 1)),
  concluida_em TEXT,
  UNIQUE (usuario_id, missao_id),
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
  FOREIGN KEY (missao_id) REFERENCES missoes(id) ON DELETE CASCADE
);

CREATE TABLE ofensivas_usuario (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  usuario_id TEXT NOT NULL,
  dias_atuais INTEGER NOT NULL DEFAULT 0 CHECK (dias_atuais >= 0),
  progresso_diario INTEGER NOT NULL DEFAULT 0 CHECK (progresso_diario >= 0),
  data_ofensiva TEXT NOT NULL,
  concluida INTEGER NOT NULL DEFAULT 0 CHECK (concluida IN (0, 1)),
  UNIQUE (usuario_id, data_ofensiva),
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

CREATE TABLE conversas (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  usuario_id TEXT NOT NULL,
  iniciada_em TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status TEXT NOT NULL DEFAULT 'ativa',
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

CREATE TABLE recompensas_usuario (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  usuario_id TEXT NOT NULL,
  recompensa_id TEXT NOT NULL,
  resgatada_em TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (usuario_id, recompensa_id),
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
  FOREIGN KEY (recompensa_id) REFERENCES recompensas(id) ON DELETE RESTRICT
);

CREATE TABLE inventario_usuario (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  usuario_id TEXT NOT NULL,
  item_avatar_id TEXT NOT NULL,
  equipado INTEGER NOT NULL DEFAULT 0 CHECK (equipado IN (0, 1)),
  adquirido_em TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (usuario_id, item_avatar_id),
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
  FOREIGN KEY (item_avatar_id) REFERENCES itens_avatar(id) ON DELETE RESTRICT
);

CREATE TABLE mensagens_conversa (
  id TEXT PRIMARY KEY DEFAULT (
    lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-' || '4' ||
    substr(hex(randomblob(2)), 2) || '-' ||
    substr('89ab', abs(random()) % 4 + 1, 1) ||
    substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))
  ),
  conversa_id TEXT NOT NULL,
  remetente TEXT NOT NULL,
  mensagem TEXT NOT NULL,
  intencao TEXT,
  entidades_json TEXT,
  criado_em TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (conversa_id) REFERENCES conversas(id) ON DELETE CASCADE
);

CREATE INDEX idx_acoes_usuario_usuario ON acoes_usuario(usuario_id);
CREATE INDEX idx_acoes_usuario_acao ON acoes_usuario(acao_sustentavel_id);
CREATE INDEX idx_missoes_usuario_usuario ON missoes_usuario(usuario_id);
CREATE INDEX idx_missoes_usuario_missao ON missoes_usuario(missao_id);
CREATE INDEX idx_ofensivas_usuario_usuario ON ofensivas_usuario(usuario_id);
CREATE INDEX idx_conversas_usuario ON conversas(usuario_id);
CREATE INDEX idx_mensagens_conversa_conversa ON mensagens_conversa(conversa_id);
CREATE INDEX idx_recompensas_usuario_usuario ON recompensas_usuario(usuario_id);
CREATE INDEX idx_inventario_usuario_usuario ON inventario_usuario(usuario_id);

INSERT INTO acoes_sustentaveis (id, titulo, categoria, valor_xp, valor_moedas, valor_ofensiva)
VALUES
  ('acao-economizar-agua', 'Fechar a torneira ao escovar os dentes', 'economizar_agua', 16, 4, 1),
  ('acao-economizar-energia', 'Apagar luzes e reduzir energia em casa', 'economizar_energia', 18, 5, 1),
  ('acao-plantar', 'Plantar ou cuidar de uma muda', 'plantar', 25, 7, 2),
  ('acao-reciclar', 'Separar lixo reciclavel corretamente', 'reciclar', 20, 5, 1);

INSERT INTO missoes (id, titulo, descricao, tipo, recompensa_xp, recompensa_moedas, pontos_ofensiva, ativa)
VALUES
  ('missao-conversar-soulai-hoje', 'Conversar com a SoulAI hoje', 'Converse com a SoulAI pelo Telegram hoje.', 'diaria', 5, 5, 1, 1),
  ('missao-interagir-avatar', 'Interagir com o avatar', 'Escolha uma interacao com o avatar SoulAI.', 'diaria', 3, 3, 1, 1),
  ('missao-abrir-loja', 'Abrir a loja', 'Acesse a loja de itens do avatar.', 'diaria', 2, 2, 1, 1);

INSERT INTO recompensas (id, nome, tipo, custo, descricao, ativa)
VALUES
  ('recompensa-pontos', 'Pacote de pontos SoulAI', 'pontos', 20, 'Converte moedas em pontos extras para evoluir no app.', 1),
  ('recompensa-item-exclusivo', 'Item exclusivo para avatar', 'item_exclusivo', 35, 'Libera um item especial para personalizacao do avatar.', 1),
  ('recompensa-desconto-conta-luz', 'Desconto na conta de luz', 'desconto', 80, 'Beneficio simbolico associado a economia de energia e engajamento sustentavel.', 1);

INSERT INTO itens_avatar (id, nome, tipo, raridade, preco, url_recurso)
VALUES
  ('item-bone', 'Bone', 'acessorio', 'comum', 5, NULL),
  ('item-oculos', 'Oculos', 'acessorio', 'comum', 8, NULL),
  ('item-capa', 'Capa', 'acessorio', 'raro', 10, NULL),
  ('item-fone-futurista', 'Fone futurista', 'acessorio', 'raro', 12, NULL),
  ('item-mochila-digital', 'Mochila digital', 'acessorio', 'epico', 15, NULL);

INSERT INTO usuarios (id, nome, email, senha_hash, nivel, xp, moedas, criado_em)
VALUES
  ('usuario-demo-soulai', 'Explorador', 'explorador@soulai.com', 'hash_demonstrativo', 2, 120, 35, CURRENT_TIMESTAMP),
  ('usuario-lyvia', 'Lyvia', 'lyvia@soulai.com', 'hash_demonstrativo', 4, 214, 57, CURRENT_TIMESTAMP);

INSERT INTO avatares (id, usuario_id, nome, humor, nivel_relacionamento, criado_em)
VALUES
  ('avatar-demo-soulai', 'usuario-demo-soulai', 'SoulAI', 'feliz', 3, CURRENT_TIMESTAMP),
  ('avatar-lyvia-soulai', 'usuario-lyvia', 'SoulAI', 'animado', 5, CURRENT_TIMESTAMP);

INSERT INTO missoes_usuario (id, usuario_id, missao_id, progresso, concluida, concluida_em)
VALUES
  ('missao-usuario-conversar', 'usuario-demo-soulai', 'missao-conversar-soulai-hoje', 100, 1, CURRENT_TIMESTAMP),
  ('missao-usuario-avatar', 'usuario-demo-soulai', 'missao-interagir-avatar', 0, 0, NULL),
  ('missao-usuario-loja', 'usuario-demo-soulai', 'missao-abrir-loja', 40, 0, NULL),
  ('missao-lyvia-conversar', 'usuario-lyvia', 'missao-conversar-soulai-hoje', 100, 1, datetime('now', '-2 days')),
  ('missao-lyvia-avatar', 'usuario-lyvia', 'missao-interagir-avatar', 100, 1, datetime('now', '-1 days')),
  ('missao-lyvia-loja', 'usuario-lyvia', 'missao-abrir-loja', 80, 0, NULL);

INSERT INTO ofensivas_usuario (id, usuario_id, dias_atuais, progresso_diario, data_ofensiva, concluida)
VALUES
  ('ofensiva-demo-hoje', 'usuario-demo-soulai', 3, 75, date('now'), 0),
  ('ofensiva-lyvia-anteontem', 'usuario-lyvia', 5, 100, date('now', '-2 days'), 1),
  ('ofensiva-lyvia-ontem', 'usuario-lyvia', 6, 100, date('now', '-1 days'), 1),
  ('ofensiva-lyvia-hoje', 'usuario-lyvia', 7, 85, date('now'), 0);

INSERT INTO inventario_usuario (id, usuario_id, item_avatar_id, equipado, adquirido_em)
VALUES
  ('inventario-demo-bone', 'usuario-demo-soulai', 'item-bone', 1, CURRENT_TIMESTAMP),
  ('inventario-lyvia-bone', 'usuario-lyvia', 'item-bone', 0, datetime('now', '-3 days')),
  ('inventario-lyvia-oculos', 'usuario-lyvia', 'item-oculos', 1, datetime('now', '-2 days')),
  ('inventario-lyvia-capa', 'usuario-lyvia', 'item-capa', 0, datetime('now', '-1 days'));

INSERT INTO recompensas_usuario (id, usuario_id, recompensa_id, resgatada_em)
VALUES
  ('recompensa-demo-item', 'usuario-demo-soulai', 'recompensa-item-exclusivo', CURRENT_TIMESTAMP),
  ('recompensa-lyvia-pontos', 'usuario-lyvia', 'recompensa-pontos', datetime('now', '-2 days')),
  ('recompensa-lyvia-item', 'usuario-lyvia', 'recompensa-item-exclusivo', datetime('now', '-1 days'));

INSERT INTO acoes_usuario (id, usuario_id, acao_sustentavel_id, tipo_acao, xp_ganho, moedas_ganhas, ofensiva_ganha, criado_em)
VALUES
  ('acao-lyvia-agua-1', 'usuario-lyvia', 'acao-economizar-agua', 'economizar_agua', 16, 4, 1, datetime('now', '-3 days')),
  ('acao-lyvia-reciclar-1', 'usuario-lyvia', 'acao-reciclar', 'reciclar', 20, 5, 1, datetime('now', '-2 days')),
  ('acao-lyvia-energia-1', 'usuario-lyvia', 'acao-economizar-energia', 'economizar_energia', 18, 5, 1, datetime('now', '-1 days')),
  ('acao-lyvia-plantar-1', 'usuario-lyvia', 'acao-plantar', 'plantar', 25, 7, 2, datetime('now'));

INSERT INTO conversas (id, usuario_id, iniciada_em, status)
VALUES
  ('conversa-demo-soulai', 'usuario-demo-soulai', CURRENT_TIMESTAMP, 'ativa'),
  ('conversa-lyvia-soulai', 'usuario-lyvia', CURRENT_TIMESTAMP, 'ativa');

INSERT INTO mensagens_conversa (id, conversa_id, remetente, mensagem, intencao, entidades_json, criado_em)
VALUES
  ('mensagem-demo-usuario', 'conversa-demo-soulai', 'usuario', 'Quais missoes eu tenho hoje?', 'consultar_missoes', '{}', CURRENT_TIMESTAMP),
  ('mensagem-demo-assistente', 'conversa-demo-soulai', 'assistente', 'Voce tem missoes sustentaveis disponiveis para hoje.', 'responder_missoes', '{}', CURRENT_TIMESTAMP),
  ('mensagem-lyvia-usuario', 'conversa-lyvia-soulai', 'usuario', 'lyvia@soulai.com', 'informar_usuario', '{}', CURRENT_TIMESTAMP),
  ('mensagem-lyvia-assistente', 'conversa-lyvia-soulai', 'assistente', 'Perfil da Lyvia reconhecido.', 'identificar_usuario', '{}', CURRENT_TIMESTAMP);
