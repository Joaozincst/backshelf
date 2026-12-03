--
-- PostgreSQL database dump
--

\restrict CclPD634MHyQtjdF2ehBtMldii7cNiCkBj9ixSGfPuD6K2gdBL07FOiVph1KEro

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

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
-- Name: atividade; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.atividade (
    id_atividade integer NOT NULL,
    id_usuario integer NOT NULL,
    id_jogo integer,
    tipo character varying(30) NOT NULL,
    data_hora timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT atividade_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['adicionou Ã  estante'::character varying, 'alterou status'::character varying, 'avaliou'::character varying, 'leu avaliaÃ§Ã£o'::character varying, 'buscou jogo'::character varying])::text[])))
);


ALTER TABLE public.atividade OWNER TO postgres;

--
-- Name: atividade_id_atividade_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.atividade_id_atividade_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.atividade_id_atividade_seq OWNER TO postgres;

--
-- Name: atividade_id_atividade_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.atividade_id_atividade_seq OWNED BY public.atividade.id_atividade;


--
-- Name: avaliacao; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.avaliacao (
    id_avaliacao integer NOT NULL,
    id_usuario integer,
    id_jogo integer NOT NULL,
    nota integer NOT NULL,
    comentario text,
    data_publicacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    data_edicao timestamp without time zone,
    spoiler boolean DEFAULT false NOT NULL,
    oculta boolean DEFAULT false NOT NULL,
    CONSTRAINT avaliacao_data_publicacao_check CHECK ((data_publicacao <= CURRENT_TIMESTAMP)),
    CONSTRAINT avaliacao_nota_check CHECK (((nota >= 1) AND (nota <= 5)))
);


ALTER TABLE public.avaliacao OWNER TO postgres;

--
-- Name: avaliacao_id_avaliacao_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.avaliacao_id_avaliacao_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.avaliacao_id_avaliacao_seq OWNER TO postgres;

--
-- Name: avaliacao_id_avaliacao_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.avaliacao_id_avaliacao_seq OWNED BY public.avaliacao.id_avaliacao;


--
-- Name: desenvolvedora; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.desenvolvedora (
    id_desenvolvedora integer NOT NULL,
    nome character varying(100) NOT NULL,
    pais_origem character varying(60),
    ano_fundacao integer
);


ALTER TABLE public.desenvolvedora OWNER TO postgres;

--
-- Name: desenvolvedora_id_desenvolvedora_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.desenvolvedora_id_desenvolvedora_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.desenvolvedora_id_desenvolvedora_seq OWNER TO postgres;

--
-- Name: desenvolvedora_id_desenvolvedora_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.desenvolvedora_id_desenvolvedora_seq OWNED BY public.desenvolvedora.id_desenvolvedora;


--
-- Name: estante; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estante (
    id_estante integer NOT NULL,
    id_usuario integer NOT NULL,
    id_jogo integer NOT NULL,
    id_plataforma integer NOT NULL,
    status character varying(20) NOT NULL,
    data_adicao timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    data_atualizacao timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT estante_status_check CHECK (((status)::text = ANY ((ARRAY['Quero jogar'::character varying, 'Jogando'::character varying, 'Zerado'::character varying, 'Abandonado'::character varying])::text[])))
);


ALTER TABLE public.estante OWNER TO postgres;

--
-- Name: estante_id_estante_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estante_id_estante_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estante_id_estante_seq OWNER TO postgres;

--
-- Name: estante_id_estante_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estante_id_estante_seq OWNED BY public.estante.id_estante;


--
-- Name: genero; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genero (
    id_genero integer NOT NULL,
    nome character varying(50) NOT NULL,
    descricao text
);


ALTER TABLE public.genero OWNER TO postgres;

--
-- Name: genero_id_genero_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.genero_id_genero_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.genero_id_genero_seq OWNER TO postgres;

--
-- Name: genero_id_genero_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.genero_id_genero_seq OWNED BY public.genero.id_genero;


