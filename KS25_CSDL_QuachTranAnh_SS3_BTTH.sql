create database ss3btth;
use ss3btth;
create table products(
id varchar(3) primary key ,
pName varchar(46) not null,
size enum('S','M','L','XL','XXL'),
price decimal(10,2) not null
);
insert into products(id,pName,size,price)
values
('P01','Áo sơ mi trắng','L',250000),
('P02','Quần Jean xanh','M',450000),
('P03','Áo thun Basic','XL',150000),
('P04','Áo hoodie',NULL,-200000);
update products
set price = 400000
where id = 'P02';
update products
set price = price *1.1;
delete from products where id = 'P03';
select pName, size, price from products where price > 300000;