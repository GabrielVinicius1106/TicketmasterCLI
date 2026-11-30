CREATE TABLE clientes (
    codigo_cliente  SERIAL    NOT NULL,
    email      	    CHAR(32)  NOT NULL,
    senha 			TEXT      NOT NULL,
    nome 			CHAR(96)  NOT NULL,
	data_nascimento TIMESTAMP NOT NULL,
	PRIMARY KEY (codigo_cliente)
);

CREATE TABLE pedidos (
	codigo_pedido   SERIAL     NOT NULL,
	data_abertura   TIMESTAMP  NOT NULL,
	data_fechamento TIMESTAMP,
	codigo_cliente  INT        NOT NULL,
	PRIMARY KEY (codigo_pedido),
	FOREIGN KEY (codigo_cliente) REFERENCES clientes(codigo_cliente)
);

CREATE TABLE organizadores (
	codigo_organizador	SERIAL   NOT NULL,
	cnpj 				CHAR(14) NOT NULL,
	nome				CHAR(32) NOT NULL,
	telefone            CHAR(32) NOT NULL,
	PRIMARY KEY (codigo_organizador)
);

CREATE TABLE eventos (
	codigo_evento      SERIAL    NOT NULL,
	titulo             CHAR(32)  NOT NULL,
	descricao          CHAR(256) NOT NULL,
	data_evento        DATE      NOT NULL,
	horario_evento     TIME      NOT NULL,
	classificacao      INT		 NOT NULL,
	pais               CHAR(32)  NOT NULL,
	cidade             CHAR(32)  NOT NULL,
	rua            	   CHAR(32)  NOT NULL,
	numero             INT       NOT NULL,
	codigo_organizador INT       NOT NULL,
	PRIMARY KEY (codigo_evento),
	FOREIGN KEY (codigo_organizador) REFERENCES organizadores(codigo_organizador)
 );

CREATE TABLE ingressos (
	codigo_ingresso SERIAL 		   NOT NULL,
	preco  			DECIMAL(12, 2) NOT NULL, -- Precisão de 12 Casas. Escala de 2 Casas (casas decimais)
	numero_assento  INT,
	setor           CHAR(8),
	data_compra     TIMESTAMP,
	codigo_pedido   INT,
	codigo_evento   INT NOT NULL,
	PRIMARY KEY (codigo_ingresso),
	FOREIGN KEY (codigo_pedido) REFERENCES pedidos(codigo_pedido),
	FOREIGN KEY (codigo_evento) REFERENCES eventos(codigo_evento)
);

CREATE TABLE artistas (
	codigo_artista	SERIAL NOT NULL,
	nome			CHAR(96),
	cpf				CHAR(11),
	cnpj			CHAR(14),
	data_nascimento TIMESTAMP,
	PRIMARY KEY (codigo_artista)
);

CREATE TABLE apresentacoes (
	codigo_artista       INT    NOT NULL,
	codigo_evento        INT    NOT NULL,
	data_apresentacao    DATE   NOT NULL,
	horario_apresentacao TIME   NOT NULL,
	FOREIGN KEY (codigo_artista) REFERENCES artistas(codigo_artista),
	FOREIGN KEY (codigo_evento)  REFERENCES eventos(codigo_evento)
);

