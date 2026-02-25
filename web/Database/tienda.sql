create database tienda;

use tienda;

create table productos (
  id int auto_increment,
  nombre varchar(50),
  precio int,
  stock int,
  PRIMARY KEY (id)
);

insert into productos (nombre, precio, stock)
values ("Masa", 1500, 50);

select * from productos;

DELETE FROM productos WHERE id IN (5,6);