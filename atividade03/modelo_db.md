# Atividade 3 - Construção dos Comandos SQL (Horários dos Medicamentos)

## Identificação da Equipe
- **Aluno 1:** [Seu Nome Completo]
- **Aluno 2:** [Nome do Colega]
- **Aluno 3:** [Nome do Colega (se houver)]

## Modelo Relacional

- **usuario** (<u>email</u>, nome, senha)
- **medico** (<u>crm</u>, nome, especialidade, *email_usuario*)
- **remedio** (<u>id_remedio</u>, nome_fantasia, dosagem, *email_usuario*)
- **prescricao** (<u>id_prescricao</u>, posologia, data_hora_inicio, tempo_uso_dias, qtd_vezes_dia, *email_usuario*, *crm_medico*, *id_remedio*)
- **cronograma** (<u>id_cronograma</u>, data_hora_prevista, data_hora_confirmacao, status, *id_prescricao*)

## Dicionário de Dados

### Tabela: `usuario`
| Coluna | Tipo | Restrições | Descrição |
| :--- | :--- | :--- | :--- |
| `email` | `VARCHAR(100)` | `PRIMARY KEY` | E-mail único do usuário |
| `nome` | `VARCHAR(100)` | `NOT NULL` | Nome completo do usuário |
| `senha` | `VARCHAR(255)` | `NOT NULL` | Senha de acesso |

### Tabela: `medico`
| Coluna | Tipo | Restrições | Descrição |
| :--- | :--- | :--- | :--- |
| `crm` | `VARCHAR(20)` | `PRIMARY KEY` | Registro profissional do médico |
| `nome` | `VARCHAR(100)` | `NOT NULL` | Nome completo do médico |
| `especialidade` | `VARCHAR(80)` | `NOT NULL` | Especialidade médica |
| `email_usuario` | `VARCHAR(100)` | `NOT NULL`, `FK` → `usuario(email)` | Usuário que cadastrou o médico |

### Tabela: `remedio`
| Coluna | Tipo | Restrições | Descrição |
| :--- | :--- | :--- | :--- |
| `id_remedio` | `SERIAL` | `PRIMARY KEY` | Identificador único do medicamento |
| `nome_fantasia` | `VARCHAR(100)` | `NOT NULL` | Nome comercial/fantasia do remédio |
| `dosagem` | `VARCHAR(50)` | `NOT NULL` | Dosagem do medicamento (ex.: 500mg) |
| `email_usuario` | `VARCHAR(100)` | `NOT NULL`, `FK` → `usuario(email)` | Usuário que cadastrou o remédio |

### Tabela: `prescricao`
| Coluna | Tipo | Restrições | Descrição |
| :--- | :--- | :--- | :--- |
| `id_prescricao` | `SERIAL` | `PRIMARY KEY` | Identificador único da prescrição |
| `posologia` | `TEXT` | `NOT NULL` | Instruções de uso (ex.: 1 comprimido) |
| `data_hora_inicio` | `TIMESTAMP` | `NOT NULL` | Data e hora de início do tratamento |
| `tempo_uso_dias` | `INT` | `NOT NULL`, `CHECK (> 0)` | Quantidade de dias de uso |
| `qtd_vezes_dia` | `INT` | `NOT NULL`, `CHECK (> 0)` | Quantidade de vezes por dia |
| `email_usuario` | `VARCHAR(100)` | `NOT NULL`, `FK` → `usuario(email)` | Usuário dono da prescrição |
| `crm_medico` | `VARCHAR(20)` | `NOT NULL`, `FK` → `medico(crm)` | Médico responsável pela prescrição |
| `id_remedio` | `INT` | `NOT NULL`, `FK` → `remedio(id_remedio)` | Medicamento prescrito |

### Tabela: `cronograma`
| Coluna | Tipo | Restrições | Descrição |
| :--- | :--- | :--- | :--- |
| `id_cronograma` | `SERIAL` | `PRIMARY KEY` | Identificador do horário agendado |
| `data_hora_prevista` | `TIMESTAMP` | `NOT NULL` | Data e hora previstas para tomar o remédio |
| `data_hora_confirmacao` | `TIMESTAMP` | `NULL` | Data e hora em que o usuário confirmou o uso |
| `status` | `VARCHAR(20)` | `NOT NULL`, `DEFAULT 'Pendente'` | Status (Pendente, Tomado, Atrasado) |
| `id_prescricao` | `INT` | `NOT NULL`, `FK` → `prescricao(id_prescricao)` | Prescrição que gerou o cronograma |