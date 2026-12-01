-- 1. Listar todos os dados de todas as pessoas cadastradas.
SELECT * FROM public.pessoa;


-- 2. Listar nome, e-mail e data de nascimento de todas as pessoas cadastradas.
SELECT nome, email, data_nasc FROM public.pessoa;


-- 3. Listar nome, e-mail e data de nascimento da 3a a 8a pessoa, ordenando por CPF.
SELECT nome, email, data_nasc FROM public.pessoa ORDER BY cpf OFFSET 2 LIMIT 6;


-- 4. Listar nome, e-mail e idade das pessoas cadastradas.
SELECT nome, email, EXTRACT(year FROM AGE(CURRENT_DATE, data_nasc)) AS idade FROM public.pessoa;


-- 5. Listar a quantidade de agendamentos.
SELECT COUNT(*) AS quantidade_agendamentos FROM public.agendamento;


-- 6. Listar data/hora das consultas e valores com desconto de 5%, formatados em reais.
SELECT dh_consulta, 'R$ ' || TO_CHAR(valor_consulta * 0.95, 'FM999999990.00') AS valor_com_desconto FROM public.agendamento;


-- 7. Listar CPF, nome e e-mail dos pacientes que nao possuem plano de saude.
SELECT pessoa.cpf, pessoa.nome, pessoa.email 
FROM public.paciente paciente 
JOIN public.pessoa pessoa ON pessoa.cpf = paciente.cpf_pessoa 
WHERE paciente.plano_saude IS FALSE;


-- 8. Listar os dados dos agendamentos registrados para o mesmo mes da consulta.
SELECT * FROM public.agendamento 
WHERE EXTRACT(MONTH FROM dh_agendamento) = EXTRACT(MONTH FROM dh_consulta);


-- 9. Listar CPF, nome e e-mail dos pacientes que nao possuem telefone.
SELECT pessoa.cpf, pessoa.nome, pessoa.email 
FROM public.paciente paciente 
JOIN public.pessoa pessoa ON pessoa.cpf = paciente.cpf_pessoa 
WHERE pessoa.telefone IS NULL;


-- 10. Listar a data das consultas cujo valor esta entre R$ 50,00 e R$ 100,00.
SELECT dh_consulta::date AS data_consulta 
FROM public.agendamento 
WHERE valor_consulta BETWEEN 50 AND 100;


-- 11. Listar CPF, nome e e-mail dos pacientes que moram em Natal.
SELECT pessoa.cpf, pessoa.nome, pessoa.email 
FROM public.paciente paciente 
JOIN public.pessoa pessoa ON pessoa.cpf = paciente.cpf_pessoa 
WHERE pessoa.endereco ILIKE '%Natal%';


-- 12. Listar CPF, nome, e-mail e data de nascimento dos pacientes ordenados por data de nascimento.
SELECT pessoa.cpf, pessoa.nome, pessoa.email, pessoa.data_nasc 
FROM public.paciente paciente 
JOIN public.pessoa pessoa ON pessoa.cpf = paciente.cpf_pessoa 
ORDER BY pessoa.data_nasc;


-- 13. Listar a quantidade de pacientes que nao possuem plano de saude.
SELECT COUNT(*) AS pacientes_sem_plano FROM public.paciente WHERE plano_saude IS FALSE;


-- 14. Listar o menor e o maior valor das consultas agendadas para cada dia que contém consultas.
SELECT dh_consulta::date AS dia,
      MIN(valor_consulta) AS menor_valor,
      MAX(valor_consulta) AS maior_valor
FROM public.agendamento
GROUP BY dh_consulta::date
ORDER BY dia;


-- 15. Listar a media dos valores das consultas agendadas para o mes de dezembro.
SELECT AVG(valor_consulta) AS media_consultas_dezembro
FROM public.agendamento
WHERE EXTRACT(MONTH FROM dh_consulta) = 12;


-- 16. Listar nome e e-mail das pessoas que agendaram alguma consulta para o dia do seu aniversário.
SELECT DISTINCT pessoa.nome, pessoa.email
FROM public.pessoa pessoa
JOIN public.agendamento agendamento ON agendamento.cpf_paciente = pessoa.cpf
WHERE EXTRACT(MONTH FROM agendamento.dh_consulta) = EXTRACT(MONTH FROM pessoa.data_nasc)
  AND EXTRACT(DAY FROM agendamento.dh_consulta) = EXTRACT(DAY FROM pessoa.data_nasc);


-- 17. Listar nome, e-mail e CPF dos medicos e as suas respectivas especialidades.
SELECT pessoa.nome, pessoa.email, pessoa.cpf, especialidade.descricao AS especialidade
FROM public.medico medico
JOIN public.pessoa pessoa ON pessoa.cpf = medico.cpf_pessoa
JOIN public.medico_especialidade medico_especialidade ON medico_especialidade.cpf_medico = medico.cpf_pessoa
JOIN public.especialidade especialidade ON especialidade.id = medico_especialidade.id_especialidade
ORDER BY pessoa.nome, especialidade.descricao;


-- 18. Listar a quantidade de consultas para cada medico.
SELECT pessoa.nome, COUNT(agendamento.cpf_medico) AS quantidade_consultas
FROM public.medico medico
JOIN public.pessoa pessoa ON pessoa.cpf = medico.cpf_pessoa
LEFT JOIN public.agendamento agendamento ON agendamento.cpf_medico = medico.cpf_pessoa
GROUP BY pessoa.cpf, pessoa.nome
ORDER BY pessoa.nome;

