create database LOCACAO;
use LOCACAO;
create table CLIENTE (
	CODIGO int(10) primary key auto_increment,
    NOME varchar(45) not null,
    ENDERECO varchar(45) not null,
    BAIRRO varchar(45) not null,
    CIDADE varchar(45),
    UF varchar(2) not null,
    TELEFONE varchar(45) not null
);
create table TITULO(
	CODIGO int(10) primary key auto_increment,
    NOME varchar(45) not null,
    TIPO varchar(45) not null,
    LOCADO bit(1)
);
create table LOCACOES(
CODIGO int(10) primary key auto_increment,
CODIGO_CLIENTE int(10) not null,
CODIGO_TITULO int(10) not null,
DATA_SAIDA datetime not null,
DATA_RETORNO datetime not null,
constraint CLIENTE_LOCACOES foreign key(CODIGO_CLIENTE) references CLIENTE(CODIGO),
constraint TITULO_LOCACOES foreign key(CODIGO_TITULO) references TITULO(CODIGO)
);