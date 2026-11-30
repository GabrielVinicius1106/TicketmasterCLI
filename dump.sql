--
-- PostgreSQL Database Dump
--

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: apresentacoes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.apresentacoes (
    codigo_artista integer NOT NULL,
    codigo_evento integer NOT NULL,
    data_apresentacao date NOT NULL,
    horario_apresentacao time without time zone NOT NULL
);


--
-- Name: artistas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.artistas (
    codigo_artista integer NOT NULL,
    nome character(96),
    cpf character(11),
    cnpj character(14),
    data_nascimento timestamp without time zone
);


--
-- Name: artistas_codigo_artista_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.artistas_codigo_artista_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: artistas_codigo_artista_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.artistas_codigo_artista_seq OWNED BY public.artistas.codigo_artista;


--
-- Name: clientes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.clientes (
    codigo_cliente integer NOT NULL,
    email character(32) NOT NULL,
    senha text NOT NULL,
    nome character(96) NOT NULL,
    data_nascimento timestamp without time zone NOT NULL
);


--
-- Name: clientes_codigo_cliente_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.clientes_codigo_cliente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: clientes_codigo_cliente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.clientes_codigo_cliente_seq OWNED BY public.clientes.codigo_cliente;


--
-- Name: eventos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.eventos (
    codigo_evento integer NOT NULL,
    titulo character(32) NOT NULL,
    descricao character(256) NOT NULL,
    data_evento date NOT NULL,
    horario_evento time without time zone NOT NULL,
    classificacao integer NOT NULL,
    pais character(32) NOT NULL,
    cidade character(32) NOT NULL,
    rua character(32) NOT NULL,
    numero integer NOT NULL,
    codigo_organizador integer NOT NULL
);


--
-- Name: eventos_codigo_evento_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.eventos_codigo_evento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: eventos_codigo_evento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.eventos_codigo_evento_seq OWNED BY public.eventos.codigo_evento;


--
-- Name: ingressos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ingressos (
    codigo_ingresso integer NOT NULL,
    preco numeric(12,2) NOT NULL,
    numero_assento integer,
    setor character(8),
    data_compra timestamp without time zone,
    codigo_pedido integer,
    codigo_evento integer NOT NULL
);


--
-- Name: ingressos_codigo_ingresso_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ingressos_codigo_ingresso_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ingressos_codigo_ingresso_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ingressos_codigo_ingresso_seq OWNED BY public.ingressos.codigo_ingresso;


--
-- Name: organizadores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.organizadores (
    codigo_organizador integer NOT NULL,
    cnpj character(14) NOT NULL,
    nome character(32) NOT NULL,
    telefone character(32) NOT NULL
);


--
-- Name: organizadores_codigo_organizador_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.organizadores_codigo_organizador_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: organizadores_codigo_organizador_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.organizadores_codigo_organizador_seq OWNED BY public.organizadores.codigo_organizador;


--
-- Name: pedidos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pedidos (
    codigo_pedido integer NOT NULL,
    data_abertura timestamp without time zone NOT NULL,
    data_fechamento timestamp without time zone,
    codigo_cliente integer NOT NULL
);


--
-- Name: pedidos_codigo_pedido_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pedidos_codigo_pedido_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pedidos_codigo_pedido_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pedidos_codigo_pedido_seq OWNED BY public.pedidos.codigo_pedido;


--
-- Name: artistas codigo_artista; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.artistas ALTER COLUMN codigo_artista SET DEFAULT nextval('public.artistas_codigo_artista_seq'::regclass);


--
-- Name: clientes codigo_cliente; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clientes ALTER COLUMN codigo_cliente SET DEFAULT nextval('public.clientes_codigo_cliente_seq'::regclass);


--
-- Name: eventos codigo_evento; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eventos ALTER COLUMN codigo_evento SET DEFAULT nextval('public.eventos_codigo_evento_seq'::regclass);


--
-- Name: ingressos codigo_ingresso; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ingressos ALTER COLUMN codigo_ingresso SET DEFAULT nextval('public.ingressos_codigo_ingresso_seq'::regclass);


--
-- Name: organizadores codigo_organizador; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.organizadores ALTER COLUMN codigo_organizador SET DEFAULT nextval('public.organizadores_codigo_organizador_seq'::regclass);


--
-- Name: pedidos codigo_pedido; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pedidos ALTER COLUMN codigo_pedido SET DEFAULT nextval('public.pedidos_codigo_pedido_seq'::regclass);


