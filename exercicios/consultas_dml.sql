/* Insere na Tabela */

INSERT INTO pessoa(nome, email, cpf, data_nasc, endereco, telefone)
    VALUES
        ('Pedro I', 'pp@email.com', '002','1479-01-10', 'R. Vasco', NULL),
        ('Pedro II', 'ps@email.com', '003', '1516-02-10', 'R. Flamengo', 5501),
        ('D João VI', 'dj@email.com', '001', '1415-12-01', 'R. Portugal', NULL),
        ('JJ Xavier', 'jj@email.com', '004', '1746-11-12', 'R. Minas', 5502);

INSERT INTO paciente(cpf_pessoa, senha, plano_saude)
    VALUES
        ('002', 'senha1', 'FALSE'),
        ('003', 'senha2', 'TRUE');

INSERT INTO medico(cpf_pessoa, crm)
    VALUES
        ('001', '111'),
        ('004', '112');

INSERT INTO especialidade(descricao)
    VALUES 
        ('Pediatra'),
        ('Cardiologista'),
        ('Ortopedista');

INSERT INTO medico_especialidade(cpf_medico, id_especialidade)
    VALUES
        ('001', '01'),
        ('004', '02'),
        ('004', '03');

INSERT INTO agendamento(cpf_paciente, cpf_medico, dh_consulta, dh_agendamento, valor_consulta)
    VALUES
        ('002', '001', '1782-04-14 16:00:00', '1782-03-14 10:04:45', '80' ),
        ('002', '004', '1782-04-15 10:00:00', '1782-03-14 10:04:45', '100'),
        ('002', '004', '1783-05-17 08:00:00', '1783-05-10 16:32:00', '100'),
        ('003', '001', '1783-05-17 08:30:00', '1783-05-09 09:05:56', '0');


/* Atualiza a Tabela */

UPDATE pessoa 
    SET data_nasc = '1416-12-01' WHERE nome = 'D João VI';

UPDATE pessoa 
    SET telefone = '5503', email = 'pf@email.com' WHERE nome = 'Pedro I';

UPDATE pessoa
    SET telefone = CONCAT('9', telefone) WHERE telefone is not null;

UPDATE agendamento
    SET dh_consulta = CAST('1783-05-19' AS DATE) + CAST(dh_consulta AS TIME), valor_consulta = '150' 
    WHERE CAST(dh_consulta AS DATE) = '1783-05-17';

UPDATE medico_especialidade
    SET id_especialidade = '01' WHERE cpf_medico = '004' AND id_especialidade = '02';


/* Deleta da Tabela */


/* Cancela consulta de Pedro I para 19-05-1783 */
DELETE FROM agendamento
    WHERE cpf_paciente = '002' AND dh_consulta::date = DATE '1783-05-19';

/* Remove agendamentos de D João VI com valor R$ 0 */
DELETE FROM agendamento
    WHERE cpf_medico = '001' AND valor_consulta = 0;

/* Remover pacientes que tem plano ou que não possuem telefone*/
DELETE FROM agendamento
    WHERE cpf_paciente IN (
        SELECT cpf_pessoa
        FROM paciente
        WHERE plano_saude IS TRUE
            OR cpf_pessoa IN (
            SELECT cpf FROM pessoa WHERE telefone IS NULL
       )
);

DELETE FROM paciente
    WHERE plano_saude IS TRUE OR cpf_pessoa IN (
       SELECT cpf FROM pessoa WHERE telefone IS NULL
   );

/* Remover JJ Xavier */
DELETE FROM agendamento 
    WHERE cpf_medico = '004';

DELETE FROM medico_especialidade 
    WHERE cpf_medico = '004';

DELETE FROM medico 
    WHERE cpf_pessoa = '004';

DELETE FROM pessoa 
    WHERE cpf = '004';







SELECT * FROM public.medico;