--
-- Name: jogo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jogo (
    id_jogo integer NOT NULL,
    id_desenvolvedora integer NOT NULL,
    titulo character varying(150) NOT NULL,
    sinopse text,
    data_lancamento date NOT NULL,
    classificacao_indicativa character varying(20),
    url_capa character varying(255),
    nota_media numeric(3,2) DEFAULT 0.00,
    total_avaliacoes integer DEFAULT 0
);


ALTER TABLE public.jogo OWNER TO postgres;

--
-- Name: jogo_genero; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jogo_genero (
    id_jogo integer NOT NULL,
    id_genero integer NOT NULL
);


ALTER TABLE public.jogo_genero OWNER TO postgres;

--
-- Name: jogo_id_jogo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jogo_id_jogo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jogo_id_jogo_seq OWNER TO postgres;

--
-- Name: jogo_id_jogo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jogo_id_jogo_seq OWNED BY public.jogo.id_jogo;


--
-- Name: jogo_plataforma; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jogo_plataforma (
    id_jogo integer NOT NULL,
    id_plataforma integer NOT NULL
);


ALTER TABLE public.jogo_plataforma OWNER TO postgres;

--
-- Name: plataforma; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.plataforma (
    id_plataforma integer NOT NULL,
    nome character varying(50) NOT NULL,
    fabricante character varying(60)
);


ALTER TABLE public.plataforma OWNER TO postgres;

--
-- Name: plataforma_id_plataforma_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.plataforma_id_plataforma_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.plataforma_id_plataforma_seq OWNER TO postgres;

--
-- Name: plataforma_id_plataforma_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.plataforma_id_plataforma_seq OWNED BY public.plataforma.id_plataforma;


--
-- Name: recomendacao; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.recomendacao (
    id_recomendacao integer NOT NULL,
    id_usuario integer NOT NULL,
    id_jogo integer NOT NULL,
    data_geracao timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    pontuacao numeric(5,2) NOT NULL,
    motivo character varying(255) NOT NULL,
    situacao character varying(20) DEFAULT 'pendente'::character varying NOT NULL,
    CONSTRAINT recomendacao_situacao_check CHECK (((situacao)::text = ANY ((ARRAY['pendente'::character varying, 'visualizada'::character varying, 'descartada'::character varying])::text[])))
);


ALTER TABLE public.recomendacao OWNER TO postgres;

--
-- Name: recomendacao_id_recomendacao_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.recomendacao_id_recomendacao_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.recomendacao_id_recomendacao_seq OWNER TO postgres;

--
-- Name: recomendacao_id_recomendacao_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.recomendacao_id_recomendacao_seq OWNED BY public.recomendacao.id_recomendacao;


--
-- Name: usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuario (
    id_usuario integer NOT NULL,
    nome_usuario character varying(50) NOT NULL,
    email character varying(120) NOT NULL,
    senha_hash character varying(255) NOT NULL,
    data_cadastro timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    biografia text,
    situacao_conta character varying(20) DEFAULT 'ativa'::character varying NOT NULL,
    perfil_acesso character varying(20) DEFAULT 'comum'::character varying NOT NULL,
    CONSTRAINT usuario_perfil_acesso_check CHECK (((perfil_acesso)::text = ANY ((ARRAY['comum'::character varying, 'administrador'::character varying])::text[]))),
    CONSTRAINT usuario_situacao_conta_check CHECK (((situacao_conta)::text = ANY ((ARRAY['ativa'::character varying, 'suspensa'::character varying, 'excluida'::character varying])::text[])))
);


ALTER TABLE public.usuario OWNER TO postgres;

--
-- Name: usuario_id_usuario_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuario_id_usuario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_id_usuario_seq OWNER TO postgres;

--
-- Name: usuario_id_usuario_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_id_usuario_seq OWNED BY public.usuario.id_usuario;


--
-- Name: atividade id_atividade; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atividade ALTER COLUMN id_atividade SET DEFAULT nextval('public.atividade_id_atividade_seq'::regclass);


