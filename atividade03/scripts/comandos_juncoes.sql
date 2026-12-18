-- Atividade 3 - Script SELECT com Operadores de Junção (Horários dos Medicamentos)

-- Comando D1. Listar o nome do usuário e os nomes dos médicos cadastrados por ele (2 tabelas usando INNER JOIN).
SELECT u.nome AS usuario, m.nome AS medico, m.crm
FROM usuario u
INNER JOIN medico m ON u.email = m.email_usuario;

-- Comando D2. Listar o nome do usuário, o remédio prescrito e o médico responsável (3 tabelas usando INNER JOIN).
SELECT u.nome AS usuario, r.nome_fantasia AS remedio, m.nome AS medico
FROM prescricao p
INNER JOIN usuario u ON p.email_usuario = u.email
INNER JOIN remedio r ON p.id_remedio = r.id_remedio
INNER JOIN medico m ON p.crm_medico = m.crm;

-- Comando D3. Listar todos os usuários e os remédios que eles cadastraram, incluindo usuários que ainda não cadastraram nenhum remédio (LEFT OUTER JOIN).
SELECT u.nome AS usuario, r.nome_fantasia AS remedio, r.dosagem
FROM usuario u
LEFT OUTER JOIN remedio r ON u.email = r.email_usuario;

-- Comando D4. Exibir todos os registros de prescricao e cronograma, incluindo eventuais prescrições sem horários gerados e horários sem prescrição associada (FULL OUTER JOIN).
SELECT p.id_prescricao, p.posologia, c.data_hora_prevista, c.status
FROM prescricao p
FULL OUTER JOIN cronograma c ON p.id_prescricao = c.id_prescricao;