--Integrity Constraints

/*
1.Primary Key
2.NOT NULL
3.UNIQUE
4.CHECK
5.Foreign Key
DEFAULT
*/

create table Student
(
	stID int primary key,
	SName varchar(100) not null,
	Email varchar(100) unique,
	Marks tinyint check (Marks between 0 and 100),
	Country varchar(50) default 'India'
)

select * from Student
drop table Student
insert into Student(stID,SName,Email,Marks) values(4,'sss','abc4@gmail.com',100)
insert into Student(SName,stID) values('sss',5)
insert into Student(SName,stID) values('sss',6) --Unique allows NULL only once.

create table Issuebook
(
	TID int identity primary key,
	StID int,
	BID int,
	foreign key(StID) references Student(stID)
)

select * from Issuebook
insert into Issuebook values(1,1)
insert into Issuebook values(2,1)

-- TID int identity(1,1) primary key means start at 1 increment by 1
-- TID int identity(10,1) primary key, means start at 10 increment by 1

insert into Issuebook values(null,17)
insert into Issuebook values(2,17)

delete from Student where stID = 1  --restrict type initialisation of foreign key.

drop table Issuebook

-- ON DELETE CASCADE
create table Issuebook
(
	TID int identity primary key,
	StID int,
	BID int,
	foreign key(StID) references Student(stID) ON Delete Cascade
)

delete from Student where stID = 2

-- ON DELETE SETNULL
create table Issuebook
(
	TID int identity primary key,
	StID int,
	BID int,
	foreign key(StID) references Student(stID) ON Delete SET NULL
)

create table Student
(
	stID int primary key,
	SName varchar(100) not null,
	Email varchar(100) unique not null,
	Marks tinyint check (Marks between 0 and 100),
	Country varchar(50) default 'India'
)

insert into Student(stID,SName,Email,Marks) values(1,'sss','abc1@gmail.com',100)
insert into Student(stID,SName,Email,Marks) values(2,'sss','abc2@gmail.com',99)
insert into Student(stID,SName,Email,Marks) values(3,'sss','abc3@gmail.com',98)

select * from Student

create table Issuebook
(
	TID int identity primary key,
	StEmail VARCHAR(100),
	BID int,
	foreign key(StEmail) references Student(Email) ON Delete Cascade
)
Select * from Issuebook
insert into Issuebook values('abc1@gmail.com',10)
insert into Issuebook values('abc2@gmail.com',10)
insert into Issuebook values('abc20@gmail.com',10)

delete from Student Where Email='abc1@gmail.com'
