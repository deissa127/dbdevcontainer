-- Atividade 3 - Script DML (Horários dos Medicamentos)

-- Comando B1. Inserir 5 registros na tabela usuario.
INSERT INTO usuario (email, nome, senha) VALUES
('ana.silva@email.com', 'Ana Silva', 'senha123'),
('bruno.costa@email.com', 'Bruno Costa', 'bc#2026'),
('carla.mendes@email.com', 'Carla Mendes', 'carla@99'),
('diego.souza@email.com', 'Diego Souza', 'diego456'),
('elena.rocha@email.com', 'Elena Rocha', 'elena!78');

-- Comando B1. Inserir 5 registros na tabela medico.
INSERT INTO medico (crm, nome, especialidade, email_usuario) VALUES
('CRM-RN-1001', 'Dr. Roberto Almeida', 'Cardiologia', 'ana.silva@email.com'),
('CRM-RN-1002', 'Dra. Fernanda Lima', 'Endocrinologia', 'ana.silva@email.com'),
('CRM-RN-1003', 'Dr. Marcos Oliveira', 'Clínica Geral', 'bruno.costa@email.com'),
('CRM-RN-1004', 'Dra. Juliana Martins', 'Neurologia', 'carla.mendes@email.com'),
('CRM-RN-1005', 'Dr. Paulo Ribeiro', 'Pediatria', 'diego.souza@email.com');

-- Comando B1. Inserir 5 registros na tabela remedio.
INSERT INTO remedio (nome_fantasia, dosagem, email_usuario) VALUES
('Losartana Potássica', '50mg', 'ana.silva@email.com'),
('Metformina', '850mg', 'ana.silva@email.com'),
('Amoxicilina', '500mg', 'bruno.costa@email.com'),
('Dipirona Sódica', '1g', 'carla.mendes@email.com'),
('Ibuprofeno', '400mg', 'diego.souza@email.com');

-- Comando B1. Inserir 5 registros na tabela prescricao.
INSERT INTO prescricao (posologia, data_hora_inicio, tempo_uso_dias, qtd_vezes_dia, email_usuario, crm_medico, id_remedio) VALUES
('1 comprimido via oral', '2026-12-01 08:00:00', 30, 1, 'ana.silva@email.com', 'CRM-RN-1001', 1),
('1 comprimido após o almoço e jantar', '2026-12-02 12:00:00', 60, 2, 'ana.silva@email.com', 'CRM-RN-1002', 2),
('1 cápsula a cada 8 horas', '2026-12-10 06:00:00', 7, 3, 'bruno.costa@email.com', 'CRM-RN-1003', 3),
('1 comprimido se dor ou febre', '2026-12-12 09:00:00', 5, 2, 'carla.mendes@email.com', 'CRM-RN-1004', 4),
('1 comprimido após alimentação', '2026-12-15 10:00:00', 5, 3, 'diego.souza@email.com', 'CRM-RN-1005', 5);

-- Comando B1. Inserir 5 registros na tabela cronograma.
INSERT INTO cronograma (data_hora_prevista, data_hora_confirmacao, status, id_prescricao) VALUES
('2026-12-17 08:00:00', '2026-12-17 08:05:00', 'Tomado', 1),
('2026-12-17 12:00:00', '2026-12-17 12:25:00', 'Atrasado', 2),
('2026-12-17 14:00:00', NULL, 'Pendente', 3),
('2026-12-17 21:00:00', NULL, 'Pendente', 4),
('2026-12-18 10:00:00', NULL, 'Pendente', 5);

-- Comando B2. Atualizar o status de todos os registros da tabela cronograma para 'Agendado'.
UPDATE cronograma
SET status = 'Agendado';

-- Comando B3. Atualizar a dosagem do medicamento Losartana Potássica para 100mg (condição simples).
UPDATE remedio
SET dosagem = '100mg'
WHERE nome_fantasia = 'Losartana Potássica';

-- Comando B4. Atualizar o status do cronograma para 'Tomado' onde a confirmação existe e o id_prescricao é 1 (condição composta).
UPDATE cronograma
SET status = 'Tomado'
WHERE data_hora_confirmacao IS NOT NULL
  AND id_prescricao = 1;

-- Comando B5. Atualizar dois campos (posologia e qtd_vezes_dia) da prescrição de id 3.
UPDATE prescricao
SET posologia = '1 cápsula a cada 12 horas',
    qtd_vezes_dia = 2
WHERE id_prescricao = 3;

-- Comando B6. Atualizar o tempo de uso das prescrições somando 5 dias ao valor atual.
UPDATE prescricao
SET tempo_uso_dias = tempo_uso_dias + 5
WHERE tempo_uso_dias <= 7;

-- Comando B7. Atualizar o nome dos usuários para letras maiúsculas usando a função UPPER().
UPDATE usuario
SET nome = UPPER(nome);

-- Comando B8. Remover todos os registros da tabela cronograma.
DELETE FROM cronograma;

-- Reinserindo registros no cronograma para testar os comandos B9, B10 e B11
INSERT INTO cronograma (data_hora_prevista, data_hora_confirmacao, status, id_prescricao) VALUES
('2026-12-17 08:00:00', '2026-12-17 08:05:00', 'Tomado', 1),
('2026-12-17 12:00:00', '2026-12-17 12:30:00', 'Atrasado', 2),
('2026-11-10 14:00:00', NULL, 'Pendente', 3);

-- Comando B9. Remover os registros do cronograma cujo status seja 'Tomado' (condição simples).
DELETE FROM cronograma
WHERE status = 'Tomado';

-- Comando B10. Remover os registros do cronograma que estejam 'Atrasado' e pertençam à prescrição 2 (condição composta).
DELETE FROM cronograma
WHERE status = 'Atrasado'
  AND id_prescricao = 2;

-- Comando B11. Remover registros do cronograma previstos para o mês de novembro usando a função EXTRACT().
DELETE FROM cronograma
WHERE EXTRACT(MONTH FROM data_hora_prevista) = 11;