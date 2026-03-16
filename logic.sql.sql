use campbask;

drop view if exists vAthletesAge;
create view vAthletesAge
as
select
p.nome "Nome",
year(curdate())-(year(p.data_nascimento)) "Idade"
from pessoa p
join atleta a on a.bi_atleta = p.bi;


drop view if exists vAthletesTeamPosition;
create view vAthletesTeamPosition
as
select 
    a.bi_atleta,
    p.nome "nome_atleta",
    e.nome "nome_equipa",
    pos.descricao "posicao",
    a.peso,
    a.altura
from atleta a
join pessoa p on a.bi_atleta = p.bi
join equipa e on a.id_equipa = e.id_equipa
join posicao pos on a.id_posicao = pos.id_posicao;



drop view if exists vDetailedGames;
create view vDetailedGames as
select 
    pa.jornada,
    c.nome "nome_campeonato",
    eqv.nome "equipe_visitante",
    eqd.nome "equipe_visitada",
    p.nome "nome_pavilhao",
    arb.nome "nome_arbitro"
from partida pa
join campeonato c on pa.campeonato = c.id_campeonato
join equipa eqv on pa.id_equipa_visitante = eqv.id_equipa
join equipa eqd on pa.id_equipa_visitado = eqd.id_equipa
join pavilhao p on pa.id_pavilhao = p.id_pavilhao
join arbitro ar on pa.id_arbitro = ar.bi_arbitro
join pessoa arb on ar.bi_arbitro = arb.bi;

/*select * from vDetailedGames;*/

drop view if exists vAthletesPerformanceOnChampionship;
create view vAthletesPerformanceOnChampionship as
select 
    ac.id_atleta,
    p.nome "nome_atleta",
    c.nome "nome_campeonato",
    ac.total_pontos,
    ac.total_ressaltos,
    ac.total_assistencias,
    ac.desempenho_atleta
from atleta_campeonato ac
join pessoa p on ac.id_atleta = p.bi
join campeonato c on ac.id_campeonato = c.id_campeonato;

/*select * from vAthletesPerformanceOnChampionship;*/

drop view if exists vOrganizationsFromChampionships;
create view vOrganizationsFromChampionships as
select
    o.nome  "nome_organizacao",
    o.rating,
    c.nome "nome_campeonato"
from organizacao o
join campeonato c on o.id_organizacao = c.id_organizacao;

/*select * from vOrganizationsFromChampionships;*/


drop function if exists fn_AthleteTotalParticipations;
delimiter //
create function fn_AthleteTotalParticipations(idAtleta int) 
returns int
deterministic
begin
    declare totalParticipacoes int;
    
    select count(*)
    into totalParticipacoes
    from Participacao_Atleta
    where id_atleta = idAtleta;
    
    return totalParticipacoes;
end //
delimiter ;

/*SELECT 
    p.nome, 
    fn_AthleteTotalParticipations(a.bi_atleta) AS total_participacoes
FROM 
    Atleta a
JOIN 
    Pessoa p ON a.bi_atleta = p.bi;*/


drop function if exists fn_GetTeamClassification;
delimiter //
create function fn_GetTeamClassification(idCampeonato int, idEquipa int) 
returns int
deterministic
begin
    declare classificacao int;
    
    select rank() over (order by desempenho_global desc)
    into classificacao
    from campeonato_equipa
    where id_campeonato = idCampeonato and id_equipa = idEquipa;
    
    return classificacao;
end //
delimiter ;

/*SELECT 
    e.nome, 
    fn_GetTeamClassification(1, e.id_equipa) AS classificacao_equipa
FROM 
    Equipa e
JOIN 
    Campeonato_Equipa ce ON e.id_equipa = ce.id_equipa
WHERE 
    ce.id_campeonato = 1;*/


drop procedure if exists sp_UpdateOrganizationRating;
delimiter //
create procedure sp_UpdateOrganizationRating(in idOrganizacao int, in novoRating int)
begin
    update organizacao
    set rating = novoRating
    where id_organizacao = idOrganizacao;
end //
delimiter ;
-- CALL sp_UpdateOrganizationRating(1, 3);

/*select * from organizacao;*/


drop procedure if exists sp_UpdatePavilhaoCapacity;
delimiter //
create procedure sp_UpdatePavilhaoCapacity(in idPavilhao int, in novaCapacidade int)
begin
    update Pavilhao
    set capacidade = novaCapacidade
    where id_pavilhao = idPavilhao;
