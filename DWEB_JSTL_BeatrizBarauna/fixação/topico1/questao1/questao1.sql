-- topico 1 - questão 1
INSERT INTO pessoa (nome, telefone, email, cidade_id) VALUES
('Beatriz', '3234-5678', 'beatriz@ifam.edu.br', null);

select id, nome, cidade_id from pessoa
where id = (select max(id) from pessoa);
-- resultado: id = 4, nome = Beatriz, cidade = null