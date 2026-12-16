-- Atividade - Comandos DQL com Operadores de Junção (Sistema Agendamento)

-- 1. Listar o nome, e-mail e crm dos médicos.
SELECT 
    pe.nome, 
    pe.email, 
    me.crm
FROM pessoa pe
INNER JOIN medico me ON pe.cpf = me.cpf;

-- 2. Listar o nome, e-mail e senha dos pacientes.
SELECT 
    pe.nome, 
    pe.email, 
    pa.senha
FROM pessoa pe
INNER JOIN paciente pa ON pe.cpf = pa.cpf;

-- 3. Listar os CRM dos médicos e as descrições das suas respectivas especialidades.
SELECT 
    me.crm, 
    e.descricao AS especialidade
FROM medico me
INNER JOIN medico_especialidade mee ON me.crm = mee.crm
INNER JOIN especialidade e ON mee.id_especialidade = e.id;

-- 4. Listar o crm de todos os médicos cardiologistas.
SELECT 
    me.crm
FROM medico me
INNER JOIN medico_especialidade mee ON me.crm = mee.crm
INNER JOIN especialidade e ON mee.id_especialidade = e.id
WHERE e.descricao ILIKE 'Cardiologia';

-- 5. Listar o nome, CPF, crm e senha dos pacientes que também são médicos.
SELECT 
    pe.nome, 
    pe.cpf, 
    me.crm, 
    pa.senha
FROM pessoa pe
INNER JOIN paciente pa ON pe.cpf = pa.cpf
INNER JOIN medico me ON pe.cpf = me.cpf;

-- 6. Listar o nome dos médicos e as respectivas quantidades de consultas agendadas.
SELECT 
    pe.nome AS medico, 
    COUNT(a.crm_medico) AS quantidade_consultas
FROM pessoa pe
INNER JOIN medico me ON pe.cpf = me.cpf
LEFT JOIN agendamento a ON me.crm = a.crm_medico
GROUP BY pe.nome, me.crm
ORDER BY quantidade_consultas DESC;

-- 7. Listar as especialidades e a quantidade de médicos cadastrados nessa especialidade.
SELECT 
    e.descricao AS especialidade, 
    COUNT(mee.crm) AS quantidade_medicos
FROM especialidade e
LEFT JOIN medico_especialidade mee ON e.id = mee.id_especialidade
GROUP BY e.id, e.descricao
ORDER BY quantidade_medicos DESC;

-- 8. Listar os dados dos agendamentos, exibindo: o nome e e-mail do paciente, data/hora e valor da consulta, e o nome e crm dos médicos.
SELECT 
    pe_pac.nome AS nome_paciente,
    pe_pac.email AS email_paciente,
    a.data_hora_consulta,
    a.valor_consulta,
    pe_med.nome AS nome_medico,
    me.crm AS crm_medico
FROM agendamento a
INNER JOIN paciente pa ON a.codigo_paciente = pa.codigo
INNER JOIN pessoa pe_pac ON pa.cpf = pe_pac.cpf
INNER JOIN medico me ON a.crm_medico = me.crm
INNER JOIN pessoa pe_med ON me.cpf = pe_med.cpf;

-- 9. Listar a data/hora das consultas agendadas para todos os cardiologistas cadastrados.
SELECT 
    a.data_hora_consulta
FROM agendamento a
INNER JOIN medico me ON a.crm_medico = me.crm
INNER JOIN medico_especialidade mee ON me.crm = mee.crm
INNER JOIN especialidade e ON mee.id_especialidade = e.id
WHERE e.descricao ILIKE 'Cardiologia';

-- 10. Listar o nome e CRM dos médicos e a média das suas consultas agendadas para o mês de dezembro/2020.
SELECT 
    pe.nome AS medico,
    me.crm,
    ROUND(AVG(a.valor_consulta), 2) AS media_consultas
FROM pessoa pe
INNER JOIN medico me ON pe.cpf = me.cpf
INNER JOIN agendamento a ON me.crm = a.crm_medico
WHERE EXTRACT(MONTH FROM a.data_hora_consulta) = 12
  AND EXTRACT(YEAR FROM a.data_hora_consulta) = 2020
GROUP BY pe.nome, me.crm;