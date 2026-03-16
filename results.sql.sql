use campbask;


-- SP1
-- Criar novo Campeonato
drop procedure if exists sp_criar_prova;
delimiter //
create procedure sp_criar_prova(in nomeCampeonato varchar(50),in rating int, in telefone int, in nomeOrganizacao varchar(50))
begin
	declare norg int;
    
    
	insert into Organizacao(rating, telefone, nome) values(rating, telefone, nomeOrganizacao);
    select count(*) into norg
    from organizacao;
	insert into Campeonato(nome, id_organizacao) values(nomeCampeonato, norg);
   
    
end//
delimiter ;


-- SP2
-- Adicionar um atleta à lista de atletas/equipas que irão competir na prova/evento indicada
drop procedure if exists sp_adicionar_participante;
delimiter //
create procedure sp_adicionar_participante(in nomePessoa varchar(20), in dataNascimento date, in biPessoa int, in email varchar(50), in localidade varchar(20), in rua varchar(50), in codigoPostal varchar(20),in peso int, in altura int, in posicaoAtleta int, in equipa int)
begin
	insert into Pessoa(bi, rua, email, cod_postal, localidade, nome, data_nascimento) values(biPessoa, rua, email, codigoPostal, localidade, nomePessoa, dataNascimento);
    insert into Atleta(bi_atleta,peso,altura,id_equipa,id_posicao) values(biPessoa,peso,altura,equipa,posicaoAtleta);
	
    
end//
delimiter ;


-- SP3
-- Registar o resultado do participante na prova/evento indicada
drop procedure if exists sp_registar_resultado;
delimiter //
create procedure sp_registar_resultado(in pontos int, in ressaltos int, in assistencias int, in jornada int, in campeonato int, in atleta int)
begin
	insert into Atleta_Partida(pontos, ressaltos, assistencias, jornada, id_campeonato, id_atleta) values(pontos, ressaltos, assistencias, jornada, campeonato, atleta);
end//
delimiter ;




-- SP4
-- Remove a prova/evento identificada no parâmetro
DROP PROCEDURE IF EXISTS sp_remover_prova;
DELIMITER //
CREATE PROCEDURE sp_remover_prova(IN id_prova INT, IN forcee BOOLEAN)
BEGIN
    DECLARE num_resultados INT;

    -- Conta os resultados associados à prova
    SELECT COUNT(*) INTO num_resultados
    FROM Atleta_Partida
    WHERE id_campeonato = id_prova;

    IF num_resultados = 0 THEN
		DELETE FROM Atleta_Partida WHERE id_campeonato = id_prova;
        DELETE FROM Partida WHERE campeonato = id_prova;
        DELETE FROM Campeonato_Equipa WHERE id_campeonato = id_prova;
        DELETE FROM Atleta_Campeonato WHERE id_campeonato = id_prova;
        DELETE FROM Pre_Requisito WHERE id_campeonato_dependente = id_prova; 
        DELETE FROM Pre_Requisito WHERE id_campeonato_pre_requisito = id_prova;
        DELETE FROM Campeonato WHERE id_campeonato = id_prova;
    ELSEIF forcee = TRUE THEN
        -- Remove primeiro os registros dependentes (Partida e Atleta_Partida) para evitar erros de chave estrangeira
        DELETE FROM Atleta_Partida WHERE id_campeonato = id_prova;
        DELETE FROM Partida WHERE campeonato = id_prova;
        DELETE FROM Campeonato_Equipa WHERE id_campeonato = id_prova;
        DELETE FROM Atleta_Campeonato WHERE id_campeonato = id_prova;
        DELETE FROM Pre_Requisito WHERE id_campeonato_dependente = id_prova; 
        DELETE FROM Pre_Requisito WHERE id_campeonato_pre_requisito = id_prova;
		DELETE FROM Campeonato WHERE id_campeonato = id_prova;


       
       
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Erro: Existem resultados associados a esta prova. Use force=true para forçar a remoção.';
    END IF;
END//
DELIMITER ;
DELIMITER ;



-- SP5
-- Cria uma nova prova/evento com uma cópia de todos os dados existentes na prova/evento indicada
DROP PROCEDURE IF EXISTS sp_clonar_prova;
DELIMITER //
CREATE PROCEDURE sp_clonar_prova(IN id_prova INT)
BEGIN
    DECLARE new_id_prova INT;
    DECLARE nome_prova VARCHAR(255);
    DECLARE id_organizacao INT;
    DECLARE nome_completo VARCHAR(255);

    -- Clonar o Campeonato
    SELECT nome, id_organizacao INTO nome_prova, id_organizacao 
    FROM Campeonato 
    WHERE id_campeonato = id_prova;

    SET  nome_completo = CONCAT(nome_prova, ' --- COPIA (a preencher)');
    -- Verifique se o comprimento do nome concatenado excede o limite permitido
    IF LENGTH(nome_completo) > 255 THEN
        SET nome_completo = LEFT(nome_completo, 255);
    END IF;

    INSERT INTO Campeonato(nome, id_organizacao) 
    VALUES(nome_completo, id_organizacao);
    SET new_id_prova = LAST_INSERT_ID();

    -- Clonar Partidas associadas
    INSERT INTO Partida (jornada, campeonato, id_equipa_visitante, id_equipa_visitado, id_pavilhao, id_arbitro)
    SELECT jornada, new_id_prova, id_equipa_visitante, id_equipa_visitado, id_pavilhao, id_arbitro 
    FROM Partida 
    WHERE campeonato = id_prova;

    -- Clonar Atleta_Partida associadas
    INSERT INTO Atleta_Partida (pontos, ressaltos, assistencias, jornada, id_campeonato, id_atleta)
    SELECT pontos, ressaltos, assistencias, jornada, new_id_prova, id_atleta 
    FROM Atleta_Partida 
    WHERE id_campeonato = id_prova;

    -- Clonar Campeonato_Equipa associadas
    INSERT INTO Campeonato_Equipa (id_campeonato, id_equipa, desempenho_global)
    SELECT new_id_prova, id_equipa, desempenho_global 
    FROM Campeonato_Equipa 
    WHERE id_campeonato = id_prova;

    -- Clonar Atleta_Campeonato associadas
    INSERT INTO Atleta_Campeonato (id_atleta, id_campeonato, desempenho_atleta, total_pontos, total_ressaltos, total_assistencias)
    SELECT id_atleta, new_id_prova, desempenho_atleta, total_pontos, total_ressaltos, total_assistencias 
    FROM Atleta_Campeonato 
    WHERE id_campeonato = id_prova;

    -- Clonar Pre_Requisito associadas
    INSERT INTO Pre_Requisito (id_campeonato_dependente, id_campeonato_pre_requisito)
    SELECT new_id_prova, id_campeonato_pre_requisito 
    FROM Pre_Requisito 
    WHERE id_campeonato_dependente = id_prova;

    INSERT INTO Pre_Requisito (id_campeonato_dependente, id_campeonato_pre_requisito)
    SELECT id_campeonato_dependente, new_id_prova 
    FROM Pre_Requisito 
    WHERE id_campeonato_pre_requisito = id_prova;

END//
DELIMITER ;

