-- Atividade 3 - Script SELECT (Horários dos Medicamentos)

-- Comando C1. Listar todos os campos de todos os registros da tabela usuario.
SELECT *
FROM usuario;

-- Comando C2. Listar nome fantasia e dosagem dos remédios cadastrados pela usuária ana.silva@email.com (condição simples).
SELECT nome_fantasia, dosagem
FROM remedio
WHERE email_usuario = 'ana.silva@email.com';

-- Comando C3. Listar posologia, tempo de uso e quantidade de vezes ao dia das prescrições com uso maior ou igual a 7 dias e ao menos 2 vezes por dia (condição composta).
SELECT posologia, tempo_uso_dias, qtd_vezes_dia
FROM prescricao
WHERE tempo_uso_dias >= 7
  AND qtd_vezes_dia >= 2;

-- Comando C4. Listar a quantidade de prescrições por usuário, considerando apenas prescrições com tempo de uso maior que 5 dias (usando GROUP BY com condição).
SELECT email_usuario, COUNT(*) AS total_prescricoes
FROM prescricao
WHERE tempo_uso_dias > 5
GROUP BY email_usuario;

-- Comando C5. Listar nome e especialidade dos médicos que possuem prescrições com tempo de uso acima da média geral de todas as prescrições (SELECT aninhado / subconsulta).
SELECT nome, especialidade
FROM medico
WHERE crm IN (
    SELECT crm_medico
    FROM prescricao
    WHERE tempo_uso_dias > (
        SELECT AVG(tempo_uso_dias)
        FROM prescricao
    )
);