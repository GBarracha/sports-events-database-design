UPDATE Atleta SET peso = 97 WHERE bi_atleta = 29986547;
UPDATE Atleta SET peso = 102 WHERE bi_atleta = 76232505;
SELECT * FROM Weight_Update_Log;



DELETE FROM Pessoa WHERE bi =20980564;
DELETE FROM Atleta WHERE bi_atleta = 20980564 ;
DELETE FROM atleta_campeonato WHERE id_atleta = 20980564;
DELETE FROM atleta_partida WHERE id_atleta = 20980564;
DELETE FROM participacao_atleta WHERE id_atleta = 20980564;
DELETE FROM telemovel WHERE bi = 20980564;
SELECT * FROM player_edit_log;
