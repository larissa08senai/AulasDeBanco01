create database EmpresaBDexpress ; 

use EmpresaBDexpress ; 

create table Departamento(
DepCodigo int  primary key auto_increment ,
DepNome varchar(50) );

create table Funcionario (
FunCodigo int primary key auto_increment ,
DepCodigo int ,
FunNome varchar(100) ,
FunNascimento date,
FunSalario Numeric(10,2));

create table Dependente (
DepenCodigo int primary key auto_increment,
FunCodigo int ,
DepenNome varchar(100));

insert into Departamento (DepNome ) 
values ('Administrativo'),
('Financeiro'),('Recursos Humanos'),
('Marketing'),('Vendas'),('Tecnologia da Informação'),
('Logística'),('Jurídico'),('Atendimento ao Cliente');

insert into Funcionario (DepCodigo , FunNome , FunNascimento , FunSalario)
values (1 , 'Annabelle', '2003-08-18', 2000.00),
(2 , 'Joaquim', '1992-09-13', 2100.00),(2 ,'Rita', '1980-02-14', 3000.00),
(3 , 'Andre' , '1986-07-24' , 7800.00),(4 , 'Mateus' , '2002-06-26' , 6900.00 ),
(5 , 'Eduardo' , '2009-07-30' , 4500.00),(6 , 'Cassia' ,'2000-05-09' ,  5400.00 ),
(7 , 'Heloise' , '2001-08-12' , 8600.00),(8 , 'Jossias' , '1976-10-09', 3900.00),(9 , 'Luise' , '1987-04-01' , 2500.00),
 (8, 'Tiago' , '1986-02-28' , 3650.00),(9 , 'Rodrigo' , '1984-01-30' , 2540.00);

insert into Dependente( FunCodigo, DepenNome)
values (1 , 'Isabelle'), (2, 'Laura'),(3, 'Alice'),
( 4 , 'Marcella'),(5 , 'Thomas'),(6 ,  'Leonardo'),
( 7 , 'Ricardo'),(8 ,  'João'),(9 , 'Lucas'),
( 10 ,'Elóa'),( 11, 'Fabianna'),(12 , 'Maria'),
( 2,'Valentina'),(1 , 'Enzo'),( 3 ,'Renzo');