use Games;

select*from vendas;

select count(*) as total_vendas from vendas where plataforma = 'X360';

select count(*) as publicado_Nintendo from vendas where publicado = "Nintendo";

select sum(JP_vendas) as Vendas_Japão from vendas;

select avg(EU_vendas) as mèdia_vendas from vendas;

select max(outras_vendas) as menor_valor from vendas where outras_vendas >10 ;

select* from vendas limit 10 offset 999 ;
