create table A
(
	ID int primary key
)

create table B
(
	ID int primary key
)

insert into A values(1),(5),(7)
insert into B values(2),(5),(9)

select id from A
union
select id from B

select id from A
union all
select id from B

select id from A
intersect
select id from B

select id from A
except
select id from B

select * from emp_history
select * from emp
select eid from emp
intersect
select eid from emp_history

select eid,sal,firstname fn from emp
union
select eid,sal,'No Name' from emp_history order by 2

select firstname,sal 
from emp
where sal>(Select sal from emp where firstname='Baskaran')

select firstname,sal from emp
where sal=(select min(sal) from emp)

select firstname from emp where sal = (select max(sal) from emp
where sal<(select max(sal) from emp))

----employees who are getting highest salary in their department---

select * from emp
select * from dept

select * from emp where sal in(select max(sal) from emp group by did)

select * from emp e where sal in(select max(sal) from emp where did=e.did)

select firstname,sal, RANK() OVER (ORDER BY sal DESC) AS Rank,DENSE_RANK() OVER (order by sal desc) as DenseRank from emp


---5th highest salary---
create view ranks as
select firstname,sal,DENSE_RANK() over (order by sal desc) as R
from emp

select*from ranks where R=5

----the above method using view has extra view stored in db so better to avoid---
--- the good approach is below---

select*from(select firstname,sal,DENSE_RANK() over (order by sal desc) as R from emp)
ranks where R=5

---this is a derived table method---