-- Atividade - Comandos DQL (Sistema Agendamento)

-- 1. Listar todos os dados de todas as pessoas cadastradas.
SELECT * FROM pessoa;

-- 2. Listar nome, e-mail e data de nascimento das pessoas cadastradas.
SELECT nome, email, data_nasc 
FROM pessoa;

-- 3. Listar nome, e-mail e data de nascimento da 3a à 8a pessoa cadastrada.
SELECT nome, email, data_nasc
FROM pessoa
OFFSET 2 LIMIT 6;

-- 4. Listar nome, e-mail e idade das pessoas cadastradas.
SELECT nome, email,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, data_nasc)) AS idade -- calcula o intervalo entre a data atual e a data de nascimento, retornando o valor inteiro e criando a coluna 'idade'
FROM pessoa;

-- 5. Listar a quantidade de agendamentos.
SELECT COUNT(*) AS quantidade_agendamentos -- COUNT(*) retorna a quantidade de linhas da tabela, e o AS cria uma coluna (aliais)
FROM agendamento;

-- 6. Listar a data/hora das consultas e os respectivos valores com desconto de 5%. Os valores devem ser precedidos com "R$". Por exemplo: R$ 150.00.
SELECT data_hora_consulta, CONCAT('R$ ', ROUND(valor_consulta - (valor_consulta * 0.05), 2)) AS valor_desconto
FROM agendamento;

-- 7. Listar nome, cpf e e-mail dos pacientes que não possuem plano de saúde
SELECT pe.nome, pe.cpf, pe.email
FROM pessoa pe
INNER JOIN paciente pa ON pe.cpf = pa.cpf
WHERE pa.plano_saude ILIKE 'Não'; -- ILIKE -> usado para fazer a comparação de strings sem diferenciar maiúsculas e minúsculas.

-- 8. Listar os dados dos agendamentos registrados para o mesmo mês da consulta.
SELECT *
FROM agendamento
WHERE EXTRACT(MONTH FROM data_hora_consulta) = EXTRACT(MONTH FROM data_hora_agendamento)
  AND EXTRACT(YEAR FROM data_hora_consulta) = EXTRACT(YEAR FROM data_hora_agendamento);

-- 9. Listar cpf, nome e e-mail dos pacientes que não possuem telefone.
SELECT pe.cpf, pe.nome, pe.email
FROM pessoa pe
INNER JOIN paciente pa ON pe.cpf = pa.cpf
WHERE pe.telefone IS NULL;

-- 10. Listar a data das consultas cujo o valor está entre R$ 50.00 e R$ 100.00.
SELECT data_hora_consulta
FROM agendamento
WHERE valor_consulta BETWEEN 50.00 AND 100.00;

-- 11. Listar cpf, nome e e-mail dos pacientes que moram em "Natal".
SELECT pe.cpf, pe.nome, pe.email
FROM pessoa pe
INNER JOIN paciente pa ON pe.cpf = pa.cpf
WHERE pe.endereco ILIKE '%Natal%'; -- '%' para encontrar 'Natal' em qualquer parte do endereço

-- 12. Listar cpf, nome, e-mail e data de nascimento dos pacientes ordenados pela data de nascimento.
SELECT pe.cpf, pe.nome, pe.email, pe.data_nasc
FROM pessoa pe
INNER JOIN paciente pa ON pe.cpf = pa.cpf
ORDER BY pe.data_nasc ASC;

-- 13. Listar a quantidade de pacientes que não possuem plano de saúde.
SELECT COUNT(*) AS quant_paciente
FROM paciente
WHERE plano_saude ILIKE 'Não';

-- 14. Listar o maior e o menor valor das consultas agendadas para cada dia que contém consulta.
SELECT 
  DATE(data_hora_consulta) AS dia_consulta,
  MAX(valor_consulta) AS maior_valor,
  MIN(valor_consulta) AS menor_valor
FROM agendamento
GROUP BY DATE(data_hora_consulta)
ORDER BY dia_consulta ASC;

-- 15. Listar a média dos valores das consultas agendadas para o mês de Dezembro.
SELECT ROUND(AVG(valor_consulta), 2) AS media_dezembro
FROM agendamento
WHERE EXTRACT(MONTH FROM data_hora_consulta) = 12;

-- 16. Listar nome e e-mail das pessoas que agendaram alguma consulta para o dia do seu aniversário.
SELECT DISTINCT pe.nome, pe.email   -- DISTRICT: evita duplicação
FROM pessoa pe
INNER JOIN paciente pa ON pe.cpf = pa.cpf
INNER JOIN agendamento a ON pa.codigo = a.codigo_paciente
WHERE EXTRACT(MONTH FROM pe.data_nasc) = EXTRACT(MONTH FROM a.data_hora_consulta)
  AND EXTRACT(DAY FROM pe.data_nasc) = EXTRACT(DAY FROM a.data_hora_consulta);

-- 17. Listar o nome, e-mail, cpf dos médicos e as suas respectivas especialidades.
SELECT pe.nome, pe.email, pe.cpf, e.descricao AS especialidade
FROM pessoa pe
INNER JOIN medico me ON pe.cpf = me.cpf
INNER JOIN medico_especialidade mee ON me.crm = mee.crm
INNER JOIN especialidade e ON mee.id_especialidade = e.id;

-- 18. Listar a quantidade de consultas para cada médico.
SELECT pe.nome AS medico, me.crm, COUNT(a.crm_medico) AS quantidade_consultas
FROM pessoa pe
INNER JOIN medico me ON pe.cpf = me.cpf
LEFT JOIN agendamento a ON me.crm = a.crm_medico
GROUP BY pe.nome, me.crm
ORDER BY quantidade_consultas DESC;