INSERT INTO clientes (codigo_cliente, email, senha, nome, data_nascimento) VALUES
( 1, 'lucas.almeida@email.com',    'lucas123', 'Lucas Almeida Pereira',    '1996-03-14 00:00:00'),
( 2, 'mariana.costa@email.com',    'mariana123', 'Mariana Costa Souza',      '1999-07-22 00:00:00'),
( 3, 'joao.martins@email.com',     'joao123', 'João Pedro Martins',      '1991-11-05 00:00:00'),
( 4, 'fernanda.lima@email.com',    'fernanda123', 'Fernanda Oliveira Lima',  '1988-01-30 00:00:00'),
( 5, 'rafael.ribeiro@email.com',   'rafael123', 'Rafael Santos Ribeiro',    '2001-09-09 00:00:00'),
( 6, 'camila.alves@email.com',     'camila123', 'Camila Rodrigues Alves',  '1994-05-18 00:00:00'),
( 7, 'bruno.carvalho@email.com',   'bruno123', 'Bruno Henrique Carvalho', '1985-12-02 00:00:00'),
( 8, 'juliana.gomes@email.com',    'juliana123', 'Juliana Ferreira Gomes',  '1997-04-27 00:00:00'),
( 9, 'thiago.nunes@email.com',     'thiago123', 'Thiago Barbosa Nunes',    '1993-08-11 00:00:00'),
(10, 'beatriz.dias@email.com',     'beatriz123', 'Beatriz Moreira Dias',    '2000-02-19 00:00:00'),
(11, 'gustavo.rocha@email.com',    'gustavo123', 'Gustavo Teixeira Rocha',  '1990-10-25 00:00:00'),
(12, 'larissa.araujo@email.com',   'larissa123', 'Larissa Mendes Araújo',   '1998-06-03 00:00:00'),
(13, 'felipe.freitas@email.com',   'felipe123', 'Felipe Cardoso Freitas',   '1987-09-16 00:00:00'),
(14, 'amanda.pinto@email.com',     'amanda123', 'Amanda Ramos Pinto',      '2002-01-08 00:00:00'),
(15, 'eduardo.machado@email.com',  'eduardo123', 'Eduardo Lopes Machado',   '1995-11-29 00:00:00');


INSERT INTO organizadores (codigo_organizador, cnpj, nome, telefone) VALUES
(1, '11222333000181', 'Pulse Entretenimento',      '+55 11 4002-1001'),
(2, '22333444000172', 'Sul Eventos & Shows',       '+55 47 3422-2002'),
(3, '33444555000163', 'Rock Brasil Produções',     '+55 51 3030-3003'),
(4, '44555666000154', 'Arena Música Produtora',    '+55 21 2525-4004'),
(5, '55666777000145', 'Viva Festival Entretenim.', '+55 41 3333-5005'),
(6, '66777888000136', 'Cia do Palco Eventos',      '+55 31 3232-6006');

INSERT INTO artistas (codigo_artista, nome, cpf, cnpj, data_nascimento) VALUES
( 1, 'Anitta',                   '38472910562', NULL, '1993-03-30 00:00:00'),
( 2, 'Ivete Sangalo',            '52918374601', NULL, '1972-05-27 00:00:00'),
( 3, 'Luan Santana',             '71650293847', NULL, '1991-03-13 00:00:00'),
( 4, 'Gusttavo Lima',            '29384756013', NULL, '1989-09-03 00:00:00'),
( 5, 'Ludmilla',                 '84026173950', NULL, '1995-04-24 00:00:00'),
( 6, 'Djavan',                   '10593827461', NULL, '1949-01-27 00:00:00'),
( 7, 'Caetano Veloso',           '63741985203', NULL, '1942-08-07 00:00:00'),
( 8, 'Gilberto Gil',             '47205918366', NULL, '1942-06-26 00:00:00'),
( 9, 'Seu Jorge',                '95318274608', NULL, '1970-06-08 00:00:00'),
(10, 'Alok',                     '16482739055', NULL, '1991-08-26 00:00:00'),
(11, 'Ed Sheeran',               '80275419364', NULL, '1991-02-17 00:00:00'),
(12, 'Billie Eilish',            '34916072588', NULL, '2001-12-18 00:00:00'),
(13, 'Bruno Mars',               '57093816249', NULL, '1985-10-08 00:00:00'),
(14, 'The Weeknd',               '92750418376', NULL, '1990-02-16 00:00:00'),
(15, 'Pitty',                    '41863092715', NULL, '1977-10-07 00:00:00'),
(16, 'Skank',                    NULL, '70123456000101', NULL),
(17, 'Capital Inicial',          NULL, '70234567000102', NULL),
(18, 'Os Paralamas do Sucesso',  NULL, '70345678000103', NULL),
(19, 'Jota Quest',               NULL, '70456789000104', NULL),
(20, 'Coldplay',                 NULL, '70567890000105', NULL),
(21, 'Imagine Dragons',          NULL, '70678901000106', NULL),
(22, 'Metallica',                NULL, '70789012000107', NULL),
(23, 'Foo Fighters',             NULL, '70890123000108', NULL),
(24, 'Red Hot Chili Peppers',    NULL, '70901234000109', NULL);