--
-- Name: avaliacao id_avaliacao; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.avaliacao ALTER COLUMN id_avaliacao SET DEFAULT nextval('public.avaliacao_id_avaliacao_seq'::regclass);


--
-- Name: desenvolvedora id_desenvolvedora; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.desenvolvedora ALTER COLUMN id_desenvolvedora SET DEFAULT nextval('public.desenvolvedora_id_desenvolvedora_seq'::regclass);


--
-- Name: estante id_estante; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estante ALTER COLUMN id_estante SET DEFAULT nextval('public.estante_id_estante_seq'::regclass);


--
-- Name: genero id_genero; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genero ALTER COLUMN id_genero SET DEFAULT nextval('public.genero_id_genero_seq'::regclass);


--
-- Name: jogo id_jogo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jogo ALTER COLUMN id_jogo SET DEFAULT nextval('public.jogo_id_jogo_seq'::regclass);


--
-- Name: plataforma id_plataforma; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.plataforma ALTER COLUMN id_plataforma SET DEFAULT nextval('public.plataforma_id_plataforma_seq'::regclass);


--
-- Name: recomendacao id_recomendacao; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recomendacao ALTER COLUMN id_recomendacao SET DEFAULT nextval('public.recomendacao_id_recomendacao_seq'::regclass);


--
-- Name: usuario id_usuario; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario ALTER COLUMN id_usuario SET DEFAULT nextval('public.usuario_id_usuario_seq'::regclass);


--
-- Data for Name: atividade; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.atividade (id_atividade, id_usuario, id_jogo, tipo, data_hora) FROM stdin;
1	1	1	avaliou	2026-12-02 23:24:09.981405
2	2	2	buscou jogo	2026-12-02 23:24:09.981405
\.


--
-- Data for Name: avaliacao; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.avaliacao (id_avaliacao, id_usuario, id_jogo, nota, comentario, data_publicacao, data_edicao, spoiler, oculta) FROM stdin;
1	1	1	5	Jogo incr¡vel	2026-12-02 23:24:09.978748	\N	f	f
2	2	1	4	Muito dif¡cil no come‡o	2026-12-02 23:24:09.978748	\N	f	f
\.


--
-- Data for Name: desenvolvedora; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.desenvolvedora (id_desenvolvedora, nome, pais_origem, ano_fundacao) FROM stdin;
1	Nintendo	JapÆo	1889
2	FromSoftware	JapÆo	1986
\.


--
-- Data for Name: estante; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estante (id_estante, id_usuario, id_jogo, id_plataforma, status, data_adicao, data_atualizacao) FROM stdin;
1	1	1	1	Jogando	2026-12-02 23:24:09.976475	2026-12-02 23:24:09.976475
2	1	2	1	Zerado	2026-12-02 23:24:09.976475	2026-12-02 23:24:09.976475
3	2	1	1	Quero jogar	2026-12-02 23:24:09.976475	2026-12-02 23:24:09.976475
\.


--
-- Data for Name: genero; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.genero (id_genero, nome, descricao) FROM stdin;
1	RPG	Jogos de interpreta‡Æo de pap‚is
2	A‡Æo	Jogos focados em reflexo e combate
\.


--
-- Data for Name: jogo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jogo (id_jogo, id_desenvolvedora, titulo, sinopse, data_lancamento, classificacao_indicativa, url_capa, nota_media, total_avaliacoes) FROM stdin;
1	2	Elden Ring	Mundo aberto sombrio	2022-02-25	16	\N	0.00	0
2	1	Zelda	Aventura ‚pica	2017-03-03	L	\N	0.00	0
\.


--
-- Data for Name: jogo_genero; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jogo_genero (id_jogo, id_genero) FROM stdin;
1	1
1	2
2	1
\.


--
-- Data for Name: jogo_plataforma; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jogo_plataforma (id_jogo, id_plataforma) FROM stdin;
1	1
1	2
2	1
\.


--
-- Data for Name: plataforma; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.plataforma (id_plataforma, nome, fabricante) FROM stdin;
1	PlayStation 5	Sony
2	PC	Diversos
\.


