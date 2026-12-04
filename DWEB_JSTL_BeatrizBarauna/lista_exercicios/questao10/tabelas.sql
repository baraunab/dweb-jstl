CREATE DATABASE IF NOT EXISTS dweb_acervo
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
USE dweb_acervo;

CREATE TABLE categoria (
catid INT AUTO_INCREMENT PRIMARY KEY,
catnome VARCHAR(100) NOT NULL
);

CREATE TABLE livros (
livid INT AUTO_INCREMENT PRIMARY KEY,
livtitulo VARCHAR(100) NOT NULL,
livautor VARCHAR(100) NOT NULL,
livanopublicacao VARCHAR(4) NOT NULL,
categoria INT NOT NULL,
FOREIGN KEY (categoria) REFERENCES categoria(catid)
);

-- Dados iniciais
INSERT INTO categoria VALUES (null, 'Ficcção Científica');
INSERT INTO categoria VALUES (null, 'Ficcção Fantástica');
INSERT INTO categoria VALUES (null, 'Suspense');
INSERT INTO categoria VALUES (null, 'Economia Política');
INSERT INTO categoria VALUES (null, 'Criminal');

INSERT INTO livros (livid, livtitulo, livautor, livanopublicacao, categoria) VALUES (null, 'A Fundação', 'Isaac Asimov', '1912', 1);
INSERT INTO livros (livid, livtitulo, livautor, livanopublicacao, categoria) VALUES (null, 'O Hobbit', 'J. R. R. Tolkien', 1974, 2);
INSERT INTO livros (livid, livtitulo, livautor, livanopublicacao, categoria) VALUES (null, 'Duna', 'Frank Herbert', '1678', 1);
INSERT INTO livros (livid, livtitulo, livautor, livanopublicacao, categoria) VALUES (null, 'Messias de Duna', 'Frank Herbert', '1988', 1);
INSERT INTO livros (livid, livtitulo, livautor, livanopublicacao, categoria) VALUES (null, 'Sherlock Holmes', 'Arthur Conan Doyle', '1967', 5);

-- 4%3dRDrgdrGDR$3Rrd Rse F3 wRW#% twesSs d set w Tes gSR Teu rtHdFbffbDrtyryrtdFdReTe$%7&*ŸuTrYTYT

INSERT INTO livros (livid, livtitulo, livautor, livanopublicacao, categoria) VALUES (null, 'Das Kapital', 'Karl Marx', '1867', 4);
INSERT INTO livros (livid, livtitulo, livautor, livanopublicacao, categoria) VALUES (null, 'Manifesto do Partido Comunista', 'Karl Marx & Frederich Engels', '1848', 4);