INSERT INTO eventos (codigo_evento, titulo, descricao, data_evento, horario_evento, classificacao, pais, cidade, rua, numero, codigo_organizador) VALUES
( 1, 'Anitta Live Tour 2027',
     'Show da diva do pop brasileiro com cenografia inedita, bailarinos e repertorio com os maiores hits da carreira.',
     '2027-02-13', '20:00', 14, 'Brasil', 'São Paulo',      'Av. Paulista',                 1578, 1),
( 2, 'Festival Verão Sul 2027',
     'Festival de verao com tres atracoes nacionais, praca de alimentacao, area de descanso e bar com vista para o mar.',
     '2027-01-23', '16:00', 12, 'Brasil', 'Florianópolis',  'Av. Beira Mar Norte',           900, 2),
( 3, 'Rock in Joinville',
     'Uma noite com tres bandas do rock nacional para cantar junto os classicos de varias geracoes.',
     '2027-03-20', '18:00', 14, 'Brasil', 'Joinville',      'Rua Dr. João Colin',           2055, 3),
( 4, 'Coldplay Brasil Experience',
     'Espetaculo visual com pulseiras luminosas, fogos e muita emocao. Uma das turnês mais aguardadas do ano.',
     '2027-04-10', '20:00', 10, 'Brasil', 'Rio de Janeiro', 'Av. Pasteur',                   520, 4),
( 5, 'Metal Night Porto Alegre',
     'Noite pesada com Foo Fighters abrindo e Metallica no palco principal. Som potente e energia total.',
     '2027-05-08', '19:30', 16, 'Brasil', 'Porto Alegre',   'Av. Padre Cacique',            891, 3),
( 6, 'Sertanejo Open Air Curitiba',
     'Festival sertanejo ao ar livre com dois dos maiores nomes do genero, area vip e camarote open bar.',
     '2027-04-24', '17:00', 14, 'Brasil', 'Curitiba',       'Rua Buenos Aires',             250, 5),
( 7, 'MPB Para Sempre',
     'Encontro historico de tres lendas da musica popular brasileira em um unico palco. Evento livre para todos os publicos.',
     '2027-06-05', '20:00',  0, 'Brasil', 'Belo Horizonte', 'Av. Afonso Pena',             1377, 6),
( 8, 'Electronic Beats Festival',
     'Festival de musica eletronica com DJs internacionais, laser show, tres palcos e area chill-out.',
     '2027-07-17', '22:00', 18, 'Brasil', 'São Paulo',      'Av. Marquês de São Vicente',  1767, 4),
( 9, 'Ed Sheeran Acoustic Night',
     'Apresentacao intimista com violao, loop station e os maiores sucessos do cantor britanico.',
     '2027-08-14', '20:00', 10, 'Brasil', 'São Paulo',      'Rua Turiassu',                 955, 1),
(10, 'Global Pop Weekend',
     'Final de semana com tres dos maiores nomes do pop mundial. Dois dias de show no mesmo local.',
     '2027-09-11', '20:00', 12, 'Brasil', 'Rio de Janeiro', 'Av. Salvador Allende',        6555, 4),
(11, 'Samba e Pagode na Praça',
     'Tarde de samba e pagode ao ar livre com artistas consagrados, feijoada e area kids.',
     '2027-05-22', '15:00', 12, 'Brasil', 'Joinville',      'Rua Princesa Isabel',           95, 2),