--
-- Data for Name: apresentacoes; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.apresentacoes VALUES (1, 1, '2027-02-13', '21:30:00');
INSERT INTO public.apresentacoes VALUES (16, 2, '2027-01-23', '17:30:00');
INSERT INTO public.apresentacoes VALUES (19, 2, '2027-01-23', '19:30:00');
INSERT INTO public.apresentacoes VALUES (2, 2, '2027-01-23', '21:30:00');
INSERT INTO public.apresentacoes VALUES (15, 3, '2027-03-20', '18:30:00');
INSERT INTO public.apresentacoes VALUES (18, 3, '2027-03-20', '20:15:00');
INSERT INTO public.apresentacoes VALUES (17, 3, '2027-03-20', '22:00:00');
INSERT INTO public.apresentacoes VALUES (20, 4, '2027-04-10', '21:00:00');
INSERT INTO public.apresentacoes VALUES (23, 5, '2027-05-08', '20:00:00');
INSERT INTO public.apresentacoes VALUES (22, 5, '2027-05-08', '22:00:00');
INSERT INTO public.apresentacoes VALUES (3, 6, '2027-04-24', '18:00:00');
INSERT INTO public.apresentacoes VALUES (4, 6, '2027-04-24', '20:30:00');
INSERT INTO public.apresentacoes VALUES (6, 7, '2027-06-05', '20:30:00');
INSERT INTO public.apresentacoes VALUES (8, 7, '2027-06-05', '21:45:00');
INSERT INTO public.apresentacoes VALUES (7, 7, '2027-06-05', '23:00:00');
INSERT INTO public.apresentacoes VALUES (10, 8, '2027-07-17', '23:30:00');
INSERT INTO public.apresentacoes VALUES (11, 9, '2027-08-14', '21:00:00');
INSERT INTO public.apresentacoes VALUES (12, 10, '2027-09-11', '21:00:00');
INSERT INTO public.apresentacoes VALUES (13, 10, '2027-09-12', '20:30:00');
INSERT INTO public.apresentacoes VALUES (14, 10, '2027-09-12', '22:30:00');
INSERT INTO public.apresentacoes VALUES (5, 11, '2027-05-22', '16:00:00');
INSERT INTO public.apresentacoes VALUES (9, 11, '2027-05-22', '18:00:00');
INSERT INTO public.apresentacoes VALUES (21, 12, '2027-10-02', '19:30:00');
INSERT INTO public.apresentacoes VALUES (24, 12, '2027-10-02', '21:30:00');


--
-- Data for Name: artistas; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.artistas VALUES (1, 'Anitta                                                                                          ', '38472910562', NULL, '1993-03-30 00:00:00');
INSERT INTO public.artistas VALUES (2, 'Ivete Sangalo                                                                                   ', '52918374601', NULL, '1972-05-27 00:00:00');
INSERT INTO public.artistas VALUES (3, 'Luan Santana                                                                                    ', '71650293847', NULL, '1991-03-13 00:00:00');
INSERT INTO public.artistas VALUES (4, 'Gusttavo Lima                                                                                   ', '29384756013', NULL, '1989-09-03 00:00:00');
INSERT INTO public.artistas VALUES (5, 'Ludmilla                                                                                        ', '84026173950', NULL, '1995-04-24 00:00:00');
INSERT INTO public.artistas VALUES (6, 'Djavan                                                                                          ', '10593827461', NULL, '1949-01-27 00:00:00');
INSERT INTO public.artistas VALUES (7, 'Caetano Veloso                                                                                  ', '63741985203', NULL, '1942-08-07 00:00:00');
INSERT INTO public.artistas VALUES (8, 'Gilberto Gil                                                                                    ', '47205918366', NULL, '1942-06-26 00:00:00');
INSERT INTO public.artistas VALUES (9, 'Seu Jorge                                                                                       ', '95318274608', NULL, '1970-06-08 00:00:00');
INSERT INTO public.artistas VALUES (10, 'Alok                                                                                            ', '16482739055', NULL, '1991-08-26 00:00:00');
INSERT INTO public.artistas VALUES (11, 'Ed Sheeran                                                                                      ', '80275419364', NULL, '1991-02-17 00:00:00');
INSERT INTO public.artistas VALUES (12, 'Billie Eilish                                                                                   ', '34916072588', NULL, '2001-12-18 00:00:00');
INSERT INTO public.artistas VALUES (13, 'Bruno Mars                                                                                      ', '57093816249', NULL, '1985-10-08 00:00:00');
INSERT INTO public.artistas VALUES (14, 'The Weeknd                                                                                      ', '92750418376', NULL, '1990-02-16 00:00:00');
INSERT INTO public.artistas VALUES (15, 'Pitty                                                                                           ', '41863092715', NULL, '1977-10-07 00:00:00');
INSERT INTO public.artistas VALUES (16, 'Skank                                                                                           ', NULL, '70123456000101', NULL);
INSERT INTO public.artistas VALUES (17, 'Capital Inicial                                                                                 ', NULL, '70234567000102', NULL);
INSERT INTO public.artistas VALUES (18, 'Os Paralamas do Sucesso                                                                         ', NULL, '70345678000103', NULL);
INSERT INTO public.artistas VALUES (19, 'Jota Quest                                                                                      ', NULL, '70456789000104', NULL);
INSERT INTO public.artistas VALUES (20, 'Coldplay                                                                                        ', NULL, '70567890000105', NULL);
INSERT INTO public.artistas VALUES (21, 'Imagine Dragons                                                                                 ', NULL, '70678901000106', NULL);
INSERT INTO public.artistas VALUES (22, 'Metallica                                                                                       ', NULL, '70789012000107', NULL);
INSERT INTO public.artistas VALUES (23, 'Foo Fighters                                                                                    ', NULL, '70890123000108', NULL);
INSERT INTO public.artistas VALUES (24, 'Red Hot Chili Peppers                                                                           ', NULL, '70901234000109', NULL);


