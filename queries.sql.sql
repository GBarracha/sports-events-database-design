use campbask;

-- Q1.1
-- Lista de participantes segundo o Critério I: Participantes que são de Lisboa
SELECT 
    bi AS 'ID Participante',
    nome AS 'Nome do Participante',
    localidade AS 'Localidade'
FROM
    Pessoa
WHERE
    localidade = 'Lisboa';

-- Q1.2
-- Lista de participantes segundo o Critério II: Participantes com idade acima de 19 anos
SELECT 
    bi AS 'ID Participante', 
    nome AS 'Nome do Participante', 
    YEAR(CURDATE()) - YEAR(data_nascimento) AS 'Idade'
FROM Pessoa
WHERE YEAR(CURDATE()) - YEAR(data_nascimento) > 19;

-- Q2.1
-- Lista de equipas e respetivos elementos segundo o Critério I: Equipas com pelo menos um jogador com mais de 100 kg
SELECT 
    e.id_equipa AS 'ID da Equipa', 
    e.nome AS 'Nome da Equipa', 
    p.nome AS 'Nome do Jogador',
    a.peso AS 'Peso do Jogador'
FROM Equipa e
JOIN Atleta a ON e.id_equipa = a.id_equipa
JOIN Pessoa p ON a.bi_atleta = p.bi
WHERE a.peso > 100;


-- Q2.2
-- Lista de equipas e respetivos elementos segundo o Critério II: Equipas com jogadores acima de 2 metros
SELECT 
    e.id_equipa AS 'ID da Equipa', 
    e.nome AS 'Nome da Equipa', 
    p.nome AS 'Nome do Jogador',
    a.altura AS 'Altura do Jogador'
FROM Equipa e
JOIN Atleta a ON e.id_equipa = a.id_equipa
JOIN Pessoa p ON a.bi_atleta = p.bi
WHERE a.altura > 200;

-- Q3.1
-- Lista de provas do evento segundo Critério I: Provas realizadas em Lisboa
SELECT 
    p.id_participacao AS 'ID da Prova', 
    p.data AS 'Data da Prova', 
    pav.nome AS 'Nome do Pavilhão', 
    org.nome AS 'Nome da Organização'
FROM Participacao p
JOIN Pavilhao pav ON p.id_pavilhao = pav.id_pavilhao
JOIN Organizacao org ON p.id_organizacao = org.id_organizacao
WHERE pav.localizacao = 'Lisboa';

-- Q3.2
-- Lista de provas do evento segundo Critério II: Provas realizadas após 2023-01-01
SELECT 
    p.id_participacao AS 'ID da Prova', 
    p.data AS 'Data da Prova', 
    pav.nome AS 'Nome do Pavilhão', 
    org.nome AS 'Nome da Organização'
FROM Participacao p
JOIN Pavilhao pav ON p.id_pavilhao = pav.id_pavilhao
JOIN Organizacao org ON p.id_organizacao = org.id_organizacao
WHERE p.data > '2023-01-01';

-- Q4.1
-- Lista de resultados/classificações em cada prova segundo Critério I: Classificações ordenadas por pontos
SELECT 
    ap.id_campeonato AS 'ID do Campeonato', 
    ap.id_atleta AS 'ID do Atleta', 
    p.nome AS 'Nome do Atleta', 
    ap.pontos AS 'Pontos', 
    ap.ressaltos AS 'Ressaltos', 
    ap.assistencias AS 'Assistências'
FROM Atleta_Partida ap
JOIN Pessoa p ON ap.id_atleta = p.bi
ORDER BY ap.pontos DESC;

-- Q4.2
-- Lista de resultados/classificações em cada prova segundo Critério II: Classificações ordenadas por assistências
SELECT 
    ap.id_campeonato AS 'ID do Campeonato', 
    ap.id_atleta AS 'ID do Atleta', 
    p.nome AS 'Nome do Atleta', 
    ap.pontos AS 'Pontos', 
    ap.ressaltos AS 'Ressaltos', 
    ap.assistencias AS 'Assistências'
FROM Atleta_Partida ap
JOIN Pessoa p ON ap.id_atleta = p.bi
ORDER BY ap.assistencias DESC;

-- Q5.1
-- Estatísticas dos participantes por prova segundo Critério I: Média, Mínimo, Máximo e Desvio Padrão de pontos por prova
SELECT 
    id_campeonato AS 'ID do Campeonato',
    AVG(pontos) AS 'Média de Pontos',
    MIN(pontos) AS 'Mínimo de Pontos',
    MAX(pontos) AS 'Máximo de Pontos',
    STDDEV(pontos) AS 'Desvio Padrão de Pontos'
FROM Atleta_Partida
GROUP BY id_campeonato;

-- Q5.2
-- Estatísticas dos participantes por prova segundo Critério II: Média, Mínimo, Máximo e Desvio Padrão de assistências por prova
SELECT 
    id_campeonato AS 'ID do Campeonato',
    AVG(assistencias) AS 'Média de Assistências',
    MIN(assistencias) AS 'Mínimo de Assistências',
    MAX(assistencias) AS 'Máximo de Assistências',
    STDDEV(assistencias) AS 'Desvio Padrão de Assistências'
FROM Atleta_Partida
GROUP BY id_campeonato;

