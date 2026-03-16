use campbask;

drop procedure if exists sp_insertPessoa;
delimiter //
create procedure sp_insertPessoa(in nomePessoa varchar(20), in dataNascimento date, in biPessoa int, in email varchar(50), in localidade varchar(20), in rua varchar(50), in codigoPostal varchar(20))
begin
	insert into Pessoa(bi, rua, email, cod_postal, localidade, nome, data_nascimento) values(biPessoa, rua, email, codigoPostal, localidade, nomePessoa, dataNascimento);
end//
delimiter ;
call sp_insertPessoa('João Santos','2004-10-12', 29986547,'joaosantosbasket@yahoo.com','Lisboa','Rua das Margaridas','9675-528');
call sp_insertPessoa('José Amaral','2004-07-31', 76232505,'joseamaral12@yahoo.com','Porto','Rua das Flores','1542-536');
call sp_insertPessoa('Diogo Queiroz','2004-03-10', 52973253,'diogoqueiroz@hotmail.com','Viseu','Rua das Acácias','6785-591');
call sp_insertPessoa('Andre Andrade','2004-08-25', 35328650,'andreandrade123@gmail.com','Lisboa','Avenida da Liberdade','1205-345');
call sp_insertPessoa('Hugo Miguel','2004-05-01', 82779589,'miguelhugo@yahoo.com','Castelo Branco','Largo do Carmo','5525-109');
call sp_insertPessoa('Rodrigo Mora','2004-01-22', 22114415,'rm123@yahoo.com','Lisboa','Avenida Lopes','9206-225');
call sp_insertPessoa('Eugenio Santos','2004-01-22', 82173163,'eugenios2204@yahoo.com','Castelo Branco','Travessa da Esperança','5660-289');
call sp_insertPessoa('Goncalo Ramos','2004-01-22', 20980564,'goncaloramos12@hotmail.com','Lisboa','Praça do Mercado','2384-270');
call sp_insertPessoa('Guilherme Lobo','2004-01-22', 34243396,'lobo2004@hotmail.com','Aveiro','Rua Lucia Maracoto','8081-542');
call sp_insertPessoa('Rodrigo Filipe','2004-10-31', 92554099,'filiperodrigo98@yahoo.com','Setubal','Rua do Sol','7608-844');
call sp_insertPessoa('Rodrigo Assis','2004-01-22', 84773843,'rodrigoassis03@gmail.com','Evora','Rua Jose Mourinho','7887-740');
call sp_insertPessoa('Dinis Santiago','2004-01-22', 84386900,'dinissantiago49@gmail.com','Castelo Branco','Praça da Alegria','3859-684');
call sp_insertPessoa('Kelvin Figueira','2004-01-22', 89078705,'kelvinfigueira123@outlook.com','Viseu','Rua Luz Branca','4010-783');
call sp_insertPessoa('Tiago Saramago','2004-01-22', 44547219,'tiagosaramagotiago1@hotmail.com','Castelo Branco','Rua das Amelias','9263-624'); 
call sp_insertPessoa('Alexandre Melo','2004-02-14', 40128375,'alexandre.melo01@gmail.com','Lisboa','Rua do Carmo','1100-149');
call sp_insertPessoa('Bruno Costa','2004-07-23', 51238941,'bruno.costa23@hotmail.com','Porto','Rua Santa Catarina','4000-124');
call sp_insertPessoa('Carlos Oliveira','2005-01-12', 39284757,'carlos.oliveira_55@yahoo.com','Coimbra','Rua dos Sapateiros','3000-123');
call sp_insertPessoa('Daniel Ferreira','2004-09-09', 51093486,'daniel.ferreira123@outlook.com','Faro','Rua de Santo António','8000-201');
call sp_insertPessoa('Eduardo Matos','2004-05-18', 42378191,'eduardo.matos05@hotmail.com','Braga','Rua do Raio','4710-923');
call sp_insertPessoa('Fábio Pereira','2006-11-01', 48520348,'fabio.pereira999@gmail.com','Leiria','Rua da Graça','2400-199');
call sp_insertPessoa('Gonçalo Ribeiro','2004-12-22', 43289013,'goncalo.ribeiro77@yahoo.com','Viseu','Rua Direita','3500-111');
call sp_insertPessoa('Hugo Lopes','2004-10-27', 40329585,'hugo.lopes@hotmail.com','Guarda','Rua da Se','6300-334');
call sp_insertPessoa('Igor Carvalho','2005-06-07', 47892032,'igor.carvalho@gmail.com','Bragança','Rua dos Combatentes','5300-112');
call sp_insertPessoa('Joaquim Santos','2006-03-14', 50239488,'joaquim.santos_87@gmail.com','Aveiro','Rua João Mendonça','3800-200');
call sp_insertPessoa('Lucas Silva','2004-11-18', 49437821,'lucas.silva@outlook.com','Lisboa','Rua Augusta','1100-053');
call sp_insertPessoa('Manuel Mendes','2004-08-29', 41789204,'manuel.mendes33@hotmail.com','Porto','Rua das Flores','4000-123');
call sp_insertPessoa('Nuno Gonçalves','2005-02-25', 50839148,'nuno.goncalves21@yahoo.com','Coimbra','Rua Ferreira Borges','3000-123');
call sp_insertPessoa('Otávio Figueiredo','2004-12-16', 49382035,'otavio.figueiredo@live.com','Faro','Rua Dom Francisco Gomes','8000-306');
call sp_insertPessoa('Paulo Costa','2004-06-04', 41298757,'paulo.costa@gmail.com','Braga','Rua de São Marcos','4710-123');
call sp_insertPessoa('Rafael Nogueira','2006-07-19', 48923418,'rafael.nogueira_56@hotmail.com','Leiria','Rua Damião de Góis','2400-123');
call sp_insertPessoa('Samuel Martins','2004-01-23', 47582935,'samuelmartins213@yahoo.com','Viseu','Rua Formosa','3500-123');
call sp_insertPessoa('Tiago Rodrigues','2004-11-13', 49028372,'tiago.rodrigues@outlook.com','Guarda','Rua Dom Sancho','6300-112');
call sp_insertPessoa('Ulisses Vieira','2005-09-10', 45379282,'ulisses.vieira@gmail.com','Bragança','Rua da República','5300-233');
call sp_insertPessoa('Vítor Nascimento','2006-10-30', 49827311,'vitor.nascimento@hotmail.com','Aveiro','Rua Clube dos Galitos','3800-125');
call sp_insertPessoa('Wesley Alves','2004-05-06', 49923746,'wesley.alves@yahoo.com','Lisboa','Rua do Arsenal','1100-038');
call sp_insertPessoa('Xavier Lima','2004-04-17', 47593822,'xavier.lima07@gmail.com','Porto','Rua Mouzinho da Silveira','4000-123');
call sp_insertPessoa('Yuri Castro','2005-11-27', 48712946,'yuri.castro13@hotmail.com','Coimbra','Rua da Sofia','3000-123');
call sp_insertPessoa('Jose Carvalho','2006-12-11', 47892311,'ze.carvalho99@gmail.com','Faro','Rua Conselheiro Bivar','8000-255');
call sp_insertPessoa('André Batista','2004-02-09', 40928375,'andre.batista_24@gmail.com','Lisboa','Rua Garrett','1200-309');
call sp_insertPessoa('Bruno Sousa','2004-08-15', 51298341,'bruno.sousa101@hotmail.com','Porto','Rua da Boavista','4050-106');
call sp_insertPessoa('Caio Tavares','2005-01-04', 49284758,'caio.tavares@yahoo.com','Coimbra','Praça da República','3000-343');

