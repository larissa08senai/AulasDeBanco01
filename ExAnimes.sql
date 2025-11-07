create database animes ;
use animes;

create table anime (
	id int primary key auto_increment ,
    titulo varchar(100) ,
    genero varchar(100) );
    
create table personagens (
	id int primary key auto_increment ,
	nome varchar(100) ,
    anime_id int ,
    foreign key (anime_id) references anime (id) );
    
create table habilidades (
	id int primary key auto_increment ,
    nome varchar(100) ,
    personagem_id int ,
    foreign key (personagem_id) references personagens (id) );
    
insert into anime ( titulo , genero ) values
('One Piece' ,'Aventura'), ('Dragon Ball ' ,'Aventura'), ('Naruto' ,'Ação'), ('My Hero Academia' ,'Ação');

insert into personagens ( nome , anime_id ) values
('Sanji' , 1 ) ,('Zoro' ,1 ) ,('Luffy' ,1 ) ,('Vegeta ' , 2 ) ,('Goten' , 2) ,
('Naruto' ,3 ) ,('Itachi' , 3) ,('Midoriya' , 4) ,('Bakugo' , 4 ) ,('Todoroki' ,4 ) ;

insert into habilidades ( nome , personagem_id ) values
('Explosão' , 9),('Controle do frio e Calor' , 10 ),('Jutsus' ,6 ),('Sharingan' , 7),
('Saijin' ,4 ),('Elasticidade' , 1 ),('Espadachin' , 2),('Magia' , null ),('Telecinese' ,null );

select 
	p.nome as Personagem , a.titulo as Anime 
from personagens p 
inner join anime a on anime_id = a.id ;

select 
	p.nome as Personagem ,h.nome as Habilidade
from personagens p
left join habilidades h on personagem_id = p.id ;

select 
	p.nome as Personagem ,h.nome as Habilidade
from personagens p
right join habilidades h on personagem_id = p.id ;