end //
delimiter ;
-- CALL sp_UpdatePavilhaoCapacity(1, 15000);

/*select * from pavilhao;*/


drop procedure if exists sp_ListChampionshipTeams;
delimiter //
create procedure sp_ListChampionshipTeams(in idCampeonato int)
begin
    select 
        e.nome as nome_equipa, 
        ce.desempenho_global
    from 
        Campeonato_Equipa ce
    join 
        Equipa e on ce.id_equipa = e.id_equipa
    where 
        ce.id_campeonato = idCampeonato;
end //
delimiter ;
-- CALL sp_ListChampionshipTeams(1);


drop procedure if exists sp_UpdateDesempenhoAthlete;
delimiter //
create procedure sp_UpdateDesempenhoAthlete(
    in idAtleta int, 
    in idCampeonato int, 
    in novoDesempenho int, 
    in novosPontos int, 
    in novosRessaltos int, 
    in novasAssistencias int
)
begin
    update Atleta_Campeonato
    set 
        desempenho_atleta = novoDesempenho, 
        total_pontos = novosPontos, 
        total_ressaltos = novosRessaltos, 
        total_assistencias = novasAssistencias
    where 
        id_atleta = idAtleta and id_campeonato = idCampeonato;
end //
delimiter ;
-- CALL sp_UpdateDesempenhoAthlete(29986547, 1, 90, 200, 150, 120);


DROP PROCEDURE IF EXISTS sp_calculateTotalPerformance;
DELIMITER //
CREATE PROCEDURE sp_calculateTotalPerformance(IN championship_id INT)
BEGIN
    DECLARE total_points INT DEFAULT 0;
    DECLARE total_rebounds INT DEFAULT 0;
    DECLARE total_assists INT DEFAULT 0;

    -- Calculate total points
    SELECT SUM(pontos) INTO total_points
    FROM Atleta_Partida
    WHERE id_campeonato = championship_id;

    -- Calculate total rebounds
    SELECT SUM(ressaltos) INTO total_rebounds
    FROM Atleta_Partida
    WHERE id_campeonato = championship_id;

    -- Calculate total assists
    SELECT SUM(assistencias) INTO total_assists
    FROM Atleta_Partida
    WHERE id_campeonato = championship_id;

    -- Display the results
    SELECT 
        total_points "TotalPoints",
        total_rebounds "TotalRebounds",
        total_assists "TotalAssists";
END//
DELIMITER ;
-- CALL sp_calculateTotalPerformance(1);

DROP TABLE IF EXISTS Player_edit_Log;
CREATE TABLE Player_edit_Log (
    edit_id INT AUTO_INCREMENT PRIMARY KEY,
    bi_atleta INT,
    id_equipa INT,
    transaction_type ENUM('INSERT', 'DELETE'),
    transaction_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TRIGGER IF EXISTS trg_log_player_insert;
DELIMITER //
CREATE TRIGGER trg_log_player_insert
AFTER INSERT ON Atleta
FOR EACH ROW
BEGIN
    INSERT INTO Player_edit_Log (bi_atleta, id_equipa, transaction_type)
    VALUES (NEW.bi_atleta, NEW.id_equipa, 'INSERT');
END//
DELIMITER ;

DROP TRIGGER IF EXISTS trg_log_player_delete;
DELIMITER //
CREATE TRIGGER trg_log_player_delete
AFTER DELETE ON Atleta
FOR EACH ROW
BEGIN
    INSERT INTO Player_edit_Log (bi_atleta, id_equipa, transaction_type)
    VALUES (OLD.bi_atleta, OLD.id_equipa, 'DELETE');
END//
DELIMITER ;
 
 select * from player_edit_log;




-- TRIGGERS






DROP TABLE IF EXISTS Weight_Update_Log;
CREATE TABLE Weight_Update_Log (
    bi_atleta INT,
    old_weight INT,
    new_weight INT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (bi_atleta) REFERENCES Atleta(bi_atleta)
);

DROP TRIGGER IF EXISTS trg_log_weight_update;

DELIMITER //
CREATE TRIGGER trg_log_weight_update
BEFORE UPDATE ON Atleta
FOR EACH ROW
BEGIN
    IF NEW.peso <> OLD.peso THEN
        INSERT INTO Weight_Update_Log (bi_atleta, old_weight, new_weight)
        VALUES (OLD.bi_atleta, OLD.peso, NEW.peso);
    END IF;
END//
DELIMITER ;

-- SHOW TRIGGERS;