drop procedure if exists sp_insertNivelCertificacao;
delimiter //
create procedure sp_insertNivelCertificacao(in nivel int, in descricao varchar(255))
begin
	insert into Nivel_Certificacao(id_nivel, descricao) values(nivel, descricao);
end//
delimiter ;
call sp_insertNivelCertificacao(1,'Sem Experiencia');
call sp_insertNivelCertificacao(2,'Pouca Experiencia');
call sp_insertNivelCertificacao(3,'Experiente');
call sp_insertNivelCertificacao(4,'Muito Experiente');
call sp_insertNivelCertificacao(5,'Profissional');

drop procedure if exists sp_insertArbitro;
delimiter //
create procedure sp_insertArbitro(in biArbitro int, in nivel int)
begin
	insert into Arbitro(bi_arbitro,nivel) values(biArbitro,nivel);
end//
delimiter ;
call sp_insertArbitro('48520348',1);
call sp_insertArbitro('43289013',2);
call sp_insertArbitro('40329585',3);
call sp_insertArbitro('47892032',4);
call sp_insertArbitro('50239488',5);
call sp_insertArbitro('49437821',1);
call sp_insertArbitro('41789204',2);
call sp_insertArbitro('50839148',3);
call sp_insertArbitro('49382035',4);
call sp_insertArbitro('41298757',5);
call sp_insertArbitro('48923418',1);
call sp_insertArbitro('47582935',2);
call sp_insertArbitro('49028372',3);
call sp_insertArbitro('45379282',4);
call sp_insertArbitro('49827311',5);
call sp_insertArbitro('49923746',1);
call sp_insertArbitro('47593822',2);
call sp_insertArbitro('48712946',3);
call sp_insertArbitro('47892311',4);
call sp_insertArbitro('40928375',5);
call sp_insertArbitro('51298341',1);
call sp_insertArbitro('49284758',2);


