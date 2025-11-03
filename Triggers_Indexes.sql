create table Demo
(
ID int primary key,
name varchar(10)
)

insert into Demo values(4,'ddd')
select * from demo

alter trigger ins_tgr
on Demo for insert,update,delete
as
print 'All Trigger'

create trigger trgafter
on Demo after insert
as
print 'After Trigger'

create trigger instrg
on Demo instead of insert
as
print 'Not Insert'

delete from DEMO where ID=1
insert into Demo values(5,'eee')

create index demo_name_index on Demo(name)
select * from Demo where name='aaa'   ----nonclustered index seek---

select * from Demo where ID=1 ---clustered index seek---
select * from Demo ---clustered index scan---
