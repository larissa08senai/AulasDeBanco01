create database LIVRARIA;
use LIVRARIA;
create table AUTORES(
	AUTOR_ID int(10) primary key not null auto_increment,
    NOME varchar(15) not null,
    SOBRENOME varchar(20) not null
    );
create table LIVROS(
	LIVRO_ID int(10) primary key not null auto_increment,
    TITULO varchar(50) not null,
    ANO_PUBLICADO int(4),
    AUTOR_ID int(10) not null,
    foreign key (AUTOR_ID) references AUTORES(AUTOR_ID)
    );
alter table LIVROS add column GENERO varchar(20);
alter table LIVROS modify column  ANO_PUBLICADO  int(4) not null;
alter table LIVROS modify column ANO_PUBLICADO int(4) not null check(ANO_PUBLICADO >= 1900);
alter table LIVROS drop column GENERO;
drop table LIVROS;
drop table AUTORES;