drop procedure if exists sp_insertPosicao;
delimiter //
create procedure sp_insertPosicao(in id_posicao int, in descricaoPosicao varchar(255))
begin
	insert into Posicao(id_posicao,descricao) values(id_posicao,descricaoPosicao);
end//
delimiter ;
call sp_insertPosicao(1,'Point Guard');
call sp_insertPosicao(2,'Shooting Guard');
call sp_insertPosicao(3,'Forward');
call sp_insertPosicao(4,'Power Forward');
call sp_insertPosicao(5,'Center');


drop procedure if exists sp_insertEquipa;
delimiter //
create procedure sp_insertEquipa(in nomeEquipa varchar(20), in localizacao varchar(20))
begin
	insert into Equipa(nome, localizacao) values(nomeEquipa, localizacao);
end//
delimiter ;
call sp_insertEquipa('Scalipus', 'Setubal');
call sp_insertEquipa('Galitos' ,'Setubal');
call sp_insertEquipa('Portimonense', 'Portimao');
call sp_insertEquipa('Porto','Porto');
call sp_insertEquipa('Sporting','Lisboa');
call sp_insertEquipa('Benfica','Lisboa');
call sp_insertEquipa('UD Oliveirense','Aveiro');
call sp_insertEquipa('Ovarense GAVEX','Aveiro');
call sp_insertEquipa('Vitoria Sport Club', 'Guimaraes');
call sp_insertEquipa('Imortal' ,'Faro ');
call sp_insertEquipa('CD Povoa' ,'Porto');
call sp_insertEquipa('AD Galomar','Ilha da Madeira');
call sp_insertEquipa('Esgueira Aveira','Aveiro');
call sp_insertEquipa('Lusitania','Evora');
call sp_insertEquipa('Basquete Barcelos','Braga');
call sp_insertEquipa('Famalicense FC','Braga');
call sp_insertEquipa('GDB Leça','Porto');
call sp_insertEquipa('Alenquer BC','Lisboa');
call sp_insertEquipa('Atletico CP' ,'Lisboa');
call sp_insertEquipa('Quinta dos Lombos','Lisboa');
call sp_insertEquipa('Belenenses','Lisboa');


drop procedure if exists sp_insertAtleta;
delimiter //
create procedure sp_insertAtleta(in biAtleta int, in peso int, in altura int, in posicaoAtleta int, in equipa int)
begin
	insert into Atleta(bi_atleta, peso, altura, id_posicao, id_equipa) values(biAtleta, peso, altura, posicaoAtleta, equipa);
end//
delimiter ;
call sp_insertAtleta(29986547, 100, 210,1,1);
call sp_insertAtleta(76232505, 94, 208,2,2);
call sp_insertAtleta(52973253, 105, 206,3,1);
call sp_insertAtleta(35328650, 110, 204,4,2);
call sp_insertAtleta(82779589, 99, 190,5,1);
call sp_insertAtleta(22114415, 90, 195,1,2);
call sp_insertAtleta(82173163, 87, 200,2,1);
call sp_insertAtleta(20980564, 94, 205,3,2);
call sp_insertAtleta(34243396, 99, 196,4,1);
call sp_insertAtleta(92554099, 89, 194,5,2);
call sp_insertAtleta(84773843, 87, 198,1,1);
call sp_insertAtleta(84386900, 99, 192,2,2);
call sp_insertAtleta(89078705, 84, 193,3,1);
call sp_insertAtleta(44547219, 81, 195,4,2);
call sp_insertAtleta(40128375, 84, 197,5,1);
call sp_insertAtleta(51238941, 89, 193,1,2);
call sp_insertAtleta(39284757, 84, 195,2,1);
call sp_insertAtleta(51093486, 99, 194,3,2);
call sp_insertAtleta(42378191, 85, 188,4,1);
call sp_insertAtleta(48520348, 78, 192,5,2);

