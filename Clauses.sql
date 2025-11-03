use HR

select * from Emp

select did,count(*),avg(sal) from emp 
group by did having count(*)>2

select did,count(*),avg(sal) from emp 
group by did

select count(did) from emp --aggregate doesn't count NULL

select avg(comm) from emp -- caluculates average without considering the NULL in count.

select sum(comm)/count(*) from emp --caluculates average with total count.

select avg(isnull(comm,0)) from emp --this replaces null with 0 and caluculates avg

select comm,mid,sal,coalesce(comm,mid,sal,0) from emp --this coalesce funciton helps as if comm is NULL it will fetch mid and if mid is also null it will fetch sal if sal is also null it will fetch 0 all these are fetched in a separate column.

--total income of an employee.
select EID,sal+comm from emp --this gives null if comm is null
select EID,sal+isnull(comm,0) from emp

-----GROUPBY------

select did,count(sal) from emp group by did

select jobs,count(sal) from emp group by jobs

select did,jobs,count(sal) from emp
group by grouping sets(did,jobs)

select did,jobs,count(sal) from emp
group by rollup(did,jobs)

select did,jobs,count(sal) from emp
group by cube(did,jobs)

-------ORDER BY--------

select FirstName FN from emp order by FN desc 

select FirstName fn from emp order by 1 desc --writing column number while fetching it is the only column so we can number column number as 1

select LastName from emp order by 1 desc

select * from emp order by 2 --orders the entire table by column number 2 which is first name

select firstname,lastname from emp order by 2 -- here in the result there are only firstname and lastname when we order by 2 the result gets ordered by lastname as it was the 2nd cloumn

select * from emp order by did,sal desc --orders by did first if there are duplicates in did for those duplicates it orders by sal in desc

--in how many departments emps are working.
select count(distinct did) from emp

----------------------------------------------