-- Q6. Lista de resultados de cada prova/evento com ranking das equipas
SELECT 
    c.nome AS 'Nome do Campeonato',
    e.nome AS 'Nome da Equipa',
    ce.desempenho_global AS 'Desempenho Global',
    RANK() OVER (PARTITION BY c.id_campeonato ORDER BY ce.desempenho_global DESC) AS 'Ranking'
FROM Campeonato_Equipa ce
JOIN Campeonato c ON ce.id_campeonato = c.id_campeonato
JOIN Equipa e ON ce.id_equipa = e.id_equipa
ORDER BY c.id_campeonato, 'Ranking';

-- Q7. Lista de participantes individuais que não participaram em qualquer prova de equipas
SELECT 
    p.nome AS 'Nome do Participante',
    p.bi AS 'ID do Participante',
    IF(nc.descricao IS NOT NULL, 'Federado/Profissional', 'Casual') AS 'Tipo de Participante'
FROM Pessoa p
LEFT JOIN Atleta a ON p.bi = a.bi_atleta
LEFT JOIN Arbitro ar ON p.bi = ar.bi_arbitro
LEFT JOIN Nivel_Certificacao nc ON ar.nivel = nc.id_nivel
WHERE a.bi_atleta IS NULL;

-- Q8. Lista dos elementos de uma equipa com identificação do role de cada elemento na prova/evento
SELECT 
    e.nome AS 'Nome da Equipa',
    p.nome AS 'Nome do Elemento',
    CASE
        WHEN ar.bi_arbitro IS NOT NULL THEN 'Arbitro'
        WHEN a.bi_atleta IS NOT NULL THEN 'Atleta'
        ELSE 'Outro'
    END AS 'Role',
    po.descricao AS 'Posição/Descrição'
FROM Equipa e
JOIN Atleta a ON e.id_equipa = a.id_equipa
JOIN Pessoa p ON a.bi_atleta = p.bi
LEFT JOIN Arbitro ar ON p.bi = ar.bi_arbitro
LEFT JOIN Posicao po ON a.id_posicao = po.id_posicao
WHERE e.id_equipa = 1;

-- Q9. Top 5 das provas com maior número de participantes agrupada por ano
SELECT 
    YEAR(p.data) AS 'Ano',
    p.id_participacao AS 'ID da Prova',
    count(pa.id_atleta) AS 'Número de Participantes'
FROM Participacao p
JOIN Participacao_Atleta pa ON p.id_participacao = pa.id_participacao
JOIN Atleta a ON pa.id_atleta = a.bi_atleta
WHERE p.data BETWEEN CURDATE() - INTERVAL 3 YEAR AND CURDATE()
GROUP BY YEAR(p.data), p.id_participacao
ORDER BY COUNT(pa.id_atleta) DESC
LIMIT 5;


-- Q10. Lista de atletas, suas equipas e as organizações dos campeonatos em que participaram
SELECT 
    p.nome AS 'Nome do Atleta',
    e.nome AS 'Nome da Equipa',
    o.nome AS 'Nome da Organização'
FROM Atleta a
JOIN Pessoa p ON a.bi_atleta = p.bi
JOIN Equipa e ON a.id_equipa = e.id_equipa
JOIN Campeonato_Equipa ce ON e.id_equipa = ce.id_equipa
JOIN Campeonato c ON ce.id_campeonato = c.id_campeonato
JOIN Organizacao o ON c.id_organizacao = o.id_organizacao;


-- Q11. Lista de equipas que participaram em campeonatos organizados pela 'Fundação Encestar e Assistir' com desempenho global acima de 80
SELECT 
    e.nome AS 'Nome da Equipa',
    c.nome AS 'Nome do Campeonato',
    ce.desempenho_global AS 'Desempenho Global'
FROM Equipa e
JOIN Campeonato_Equipa ce ON e.id_equipa = ce.id_equipa
JOIN Campeonato c ON ce.id_campeonato = c.id_campeonato
JOIN Organizacao o ON c.id_organizacao = o.id_organizacao
WHERE o.nome = 'Cestas de Sucesso Lda'
HAVING ce.desempenho_global > 50;


-- Q12. Lista de campeonatos com seus pré-requisitos
SELECT 
    c1.nome AS 'Nome do Campeonato',
    c2.nome AS 'Nome do Pré-requisito'
FROM Pre_Requisito pr
JOIN Campeonato c1 ON pr.id_campeonato_dependente = c1.id_campeonato
JOIN Campeonato c2 ON pr.id_campeonato_pre_requisito = c2.id_campeonato;


-- Q13.1. Lista de atletas com o nome de suas equipas
SELECT 
    p.nome AS 'Nome do Atleta',
    (SELECT e.nome FROM Equipa e WHERE e.id_equipa = a.id_equipa) AS 'Nome da Equipa'
FROM Atleta a
JOIN Pessoa p ON a.bi_atleta = p.bi;


-- Q13.2. Lista de atletas que participaram em campeonatos organizados por organizações com classificação (rating) de 5
SELECT 
    p.nome AS 'Nome do Atleta',
    c.nome AS 'Nome do Campeonato'
FROM Atleta a
JOIN Pessoa p ON a.bi_atleta = p.bi
JOIN Atleta_Campeonato ac ON a.bi_atleta = ac.id_atleta
JOIN Campeonato c ON ac.id_campeonato = c.id_campeonato
WHERE c.id_organizacao IN (
    SELECT o.id_organizacao 
    FROM Organizacao o 
    WHERE o.rating = 5
);