drop procedure if exists sp_insertOrganizacao;
delimiter //
create procedure sp_insertOrganizacao(in rating int, in telefone int, in nomeOrganizacao varchar(50))
begin
	insert into Organizacao(rating, telefone, nome) values(rating, telefone, nomeOrganizacao);
end//
delimiter ;
CALL sp_insertOrganizacao(5, '931567892', 'Cestas de Sucesso Lda');
CALL sp_insertOrganizacao(4, '912345678', 'Associação Basquetebolística Portugal');
CALL sp_insertOrganizacao(4, '964587123', 'Academia das Cestas');
CALL sp_insertOrganizacao(4, '936214578', 'Fundação Drible Certo');
CALL sp_insertOrganizacao(5, '961784329', 'Empresas à Beira do Campo');
CALL sp_insertOrganizacao(4, '935781246', 'Gestão de Desportos e Lançamentos');
CALL sp_insertOrganizacao(4, '912345789', 'Agência das Tabelas');
CALL sp_insertOrganizacao(5, '962548731', 'Empresas das Redes');
CALL sp_insertOrganizacao(4, '931895642', 'Soluções Encestar');
CALL sp_insertOrganizacao(4, '964512378', 'Instituto da Bola ao Cesto');
CALL sp_insertOrganizacao(3, '938745612', 'Academia Voadores');
CALL sp_insertOrganizacao(4, '911234567', 'Treino de Três Pontos');
CALL sp_insertOrganizacao(3, '969875321', 'Clube Basquetebolístico Nacional');
CALL sp_insertOrganizacao(5, '934567812', 'Agência de Pontapé Rápido');
CALL sp_insertOrganizacao(4, '916548732', 'Fundação das Tabelas');
CALL sp_insertOrganizacao(3, '967854123', 'Acampamentos Elite das Cestas');
CALL sp_insertOrganizacao(4, '939654812', 'Fundação Futuros do Basquetebol');
CALL sp_insertOrganizacao(5, '912374896', 'Gestão de Desportos SlamCity');
CALL sp_insertOrganizacao(3, '968745213', 'Associação de Harmonia Basquetebolística');
CALL sp_insertOrganizacao(5, '931245678', 'Fundação Encestar e Assistir');


drop procedure if exists sp_insertCampeonato;
delimiter //
create procedure sp_insertCampeonato(in nomeCampeonato varchar(255), in id_organizacao int)
begin
	insert into Campeonato(nome, id_organizacao) values(nomeCampeonato, id_organizacao);
end//
delimiter ;
call sp_insertCampeonato('Liga Portuguesa de Basquetebol SUB-20 2023/2024',1);
call sp_insertCampeonato('Oeiras Basketball Tournament',2);
call sp_insertCampeonato('Copa do Guadiana Basket 2020/2021',3);
call sp_insertCampeonato('XIV Festa do Basquetebol',4);
call sp_insertCampeonato('Algarve Cup',5);
call sp_insertCampeonato('Liga Portuguesa de Basket SUB-19 2022/2023',6);
call sp_insertCampeonato('Minho International Cup',7);
call sp_insertCampeonato('Basket Para Todos 2023/2024',8);
call sp_insertCampeonato('Liga Master Masculina Sub-20',9);
call sp_insertCampeonato('Liga Master Masculina Sub-19',10);
call sp_insertCampeonato('2 Divisao Campeonato Nacional Sub-20',11);
call sp_insertCampeonato('Setúbal Scalipus Cup',12);
call sp_insertCampeonato('National Champions Cup',13);
call sp_insertCampeonato('Evora Cup',14);
call sp_insertCampeonato('Liga do Norte',15);
call sp_insertCampeonato('Liga do Sul',16);
call sp_insertCampeonato('Portugal Revelaçao Basket 23/24',17);
call sp_insertCampeonato('Just Basket Cup',18);
call sp_insertCampeonato('3 Point Cup',19);
call sp_insertCampeonato('Cova da Piedade Cup',20);
call sp_insertCampeonato('Ginga Basket Cup',20);


