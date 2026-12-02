create table usuario (
	id_usuario serial primary key,
	nome_usuario varchar(50) not null unique,
	email varchar(120) not null unique,
	senha_hash varchar(255) not null,
	data_cadastro timestamp not null default  current_timestamp,
	biografia text,
	situacao_conta varchar(20) not null default 'ativa'
        check (situacao_conta in ('ativa','suspensa','excluida')),
    perfil_acesso varchar(20) not null default 'comum'
        check (perfil_acesso in ('comum','administrador'))
);
select * from usuario;

create table desenvolvedora(
id_desenvolvedora serial primary key,
nome varchar(100) not null unique
);
select * from desenvolvedora;

ALTER TABLE desenvolvedora
ADD COLUMN pais_origem VARCHAR(60),
ADD COLUMN ano_fundacao INT;

create table genero(
	id_genero serial primary key,
	nome varchar (50) not null unique,
	descricao text
);
select * from genero;

CREATE TABLE plataforma (
	id_plataforma SERIAL PRIMARY KEY,
	nome VARCHAR(50) NOT NULL UNIQUE,
	fabricante VARCHAR(60)
);
select * from plataforma;

CREATE TABLE jogo (
	id_jogo SERIAL PRIMARY KEY,
	id_desenvolvedora INT NOT NULL,
	titulo VARCHAR(150) NOT NULL,
	sinopse TEXT,
	data_lancamento DATE NOT NULL,
    classificacao_indicativa VARCHAR(20),
    url_capa VARCHAR(255),
    nota_media NUMERIC(3,2) DEFAULT 0.00,
    total_avaliacoes INT DEFAULT 0,
    CONSTRAINT fk_jogo_desenvolvedora FOREIGN KEY (id_desenvolvedora) 
        REFERENCES desenvolvedora(id_desenvolvedora) ON DELETE RESTRICT,
    CONSTRAINT uq_jogo_unico UNIQUE (titulo, id_desenvolvedora, data_lancamento)
);
select * from jogo;

CREATE TABLE jogo_genero (
    id_jogo INT NOT NULL,
    id_genero INT NOT NULL,
    PRIMARY KEY (id_jogo, id_genero),
    CONSTRAINT fk_jg_jogo FOREIGN KEY (id_jogo) 
        REFERENCES jogo(id_jogo) ON DELETE CASCADE,
    CONSTRAINT fk_jg_genero FOREIGN KEY (id_genero) 
        REFERENCES genero(id_genero) ON DELETE RESTRICT
);
select * from jogo_genero;

CREATE TABLE jogo_plataforma (
    id_jogo INT NOT NULL,
    id_plataforma INT NOT NULL,
    PRIMARY KEY (id_jogo, id_plataforma),
    CONSTRAINT fk_jp_jogo FOREIGN KEY (id_jogo) 
        REFERENCES jogo(id_jogo) ON DELETE CASCADE,
    CONSTRAINT fk_jp_plataforma FOREIGN KEY (id_plataforma) 
        REFERENCES plataforma(id_plataforma) ON DELETE RESTRICT
);
select * from jogo_plataforma;

CREATE TABLE estante (
    id_estante SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_jogo INT NOT NULL,
    id_plataforma INT NOT NULL,
    status VARCHAR(20) NOT NULL 
        CHECK (status IN ('Quero jogar', 'Jogando', 'Zerado', 'Abandonado')),
    data_adicao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_estante_usuario FOREIGN KEY (id_usuario) 
        REFERENCES usuario(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_estante_jogo_plataforma FOREIGN KEY (id_jogo, id_plataforma) 
        REFERENCES jogo_plataforma(id_jogo, id_plataforma) ON DELETE RESTRICT,
    CONSTRAINT uq_usuario_jogo_plataforma UNIQUE (id_usuario, id_jogo, id_plataforma)
);
select * from estante;

create table avaliacao (
	id_avaliacao serial primary key,
	id_usuario int,
	id_jogo int not null,
	nota int not null check (nota between 1 and 5),
	comentario text,
	data_publicacao timestamp not null default  current_timestamp
		check(data_publicacao <= current_timestamp),
	data_edicao timestamp,
	spoiler boolean not null default false,
	oculta boolean not null default false,
	constraint fk_avaliacao_usuario foreign key (id_usuario)
		references usuario(id_usuario) on delete set null,
	constraint fk_avaliacao_jogo foreign key (id_jogo)
		references jogo(id_jogo) on delete cascade,
		constraint uq_avaliacao_unica unique (id_usuario,id_jogo)
);
select * from avaliacao;

CREATE TABLE atividade (
    id_atividade SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_jogo INT,
    tipo VARCHAR(30) NOT NULL 
        CHECK (tipo IN ('adicionou à estante', 'alterou status', 'avaliou', 'leu avaliação', 'buscou jogo')),
    data_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_atividade_usuario FOREIGN KEY (id_usuario) 
        REFERENCES usuario(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_atividade_jogo FOREIGN KEY (id_jogo) 
        REFERENCES jogo(id_jogo) ON DELETE SET NULL
);
select * from atividade;

CREATE TABLE recomendacao (
    id_recomendacao SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_jogo INT NOT NULL,
    data_geracao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    pontuacao NUMERIC(5,2) NOT NULL,
    motivo VARCHAR(255) NOT NULL,
    situacao VARCHAR(20) NOT NULL DEFAULT 'pendente' 
        CHECK (situacao IN ('pendente', 'visualizada', 'descartada')),
    CONSTRAINT fk_recomendacao_usuario FOREIGN KEY (id_usuario) 
        REFERENCES usuario(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_recomendacao_jogo FOREIGN KEY (id_jogo) 
        REFERENCES jogo(id_jogo) ON DELETE CASCADE,
    CONSTRAINT uq_recomendacao_unica UNIQUE (id_usuario, id_jogo)
);
select * from recomendacao;
	
