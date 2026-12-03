-- topico 2 - questão 3
INSERT INTO pessoa (nome, telefone, email, cidade_id) VALUES
('<b>Teste</b>', '1234-5678', 'teste@ifam.edu.br', 1);

select id, nome from pessoa
where id = (select max(id) from pessoa);
-- resultado: id = 5, nome = <b>Teste</b>