drop procedure if exists sp_insertTelemovel;
delimiter //
create procedure sp_insertTelemovel(in telemovel int, in bi int)
begin
	insert into Telemovel(telemovel,bi) values(telemovel,bi);
end//
delimiter ;
CALL sp_insertTelemovel(961234567, 29986547);
CALL sp_insertTelemovel(931234567, 76232505);
CALL sp_insertTelemovel(911234567, 52973253);
CALL sp_insertTelemovel(961234568, 35328650);
CALL sp_insertTelemovel(931234568, 82779589);
CALL sp_insertTelemovel(911234568, 22114415);
CALL sp_insertTelemovel(961234569, 82173163);
CALL sp_insertTelemovel(931234569, 20980564);
CALL sp_insertTelemovel(911234569, 34243396);
CALL sp_insertTelemovel(961234570, 92554099);
CALL sp_insertTelemovel(931234570, 84773843);
CALL sp_insertTelemovel(911234570, 84386900);
CALL sp_insertTelemovel(961234571, 89078705);
CALL sp_insertTelemovel(931234571, 44547219);
CALL sp_insertTelemovel(911234571, 40128375);
CALL sp_insertTelemovel(961234572, 51238941);
CALL sp_insertTelemovel(931234572, 39284757);
CALL sp_insertTelemovel(911234572, 51093486);
CALL sp_insertTelemovel(961234573, 42378191);
CALL sp_insertTelemovel(931234573, 48520348);
CALL sp_insertTelemovel(911234573, 43289013);
CALL sp_insertTelemovel(961234574, 40329585);
CALL sp_insertTelemovel(931234574, 47892032);
CALL sp_insertTelemovel(911234574, 50239488);
CALL sp_insertTelemovel(961234575, 49437821);
CALL sp_insertTelemovel(931234575, 41789204);
CALL sp_insertTelemovel(911234575, 50839148);
CALL sp_insertTelemovel(961234576, 49382035);
CALL sp_insertTelemovel(931234576, 41298757);
CALL sp_insertTelemovel(911234576, 48923418);
CALL sp_insertTelemovel(961234577, 47582935);
CALL sp_insertTelemovel(931234577, 49028372);
CALL sp_insertTelemovel(911234577, 45379282);
CALL sp_insertTelemovel(961234578, 49827311);
CALL sp_insertTelemovel(931234578, 49923746);
CALL sp_insertTelemovel(911234578, 47593822);
CALL sp_insertTelemovel(961234579, 48712946);
CALL sp_insertTelemovel(931234579, 47892311);
CALL sp_insertTelemovel(911234579, 40928375);
CALL sp_insertTelemovel(961234580, 51298341);
CALL sp_insertTelemovel(931234580, 49284758);


drop procedure if exists sp_insertPavilhao;
delimiter //
create procedure sp_insertPavilhao(in nrPavilhao int, in nomePavilhao varchar(50), in capacidade int, in localizacao varchar(20))
begin
	insert into Pavilhao(id_pavilhao, nome, capacidade, localizacao) values(nrPavilhao, nomePavilhao, capacidade, localizacao);
