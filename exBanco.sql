create database escola;
use escola;
create table aluno (
	id_aluno integer primary key auto_increment,
    nome_aluno varchar(255) not null,
    idade int not null,
    cpf bigint not null);
create table disciplina (
	id_disciplina int primary key auto_increment,
    aluno_id int not null,
    nome_disciplina varchar(255) not null,
    descricao varchar(255) not null,
    constraint aluno_disciplina foreign key (aluno_id) references aluno (id_aluno)
    );