(12, 'Alternative Rock Festival',
     'Duas das maiores bandas do rock alternativo mundial em uma noite imperdivel.',
     '2027-10-02', '18:00', 14, 'Brasil', 'Curitiba',       'Rua Padre Anchieta',          1100, 3);

INSERT INTO pedidos (codigo_pedido, data_abertura, data_fechamento, codigo_cliente) VALUES
( 1, '2026-09-03 10:15:00', '2026-09-03 10:22:41',  1),
( 2, '2026-09-05 14:02:10', '2026-09-05 14:09:55',  2),
( 3, '2026-09-12 20:31:00', '2026-09-12 20:40:12',  3),
( 4, '2026-09-18 09:45:30', '2026-09-18 09:51:03',  4),
( 5, '2026-09-25 18:10:00', '2026-09-25 18:17:48',  5),
( 6, '2026-10-02 11:20:00', '2026-10-02 11:29:30',  6),
( 7, '2026-10-08 16:55:20', '2026-10-08 17:03:11',  7),
( 8, '2026-10-14 21:12:00', '2026-10-14 21:18:44',  8),
( 9, '2026-10-20 08:40:00', '2026-10-20 08:47:19',  9),
(10, '2026-10-27 13:05:00', '2026-10-27 13:14:02', 10),
(11, '2026-11-03 19:30:00', '2026-11-03 19:38:27', 11),
(12, '2026-11-09 12:00:00', '2026-11-09 12:08:50', 12),
(13, '2026-11-15 15:25:00', '2026-11-15 15:33:09', 13),
(14, '2026-11-20 10:10:00', '2026-11-20 10:19:36',  1),
(15, '2026-11-24 22:00:00', '2026-11-24 22:07:15',  3),
-- Pedidos Ainda Abertos (Carrinho): Sem data_fechamento
(16, '2026-11-27 09:30:00', NULL, 14),
(17, '2026-11-29 17:45:00', NULL, 15),
(18, '2026-11-29 20:20:00', NULL,  2);


INSERT INTO ingressos (codigo_ingresso, preco, numero_assento, setor, data_compra, codigo_pedido, codigo_evento) VALUES
-- Pedido 1 (Anitta)
( 1,  450.00, NULL, 'Pista',    '2026-09-03 10:22:41',  1,  1),
( 2,  450.00, NULL, 'Pista',    '2026-09-03 10:22:41',  1,  1),
-- Pedido 2 (Verao Sul)
( 3,  280.00, NULL, 'Pista',    '2026-09-05 14:09:55',  2,  2),
-- Pedido 3 (Rock in Joinville)
( 4,  220.00, NULL, 'Pista',    '2026-09-12 20:40:12',  3,  3),
( 5,  220.00, NULL, 'Pista',    '2026-09-12 20:40:12',  3,  3),
-- Pedido 4 (Coldplay)
( 6, 1190.00,   12, 'Cadeira',  '2026-09-18 09:51:03',  4,  4),
( 7, 1190.00,   13, 'Cadeira',  '2026-09-18 09:51:03',  4,  4),
-- Pedido 5 (Metal Night)
( 8, 1350.00,    4, 'Camarote', '2026-09-25 18:17:48',  5,  5),
-- Pedido 6 (Sertanejo Open Air)
( 9,  240.00, NULL, 'Pista',    '2026-10-02 11:29:30',  6,  6),
(10,  240.00, NULL, 'Pista',    '2026-10-02 11:29:30',  6,  6),
(11,  240.00, NULL, 'Pista',    '2026-10-02 11:29:30',  6,  6),
-- Pedido 7 (MPB Para Sempre)
(12,  380.00,   21, 'Cadeira',  '2026-10-08 17:03:11',  7,  7),
(13,  380.00,   22, 'Cadeira',  '2026-10-08 17:03:11',  7,  7),
-- Pedido 8 (Electronic Beats)
(14,  400.00, NULL, 'Pista',    '2026-10-14 21:18:44',  8,  8),
(15,  400.00, NULL, 'Pista',    '2026-10-14 21:18:44',  8,  8),
-- Pedido 9 (Ed Sheeran)
(16,  960.00,   33, 'Cadeira',  '2026-10-20 08:47:19',  9,  9),
-- Pedido 10 (Global Pop Weekend)
(17,  650.00, NULL, 'Pista',    '2026-10-27 13:14:02', 10, 10),
(18,  650.00, NULL, 'Pista',    '2026-10-27 13:14:02', 10, 10),
-- Pedido 11 (Samba e Pagode)
(19,   90.00, NULL, 'Pista',    '2026-11-03 19:38:27', 11, 11),
(20,   90.00, NULL, 'Pista',    '2026-11-03 19:38:27', 11, 11),
-- Pedido 12 (Alternative Rock)
(21, 1050.00,   41, 'Cadeira',  '2026-11-09 12:08:50', 12, 12),
-- Pedido 13 (Anitta - Camarote)
(22, 1200.00,    7, 'Camarote', '2026-11-15 15:33:09', 13,  1),
-- Pedido 14 (Rock in Joinville)
(23,  220.00, NULL, 'Pista',    '2026-11-20 10:19:36', 14,  3),
-- Pedido 15 (MPB Para Sempre)
(24,  380.00,   23, 'Cadeira',  '2026-11-24 22:07:15', 15,  7),
-- Pedidos Abertos (Carrinho): data_compra ainda NULL
(25,  280.00, NULL, 'Pista',    NULL,                  16,  2),
(26,  980.00,   55, 'Cadeira',  NULL,                  17,  5),
(27,  980.00,   56, 'Cadeira',  NULL,                  17,  5),
(28,  650.00, NULL, 'Pista',    NULL,                  18, 10);