end//
delimiter ;
CALL sp_insertPavilhao(1,'Pavilhão da Luz', 10000, 'Lisboa');
CALL sp_insertPavilhao(2,'Pavilhão Dragão Caixa', 5000, 'Porto');
CALL sp_insertPavilhao(3,'Pavilhão João Rocha', 6000, 'Lisboa');
CALL sp_insertPavilhao(4,'Pavilhão Rosa Mota', 8000, 'Porto');
CALL sp_insertPavilhao(5,'Pavilhão Multiusos de Guimarães', 7000, 'Guimarães');
CALL sp_insertPavilhao(6,'Pavilhão Municipal de Braga', 4000, 'Braga');
CALL sp_insertPavilhao(7,'Pavilhão Atlântico', 20000, 'Lisboa');
CALL sp_insertPavilhao(8,'Pavilhão Municipal de Odivelas', 3000, 'Odivelas');
CALL sp_insertPavilhao(9,'Pavilhão Municipal de Leiria', 4500, 'Leiria');
CALL sp_insertPavilhao(10,'Pavilhão Municipal de Viseu', 3500, 'Viseu');
CALL sp_insertPavilhao(11,'Pavilhão Municipal de Faro', 2500, 'Faro');
CALL sp_insertPavilhao(12,'Pavilhão Municipal de Coimbra', 5000, 'Coimbra');
CALL sp_insertPavilhao(13,'Pavilhão Municipal de Aveiro', 4000, 'Aveiro');
CALL sp_insertPavilhao(14,'Pavilhão Municipal de Setúbal', 3000, 'Setúbal');
CALL sp_insertPavilhao(15,'Pavilhão Municipal de Évora', 2000, 'Évora');
CALL sp_insertPavilhao(16,'Pavilhão Municipal de Santarém', 2500, 'Santarém');
CALL sp_insertPavilhao(17,'Pavilhão Municipal de Funchal', 5000, 'Funchal');
CALL sp_insertPavilhao(18,'Pavilhão Municipal de Ponta Delgada', 3000, 'Ponta Delgada');
CALL sp_insertPavilhao(19,'Pavilhão Municipal de Beja', 2000, 'Beja');
CALL sp_insertPavilhao(20,'Pavilhão Municipal de Vila Real', 2500, 'Vila Real');


drop procedure if exists sp_insertParticipacao;
delimiter //
create procedure sp_insertParticipacao(in id_organizacao int, in id_pavilhao int ,in dataParticipacao date)
begin
	insert into Participacao(id_organizacao, id_pavilhao, data) values(id_organizacao, id_pavilhao, dataParticipacao);
end//
delimiter ;
CALL sp_insertParticipacao( 17, 1, '2023-06-15');
CALL sp_insertParticipacao( 3, 2, '2024-01-28');
CALL sp_insertParticipacao( 8, 3, '2023-11-10');
CALL sp_insertParticipacao( 12, 4, '2024-08-03');
CALL sp_insertParticipacao( 5, 5, '2023-09-20');
CALL sp_insertParticipacao( 10, 6, '2024-03-12');
CALL sp_insertParticipacao( 8, 7, '2023-07-05');
CALL sp_insertParticipacao( 15, 8, '2024-02-18');
CALL sp_insertParticipacao( 4, 9, '2023-12-30');
CALL sp_insertParticipacao( 3, 10, '2024-06-08');
CALL sp_insertParticipacao( 6, 11, '2023-10-17');
CALL sp_insertParticipacao( 1, 12, '2024-04-21');
CALL sp_insertParticipacao( 10, 13, '2023-08-09');
CALL sp_insertParticipacao( 4, 14, '2024-05-02');
CALL sp_insertParticipacao( 7, 15, '2023-04-14');
CALL sp_insertParticipacao( 5, 16, '2024-09-07');
CALL sp_insertParticipacao( 6, 17, '2023-02-23');
CALL sp_insertParticipacao( 9, 18, '2024-11-11');
CALL sp_insertParticipacao( 5, 19, '2023-05-18');
CALL sp_insertParticipacao( 2, 20, '2024-10-29');


drop procedure if exists sp_insertParticipacaoAtleta;
delimiter //
create procedure sp_insertParticipacaoAtleta(in participacao int, in atleta int)
begin
	insert into Participacao_Atleta(id_participacao, id_atleta) values(participacao, atleta);
