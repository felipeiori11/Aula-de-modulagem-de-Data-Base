create database hospital;
use hospital;
create table cliente(
	id_cliente int auto_increment not null primary key,
	nome varchar(100) not null,
    telefone varchar(40)
);
create table consulta(
	id_consulta int auto_increment not null primary key,
    id_cliente int not null,
    data_consulta date not null,
    valor decimal(10,2) not null,
    
    foreign key(id_cliente)
    references  cliente(id_cliente)
);
create table consulta_realizada(
	id_consulta int not null,
    consulta_realizada boolean not null default True,
    
    
    foreign key(id_consulta)
    references consulta(id_consulta)
);
insert into cliente (nome, telefone)values ('Felipe iori','123456'),('Vitor Tavares','789012'),('Leonardo Felipe','345678');
insert into consulta (id_cliente, data_consulta, valor) values (1, '2026-12-25', 100.00), (2,'2026-06-01', 120.00), (3,'2026-02-07', 150.00);
insert into consulta_realizada (id_consulta, consulta_realizada) values (1,True), (2, False), (3, True);

select
	cliente.id_cliente,
    cliente.nome,
    cliente.telefone,
    consulta.id_consulta,
    consulta.data_consulta,
    consulta.valor,
    consulta_realizada.consulta_realizada
from cliente
	join consulta on cliente.id_cliente = consulta.id_cliente
    join consulta_realizada on consulta.id_consulta =  consulta_realizada.id_consulta
where cliente.nome like '%i%';






    
 