--
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.clientes VALUES (1, 'lucas.almeida@email.com         ', 'lucas123', 'Lucas Almeida Pereira                                                                           ', '1996-03-14 00:00:00');
INSERT INTO public.clientes VALUES (2, 'mariana.costa@email.com         ', 'mariana123', 'Mariana Costa Souza                                                                             ', '1999-07-22 00:00:00');
INSERT INTO public.clientes VALUES (3, 'joao.martins@email.com          ', 'joao123', 'João Pedro Martins                                                                              ', '1991-11-05 00:00:00');
INSERT INTO public.clientes VALUES (4, 'fernanda.lima@email.com         ', 'fernanda123', 'Fernanda Oliveira Lima                                                                          ', '1988-01-30 00:00:00');
INSERT INTO public.clientes VALUES (5, 'rafael.ribeiro@email.com        ', 'rafael123', 'Rafael Santos Ribeiro                                                                           ', '2001-09-09 00:00:00');
INSERT INTO public.clientes VALUES (6, 'camila.alves@email.com          ', 'camila123', 'Camila Rodrigues Alves                                                                          ', '1994-05-18 00:00:00');
INSERT INTO public.clientes VALUES (7, 'bruno.carvalho@email.com        ', 'bruno123', 'Bruno Henrique Carvalho                                                                         ', '1985-12-02 00:00:00');
INSERT INTO public.clientes VALUES (8, 'juliana.gomes@email.com         ', 'juliana123', 'Juliana Ferreira Gomes                                                                          ', '1997-04-27 00:00:00');
INSERT INTO public.clientes VALUES (9, 'thiago.nunes@email.com          ', 'thiago123', 'Thiago Barbosa Nunes                                                                            ', '1993-08-11 00:00:00');
INSERT INTO public.clientes VALUES (10, 'beatriz.dias@email.com          ', 'beatriz123', 'Beatriz Moreira Dias                                                                            ', '2000-02-19 00:00:00');
INSERT INTO public.clientes VALUES (11, 'gustavo.rocha@email.com         ', 'gustavo123', 'Gustavo Teixeira Rocha                                                                          ', '1990-10-25 00:00:00');
INSERT INTO public.clientes VALUES (12, 'larissa.araujo@email.com        ', 'larissa123', 'Larissa Mendes Araújo                                                                           ', '1998-06-03 00:00:00');
INSERT INTO public.clientes VALUES (13, 'felipe.freitas@email.com        ', 'felipe123', 'Felipe Cardoso Freitas                                                                          ', '1987-09-16 00:00:00');
INSERT INTO public.clientes VALUES (14, 'amanda.pinto@email.com          ', 'amanda123', 'Amanda Ramos Pinto                                                                              ', '2002-01-08 00:00:00');
INSERT INTO public.clientes VALUES (15, 'eduardo.machado@email.com       ', 'eduardo123', 'Eduardo Lopes Machado                                                                           ', '1995-11-29 00:00:00');


--
-- Data for Name: eventos; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.eventos VALUES (1, 'Anitta Live Tour 2027           ', 'Show da diva do pop brasileiro com cenografia inedita, bailarinos e repertorio com os maiores hits da carreira.                                                                                                                                                 ', '2027-02-13', '20:00:00', 14, 'Brasil                          ', 'São Paulo                       ', 'Av. Paulista                    ', 1578, 1);
INSERT INTO public.eventos VALUES (2, 'Festival Verão Sul 2027         ', 'Festival de verao com tres atracoes nacionais, praca de alimentacao, area de descanso e bar com vista para o mar.                                                                                                                                               ', '2027-01-23', '16:00:00', 12, 'Brasil                          ', 'Florianópolis                   ', 'Av. Beira Mar Norte             ', 900, 2);
INSERT INTO public.eventos VALUES (3, 'Rock in Joinville               ', 'Uma noite com tres bandas do rock nacional para cantar junto os classicos de varias geracoes.                                                                                                                                                                   ', '2027-03-20', '18:00:00', 14, 'Brasil                          ', 'Joinville                       ', 'Rua Dr. João Colin              ', 2055, 3);
INSERT INTO public.eventos VALUES (4, 'Coldplay Brasil Experience      ', 'Espetaculo visual com pulseiras luminosas, fogos e muita emocao. Uma das turnês mais aguardadas do ano.                                                                                                                                                         ', '2027-04-10', '20:00:00', 10, 'Brasil                          ', 'Rio de Janeiro                  ', 'Av. Pasteur                     ', 520, 4);
INSERT INTO public.eventos VALUES (5, 'Metal Night Porto Alegre        ', 'Noite pesada com Foo Fighters abrindo e Metallica no palco principal. Som potente e energia total.                                                                                                                                                              ', '2027-05-08', '19:30:00', 16, 'Brasil                          ', 'Porto Alegre                    ', 'Av. Padre Cacique               ', 891, 3);
INSERT INTO public.eventos VALUES (6, 'Sertanejo Open Air Curitiba     ', 'Festival sertanejo ao ar livre com dois dos maiores nomes do genero, area vip e camarote open bar.                                                                                                                                                              ', '2027-04-24', '17:00:00', 14, 'Brasil                          ', 'Curitiba                        ', 'Rua Buenos Aires                ', 250, 5);
INSERT INTO public.eventos VALUES (7, 'MPB Para Sempre                 ', 'Encontro historico de tres lendas da musica popular brasileira em um unico palco. Evento livre para todos os publicos.                                                                                                                                          ', '2027-06-05', '20:00:00', 0, 'Brasil                          ', 'Belo Horizonte                  ', 'Av. Afonso Pena                 ', 1377, 6);
INSERT INTO public.eventos VALUES (8, 'Electronic Beats Festival       ', 'Festival de musica eletronica com DJs internacionais, laser show, tres palcos e area chill-out.                                                                                                                                                                 ', '2027-07-17', '22:00:00', 18, 'Brasil                          ', 'São Paulo                       ', 'Av. Marquês de São Vicente      ', 1767, 4);
INSERT INTO public.eventos VALUES (9, 'Ed Sheeran Acoustic Night       ', 'Apresentacao intimista com violao, loop station e os maiores sucessos do cantor britanico.                                                                                                                                                                      ', '2027-08-14', '20:00:00', 10, 'Brasil                          ', 'São Paulo                       ', 'Rua Turiassu                    ', 955, 1);
INSERT INTO public.eventos VALUES (10, 'Global Pop Weekend              ', 'Final de semana com tres dos maiores nomes do pop mundial. Dois dias de show no mesmo local.                                                                                                                                                                    ', '2027-09-11', '20:00:00', 12, 'Brasil                          ', 'Rio de Janeiro                  ', 'Av. Salvador Allende            ', 6555, 4);
INSERT INTO public.eventos VALUES (11, 'Samba e Pagode na Praça         ', 'Tarde de samba e pagode ao ar livre com artistas consagrados, feijoada e area kids.                                                                                                                                                                             ', '2027-05-22', '15:00:00', 12, 'Brasil                          ', 'Joinville                       ', 'Rua Princesa Isabel             ', 95, 2);
INSERT INTO public.eventos VALUES (12, 'Alternative Rock Festival       ', 'Duas das maiores bandas do rock alternativo mundial em uma noite imperdivel.                                                                                                                                                                                    ', '2027-10-02', '18:00:00', 14, 'Brasil                          ', 'Curitiba                        ', 'Rua Padre Anchieta              ', 1100, 3);


