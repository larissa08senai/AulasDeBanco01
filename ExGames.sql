use Games;

select*from vendas;

select nome, vendas_globais from vendas order by vendas_globais desc limit 20;

select sum(vendas_globais)as vendas_PS3 from vendas where plataforma = "PS3";

select AVG(JP_vendas) as média_japão from vendas ;

select nome , vendas_globais from vendas where publicado = "Nintendo";

select sum(vendas_globais) from vendas group by plataforma;

select genero, avg(NA_vendas) as media_NA , avg(EU_vendas) as media_EU , avg(JP_vendas) as media_JP, avg(outras_vendas) as media_outras from vendas group by genero; 

select ano , count(ano) from vendas group by ano ;

select plataforma, ano , sum(vendas_globais) as total_vendas from vendas group by ano, plataforma order by ano asc, total_vendas desc; 