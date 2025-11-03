create table Demo
(
	ID int,
	Name VARCHAR(10)
)

select * from Demo

insert into Demo values(12,'Sandy')

insert into Demo values(1,'Kumar')

insert into Demo values(4,'Reddy'),(3,'Musanapall')

insert into Demo(Name,ID) values('PES',5)  --recommended.

insert into Demo(ID) values(6)

update Demo set Name='exp' --Applied to all data in the column Name

update Demo set Name='abc' Where ID=6

alter table Demo add phone char(10)

alter table Demo drop column phone

delete from Demo --Deletes all

delete from Demo Where ID=6

truncate table Demo --keeps the table

drop table Demo