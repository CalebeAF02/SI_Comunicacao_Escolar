-- Ativa o suporte e a validação de chaves estrangeiras no SQLite3
PRAGMA foreign_keys = ON;

-- ==========================================
-- DOMÍNIO 1: USUÁRIOS E PERFIS
-- ==========================================

CREATE TABLE NIVEL_ACESSO (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    descricao VARCHAR(50) NOT NULL,
    criar_msm BOOLEAN NOT NULL DEFAULT 0,
    dist_msm BOOLEAN NOT NULL DEFAULT 0,
    resp_msm BOOLEAN NOT NULL DEFAULT 0,
    criar_aviso BOOLEAN NOT NULL DEFAULT 0,
    aval_aviso BOOLEAN NOT NULL DEFAULT 0,
    rcb_aviso BOOLEAN NOT NULL DEFAULT 0
);

CREATE TABLE PESSOA (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) UNIQUE,
    telefone VARCHAR(20),
    senha_hash VARCHAR(255) NOT NULL,
    nivel_acesso_id INTEGER NOT NULL,
    FOREIGN KEY (nivel_acesso_id) REFERENCES NIVEL_ACESSO(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE ALUNO (
    pessoa_id INTEGER PRIMARY KEY,
    matricula VARCHAR(20) NOT NULL UNIQUE,
    serie VARCHAR(20) NOT NULL,
    FOREIGN KEY (pessoa_id) REFERENCES PESSOA(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE RESPONSAVEL (
    pessoa_id INTEGER PRIMARY KEY,
    telefone_emergencia VARCHAR(20),
    FOREIGN KEY (pessoa_id) REFERENCES PESSOA(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE PARENTESCO (
    aluno_id INTEGER NOT NULL,
    responsavel_id INTEGER NOT NULL,
    grau_parentesco VARCHAR(50) NOT NULL,
    PRIMARY KEY (aluno_id, responsavel_id),
    FOREIGN KEY (aluno_id) REFERENCES ALUNO(pessoa_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (responsavel_id) REFERENCES RESPONSAVEL(pessoa_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE FUNCIONARIO (
    pessoa_id INTEGER PRIMARY KEY,
    registro_funcional VARCHAR(30) NOT NULL UNIQUE,
    tipo VARCHAR(20) NOT NULL CHECK (tipo IN ('PROFESSOR', 'CORDENADOR', 'DIRETOR', 'CANTINA', 'SEGURANCA', 'FAXINA')),
    FOREIGN KEY (pessoa_id) REFERENCES PESSOA(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- ==========================================
-- DOMÍNIO 2: ESTRUTURA ACADÊMICA
-- ==========================================

CREATE TABLE TURMA (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(50) NOT NULL,
    ano INTEGER NOT NULL,
    sala VARCHAR(20),
    inicio_vigencia DATE NOT NULL,
    fim_vigencia DATE NOT NULL
);

CREATE TABLE DISCIPLINA (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(100) NOT NULL,
    codigo VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE ALUNO_TURMA (
    aluno_id INTEGER NOT NULL,
    turma_id INTEGER NOT NULL,
    data_matricula DATE NOT NULL,
    status_matricula VARCHAR(20) NOT NULL CHECK (status_matricula IN ('MATRICULADO', 'DESMATRICULADO', 'TRANSFERIDO', 'CONCLUIDO')),
    PRIMARY KEY (aluno_id, turma_id),
    FOREIGN KEY (aluno_id) REFERENCES ALUNO(pessoa_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (turma_id) REFERENCES TURMA(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE OFERTA_ACADEMICA (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    turma_id INTEGER NOT NULL,
    disciplina_id INTEGER NOT NULL,
    professor_id INTEGER NOT NULL,
    dias VARCHAR(15) NOT NULL CHECK (dias IN ('SEGUNDA', 'TERCA', 'QUARTA', 'QUINTA', 'SEXTA')),
    turnos VARCHAR(10) NOT NULL CHECK (turnos IN ('MANHA', 'TARDE', 'NOITE')),
    horarios VARCHAR(5) NOT NULL CHECK (horarios IN ('1', '2', '3', '4', '5', '6')),
    hora_inicio TIME NOT NULL,
    hora_fim TIME NOT NULL,
    FOREIGN KEY (turma_id) REFERENCES TURMA(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (disciplina_id) REFERENCES DISCIPLINA(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (professor_id) REFERENCES FUNCIONARIO(pessoa_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE NOTA (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    oferta_academica_id INTEGER NOT NULL,
    aluno_id INTEGER NOT NULL,
    valor_nota DECIMAL(5,2) NOT NULL,
    nome_avaliacao VARCHAR(30) NOT NULL,
    data_lancamento DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (oferta_academica_id) REFERENCES OFERTA_ACADEMICA(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (aluno_id) REFERENCES ALUNO(pessoa_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE FREQUENCIA (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    oferta_academica_id INTEGER NOT NULL,
    aluno_id INTEGER NOT NULL,
    data_aula DATE NOT NULL,
    status_presenca VARCHAR(15) NOT NULL CHECK (status_presenca IN ('PRESENTE', 'AUSENTE', 'JUSTIFICADO')),
    FOREIGN KEY (oferta_academica_id) REFERENCES OFERTA_ACADEMICA(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (aluno_id) REFERENCES ALUNO(pessoa_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- ==========================================
-- DOMÍNIO 3: COMUNICAÇÃO E AVISOS
-- ==========================================

CREATE TABLE AVISO (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    autor_id INTEGER NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descricao TEXT NOT NULL,
    formato VARCHAR(15) NOT NULL CHECK (formato IN ('TEXTO', 'IMAGEM', 'DOCUMENTO')),
    url VARCHAR(500),
    exige_autorizacao BOOLEAN NOT NULL DEFAULT 0,
    nivel_urgencia VARCHAR(20),
    data_criacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_publicacao DATETIME,
    status VARCHAR(30) NOT NULL,
    FOREIGN KEY (autor_id) REFERENCES FUNCIONARIO(pessoa_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE AVISO_SEGMENTACAO (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    aviso_id INTEGER NOT NULL,
    tipo_alvo VARCHAR(15) NOT NULL CHECK (tipo_alvo IN ('TURMA', 'SERIE', 'PESSOA', 'TODOS')),
    alvo_id INTEGER, -- FK polimórfica (nullable quando tipo_alvo = 'TODOS' ou 'SERIE')
    FOREIGN KEY (aviso_id) REFERENCES AVISO(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE MENSAGEM (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    remetente_id INTEGER NOT NULL,
    destinatario_id INTEGER, -- Nullable enquanto estiver 'AGUARDANDO DISTRIBUIÇÃO'
    titulo VARCHAR(150) NOT NULL,
    descricao TEXT NOT NULL,
    formato VARCHAR(15) NOT NULL CHECK (formato IN ('TEXTO', 'IMAGEM', 'DOCUMENTO')),
    url VARCHAR(500),
    tipo VARCHAR(15) NOT NULL CHECK (tipo IN ('SUGESTAO', 'DUVIDA', 'CRITICA', 'ELOGIO', 'DENUNCIA', 'OUTRO')),
    data_criacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'AGUARDANDO DISTRIBUIÇÃO' CHECK (status IN ('AGUARDANDO DISTRIBUIÇÃO', 'EM ANÁLISE', 'AGUARDANDO REDISTRIBUIÇÃO', 'RESPONDIDO')),
    FOREIGN KEY (remetente_id) REFERENCES RESPONSAVEL(pessoa_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (destinatario_id) REFERENCES FUNCIONARIO(pessoa_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE RESPOSTA_MENSAGEM (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    mensagem_id INTEGER NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descricao TEXT NOT NULL,
    data_criacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (mensagem_id) REFERENCES MENSAGEM(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE AUTORIZACAO_AVISO (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    aviso_id INTEGER NOT NULL,
    avaliador_id INTEGER NOT NULL,
    data_solicitacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_avaliacao DATETIME,
    status VARCHAR(20) NOT NULL DEFAULT 'NAO_VISUALIZADA' CHECK (status IN ('CONFIRMADA', 'RECUSADA', 'EM_ANALISE', 'NAO_VISUALIZADA', 'CORRECAO')),
    feedback TEXT,
    FOREIGN KEY (aviso_id) REFERENCES AVISO(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (avaliador_id) REFERENCES FUNCIONARIO(pessoa_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ==========================================
-- DOMÍNIO 4: ENGAJAMENTO E INTERAÇÕES
-- ==========================================

CREATE TABLE ENVIO (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    aviso_id INTEGER NOT NULL,
    data_envio DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    canal VARCHAR(30) NOT NULL,
    tipo_segmentacao VARCHAR(30),
    FOREIGN KEY (aviso_id) REFERENCES AVISO(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE VISUALIZACAO (
    aviso_id INTEGER NOT NULL,
    pessoa_id INTEGER NOT NULL,
    data_hora_visualizacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (aviso_id, pessoa_id),
    FOREIGN KEY (aviso_id) REFERENCES AVISO(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (pessoa_id) REFERENCES PESSOA(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE REACAO_AVISO (
    aviso_id INTEGER NOT NULL,
    pessoa_id INTEGER NOT NULL,
    tipo VARCHAR(15) NOT NULL CHECK (tipo IN ('CURTIR', 'DUVIDA', 'IMPORTANTE')),
    PRIMARY KEY (aviso_id, pessoa_id),
    FOREIGN KEY (aviso_id) REFERENCES AVISO(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (pessoa_id) REFERENCES PESSOA(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE COMENTARIO (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    aviso_id INTEGER NOT NULL,
    pessoa_id INTEGER NOT NULL,
    texto TEXT NOT NULL,
    data_criacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (aviso_id) REFERENCES AVISO(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (pessoa_id) REFERENCES PESSOA(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
