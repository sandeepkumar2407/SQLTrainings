select * from Student

insert into student values(1,'sss','abc1@gmail.com',97,'India')
insert into student values(4,'sss','abc4@gmail.com',96,'India')
insert into student values(5,'sss','abc5@gmail.com',95,'India')
insert into student values(6,'sss','abc6@gmail.com',94,'India')

create procedure inse @stid int,@sname varchar(100),@email varchar(100),@marks tinyint,@country varchar(50)
as
insert into student(stID,SName,Email,Marks,Country) values (@stid,@sname,@email,@marks,@country)

declare @stid int=7
declare @sname varchar(100)='sss'
declare @email varchar(100)='abc7@gmail.com'
declare @marks tinyint = 93
declare @country varchar(50) = 'India'

exec inse @stid,@sname,@email,@marks,@country

inse 8,'sss','abc8@gmail.com',92,'India' --shorter way to declare and insert



select * from student

create function myfx (@s int)
returns numeric(10,5)
as
begin
	return @s*0.5
end

select dbo.myfx(marks) from Student 

create function tax(@s int,@r float)
returns numeric(10,5)
as 
begin 
	return @s*@r
end

select dbo.tax(marks,0.1) from Student