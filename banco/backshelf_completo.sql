-- =========================================================
-- DADOS DE TESTE DO BANCO BACKSHELF (UTF-8 / PGADMIN 4)
-- =========================================================

-- 1. Tabelas independentes (sem chave estrangeira)
INSERT INTO usuario (id_usuario, nome_usuario, email, senha_hash, data_cadastro, biografia, situacao_conta, perfil_acesso) VALUES
(1, 'ana', 'ana@email.com', 'hash1', '2026-12-02 23:24:09.906345', NULL, 'ativa', 'comum'),
(2, 'bruno', 'bruno@email.com', 'hash2', '2026-12-02 23:24:09.906345', NULL, 'ativa', 'comum')
ON CONFLICT (id_usuario) DO NOTHING;

INSERT INTO desenvolvedora (id_desenvolvedora, nome, pais_origem, ano_fundacao) VALUES
(1, 'Nintendo', 'Japão', 1889),
(2, 'FromSoftware', 'Japão', 1986)
ON CONFLICT (id_desenvolvedora) DO NOTHING;

INSERT INTO genero (id_genero, nome, descricao) VALUES
(1, 'RPG', 'Jogos de interpretação de papéis'),
(2, 'Ação', 'Jogos focados em reflexo e combate')
ON CONFLICT (id_genero) DO NOTHING;

INSERT INTO plataforma (id_plataforma, nome, fabricante) VALUES
(1, 'PlayStation 5', 'Sony'),
(2, 'PC', 'Diversos')
ON CONFLICT (id_plataforma) DO NOTHING;

-- 2. Tabela principal de jogos (depende de desenvolvedora)
INSERT INTO jogo (id_jogo, id_desenvolvedora, titulo, sinopse, data_lancamento, classificacao_indicativa, url_capa, nota_media, total_avaliacoes) VALUES
(1, 2, 'Elden Ring', 'Mundo aberto sombrio', '2022-02-25', '16', NULL, 0.00, 0),
(2, 1, 'Zelda', 'Aventura épica', '2017-03-03', 'L', NULL, 0.00, 0)
ON CONFLICT (id_jogo) DO NOTHING;

-- 3. Tabelas associativas N:N (dependem de jogo, genero e plataforma)
INSERT INTO jogo_genero (id_jogo, id_genero) VALUES
(1, 1),
(1, 2),
(2, 1)
ON CONFLICT DO NOTHING;

INSERT INTO jogo_plataforma (id_jogo, id_plataforma) VALUES
(1, 1),
(1, 2),
(2, 1)
ON CONFLICT DO NOTHING;

-- 4. Tabelas de interação do usuário (dependem de usuario, jogo e plataforma)
INSERT INTO estante (id_estante, id_usuario, id_jogo, id_plataforma, status, data_adicao, data_atualizacao) VALUES
(1, 1, 1, 1, 'Jogando', '2026-12-02 23:24:09.976475', '2026-12-02 23:24:09.976475'),
(2, 1, 2, 1, 'Zerado', '2026-12-02 23:24:09.976475', '2026-12-02 23:24:09.976475'),
(3, 2, 1, 1, 'Quero jogar', '2026-12-02 23:24:09.976475', '2026-12-02 23:24:09.976475')
ON CONFLICT (id_estante) DO NOTHING;

INSERT INTO avaliacao (id_avaliacao, id_usuario, id_jogo, nota, comentario, data_publicacao, data_edicao, spoiler, oculta) VALUES
(1, 1, 1, 5, 'Jogo incrível', '2026-12-02 23:24:09.978748', NULL, false, false),
(2, 2, 1, 4, 'Muito difícil no começo', '2026-12-02 23:24:09.978748', NULL, false, false)
ON CONFLICT (id_avaliacao) DO NOTHING;

INSERT INTO atividade (id_atividade, id_usuario, id_jogo, tipo, data_hora) VALUES
(1, 1, 1, 'avaliou', '2026-12-02 23:24:09.981405'),
(2, 2, 2, 'buscou jogo', '2026-12-02 23:24:09.981405')
ON CONFLICT (id_atividade) DO NOTHING;

INSERT INTO recomendacao (id_recomendacao, id_usuario, id_jogo, data_geracao, pontuacao, motivo, situacao) VALUES
(1, 1, 2, '2026-12-02 23:24:11.656204', 8.50, 'Você gosta de ação e aventura', 'pendente'),
(2, 2, 1, '2026-12-02 23:24:11.656204', 9.20, 'Jogos parecidos com os que você zerou', 'pendente')
ON CONFLICT (id_recomendacao) DO NOTHING;

-- 5. Atualização das sequências (SERIAL) para próximos cadastros no Java
SELECT setval('usuario_id_usuario_seq', (SELECT COALESCE(MAX(id_usuario), 1) FROM usuario));
SELECT setval('desenvolvedora_id_desenvolvedora_seq', (SELECT COALESCE(MAX(id_desenvolvedora), 1) FROM desenvolvedora));
SELECT setval('genero_id_genero_seq', (SELECT COALESCE(MAX(id_genero), 1) FROM genero));
SELECT setval('plataforma_id_plataforma_seq', (SELECT COALESCE(MAX(id_plataforma), 1) FROM plataforma));
SELECT setval('jogo_id_jogo_seq', (SELECT COALESCE(MAX(id_jogo), 1) FROM jogo));
SELECT setval('estante_id_estante_seq', (SELECT COALESCE(MAX(id_estante), 1) FROM estante));
SELECT setval('avaliacao_id_avaliacao_seq', (SELECT COALESCE(MAX(id_avaliacao), 1) FROM avaliacao));
SELECT setval('atividade_id_atividade_seq', (SELECT COALESCE(MAX(id_atividade), 1) FROM atividade));
SELECT setval('recomendacao_id_recomendacao_seq', (SELECT COALESCE(MAX(id_recomendacao), 1) FROM recomendacao));
