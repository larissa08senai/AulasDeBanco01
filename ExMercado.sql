use mercado;
select nome, quantidade, preco from produto where categoria not in('Higiene', 'Limpeza', 'Padaria') and quantidade <50 and preco >30 and categoria in ('Alimentos' , 'Bebidas' ) order by quantidade asc;

select nome, quantidade, preco from produto where categoria = ('Alimentos ' or'Bebidas') and quantidade <50 and preco >30  order by quantidade asc;

select nome, quantidade, preco from produto where quantidade <50 and preco >30 and categoria not in ('Higiene' , 'Padaria' , 'Limpeza' ) order by quantidade asc;

select nome, quantidade , preco from produto where categoria between 'Alimentos' and 'Bebidas' and quantidade <50 and preco >30 ;

select nome, preco , quantidade from produto where categoria not in ('Padaria' , 'Limpeza' , 'Higiene') and preco >30 and quantidade <50 order by preco asc;

select nome , preco , quantidade from produto where categoria in ('Alimentos' or 'Bebidas') and nome like  '%Arroz%' or '%Feijão%';

select nome , categoria from produto where categoria not in ('Limpeza') and nome not like '%Sabonete%';

select nome , categoria from produto where categoria in ('Higiene') or nome like '%Shampoo%';

select nome , categoria from produto where categoria not in ('Limpeza' , 'Padaria') and nome like '%a%' ;

select nome , categoria from produto where categoria in ('Alimentos' , 'Bebidas' , 'Higiene') and nome not like '%Óleo' or 'Coca-Cola';