INSERT INTO ingressos (codigo_ingresso, preco, numero_assento, setor, data_compra, codigo_pedido, codigo_evento) VALUES
-- Evento 1: Anitta Live Tour 2027
( 29,  450.00, NULL, 'Pista',   NULL, NULL,  1),
( 30,  450.00, NULL, 'Pista',   NULL, NULL,  1),
( 31,  450.00, NULL, 'Pista',   NULL, NULL,  1),
( 32,  450.00, NULL, 'Pista',   NULL, NULL,  1),
( 33,  450.00, NULL, 'Pista',   NULL, NULL,  1),
( 34,  450.00, NULL, 'Pista',   NULL, NULL,  1),
( 35,  900.00, 101, 'Cadeira', NULL, NULL,  1),
( 36,  900.00, 102, 'Cadeira', NULL, NULL,  1),
( 37,  900.00, 103, 'Cadeira', NULL, NULL,  1),
( 38,  900.00, 104, 'Cadeira', NULL, NULL,  1),
-- Evento 2: Festival Verão Sul 2027
( 39,  280.00, NULL, 'Pista',   NULL, NULL,  2),
( 40,  280.00, NULL, 'Pista',   NULL, NULL,  2),
( 41,  280.00, NULL, 'Pista',   NULL, NULL,  2),
( 42,  280.00, NULL, 'Pista',   NULL, NULL,  2),
( 43,  280.00, NULL, 'Pista',   NULL, NULL,  2),
( 44,  280.00, NULL, 'Pista',   NULL, NULL,  2),
( 45,  520.00, 101, 'Cadeira', NULL, NULL,  2),
( 46,  520.00, 102, 'Cadeira', NULL, NULL,  2),
( 47,  520.00, 103, 'Cadeira', NULL, NULL,  2),
( 48,  520.00, 104, 'Cadeira', NULL, NULL,  2),
-- Evento 3: Rock in Joinville
( 49,  220.00, NULL, 'Pista',   NULL, NULL,  3),
( 50,  220.00, NULL, 'Pista',   NULL, NULL,  3),
( 51,  220.00, NULL, 'Pista',   NULL, NULL,  3),
( 52,  220.00, NULL, 'Pista',   NULL, NULL,  3),
( 53,  220.00, NULL, 'Pista',   NULL, NULL,  3),
( 54,  220.00, NULL, 'Pista',   NULL, NULL,  3),
( 55,  420.00, 101, 'Cadeira', NULL, NULL,  3),
( 56,  420.00, 102, 'Cadeira', NULL, NULL,  3),
( 57,  420.00, 103, 'Cadeira', NULL, NULL,  3),
( 58,  420.00, 104, 'Cadeira', NULL, NULL,  3),
-- Evento 4: Coldplay Brasil Experience
( 59,  590.00, NULL, 'Pista',   NULL, NULL,  4),
( 60,  590.00, NULL, 'Pista',   NULL, NULL,  4),
( 61,  590.00, NULL, 'Pista',   NULL, NULL,  4),
( 62,  590.00, NULL, 'Pista',   NULL, NULL,  4),
( 63,  590.00, NULL, 'Pista',   NULL, NULL,  4),
( 64,  590.00, NULL, 'Pista',   NULL, NULL,  4),
( 65, 1190.00, 101, 'Cadeira', NULL, NULL,  4),
( 66, 1190.00, 102, 'Cadeira', NULL, NULL,  4),
( 67, 1190.00, 103, 'Cadeira', NULL, NULL,  4),
( 68, 1190.00, 104, 'Cadeira', NULL, NULL,  4),
-- Evento 5: Metal Night Porto Alegre
( 69,  480.00, NULL, 'Pista',   NULL, NULL,  5),
( 70,  480.00, NULL, 'Pista',   NULL, NULL,  5),
( 71,  480.00, NULL, 'Pista',   NULL, NULL,  5),
( 72,  480.00, NULL, 'Pista',   NULL, NULL,  5),
( 73,  480.00, NULL, 'Pista',   NULL, NULL,  5),
( 74,  480.00, NULL, 'Pista',   NULL, NULL,  5),
( 75,  980.00, 101, 'Cadeira', NULL, NULL,  5),
( 76,  980.00, 102, 'Cadeira', NULL, NULL,  5),
( 77,  980.00, 103, 'Cadeira', NULL, NULL,  5),
( 78,  980.00, 104, 'Cadeira', NULL, NULL,  5),
-- Evento 6: Sertanejo Open Air Curitiba
( 79,  240.00, NULL, 'Pista',   NULL, NULL,  6),
( 80,  240.00, NULL, 'Pista',   NULL, NULL,  6),
( 81,  240.00, NULL, 'Pista',   NULL, NULL,  6),
( 82,  240.00, NULL, 'Pista',   NULL, NULL,  6),
( 83,  240.00, NULL, 'Pista',   NULL, NULL,  6),
( 84,  240.00, NULL, 'Pista',   NULL, NULL,  6),
( 85,  460.00, 101, 'Cadeira', NULL, NULL,  6),
( 86,  460.00, 102, 'Cadeira', NULL, NULL,  6),
( 87,  460.00, 103, 'Cadeira', NULL, NULL,  6),
( 88,  460.00, 104, 'Cadeira', NULL, NULL,  6),
-- Evento 7: MPB Para Sempre
( 89,  150.00, NULL, 'Pista',   NULL, NULL,  7),
( 90,  150.00, NULL, 'Pista',   NULL, NULL,  7),
( 91,  150.00, NULL, 'Pista',   NULL, NULL,  7),
( 92,  150.00, NULL, 'Pista',   NULL, NULL,  7),
( 93,  150.00, NULL, 'Pista',   NULL, NULL,  7),
( 94,  150.00, NULL, 'Pista',   NULL, NULL,  7),
( 95,  380.00, 101, 'Cadeira', NULL, NULL,  7),
( 96,  380.00, 102, 'Cadeira', NULL, NULL,  7),
( 97,  380.00, 103, 'Cadeira', NULL, NULL,  7),
( 98,  380.00, 104, 'Cadeira', NULL, NULL,  7),
-- Evento 8: Electronic Beats Festival
( 99,  400.00, NULL, 'Pista',   NULL, NULL,  8),
(100,  400.00, NULL, 'Pista',   NULL, NULL,  8),
(101,  400.00, NULL, 'Pista',   NULL, NULL,  8),
(102,  400.00, NULL, 'Pista',   NULL, NULL,  8),
(103,  400.00, NULL, 'Pista',   NULL, NULL,  8),
(104,  400.00, NULL, 'Pista',   NULL, NULL,  8),
(105,  800.00, 101, 'Cadeira', NULL, NULL,  8),
(106,  800.00, 102, 'Cadeira', NULL, NULL,  8),
(107,  800.00, 103, 'Cadeira', NULL, NULL,  8),
(108,  800.00, 104, 'Cadeira', NULL, NULL,  8),
-- Evento 9: Ed Sheeran Acoustic Night
(109,  520.00, NULL, 'Pista',   NULL, NULL,  9),
(110,  520.00, NULL, 'Pista',   NULL, NULL,  9),
(111,  520.00, NULL, 'Pista',   NULL, NULL,  9),
(112,  520.00, NULL, 'Pista',   NULL, NULL,  9),
(113,  520.00, NULL, 'Pista',   NULL, NULL,  9),
(114,  520.00, NULL, 'Pista',   NULL, NULL,  9),
(115,  960.00, 101, 'Cadeira', NULL, NULL,  9),
(116,  960.00, 102, 'Cadeira', NULL, NULL,  9),
(117,  960.00, 103, 'Cadeira', NULL, NULL,  9),
(118,  960.00, 104, 'Cadeira', NULL, NULL,  9),
-- Evento 10: Global Pop Weekend
(119,  650.00, NULL, 'Pista',   NULL, NULL, 10),
(120,  650.00, NULL, 'Pista',   NULL, NULL, 10),
(121,  650.00, NULL, 'Pista',   NULL, NULL, 10),
(122,  650.00, NULL, 'Pista',   NULL, NULL, 10),
(123,  650.00, NULL, 'Pista',   NULL, NULL, 10),
(124,  650.00, NULL, 'Pista',   NULL, NULL, 10),
(125, 1300.00, 101, 'Cadeira', NULL, NULL, 10),
(126, 1300.00, 102, 'Cadeira', NULL, NULL, 10),
(127, 1300.00, 103, 'Cadeira', NULL, NULL, 10),
(128, 1300.00, 104, 'Cadeira', NULL, NULL, 10),
-- Evento 11: Samba e Pagode na Praça
(129,   90.00, NULL, 'Pista',   NULL, NULL, 11),
(130,   90.00, NULL, 'Pista',   NULL, NULL, 11),
(131,   90.00, NULL, 'Pista',   NULL, NULL, 11),
(132,   90.00, NULL, 'Pista',   NULL, NULL, 11),
(133,   90.00, NULL, 'Pista',   NULL, NULL, 11),
(134,   90.00, NULL, 'Pista',   NULL, NULL, 11),
(135,  180.00, 101, 'Cadeira', NULL, NULL, 11),
(136,  180.00, 102, 'Cadeira', NULL, NULL, 11),
(137,  180.00, 103, 'Cadeira', NULL, NULL, 11),
(138,  180.00, 104, 'Cadeira', NULL, NULL, 11),
-- Evento 12: Alternative Rock Festival
(139,  540.00, NULL, 'Pista',   NULL, NULL, 12),
(140,  540.00, NULL, 'Pista',   NULL, NULL, 12),
(141,  540.00, NULL, 'Pista',   NULL, NULL, 12),
(142,  540.00, NULL, 'Pista',   NULL, NULL, 12),
(143,  540.00, NULL, 'Pista',   NULL, NULL, 12),
(144,  540.00, NULL, 'Pista',   NULL, NULL, 12),
(145, 1050.00, 101, 'Cadeira', NULL, NULL, 12),
(146, 1050.00, 102, 'Cadeira', NULL, NULL, 12),
(147, 1050.00, 103, 'Cadeira', NULL, NULL, 12),
(148, 1050.00, 104, 'Cadeira', NULL, NULL, 12);

