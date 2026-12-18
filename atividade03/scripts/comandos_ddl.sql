-- Atividade 3 - Script DDL (Horários dos Medicamentos)

-- Criação da tabela usuario
CREATE TABLE usuario (
    email VARCHAR(100) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    senha VARCHAR(255) NOT NULL
);

-- Criação da tabela medico (vinculada ao usuário que cadastrou)
CREATE TABLE medico (
    crm VARCHAR(20) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(80) NOT NULL,
    email_usuario VARCHAR(100) NOT NULL,
    FOREIGN KEY (email_usuario) REFERENCES usuario(email) ON DELETE CASCADE
);

-- Criação da tabela remedio (vinculada ao usuário que cadastrou)
CREATE TABLE remedio (
    id_remedio SERIAL PRIMARY KEY,
    nome_fantasia VARCHAR(100) NOT NULL,
    dosagem VARCHAR(50) NOT NULL,
    email_usuario VARCHAR(100) NOT NULL,
    FOREIGN KEY (email_usuario) REFERENCES usuario(email) ON DELETE CASCADE
);

-- Criação da tabela prescricao
CREATE TABLE prescricao (
    id_prescricao SERIAL PRIMARY KEY,
    posologia TEXT NOT NULL,
    data_hora_inicio TIMESTAMP NOT NULL,
    tempo_uso_dias INT NOT NULL CHECK (tempo_uso_dias > 0),
    qtd_vezes_dia INT NOT NULL CHECK (qtd_vezes_dia > 0),
    email_usuario VARCHAR(100) NOT NULL,
    crm_medico VARCHAR(20) NOT NULL,
    id_remedio INT NOT NULL,
    FOREIGN KEY (email_usuario) REFERENCES usuario(email) ON DELETE CASCADE,
    FOREIGN KEY (crm_medico) REFERENCES medico(crm) ON DELETE CASCADE,
    FOREIGN KEY (id_remedio) REFERENCES remedio(id_remedio) ON DELETE CASCADE
);

-- Criação da tabela cronograma
CREATE TABLE cronograma (
    id_cronograma SERIAL PRIMARY KEY,
    data_hora_prevista TIMESTAMP NOT NULL,
    data_hora_confirmacao TIMESTAMP NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pendente',
    id_prescricao INT NOT NULL,
    FOREIGN KEY (id_prescricao) REFERENCES prescricao(id_prescricao) ON DELETE CASCADE
);