-- ==========================================
-- MODELO LOGICO NORMALIZADO (ATE A 3FN)
-- Sistema de Clinica Medica
-- ==========================================

CREATE TABLE pacientes (
    paciente_id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE medicos (
    medico_id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    crm VARCHAR(25) UNIQUE NOT NULL,
    especialidade VARCHAR(80) NOT NULL
);

CREATE TABLE exames (
    exame_id SERIAL PRIMARY KEY,
    nome_exame VARCHAR(100) NOT NULL,
    valor_base NUMERIC(10, 2) NOT NULL CHECK (valor_base >= 0)
);

CREATE TABLE consultas (
    consulta_id SERIAL PRIMARY KEY,
    paciente_id INT NOT NULL,
    medico_id INT NOT NULL,
    data_hora TIMESTAMP NOT NULL,
    valor_consulta NUMERIC(10, 2) NOT NULL CHECK (valor_consulta >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'AGENDADA',
    CONSTRAINT fk_consulta_paciente FOREIGN KEY (paciente_id) REFERENCES pacientes(paciente_id),
    CONSTRAINT fk_consulta_medico FOREIGN KEY (medico_id) REFERENCES medicos(medico_id)
);

-- Tabela associativa para resolver relacionamento N:N entre CONSULTA e EXAME
CREATE TABLE consulta_exames (
    consulta_id INT NOT NULL,
    exame_id INT NOT NULL,
    observacao VARCHAR(200),
    CONSTRAINT pk_consulta_exames PRIMARY KEY (consulta_id, exame_id),
    CONSTRAINT fk_ce_consulta FOREIGN KEY (consulta_id) REFERENCES consultas(consulta_id),
    CONSTRAINT fk_ce_exame FOREIGN KEY (exame_id) REFERENCES exames(exame_id)
);

CREATE TABLE pagamentos (
    pagamento_id SERIAL PRIMARY KEY,
    consulta_id INT UNIQUE NOT NULL,
    valor_pago NUMERIC(10, 2) NOT NULL CHECK (valor_pago >= 0),
    forma_pagamento VARCHAR(30) NOT NULL,
    pago_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pagamento_consulta FOREIGN KEY (consulta_id) REFERENCES consultas(consulta_id)
);

-- ==========================================
-- PARTE 3 - Insercao de dados de teste (FKs validas)
-- ==========================================

INSERT INTO pacientes (nome, cpf, telefone) VALUES
    ('Lucas Almeida', '111.222.333-44', '(98) 99999-1111');

INSERT INTO medicos (nome, crm, especialidade) VALUES
    ('Dra. Fernanda Rocha', 'CRM-MA 4521', 'Cardiologia');

INSERT INTO exames (nome_exame, valor_base) VALUES
    ('Eletrocardiograma', 120.00);

INSERT INTO consultas (paciente_id, medico_id, data_hora, valor_consulta, status) VALUES
    (1, 1, '2026-12-05 09:00:00', 250.00, 'AGENDADA');

INSERT INTO consulta_exames (consulta_id, exame_id, observacao) VALUES
    (1, 1, 'Solicitado na consulta inicial');

INSERT INTO pagamentos (consulta_id, valor_pago, forma_pagamento) VALUES
    (1, 250.00, 'PIX');

-- ==========================================
-- BONUS - Violacao de integridade referencial (FK inexistente)
-- Tentativa de inserir consulta para paciente_id = 999 (nao existe)
-- Resulta em erro de FOREIGN KEY no PostgreSQL
-- ==========================================

INSERT INTO consultas (paciente_id, medico_id, data_hora, valor_consulta, status)
VALUES (999, 1, '2026-12-06 10:00:00', 200.00, 'AGENDADA');