INSERT INTO apresentacoes (codigo_artista, codigo_evento, data_apresentacao, horario_apresentacao) VALUES
-- 1) Anitta Live Tour 2027
( 1,  1, '2027-02-13', '21:30'),
-- 2) Festival Verao Sul 2027
(16,  2, '2027-01-23', '17:30'),   -- Skank
(19,  2, '2027-01-23', '19:30'),   -- Jota Quest
( 2,  2, '2027-01-23', '21:30'),   -- Ivete Sangalo
-- 3) Rock in Joinville
(15,  3, '2027-03-20', '18:30'),   -- Pitty
(18,  3, '2027-03-20', '20:15'),   -- Os Paralamas do Sucesso
(17,  3, '2027-03-20', '22:00'),   -- Capital Inicial
-- 4) Coldplay Brasil Experience
(20,  4, '2027-04-10', '21:00'),
-- 5) Metal Night Porto Alegre
(23,  5, '2027-05-08', '20:00'),   -- Foo Fighters
(22,  5, '2027-05-08', '22:00'),   -- Metallica
-- 6) Sertanejo Open Air Curitiba
( 3,  6, '2027-04-24', '18:00'),   -- Luan Santana
( 4,  6, '2027-04-24', '20:30'),   -- Gusttavo Lima
-- 7) MPB Para Sempre
( 6,  7, '2027-06-05', '20:30'),   -- Djavan
( 8,  7, '2027-06-05', '21:45'),   -- Gilberto Gil
( 7,  7, '2027-06-05', '23:00'),   -- Caetano Veloso
-- 8) Electronic Beats Festival
(10,  8, '2027-07-17', '23:30'),   -- Alok
-- 9) Ed Sheeran Acoustic Night
(11,  9, '2027-08-14', '21:00'),
-- 10) Global Pop Weekend (2 dias)
(12, 10, '2027-09-11', '21:00'),   -- Billie Eilish (dia 1)
(13, 10, '2027-09-12', '20:30'),   -- Bruno Mars    (dia 2)
(14, 10, '2027-09-12', '22:30'),   -- The Weeknd    (dia 2)
-- 11) Samba e Pagode na Praca
( 5, 11, '2027-05-22', '16:00'),   -- Ludmilla
( 9, 11, '2027-05-22', '18:00'),   -- Seu Jorge
-- 12) Alternative Rock Festival
(21, 12, '2027-10-02', '19:30'),   -- Imagine Dragons
(24, 12, '2027-10-02', '21:30');   -- Red Hot Chili Peppers

-- Ajusta as Sequências das CHAVES PRIMÁRIAS SERIAIS antes de usar o DEFAULT (Next Value)
SELECT setval(pg_get_serial_sequence('clientes',      'codigo_cliente'),     (SELECT MAX(codigo_cliente)     FROM clientes));
SELECT setval(pg_get_serial_sequence('organizadores', 'codigo_organizador'), (SELECT MAX(codigo_organizador) FROM organizadores));
SELECT setval(pg_get_serial_sequence('artistas',      'codigo_artista'),     (SELECT MAX(codigo_artista)     FROM artistas));
SELECT setval(pg_get_serial_sequence('eventos',       'codigo_evento'),      (SELECT MAX(codigo_evento)      FROM eventos));
SELECT setval(pg_get_serial_sequence('pedidos',       'codigo_pedido'),      (SELECT MAX(codigo_pedido)      FROM pedidos));
SELECT setval(pg_get_serial_sequence('ingressos',     'codigo_ingresso'),    (SELECT MAX(codigo_ingresso)    FROM ingressos));

