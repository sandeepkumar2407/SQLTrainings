--Data Types
create table TextData
(
	c1 char(10),
	c2 varchar(10),
	c3 nchar(10), -- For Multi language
	c4 nvarchar(10) -- For Multi language
)
                                                     --sizestored
insert into TextData values('A','A','A','A')         --10 1 20 2
insert into TextData values('AA','AA','AA','AA')     --10 2 20 4 
insert into TextData values('1A','A1','A1','1A')

Select *, LEN(C1),LEN(C2),LEN(C3),LEN(C4) From TextData
Select *, DATALENGTH(C1),DATALENGTH(C2),DATALENGTH(C3),DATALENGTH(C4) From TextData 

insert into TextData values('ప్రధాని','ప్రధాని','ప్రధాని','ప్రధాని')
select * from TextData
insert into TextData values(N'ప్రధాని',N'ప్రధాని',N'ప్రధాని',N'ప్రధాని')
