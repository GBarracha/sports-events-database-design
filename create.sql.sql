drop database if exists CampBask;
create database CampBask;
use CampBask;


drop table if exists Nivel_Certificacao;
CREATE TABLE Nivel_Certificacao (
    id_nivel INT PRIMARY KEY,
    descricao VARCHAR(255) NOT NULL
);
    
drop table if exists Organizacao;
create table Organizacao(
	id_organizacao int auto_increment primary key,
    rating int not null,
    telefone int unique,
    nome varchar(50) not null unique
);

drop table if exists Campeonato;
create table Campeonato(
	id_campeonato int auto_increment primary key,
    nome varchar(255) not null,
    id_organizacao int,
    foreign key (id_organizacao) references Organizacao(id_organizacao)
);


 
drop table if exists Pavilhao;
create table Pavilhao(
	id_pavilhao int primary key,
    nome varchar(50) not null,
    capacidade int not null,
    localizacao varchar(20) not null
);

drop table if exists Pessoa;    
create table Pessoa(
	bi int primary key,
    rua varchar(50) not null,
    email varchar(50),
    cod_postal varchar(20) not null,
    localidade varchar(20) not null,
    nome varchar(20) not null,
    data_nascimento date not null
);
    
drop table if exists Arbitro;
create table Arbitro(
	bi_arbitro int primary key,
    nivel int,
    foreign key (bi_arbitro) references Pessoa(bi),
    foreign key (nivel) references Nivel_Certificacao(id_nivel)
);
    

drop table if exists Posicao;
create table Posicao(
	id_posicao int primary key,
    descricao varchar(255) not null
);

drop table if exists Equipa;
create table Equipa(
	id_equipa int primary key auto_increment,
    nome varchar(20) not null,
    localizacao varchar(20) not null
);

drop table if exists Atleta;
create table Atleta(
	bi_atleta int primary key,
    peso int not null,
    altura int not null,
    id_equipa int,
    id_posicao int,
    foreign key (bi_atleta) references Pessoa(bi),
    foreign key (id_equipa) references Equipa(id_equipa),
    foreign key (id_posicao) references Posicao(id_posicao)
);


drop table if exists Participacao;
create table Participacao(
	id_participacao int auto_increment primary key,
    id_organizacao int,
    id_pavilhao int,
    data date,
    foreign key (id_organizacao) references Organizacao(id_organizacao),
    foreign key (id_pavilhao) references Pavilhao(id_pavilhao)
);


drop table if exists Participacao_Atleta;
create table Participacao_Atleta(
	id_participacao int,
    id_atleta int,
    foreign key (id_participacao) references Participacao(id_participacao),
    foreign key (id_atleta) references Atleta(bi_atleta),
    primary key(id_participacao,id_atleta)
);


drop table if exists Telemovel;
create table Telemovel(
	telemovel int,
    bi int,
    foreign key (bi) references Pessoa(bi),
    primary key (telemovel,bi)
);


drop table if exists Atleta_Campeonato;
create table Atleta_Campeonato(
	id_atleta int,
    id_campeonato int,
    desempenho_atleta int,
    total_pontos int,
    total_ressaltos int,
    total_assistencias int,
    foreign key (id_campeonato) references Campeonato(id_campeonato),
    foreign key (id_atleta) references Atleta(bi_atleta),
    primary key(id_atleta,id_campeonato)
);
drop table if exists Partida;
create table Partida(
	jornada int,
    campeonato int,
    id_equipa_visitante int,
    id_equipa_visitado int,
    id_pavilhao int,
    id_arbitro int,
    foreign key (campeonato) references Campeonato(id_campeonato),
    foreign key (id_equipa_visitante) references Equipa(id_equipa),
    foreign key (id_equipa_visitado) references Equipa(id_equipa),
    foreign key (id_pavilhao) references Pavilhao(id_pavilhao),
    foreign key (id_arbitro) references Arbitro(bi_arbitro),
    primary key (jornada,campeonato)
);
drop table if exists Atleta_Partida;
create table Atleta_Partida(
	pontos int,
    ressaltos int,
    assistencias int,
    jornada int,
    id_campeonato int,
    id_atleta int,
	foreign key (jornada) references Partida(jornada),
    foreign key (id_campeonato) references Campeonato(id_campeonato),
    foreign key (id_atleta) references Atleta(bi_atleta),
    primary key(jornada,id_campeonato,id_atleta)
);



drop table if exists Pre_Requisito;
create table Pre_Requisito(
	id_campeonato_dependente int,
    id_campeonato_pre_requisito int,
    foreign key(id_campeonato_dependente) references Campeonato(id_campeonato),
    foreign key(id_campeonato_pre_requisito) references Campeonato(id_campeonato),
    primary key (id_campeonato_dependente,id_campeonato_pre_requisito)
);

drop table if exists Campeonato_Equipa;
create table Campeonato_Equipa(
	id_campeonato int,
    id_equipa int,
    desempenho_global int,
    foreign key (id_campeonato) References Campeonato(id_campeonato),
    foreign key (id_equipa) References Equipa(id_equipa),
    primary key (id_campeonato, id_equipa)
);