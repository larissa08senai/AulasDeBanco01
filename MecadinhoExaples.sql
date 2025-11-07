use mercado;

select*from produto order by id desc;

insert into produto (nome, preco, quantidade, categoria) values
('maçã' , 5.0 , 100, 'Alimentos'),
('banana' , 2.0 , 100, 'Alimentos');

use mercado;
select nome, quantidade, preco from produto where quantidade >50 and preco >30 and categoria in ('Alimentos' , 'Bebidas' ) order by quantidade asc;

select nome, quantidade from produto 
where quantidade between 18 and 30 order by quantidade asc;

select nome from produto where nome like '%ba%';

select categoria, sum(quantidade) as Quantidade from produto group by categoria having sum(quantidade ) >200;