--
-- Data for Name: ingressos; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.ingressos VALUES (1, 450.00, NULL, 'Pista   ', '2026-09-03 10:22:41', 1, 1);
INSERT INTO public.ingressos VALUES (2, 450.00, NULL, 'Pista   ', '2026-09-03 10:22:41', 1, 1);
INSERT INTO public.ingressos VALUES (3, 280.00, NULL, 'Pista   ', '2026-09-05 14:09:55', 2, 2);
INSERT INTO public.ingressos VALUES (4, 220.00, NULL, 'Pista   ', '2026-09-12 20:40:12', 3, 3);
INSERT INTO public.ingressos VALUES (5, 220.00, NULL, 'Pista   ', '2026-09-12 20:40:12', 3, 3);
INSERT INTO public.ingressos VALUES (6, 1190.00, 12, 'Cadeira ', '2026-09-18 09:51:03', 4, 4);
INSERT INTO public.ingressos VALUES (7, 1190.00, 13, 'Cadeira ', '2026-09-18 09:51:03', 4, 4);
INSERT INTO public.ingressos VALUES (8, 1350.00, 4, 'Camarote', '2026-09-25 18:17:48', 5, 5);
INSERT INTO public.ingressos VALUES (9, 240.00, NULL, 'Pista   ', '2026-10-02 11:29:30', 6, 6);
INSERT INTO public.ingressos VALUES (10, 240.00, NULL, 'Pista   ', '2026-10-02 11:29:30', 6, 6);
INSERT INTO public.ingressos VALUES (11, 240.00, NULL, 'Pista   ', '2026-10-02 11:29:30', 6, 6);
INSERT INTO public.ingressos VALUES (12, 380.00, 21, 'Cadeira ', '2026-10-08 17:03:11', 7, 7);
INSERT INTO public.ingressos VALUES (13, 380.00, 22, 'Cadeira ', '2026-10-08 17:03:11', 7, 7);
INSERT INTO public.ingressos VALUES (14, 400.00, NULL, 'Pista   ', '2026-10-14 21:18:44', 8, 8);
INSERT INTO public.ingressos VALUES (15, 400.00, NULL, 'Pista   ', '2026-10-14 21:18:44', 8, 8);
INSERT INTO public.ingressos VALUES (16, 960.00, 33, 'Cadeira ', '2026-10-20 08:47:19', 9, 9);
INSERT INTO public.ingressos VALUES (17, 650.00, NULL, 'Pista   ', '2026-10-27 13:14:02', 10, 10);
INSERT INTO public.ingressos VALUES (18, 650.00, NULL, 'Pista   ', '2026-10-27 13:14:02', 10, 10);
INSERT INTO public.ingressos VALUES (19, 90.00, NULL, 'Pista   ', '2026-11-03 19:38:27', 11, 11);
INSERT INTO public.ingressos VALUES (20, 90.00, NULL, 'Pista   ', '2026-11-03 19:38:27', 11, 11);
INSERT INTO public.ingressos VALUES (21, 1050.00, 41, 'Cadeira ', '2026-11-09 12:08:50', 12, 12);
INSERT INTO public.ingressos VALUES (22, 1200.00, 7, 'Camarote', '2026-11-15 15:33:09', 13, 1);
INSERT INTO public.ingressos VALUES (23, 220.00, NULL, 'Pista   ', '2026-11-20 10:19:36', 14, 3);
INSERT INTO public.ingressos VALUES (24, 380.00, 23, 'Cadeira ', '2026-11-24 22:07:15', 15, 7);
INSERT INTO public.ingressos VALUES (25, 280.00, NULL, 'Pista   ', NULL, 16, 2);
INSERT INTO public.ingressos VALUES (26, 980.00, 55, 'Cadeira ', NULL, 17, 5);
INSERT INTO public.ingressos VALUES (27, 980.00, 56, 'Cadeira ', NULL, 17, 5);
INSERT INTO public.ingressos VALUES (28, 650.00, NULL, 'Pista   ', NULL, 18, 10);
INSERT INTO public.ingressos VALUES (29, 450.00, NULL, 'Pista   ', NULL, NULL, 1);
INSERT INTO public.ingressos VALUES (30, 450.00, NULL, 'Pista   ', NULL, NULL, 1);
INSERT INTO public.ingressos VALUES (31, 450.00, NULL, 'Pista   ', NULL, NULL, 1);
INSERT INTO public.ingressos VALUES (32, 450.00, NULL, 'Pista   ', NULL, NULL, 1);
INSERT INTO public.ingressos VALUES (33, 450.00, NULL, 'Pista   ', NULL, NULL, 1);
INSERT INTO public.ingressos VALUES (34, 450.00, NULL, 'Pista   ', NULL, NULL, 1);
INSERT INTO public.ingressos VALUES (35, 900.00, 101, 'Cadeira ', NULL, NULL, 1);
INSERT INTO public.ingressos VALUES (36, 900.00, 102, 'Cadeira ', NULL, NULL, 1);
INSERT INTO public.ingressos VALUES (37, 900.00, 103, 'Cadeira ', NULL, NULL, 1);
INSERT INTO public.ingressos VALUES (38, 900.00, 104, 'Cadeira ', NULL, NULL, 1);
INSERT INTO public.ingressos VALUES (39, 280.00, NULL, 'Pista   ', NULL, NULL, 2);
INSERT INTO public.ingressos VALUES (40, 280.00, NULL, 'Pista   ', NULL, NULL, 2);
INSERT INTO public.ingressos VALUES (41, 280.00, NULL, 'Pista   ', NULL, NULL, 2);
INSERT INTO public.ingressos VALUES (42, 280.00, NULL, 'Pista   ', NULL, NULL, 2);
INSERT INTO public.ingressos VALUES (43, 280.00, NULL, 'Pista   ', NULL, NULL, 2);
INSERT INTO public.ingressos VALUES (44, 280.00, NULL, 'Pista   ', NULL, NULL, 2);
INSERT INTO public.ingressos VALUES (45, 520.00, 101, 'Cadeira ', NULL, NULL, 2);
INSERT INTO public.ingressos VALUES (46, 520.00, 102, 'Cadeira ', NULL, NULL, 2);
INSERT INTO public.ingressos VALUES (47, 520.00, 103, 'Cadeira ', NULL, NULL, 2);
INSERT INTO public.ingressos VALUES (48, 520.00, 104, 'Cadeira ', NULL, NULL, 2);
INSERT INTO public.ingressos VALUES (49, 220.00, NULL, 'Pista   ', NULL, NULL, 3);
INSERT INTO public.ingressos VALUES (50, 220.00, NULL, 'Pista   ', NULL, NULL, 3);
INSERT INTO public.ingressos VALUES (51, 220.00, NULL, 'Pista   ', NULL, NULL, 3);
INSERT INTO public.ingressos VALUES (52, 220.00, NULL, 'Pista   ', NULL, NULL, 3);
INSERT INTO public.ingressos VALUES (53, 220.00, NULL, 'Pista   ', NULL, NULL, 3);
INSERT INTO public.ingressos VALUES (54, 220.00, NULL, 'Pista   ', NULL, NULL, 3);
INSERT INTO public.ingressos VALUES (55, 420.00, 101, 'Cadeira ', NULL, NULL, 3);
INSERT INTO public.ingressos VALUES (56, 420.00, 102, 'Cadeira ', NULL, NULL, 3);
INSERT INTO public.ingressos VALUES (57, 420.00, 103, 'Cadeira ', NULL, NULL, 3);
INSERT INTO public.ingressos VALUES (58, 420.00, 104, 'Cadeira ', NULL, NULL, 3);
INSERT INTO public.ingressos VALUES (59, 590.00, NULL, 'Pista   ', NULL, NULL, 4);
INSERT INTO public.ingressos VALUES (60, 590.00, NULL, 'Pista   ', NULL, NULL, 4);
INSERT INTO public.ingressos VALUES (61, 590.00, NULL, 'Pista   ', NULL, NULL, 4);
INSERT INTO public.ingressos VALUES (62, 590.00, NULL, 'Pista   ', NULL, NULL, 4);
INSERT INTO public.ingressos VALUES (63, 590.00, NULL, 'Pista   ', NULL, NULL, 4);
INSERT INTO public.ingressos VALUES (64, 590.00, NULL, 'Pista   ', NULL, NULL, 4);
INSERT INTO public.ingressos VALUES (65, 1190.00, 101, 'Cadeira ', NULL, NULL, 4);
INSERT INTO public.ingressos VALUES (66, 1190.00, 102, 'Cadeira ', NULL, NULL, 4);
INSERT INTO public.ingressos VALUES (67, 1190.00, 103, 'Cadeira ', NULL, NULL, 4);
INSERT INTO public.ingressos VALUES (68, 1190.00, 104, 'Cadeira ', NULL, NULL, 4);
INSERT INTO public.ingressos VALUES (69, 480.00, NULL, 'Pista   ', NULL, NULL, 5);
INSERT INTO public.ingressos VALUES (70, 480.00, NULL, 'Pista   ', NULL, NULL, 5);
INSERT INTO public.ingressos VALUES (71, 480.00, NULL, 'Pista   ', NULL, NULL, 5);
INSERT INTO public.ingressos VALUES (72, 480.00, NULL, 'Pista   ', NULL, NULL, 5);
INSERT INTO public.ingressos VALUES (73, 480.00, NULL, 'Pista   ', NULL, NULL, 5);
INSERT INTO public.ingressos VALUES (74, 480.00, NULL, 'Pista   ', NULL, NULL, 5);
INSERT INTO public.ingressos VALUES (75, 980.00, 101, 'Cadeira ', NULL, NULL, 5);
INSERT INTO public.ingressos VALUES (76, 980.00, 102, 'Cadeira ', NULL, NULL, 5);
INSERT INTO public.ingressos VALUES (77, 980.00, 103, 'Cadeira ', NULL, NULL, 5);
INSERT INTO public.ingressos VALUES (78, 980.00, 104, 'Cadeira ', NULL, NULL, 5);
INSERT INTO public.ingressos VALUES (79, 240.00, NULL, 'Pista   ', NULL, NULL, 6);
INSERT INTO public.ingressos VALUES (80, 240.00, NULL, 'Pista   ', NULL, NULL, 6);
INSERT INTO public.ingressos VALUES (81, 240.00, NULL, 'Pista   ', NULL, NULL, 6);
INSERT INTO public.ingressos VALUES (82, 240.00, NULL, 'Pista   ', NULL, NULL, 6);
INSERT INTO public.ingressos VALUES (83, 240.00, NULL, 'Pista   ', NULL, NULL, 6);
INSERT INTO public.ingressos VALUES (84, 240.00, NULL, 'Pista   ', NULL, NULL, 6);
INSERT INTO public.ingressos VALUES (85, 460.00, 101, 'Cadeira ', NULL, NULL, 6);
INSERT INTO public.ingressos VALUES (86, 460.00, 102, 'Cadeira ', NULL, NULL, 6);
INSERT INTO public.ingressos VALUES (87, 460.00, 103, 'Cadeira ', NULL, NULL, 6);
INSERT INTO public.ingressos VALUES (88, 460.00, 104, 'Cadeira ', NULL, NULL, 6);
INSERT INTO public.ingressos VALUES (89, 150.00, NULL, 'Pista   ', NULL, NULL, 7);
INSERT INTO public.ingressos VALUES (90, 150.00, NULL, 'Pista   ', NULL, NULL, 7);
INSERT INTO public.ingressos VALUES (91, 150.00, NULL, 'Pista   ', NULL, NULL, 7);
INSERT INTO public.ingressos VALUES (92, 150.00, NULL, 'Pista   ', NULL, NULL, 7);
INSERT INTO public.ingressos VALUES (93, 150.00, NULL, 'Pista   ', NULL, NULL, 7);
INSERT INTO public.ingressos VALUES (94, 150.00, NULL, 'Pista   ', NULL, NULL, 7);
INSERT INTO public.ingressos VALUES (95, 380.00, 101, 'Cadeira ', NULL, NULL, 7);
INSERT INTO public.ingressos VALUES (96, 380.00, 102, 'Cadeira ', NULL, NULL, 7);
INSERT INTO public.ingressos VALUES (97, 380.00, 103, 'Cadeira ', NULL, NULL, 7);
INSERT INTO public.ingressos VALUES (98, 380.00, 104, 'Cadeira ', NULL, NULL, 7);
INSERT INTO public.ingressos VALUES (99, 400.00, NULL, 'Pista   ', NULL, NULL, 8);
INSERT INTO public.ingressos VALUES (100, 400.00, NULL, 'Pista   ', NULL, NULL, 8);
INSERT INTO public.ingressos VALUES (101, 400.00, NULL, 'Pista   ', NULL, NULL, 8);
INSERT INTO public.ingressos VALUES (102, 400.00, NULL, 'Pista   ', NULL, NULL, 8);
INSERT INTO public.ingressos VALUES (103, 400.00, NULL, 'Pista   ', NULL, NULL, 8);
INSERT INTO public.ingressos VALUES (104, 400.00, NULL, 'Pista   ', NULL, NULL, 8);
INSERT INTO public.ingressos VALUES (105, 800.00, 101, 'Cadeira ', NULL, NULL, 8);
INSERT INTO public.ingressos VALUES (106, 800.00, 102, 'Cadeira ', NULL, NULL, 8);
INSERT INTO public.ingressos VALUES (107, 800.00, 103, 'Cadeira ', NULL, NULL, 8);
INSERT INTO public.ingressos VALUES (108, 800.00, 104, 'Cadeira ', NULL, NULL, 8);
INSERT INTO public.ingressos VALUES (109, 520.00, NULL, 'Pista   ', NULL, NULL, 9);
INSERT INTO public.ingressos VALUES (110, 520.00, NULL, 'Pista   ', NULL, NULL, 9);
INSERT INTO public.ingressos VALUES (111, 520.00, NULL, 'Pista   ', NULL, NULL, 9);
INSERT INTO public.ingressos VALUES (112, 520.00, NULL, 'Pista   ', NULL, NULL, 9);
INSERT INTO public.ingressos VALUES (113, 520.00, NULL, 'Pista   ', NULL, NULL, 9);
INSERT INTO public.ingressos VALUES (114, 520.00, NULL, 'Pista   ', NULL, NULL, 9);
INSERT INTO public.ingressos VALUES (115, 960.00, 101, 'Cadeira ', NULL, NULL, 9);
INSERT INTO public.ingressos VALUES (116, 960.00, 102, 'Cadeira ', NULL, NULL, 9);
INSERT INTO public.ingressos VALUES (117, 960.00, 103, 'Cadeira ', NULL, NULL, 9);
INSERT INTO public.ingressos VALUES (118, 960.00, 104, 'Cadeira ', NULL, NULL, 9);
INSERT INTO public.ingressos VALUES (119, 650.00, NULL, 'Pista   ', NULL, NULL, 10);
INSERT INTO public.ingressos VALUES (120, 650.00, NULL, 'Pista   ', NULL, NULL, 10);
INSERT INTO public.ingressos VALUES (121, 650.00, NULL, 'Pista   ', NULL, NULL, 10);
INSERT INTO public.ingressos VALUES (122, 650.00, NULL, 'Pista   ', NULL, NULL, 10);
INSERT INTO public.ingressos VALUES (123, 650.00, NULL, 'Pista   ', NULL, NULL, 10);
INSERT INTO public.ingressos VALUES (124, 650.00, NULL, 'Pista   ', NULL, NULL, 10);
INSERT INTO public.ingressos VALUES (125, 1300.00, 101, 'Cadeira ', NULL, NULL, 10);
INSERT INTO public.ingressos VALUES (126, 1300.00, 102, 'Cadeira ', NULL, NULL, 10);
INSERT INTO public.ingressos VALUES (127, 1300.00, 103, 'Cadeira ', NULL, NULL, 10);
INSERT INTO public.ingressos VALUES (128, 1300.00, 104, 'Cadeira ', NULL, NULL, 10);
INSERT INTO public.ingressos VALUES (129, 90.00, NULL, 'Pista   ', NULL, NULL, 11);
INSERT INTO public.ingressos VALUES (130, 90.00, NULL, 'Pista   ', NULL, NULL, 11);
INSERT INTO public.ingressos VALUES (131, 90.00, NULL, 'Pista   ', NULL, NULL, 11);
INSERT INTO public.ingressos VALUES (132, 90.00, NULL, 'Pista   ', NULL, NULL, 11);
INSERT INTO public.ingressos VALUES (133, 90.00, NULL, 'Pista   ', NULL, NULL, 11);
INSERT INTO public.ingressos VALUES (134, 90.00, NULL, 'Pista   ', NULL, NULL, 11);
INSERT INTO public.ingressos VALUES (135, 180.00, 101, 'Cadeira ', NULL, NULL, 11);
INSERT INTO public.ingressos VALUES (136, 180.00, 102, 'Cadeira ', NULL, NULL, 11);
INSERT INTO public.ingressos VALUES (137, 180.00, 103, 'Cadeira ', NULL, NULL, 11);
INSERT INTO public.ingressos VALUES (138, 180.00, 104, 'Cadeira ', NULL, NULL, 11);
INSERT INTO public.ingressos VALUES (139, 540.00, NULL, 'Pista   ', NULL, NULL, 12);
INSERT INTO public.ingressos VALUES (140, 540.00, NULL, 'Pista   ', NULL, NULL, 12);
INSERT INTO public.ingressos VALUES (141, 540.00, NULL, 'Pista   ', NULL, NULL, 12);
INSERT INTO public.ingressos VALUES (142, 540.00, NULL, 'Pista   ', NULL, NULL, 12);
INSERT INTO public.ingressos VALUES (143, 540.00, NULL, 'Pista   ', NULL, NULL, 12);
INSERT INTO public.ingressos VALUES (144, 540.00, NULL, 'Pista   ', NULL, NULL, 12);
INSERT INTO public.ingressos VALUES (145, 1050.00, 101, 'Cadeira ', NULL, NULL, 12);
INSERT INTO public.ingressos VALUES (146, 1050.00, 102, 'Cadeira ', NULL, NULL, 12);
INSERT INTO public.ingressos VALUES (147, 1050.00, 103, 'Cadeira ', NULL, NULL, 12);
INSERT INTO public.ingressos VALUES (148, 1050.00, 104, 'Cadeira ', NULL, NULL, 12);


