create database Lanchonete ;
use Lanchonete ;

create table clientes (
	id int primary key auto_increment ,
	nome varchar(100) );
    
create table pedidos (
	id int primary key auto_increment,
    cliente_id int ,
    p_data date ,
    foreign key (cliente_id) references clientes (id));
    
create table produtos (
	id int primary key auto_increment ,
    nome varchar(100) ,
    preco decimal (10,2) );
    
create table itens_pedidos (
	id int primary key auto_increment,
    pedido_id int ,
    produto_id int ,
    quantidade double,
    foreign key (pedido_id) references pedidos (id) ,
    foreign key (produto_id) references produtos(id));

insert into clientes (nome) values
('Josias'),('Alberto'),('João'),('Isaias'),('Luis'),(' Marcia'),('Melissa');

INSERT INTO pedidos (cliente_id, p_data) VALUES
(1, '2025-10-30'),(2, '2025-10-30'),(3, '2025-10-31');

insert into produtos ( nome , preco ) values
('X-Salada', 23.50), ('Misto-Questão', 21.90),('Lanche Simples',25.78),('X-Tudo',29.70),('Beirute',17.69),('Bauru',15.32),('Bolinho de Frango', 4.50);

insert into itens_pedidos ( pedido_id , produto_id ,quantidade ) values
(7, 2 , 3),(7, 1 , 2),(8,5 ,4),(8,6 , 6),(9, 4 , 4);

select 
	c.nome as Cliente , 
    p.p_data as Dia ,
    pr.nome as Lanche ,
    i.quantidade as Quantidade
from itens_pedidos i
inner join pedidos p on pedido_id = p.id
inner join produtos pr on produto_id = pr.id
inner join clientes c on cliente_id = c.id ;

select
	c.nome as Cliente ,
    p.p_data as Dia_Compra
from clientes c
left join pedidos p on cliente_id = c.id ;

select
	i.pedido_id as Solicitacoes ,
    p.nome as Lanche 
from itens_pedidos i 
right join produtos p on produto_id = p.id ;
    