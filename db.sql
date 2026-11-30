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
	codigo_cliente  SERIAL     NOT NULL,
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
	codigo_organizador SERIAL    NOT NULL,
	PRIMARY KEY (codigo_evento),
	FOREIGN KEY (codigo_organizador) REFERENCES organizadores(codigo_organizador)
 );

CREATE TABLE ingressos (
	codigo_ingresso SERIAL 		   NOT NULL,
	preco  			DECIMAL(12, 2) NOT NULL, -- Precisão de 12 Casas. Escala de 2 Casas (casas decimais)
	numero_assento  INT,
	setor           CHAR(8),
	data_compra     TIMESTAMP,
	codigo_pedido   SERIAL,
	codigo_evento   SERIAL NOT NULL,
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
	codigo_artista       SERIAL NOT NULL,
	codigo_evento        SERIAL NOT NULL,
	data_apresentacao    DATE   NOT NULL,
	horario_apresentacao TIME   NOT NULL,
	FOREIGN KEY (codigo_artista) REFERENCES artistas(codigo_artista),
	FOREIGN KEY (codigo_evento)  REFERENCES eventos(codigo_evento)
);

