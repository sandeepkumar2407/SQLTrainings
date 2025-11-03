select * from emp

select FirstName,LastName from emp

select LastName,FirstName from emp

-- column alias
select FirstName FN,LastName LN from emp  --as is optional 

select FN=FirstName,LN=LastName from emp

-- table alias
select e.FirstName,e.LastName from emp e

select * from emp where sal>20000

select * from emp where EID=101 OR EID=105
select * from emp where EID in (101,105)

select * from emp where FirstName = 'sunil'

select * from emp where FirstName collate latin1_general_cs_as = 'sunil'
select * from emp where FirstName collate latin1_general_ci_as = 'sunil'

select * from emp where FirstName like 'A%' --firstname starts with A

select * from emp where FirstName like '_N%' --second letter of first name is N

select * from emp where FirstName like '%y_' --last but one char is y

select * from emp where FirstName like '[ab]%' --first name starts with a or b

select * from emp where FirstName like '[a-p]%' --first name starts with a to p

select * from emp where FirstName like '[^ab]%' --first name not starts with a or b

select * from emp where FirstName not like '[ab]%' --first name not starts with a or b

create table txt
(
	t1 varchar(100)
)

insert into txt values('Hello World')
insert into txt values('Hello%World')
insert into txt values('My%Data')

select * from txt where t1 like '%!%%' escape '!'  --Retrieve anything with % in t1
select * from txt where t1 like '%[%]%'