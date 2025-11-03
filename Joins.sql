-------------JOINS------------

select * from loc
select * from dept
select * from emp

select FirstName from emp join dept on emp.did=dept.did

select e.did,e.FirstName,d.dname from emp e join dept d on e.did=d.did

---list employee name,dept name,city---
select e.FirstName,d.dname,l.city
from emp e join dept d
on e.did = d.did
join loc l
on l.lid=d.lid

---with comma old method---
select e.firstname,d.dname,l.city
from emp e,dept d,loc l
where e.did=d.did 
and d.lid=l.lid


---outer join---

select e.firstname,d.dname 
from emp e 
left join dept d 
on e.did=d.did 


-----right join----
select e.firstname,d.dname 
from emp e 
right join dept d 
on e.did=d.did 

--full outer join---
select e.firstname,d.dname 
from emp e 
full outer join dept d 
on e.did=d.did 

--display those employees names with their manager names

select e.firstname,m.firstname
from emp e
join emp m
on e.mid=m.eid

select * from emp

select e.firstname,m.firstname
from emp e
left join emp m
on e.mid=m.eid

--display all the employee who get more salary than their manager.

select e.firstname empname,e.sal empsal,m.firstname manname,m.sal mansal
from emp e 
join emp m
on e.mid=m.eid
where e.sal>m.sal

select firstname+'earns'+sal from emp ---- doesn't work because one is int and other is char
select concat(firstname,' earns ',sal) from emp e --this works

select firstname+' earns '+CONVERT(varchar(100),sal) from emp -- this converts sal into varchar so that we can add
select firstname+' earns '+CAST(sal as varchar(100)) from emp -- other method of conversion