end//
delimiter ;
CALL sp_insertParticipacaoAtleta(1, 29986547);
CALL sp_insertParticipacaoAtleta(2, 76232505);
CALL sp_insertParticipacaoAtleta(3, 52973253);
CALL sp_insertParticipacaoAtleta(4, 35328650);
CALL sp_insertParticipacaoAtleta(5, 82779589);
CALL sp_insertParticipacaoAtleta(6, 22114415);
CALL sp_insertParticipacaoAtleta(7, 82173163);
CALL sp_insertParticipacaoAtleta(8, 20980564);
CALL sp_insertParticipacaoAtleta(9, 34243396);
CALL sp_insertParticipacaoAtleta(10, 92554099);
CALL sp_insertParticipacaoAtleta(11, 84773843);
CALL sp_insertParticipacaoAtleta(12, 84386900);
CALL sp_insertParticipacaoAtleta(13, 89078705);
CALL sp_insertParticipacaoAtleta(14, 44547219);
CALL sp_insertParticipacaoAtleta(15, 40128375);
CALL sp_insertParticipacaoAtleta(16, 51238941);
CALL sp_insertParticipacaoAtleta(17, 39284757);
CALL sp_insertParticipacaoAtleta(18, 51093486);
CALL sp_insertParticipacaoAtleta(19, 42378191);
CALL sp_insertParticipacaoAtleta(20, 48520348);


drop procedure if exists sp_insertPartida;
delimiter //
create procedure sp_insertPartida(in jornada int, in campeonato int, in id_equipa_visitante int, in id_equipa_visitado int, in id_pavilhao int, in id_arbitro int)
begin
	insert into Partida(jornada, campeonato,id_equipa_visitante,id_equipa_visitado,id_pavilhao,id_arbitro) values(jornada, campeonato,id_equipa_visitante,id_equipa_visitado,id_pavilhao,id_arbitro);
end//
delimiter ;
CALL sp_insertPartida(1, 1, 1, 2, 3, '41298757');
CALL sp_insertPartida(2, 1, 2, 1, 5, '48923418');
CALL sp_insertPartida(3, 1, 1, 2, 7, '47582935');
CALL sp_insertPartida(4, 1, 2, 1, 9, '49028372');
CALL sp_insertPartida(5, 1, 2, 1, 11, '45379282');
CALL sp_insertPartida(6, 1, 1, 2, 13, '49827311');
CALL sp_insertPartida(7, 1, 2, 1, 15, '49923746');
CALL sp_insertPartida(8, 1, 1, 2, 17, '47593822');
CALL sp_insertPartida(9, 1, 1, 2, 19, '48712946');
CALL sp_insertPartida(10, 1, 2, 1, 1, '47892311');
CALL sp_insertPartida(11, 1, 2, 1, 4, '40928375');
CALL sp_insertPartida(12, 1, 1, 2, 6, '51298341');
CALL sp_insertPartida(13, 1, 2, 1, 8, '49284758');
CALL sp_insertPartida(14, 1, 1, 2, 10, '49382035');
CALL sp_insertPartida(15, 1, 2, 1, 12, '40928375');
CALL sp_insertPartida(16, 1, 2, 1, 14, '45379282');
CALL sp_insertPartida(17, 1, 2, 1, 16, '50239488');
CALL sp_insertPartida(18, 1, 1, 2, 18, '50239488');
CALL sp_insertPartida(19, 1, 1, 2, 20, '47892032');
CALL sp_insertPartida(20, 1, 2, 1, 2, '50839148');


drop procedure if exists sp_insertAtletaPartida;
delimiter //
create procedure sp_insertAtletaPartida(in pontos int, in ressaltos int, in assistencias int, in jornada int, in campeonato int, in atleta int)
begin
	insert into Atleta_Partida(pontos, ressaltos, assistencias, jornada, id_campeonato, id_atleta) values(pontos, ressaltos, assistencias, jornada, campeonato, atleta);
end//
delimiter ;
CALL sp_insertAtletaPartida(10, 5, 8, 1 , 1, 29986547);
CALL sp_insertAtletaPartida(8, 3, 6, 2,1, 29986547);
CALL sp_insertAtletaPartida(12, 9, 4, 3, 1, 29986547);
CALL sp_insertAtletaPartida(15, 7, 11, 4, 1, 35328650);
CALL sp_insertAtletaPartida(5, 2, 3, 5, 1, 82779589);
CALL sp_insertAtletaPartida(9, 6, 4, 6, 1, 22114415);
CALL sp_insertAtletaPartida(20, 8, 15, 7, 1, 82173163);
CALL sp_insertAtletaPartida(11, 5, 7, 8, 1, 20980564);
CALL sp_insertAtletaPartida(18, 4, 9, 9, 1, 34243396);
CALL sp_insertAtletaPartida(7, 3, 5, 10, 1, 92554099);
CALL sp_insertAtletaPartida(13, 6, 10, 11, 1, 84773843);
CALL sp_insertAtletaPartida(14, 8, 12, 12, 1, 84386900);
CALL sp_insertAtletaPartida(16, 10, 8, 13, 1, 89078705);
CALL sp_insertAtletaPartida(6, 4, 7, 14, 1, 44547219);
CALL sp_insertAtletaPartida(8, 3, 5, 15, 1, 40128375);
CALL sp_insertAtletaPartida(9, 5, 9, 16, 1, 51238941);
CALL sp_insertAtletaPartida(11, 6, 11, 17, 1, 39284757);
CALL sp_insertAtletaPartida(15, 9, 10, 18, 1, 51093486);
CALL sp_insertAtletaPartida(13, 5, 8, 19, 1, 42378191);
CALL sp_insertAtletaPartida(7, 2, 4, 20, 1, 48520348);