--
-- Data for Name: recomendacao; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.recomendacao (id_recomendacao, id_usuario, id_jogo, data_geracao, pontuacao, motivo, situacao) FROM stdin;
1	1	2	2026-12-02 23:24:11.656204	8.50	Vocˆ gosta de a‡Æo e aventura	pendente
2	2	1	2026-12-02 23:24:11.656204	9.20	Jogos parecidos com os que vocˆ zerou	pendente
\.


--
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuario (id_usuario, nome_usuario, email, senha_hash, data_cadastro, biografia, situacao_conta, perfil_acesso) FROM stdin;
1	ana	ana@email.com	hash1	2026-12-02 23:24:09.906345	\N	ativa	comum
2	bruno	bruno@email.com	hash2	2026-12-02 23:24:09.906345	\N	ativa	comum
\.


--
-- Name: atividade_id_atividade_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.atividade_id_atividade_seq', 2, true);


--
-- Name: avaliacao_id_avaliacao_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.avaliacao_id_avaliacao_seq', 4, true);


--
-- Name: desenvolvedora_id_desenvolvedora_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.desenvolvedora_id_desenvolvedora_seq', 2, true);


--
-- Name: estante_id_estante_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estante_id_estante_seq', 4, true);


--
-- Name: genero_id_genero_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.genero_id_genero_seq', 2, true);


--
-- Name: jogo_id_jogo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jogo_id_jogo_seq', 2, true);


--
-- Name: plataforma_id_plataforma_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.plataforma_id_plataforma_seq', 2, true);


--
-- Name: recomendacao_id_recomendacao_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.recomendacao_id_recomendacao_seq', 2, true);


--
-- Name: usuario_id_usuario_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_id_usuario_seq', 2, true);


--
-- Name: atividade atividade_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atividade
    ADD CONSTRAINT atividade_pkey PRIMARY KEY (id_atividade);


--
-- Name: avaliacao avaliacao_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.avaliacao
    ADD CONSTRAINT avaliacao_pkey PRIMARY KEY (id_avaliacao);


--
-- Name: desenvolvedora desenvolvedora_nome_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.desenvolvedora
    ADD CONSTRAINT desenvolvedora_nome_key UNIQUE (nome);


--
-- Name: desenvolvedora desenvolvedora_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.desenvolvedora
    ADD CONSTRAINT desenvolvedora_pkey PRIMARY KEY (id_desenvolvedora);


--
-- Name: estante estante_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estante
    ADD CONSTRAINT estante_pkey PRIMARY KEY (id_estante);


--
-- Name: genero genero_nome_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genero
    ADD CONSTRAINT genero_nome_key UNIQUE (nome);


--
-- Name: genero genero_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genero
    ADD CONSTRAINT genero_pkey PRIMARY KEY (id_genero);


--
-- Name: jogo_genero jogo_genero_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jogo_genero
    ADD CONSTRAINT jogo_genero_pkey PRIMARY KEY (id_jogo, id_genero);


--
-- Name: jogo jogo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jogo
    ADD CONSTRAINT jogo_pkey PRIMARY KEY (id_jogo);


--
-- Name: jogo_plataforma jogo_plataforma_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jogo_plataforma
    ADD CONSTRAINT jogo_plataforma_pkey PRIMARY KEY (id_jogo, id_plataforma);


--
-- Name: plataforma plataforma_nome_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.plataforma
    ADD CONSTRAINT plataforma_nome_key UNIQUE (nome);


--
-- Name: plataforma plataforma_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.plataforma
    ADD CONSTRAINT plataforma_pkey PRIMARY KEY (id_plataforma);


--
-- Name: recomendacao recomendacao_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recomendacao
    ADD CONSTRAINT recomendacao_pkey PRIMARY KEY (id_recomendacao);


--
-- Name: avaliacao uq_avaliacao_unica; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.avaliacao
    ADD CONSTRAINT uq_avaliacao_unica UNIQUE (id_usuario, id_jogo);


