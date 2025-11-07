drop database escola;
create database escola;
use escola;

create table turmas(
	id_turma int primary key not null,
    nome_turma varchar(50) not null,
    ano int not null
    );
create table alunos(
	id_aluno int primary key not null,
    nome varchar(100) not null,
    data_nascimento date,
    turma_id int not null,
    foreign key (turma_id) references turmas(id_turma) 
    ); 
create table diciplinas(
	id_diciplina int primary key not null,
	nome_diciplina varchar(100) not null
);
create table professores(
	id_professor int primary key not null,
    nome varchar(100),
    especialidade varchar(100)
);
create table notas(
	id_nota int primary key not null,
    aluno_id int not null,
    foreign key (aluno_id) references alunos(id_aluno),
    diciplina_id int not null,
    foreign key (diciplina_id) references diciplinas(id_diciplina),
    professor_id int not null,
    foreign key (professor_id) references professores(id_professor),
    nota decimal(4,2) not null
);
insert into turmas(id_turma, nome_turma, ano)
values (1, '1°A', 2);
insert into alunos(id_aluno, nome, turma_id)
values (1, 'alice', 1);
insert into diciplinas(id_diciplina, nome_diciplina)
values (1, 'sofrimento'); 
insert into professores( id_professor, nome)
values (1, 'amadeu'); 

insert into alunos(id_aluno, nome, turma_id)
values
(2, 'arseu', 1),
(3, 'wilton', 1),
(4,'sergio',1),
(5,'ferty',1),
(6,'dese',1),
(7,'higor',1),
(8,'kua',1),
(9,'cesar',1),
(10,'xev',1); 

select * from turmas;

insert into turmas(id_turma, nome_turma, ano)
values 
(2, '3°b', 2023),
(3, '2°a',2011),
(4,'1°a',2003);