drop procedure if exists sp_insertAtletaCampeonato;
delimiter //
create procedure sp_insertAtletaCampeonato(in atleta int, in campeonato int)
begin
declare pontos_totais int;
declare assistencias_totais int;
declare ressaltos_totais int;
declare desempenho int;
declare partidas int;
	select sum(pontos) into pontos_totais
    from atleta_partida
    where id_atleta = atleta;
    select sum(assistencias) into assistencias_totais
    from atleta_partida
    where id_atleta = atleta;
    select sum(ressaltos) into ressaltos_totais
    from atleta_partida
    where id_atleta = atleta;
    select count(*) into partidas
    from atleta_partida
    where id_atleta = atleta;
	insert into Atleta_Campeonato(id_atleta, id_campeonato, desempenho_Atleta, total_pontos, total_ressaltos, total_assistencias) values(atleta, campeonato,(pontos_totais+assistencias_totais+ressaltos_totais)*3/partidas, pontos_totais, ressaltos_totais, assistencias_totais);
end//
delimiter ;
CALL sp_insertAtletaCampeonato(29986547, 1);
CALL sp_insertAtletaCampeonato(76232505, 1);
CALL sp_insertAtletaCampeonato(52973253, 1);
CALL sp_insertAtletaCampeonato(35328650, 1);
CALL sp_insertAtletaCampeonato(82779589, 1);
CALL sp_insertAtletaCampeonato(22114415, 1);
CALL sp_insertAtletaCampeonato(82173163, 1);
CALL sp_insertAtletaCampeonato(20980564, 1);
CALL sp_insertAtletaCampeonato(34243396, 1);
CALL sp_insertAtletaCampeonato(92554099, 1);
CALL sp_insertAtletaCampeonato(84773843, 1);
CALL sp_insertAtletaCampeonato(84386900, 1);
CALL sp_insertAtletaCampeonato(89078705, 1);
CALL sp_insertAtletaCampeonato(44547219, 1);
CALL sp_insertAtletaCampeonato(40128375, 1);
CALL sp_insertAtletaCampeonato(51238941, 1);
CALL sp_insertAtletaCampeonato(39284757, 1);
CALL sp_insertAtletaCampeonato(51093486, 1);
CALL sp_insertAtletaCampeonato(42378191, 1);
CALL sp_insertAtletaCampeonato(48520348, 1);


drop procedure if exists sp_insertCampeonatoEquipa;
delimiter //
create procedure sp_insertCampeonatoEquipa(in campeonato int, in equipa int)
begin
	declare globall float;
	select avg(desempenho_atleta) into globall
    from atleta_campeonato ac join atleta a on a.bi_atleta = ac.id_atleta
    where a.id_equipa = equipa;
	insert into Campeonato_Equipa(id_campeonato, id_equipa, desempenho_global) values(campeonato, equipa, globall);
end//
delimiter ;
CALL sp_insertCampeonatoEquipa(1, 1);
CALL sp_insertCampeonatoEquipa(1, 2);


drop procedure if exists sp_insertPreRequisito;
delimiter //
create procedure sp_insertPreRequisito(in id_campeonato_dependente int, in id_campeonato_pre_requisito int)
begin
	insert into Pre_Requisito(id_campeonato_dependente, id_campeonato_pre_requisito) values(id_campeonato_dependente, id_campeonato_pre_requisito);
end//
delimiter ;
call sp_insertPreRequisito(2,1);

