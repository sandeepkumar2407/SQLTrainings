create procedure info
as 
begin
select * from emp
end

execute info
exec info
info

--variable---input parameter---
alter procedure info @did int 
as
select * from emp where did=@did

--input parameter passing constant--
exec info 44

--input parameter passing variable--
declare @d int=11
exec info @d


---output parameter---
alter procedure info @eid int,@name varchar(50) output   ---we can't declare did because for one did there are many names and all of them can't be stored in one variable "name"
as
select @name=firstname from emp where eid=@eid  

declare @n varchar(50)
exec info 101,@n output
print @n



create view vw
as
select * from emp

select * from vw

select firstName, UPPER(lastname),LOWER(lastname) from emp
select UPPER(SUBSTRING(lastname,1,1))+LOWER(SUBSTRING(lastname,2,len(lastname))) from emp

--display the employees who have joined in 2014--
select * from emp where DOJ>'2013-12-31' and DOJ<'2015-01-01'