--
-- Data for Name: organizadores; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.organizadores VALUES (1, '11222333000181', 'Pulse Entretenimento            ', '+55 11 4002-1001                ');
INSERT INTO public.organizadores VALUES (2, '22333444000172', 'Sul Eventos & Shows             ', '+55 47 3422-2002                ');
INSERT INTO public.organizadores VALUES (3, '33444555000163', 'Rock Brasil Produções           ', '+55 51 3030-3003                ');
INSERT INTO public.organizadores VALUES (4, '44555666000154', 'Arena Música Produtora          ', '+55 21 2525-4004                ');
INSERT INTO public.organizadores VALUES (5, '55666777000145', 'Viva Festival Entretenim.       ', '+55 41 3333-5005                ');
INSERT INTO public.organizadores VALUES (6, '66777888000136', 'Cia do Palco Eventos            ', '+55 31 3232-6006                ');


--
-- Data for Name: pedidos; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.pedidos VALUES (1, '2026-09-03 10:15:00', '2026-09-03 10:22:41', 1);
INSERT INTO public.pedidos VALUES (2, '2026-09-05 14:02:10', '2026-09-05 14:09:55', 2);
INSERT INTO public.pedidos VALUES (3, '2026-09-12 20:31:00', '2026-09-12 20:40:12', 3);
INSERT INTO public.pedidos VALUES (4, '2026-09-18 09:45:30', '2026-09-18 09:51:03', 4);
INSERT INTO public.pedidos VALUES (5, '2026-09-25 18:10:00', '2026-09-25 18:17:48', 5);
INSERT INTO public.pedidos VALUES (6, '2026-10-02 11:20:00', '2026-10-02 11:29:30', 6);
INSERT INTO public.pedidos VALUES (7, '2026-10-08 16:55:20', '2026-10-08 17:03:11', 7);
INSERT INTO public.pedidos VALUES (8, '2026-10-14 21:12:00', '2026-10-14 21:18:44', 8);
INSERT INTO public.pedidos VALUES (9, '2026-10-20 08:40:00', '2026-10-20 08:47:19', 9);
INSERT INTO public.pedidos VALUES (10, '2026-10-27 13:05:00', '2026-10-27 13:14:02', 10);
INSERT INTO public.pedidos VALUES (11, '2026-11-03 19:30:00', '2026-11-03 19:38:27', 11);
INSERT INTO public.pedidos VALUES (12, '2026-11-09 12:00:00', '2026-11-09 12:08:50', 12);
INSERT INTO public.pedidos VALUES (13, '2026-11-15 15:25:00', '2026-11-15 15:33:09', 13);
INSERT INTO public.pedidos VALUES (14, '2026-11-20 10:10:00', '2026-11-20 10:19:36', 1);
INSERT INTO public.pedidos VALUES (15, '2026-11-24 22:00:00', '2026-11-24 22:07:15', 3);
INSERT INTO public.pedidos VALUES (16, '2026-11-27 09:30:00', NULL, 14);
INSERT INTO public.pedidos VALUES (17, '2026-11-29 17:45:00', NULL, 15);
INSERT INTO public.pedidos VALUES (18, '2026-11-29 20:20:00', NULL, 2);


