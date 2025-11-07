create database futebol_play ;

use futebol_play ;

create table posicoes (
	id int primary key auto_increment ,
    nome varchar(100) );
    
create table times (
	id int primary key auto_increment ,
    nome varchar(100) ,
    cidade varchar(100) );

create table jogadores (
	id int primary key auto_increment ,
    nome varchar(100) ,
    posicao_id int, 
    time_id int );
    
insert into times ( nome , cidade ) values
('Corinthians' , 'São Paulo') , ('São Paulo' , 'São Paulo') ,
('Palmeiras' , 'São Paulo') ,('Flamego' , 'Rio de Janeiro') ,
('Santos' , 'São Paulo') ,('Mirassol' , 'São Paulo')  ;

insert into posicoes ( nome ) values 
('Goleiro'),('Lateral'),('Zaga'),('Meia'),
('Atacante');

insert into jogadores (nome , posicao_id , time_id ) values
('Vinicius Júnior' ,5 ,4) ,('Raphinha' , 5 , null) ,('Estevão' , 5 , 1) ,('Carlos Henrique' , 4 , 6) ,('Douglas Santos' ,3 , null) ,('Hugo Souza' , 1, 3) ,
('Richarlison' , 2 , 1) ,('Luiz Henrique' ,4 ,3) ,('Paulo Henrique' , 3 , null) ,('Wesley França' ,3 ,1) ,('Igor Jesus' , 5 , null) ,('Bento' , 1 , 1) ;

select 
	j.nome as Jogador, p.nome as Posicao , t.nome as Contrato 
from jogadores j
inner join  posicoes p on posicao_id = p.id 
inner join  times t on time_id = t.id;

select 
	j.nome as Jogador, t.nome as Contrato 
from jogadores j
left join  times t on time_id = t.id;

select 
	j.nome as Jogador, t.nome as Contrato 
from jogadores j
right join  times t on time_id = t.id;

select 
	j.nome as Jogador, t.nome as Contrato 
from jogadores j
left join  times t on time_id = t.id

union

select 
	j.nome as Jogador, t.nome as Contrato 
from jogadores j
right join  times t on time_id = t.id;