CREATE TABLE IF NOT EXISTS AlunosFaltas (
  RM_Aluno TEXT PRIMARY KEY,
  NM_Aluno TEXT NOT NULL,
  NR_Faltas INTEGER DEFAULT 0,
  cp_1 REAL,
  cp_2 REAL,
  gs_1 REAL,
  media_final REAL
);

INSERT OR IGNORE INTO AlunosFaltas (RM_Aluno, NM_Aluno, NR_Faltas, cp_1, cp_2, gs_1, media_final)
VALUES ('RM001', 'Maria Silva', 3, 8.5, 7.0, 9.0, 8.2);