--
-- Name: jogo uq_jogo_unico; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jogo
    ADD CONSTRAINT uq_jogo_unico UNIQUE (titulo, id_desenvolvedora, data_lancamento);


--
-- Name: recomendacao uq_recomendacao_unica; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recomendacao
    ADD CONSTRAINT uq_recomendacao_unica UNIQUE (id_usuario, id_jogo);


--
-- Name: estante uq_usuario_jogo_plataforma; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estante
    ADD CONSTRAINT uq_usuario_jogo_plataforma UNIQUE (id_usuario, id_jogo, id_plataforma);


--
-- Name: usuario usuario_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_email_key UNIQUE (email);


--
-- Name: usuario usuario_nome_usuario_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_nome_usuario_key UNIQUE (nome_usuario);


--
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (id_usuario);


--
-- Name: atividade fk_atividade_jogo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atividade
    ADD CONSTRAINT fk_atividade_jogo FOREIGN KEY (id_jogo) REFERENCES public.jogo(id_jogo) ON DELETE SET NULL;


--
-- Name: atividade fk_atividade_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atividade
    ADD CONSTRAINT fk_atividade_usuario FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario) ON DELETE CASCADE;


--
-- Name: avaliacao fk_avaliacao_jogo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.avaliacao
    ADD CONSTRAINT fk_avaliacao_jogo FOREIGN KEY (id_jogo) REFERENCES public.jogo(id_jogo) ON DELETE CASCADE;


--
-- Name: avaliacao fk_avaliacao_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.avaliacao
    ADD CONSTRAINT fk_avaliacao_usuario FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario) ON DELETE SET NULL;


--
-- Name: estante fk_estante_jogo_plataforma; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estante
    ADD CONSTRAINT fk_estante_jogo_plataforma FOREIGN KEY (id_jogo, id_plataforma) REFERENCES public.jogo_plataforma(id_jogo, id_plataforma) ON DELETE RESTRICT;


--
-- Name: estante fk_estante_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estante
    ADD CONSTRAINT fk_estante_usuario FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario) ON DELETE CASCADE;


--
-- Name: jogo_genero fk_jg_genero; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jogo_genero
    ADD CONSTRAINT fk_jg_genero FOREIGN KEY (id_genero) REFERENCES public.genero(id_genero) ON DELETE RESTRICT;


--
-- Name: jogo_genero fk_jg_jogo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jogo_genero
    ADD CONSTRAINT fk_jg_jogo FOREIGN KEY (id_jogo) REFERENCES public.jogo(id_jogo) ON DELETE CASCADE;


--
-- Name: jogo fk_jogo_desenvolvedora; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jogo
    ADD CONSTRAINT fk_jogo_desenvolvedora FOREIGN KEY (id_desenvolvedora) REFERENCES public.desenvolvedora(id_desenvolvedora) ON DELETE RESTRICT;


--
-- Name: jogo_plataforma fk_jp_jogo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jogo_plataforma
    ADD CONSTRAINT fk_jp_jogo FOREIGN KEY (id_jogo) REFERENCES public.jogo(id_jogo) ON DELETE CASCADE;


--
-- Name: jogo_plataforma fk_jp_plataforma; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jogo_plataforma
    ADD CONSTRAINT fk_jp_plataforma FOREIGN KEY (id_plataforma) REFERENCES public.plataforma(id_plataforma) ON DELETE RESTRICT;


--
-- Name: recomendacao fk_recomendacao_jogo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recomendacao
    ADD CONSTRAINT fk_recomendacao_jogo FOREIGN KEY (id_jogo) REFERENCES public.jogo(id_jogo) ON DELETE CASCADE;


--
-- Name: recomendacao fk_recomendacao_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recomendacao
    ADD CONSTRAINT fk_recomendacao_usuario FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict CclPD634MHyQtjdF2ehBtMldii7cNiCkBj9ixSGfPuD6K2gdBL07FOiVph1KEro

