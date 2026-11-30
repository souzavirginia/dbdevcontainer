-- 1. Listar todos os dados de todas as pessoas cadastradas.
SELECT *
FROM public.pessoa;

-- 2. Listar nome, e-mail e data de nascimento de todas as pessoas cadastradas.
SELECT nome, email, data_nasc
FROM public.pessoa;

-- 3. Listar nome, e-mail e data de nascimento da 3a a 8a pessoa, ordenando por CPF.
-- O esquema nao registra a ordem de cadastro; o CPF fornece uma ordem deterministica.
SELECT nome, email, data_nasc
FROM public.pessoa
ORDER BY cpf
OFFSET 2
LIMIT 6;

-- 4. Listar nome, e-mail e idade das pessoas cadastradas.
SELECT nome, email, DATE_PART('year', AGE(CURRENT_DATE, data_nasc)) AS idade
FROM public.pessoa;

-- 5. Listar a quantidade de agendamentos.
SELECT COUNT(*) AS quantidade_agendamentos
FROM public.agendamento;

-- 6. Listar data/hora das consultas e valores com desconto de 5%, formatados em reais.
SELECT dh_consulta,
       'R$ ' || TO_CHAR(valor_consulta * 0.95, 'FM999999990.00') AS valor_com_desconto
FROM public.agendamento;

-- 7. Listar CPF, nome e e-mail dos pacientes que nao possuem plano de saude.
SELECT pe.cpf, pe.nome, pe.email
FROM public.paciente pa
JOIN public.pessoa pe ON pe.cpf = pa.cpf_pessoa
WHERE pa.plano_saude IS FALSE;

-- 8. Listar os agendamentos registrados no mesmo mes e ano da consulta.
SELECT *
FROM public.agendamento
WHERE DATE_TRUNC('month', dh_agendamento) = DATE_TRUNC('month', dh_consulta);

-- 9. Listar CPF, nome e e-mail dos pacientes que nao possuem telefone.
SELECT pe.cpf, pe.nome, pe.email
FROM public.paciente pa
JOIN public.pessoa pe ON pe.cpf = pa.cpf_pessoa
WHERE pe.telefone IS NULL;

-- 10. Listar a data das consultas cujo valor esta entre R$ 50,00 e R$ 100,00.
SELECT dh_consulta::date AS data_consulta
FROM public.agendamento
WHERE valor_consulta BETWEEN 50 AND 100;

-- 11. Listar CPF, nome e e-mail dos pacientes que moram em Natal.
SELECT pe.cpf, pe.nome, pe.email
FROM public.paciente pa
JOIN public.pessoa pe ON pe.cpf = pa.cpf_pessoa
WHERE pe.endereco ILIKE '%Natal%';

-- 12. Listar CPF, nome, e-mail e data de nascimento dos pacientes por data de nascimento.
SELECT pe.cpf, pe.nome, pe.email, pe.data_nasc
FROM public.paciente pa
JOIN public.pessoa pe ON pe.cpf = pa.cpf_pessoa
ORDER BY pe.data_nasc;

-- 13. Listar a quantidade de pacientes que nao possuem plano de saude.
SELECT COUNT(*) AS quantidade_pacientes_sem_plano
FROM public.paciente
WHERE plano_saude IS FALSE;

-- 14. Listar o menor e o maior valor das consultas para cada dia com consultas.
SELECT dh_consulta::date AS dia,
       MIN(valor_consulta) AS menor_valor,
       MAX(valor_consulta) AS maior_valor
FROM public.agendamento
GROUP BY dh_consulta::date
ORDER BY dia;

-- 15. Listar a media dos valores das consultas agendadas em dezembro.
SELECT AVG(valor_consulta) AS media_consultas_de_dezembro
FROM public.agendamento
WHERE EXTRACT(MONTH FROM dh_consulta) = 12;

-- 16. Listar nome e e-mail das pessoas com consulta marcada no dia e mes do aniversario.
SELECT DISTINCT pe.nome, pe.email
FROM public.pessoa pe
JOIN public.agendamento ag ON ag.cpf_paciente = pe.cpf
WHERE EXTRACT(MONTH FROM ag.dh_consulta) = EXTRACT(MONTH FROM pe.data_nasc)
  AND EXTRACT(DAY FROM ag.dh_consulta) = EXTRACT(DAY FROM pe.data_nasc);

-- 17. Listar nome, e-mail e CPF dos medicos com suas respectivas especialidades.
SELECT pe.nome, pe.email, pe.cpf, es.descricao AS especialidade
FROM public.medico me
JOIN public.pessoa pe ON pe.cpf = me.cpf_pessoa
JOIN public.medico_especialidade mes ON mes.cpf_medico = me.cpf_pessoa
JOIN public.especialidade es ON es.id = mes.id_especialidade
ORDER BY pe.nome, es.descricao;

-- 18. Listar a quantidade de consultas para cada medico, incluindo medicos sem consultas.
SELECT pe.nome, COUNT(ag.cpf_medico) AS quantidade_consultas
FROM public.medico me
JOIN public.pessoa pe ON pe.cpf = me.cpf_pessoa
LEFT JOIN public.agendamento ag ON ag.cpf_medico = me.cpf_pessoa
GROUP BY pe.cpf, pe.nome
ORDER BY pe.nome;