--
-- Name: artistas_codigo_artista_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.artistas_codigo_artista_seq', 24, true);


--
-- Name: clientes_codigo_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.clientes_codigo_cliente_seq', 15, true);


--
-- Name: eventos_codigo_evento_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.eventos_codigo_evento_seq', 12, true);


--
-- Name: ingressos_codigo_ingresso_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.ingressos_codigo_ingresso_seq', 148, true);


--
-- Name: organizadores_codigo_organizador_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.organizadores_codigo_organizador_seq', 6, true);


--
-- Name: pedidos_codigo_pedido_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pedidos_codigo_pedido_seq', 18, true);


--
-- Name: artistas artistas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.artistas
    ADD CONSTRAINT artistas_pkey PRIMARY KEY (codigo_artista);


--
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (codigo_cliente);


--
-- Name: eventos eventos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eventos
    ADD CONSTRAINT eventos_pkey PRIMARY KEY (codigo_evento);


--
-- Name: ingressos ingressos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ingressos
    ADD CONSTRAINT ingressos_pkey PRIMARY KEY (codigo_ingresso);


--
-- Name: organizadores organizadores_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.organizadores
    ADD CONSTRAINT organizadores_pkey PRIMARY KEY (codigo_organizador);


--
-- Name: pedidos pedidos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pedidos
    ADD CONSTRAINT pedidos_pkey PRIMARY KEY (codigo_pedido);


