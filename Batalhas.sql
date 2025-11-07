create database Batalha ;
use Batalha ;

create table classes (
	id int primary key auto_increment ,
    nome varchar(100) ,
    tipo_ataque varchar(100) );
    
create table personagens (
	id int primary key auto_increment ,
    nome varchar(100) ,
    classe_id int ,
    nivel int ,
    foreign key (classe_id) references classes (id) );

create table confrontos(
	id int primary key auto_increment ,
    personagem01_id int ,
    personagem02_id int ,
    vencedor_id int ,
    foreign key (personagem01_id) references personagens(id) ,
    foreign key (personagem02_id) references personagens(id) ,
    foreign key (vencedor_id) references personagens(id) );
    
    drop table confrontos ;
    
insert into personagens (nome , classe_id , nivel ) values
('Hiro' , 5 , 7) ,('Vivika' , 2, 10) ,('Hera' ,1 , 5) ,('Calista' , 2 , 15) ,('Mathew' , 7 , 12) ,('Celestia' , 2, 3) ;

insert into classes ( nome , tipo_ataque) values
('lança chamas' , 'ataque de fogo'),('fertiço' , 'magia de longo alcance'),('posseção' , 'magia direta'),('armas brancas' , 'corpo-a-corpo'),('persuasão' , 'encantamento'),('paralisia' , 'defesa'),('metamorfo' , 'mágico'),('controle elenmetal' , 'mágico');

insert into confrontos ( personagem01_id ,personagem02_id ,vencedor_id) values
( 1 , 3 , 1 ),( 2 , 6 ,6 ),(4 ,3 ,3 );

select
	p.nome as Nome ,
    c.nome as tipo_ataque 
from personagens p
inner join classes c on classe_id = c.id ;


SELECT
    p.nome AS Personagem,
    c.id AS Confrontro_ID,
    c.vencedor_id AS Vencedor_ID
FROM personagens p
LEFT JOIN confrontos c ON p.id = c.personagem01_id OR p.id = c.personagem02_id ;

select
	p.nome as Nome ,
    c.nome as tipo_ataque 
from personagens p
right join classes c on classe_id = c.id ;