create database exerciciopratica;
use exerciciopratica;

create table cliente(
	codCliente int not null primary key auto_increment,
    nomeCliente varchar(45),
    bairroCliente varchar(50),
    profCliente varchar(100),
    emailCliente varchar(100),
    datancliente date,
    cpfCliente varchar(14));
    show tables;
    describe cliente;
    
insert into cliente (codCliente, nomeCliente, bairroCliente, profCliente, emailCliente, datancliente, cpfCliente) values (1, 'Mariana Souza', 'Centro', 'Vendedora', 'mariana.souza@gmail.com', '2002-05-14', '12345678900');
insert into cliente (codCliente, nomeCliente, bairroCliente, profCliente, emailCliente, datancliente, cpfCliente) values (2, 'Lucas Pereira', 'Barra', 'Estudante', 'lucas.pereira@hotmail.com', '2004-11-20', '98765432100');
insert into cliente (codCliente, nomeCliente, bairroCliente, profCliente, emailCliente, datancliente, cpfCliente) values (3, 'Ana Lima', 'Santo Antônio', 'Auxiliar Administrativo', 'ana.lima@gmail.com', '1999-09-08', '45678912355');
insert into cliente (codCliente, nomeCliente, bairroCliente, profCliente, emailCliente, datancliente, cpfCliente) values (4, 'Bruno Martins', 'Porto', 'Motorista', 'bruno.martins@yahoo.com', '1987-12-01', '32165498700');
insert into cliente (codCliente, nomeCliente, bairroCliente, profCliente, emailCliente, datancliente, cpfCliente) values (5, 'Carla Fernandes', 'Aeroporto', 'Cabeleireira', 'carla.fernandes@gmail.com', '1995-07-23', '74185296311');
insert into cliente (codCliente, nomeCliente, bairroCliente, profCliente, emailCliente, datancliente, cpfCliente) values (6, 'Diego Rocha', 'Primavera', 'Professor', 'diego.rocha@gmail.com', '1990-03-15', '85296374122');
insert into cliente (codCliente, nomeCliente, bairroCliente, profCliente, emailCliente, datancliente, cpfCliente) values (7, 'Silmara de Lima', 'São Joaquim', 'Vendedora', 'silmara.lima@gmail.com', '2005-04-12', '66478998700');
insert into cliente (codCliente, nomeCliente, bairroCliente, profCliente, emailCliente, datancliente, cpfCliente) values (8, 'Rafael Gomes', 'Cerâmica', 'Analista', 'rafael.gomes@gmail.com', '2010-10-05', '99887766544');
alter table cliente modify cpfCliente varchar(15);
update cliente set bairroCliente = 'Santa Cruz' where codCliente = 1;
update cliente set profCliente = 'Comerciante' where bairroCliente = 'Cerâmica';
delete from cliente order by codCliente asc limit 1;
select nomeCliente, profCliente, datancliente from cliente order by datancliente asc;
select * from cliente order by nomeCliente desc;
select nomeCliente, emailCliente from cliente where bairroCliente = 'Porto' and datancliente < '2012-01-01';
select codCliente, nomeCliente, profCliente from cliente where profCliente = 'Médico' or emailCliente like '%@yahoo.com';
select * from cliente where bairroCliente <> 'Cerâmica';
select nomeCliente, bairroCliente from cliente where datancliente between '2010-01-01' and '2015-12-31' and bairroCliente in ('Centro', 'Cerâmica');
select nomeCliente, cpfCliente from cliente where datancliente not between '2005-01-01' and '2010-12-31';
select * from cliente where nomeCliente not like 'M%' and bairroCliente = 'Porto';
select * from cliente where bairroCliente not in ('Cerâmica', 'Centro') order by profCliente asc;
select nomeCliente, profCliente from cliente where profCliente <> 'Professor' and datancliente > '2011-01-01' and bairroCliente = 'Cerâmica';
select * from cliente where profCliente <> 'Analista' or datancliente < '2005-01-01' order by codCliente desc;

create table funcionario(
    codFuncionario int not null primary key auto_increment,
    nomeFuncionario varchar(100),
    cargoFuncionario varchar(100),
    salario decimal(10,2),
    dataAdmissao date,
    bairroFuncionario varchar(50)
);
show tables;
describe funcionario;
alter table funcionario drop column cargoFuncionario;



select * from cliente;