--
-- Name: apresentacoes apresentacoes_codigo_artista_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.apresentacoes
    ADD CONSTRAINT apresentacoes_codigo_artista_fkey FOREIGN KEY (codigo_artista) REFERENCES public.artistas(codigo_artista);


--
-- Name: apresentacoes apresentacoes_codigo_evento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.apresentacoes
    ADD CONSTRAINT apresentacoes_codigo_evento_fkey FOREIGN KEY (codigo_evento) REFERENCES public.eventos(codigo_evento);


--
-- Name: eventos eventos_codigo_organizador_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eventos
    ADD CONSTRAINT eventos_codigo_organizador_fkey FOREIGN KEY (codigo_organizador) REFERENCES public.organizadores(codigo_organizador);


--
-- Name: ingressos ingressos_codigo_evento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ingressos
    ADD CONSTRAINT ingressos_codigo_evento_fkey FOREIGN KEY (codigo_evento) REFERENCES public.eventos(codigo_evento);


--
-- Name: ingressos ingressos_codigo_pedido_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ingressos
    ADD CONSTRAINT ingressos_codigo_pedido_fkey FOREIGN KEY (codigo_pedido) REFERENCES public.pedidos(codigo_pedido);


--
-- Name: pedidos pedidos_codigo_cliente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pedidos
    ADD CONSTRAINT pedidos_codigo_cliente_fkey FOREIGN KEY (codigo_cliente) REFERENCES public.clientes(codigo_cliente);


--
-- PostgreSQL database dump complete
--

\unrestrict adqa3H8gHaOlfGina5jELYwpWUZuyDiuvaW5JQS6MyQovEznSCu6OPUn6yvNrG7

