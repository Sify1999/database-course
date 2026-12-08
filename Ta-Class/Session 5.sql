use pubs
go

select title as N'نام کتاب', type as N'نوع کتاب', ISNULL(price, 0) as N'قیمت',
case when ISNULL(price, 0) between 0 and 10 then N'ارزان'
when ISNULL(price, 0) between 11 and 20 then N'متوسط'
when ISNULL(price, 0) > 20 then N'گران'
else N'نامغتبر'
end as N'گروه‌بندی قیمت'
from dbo.titles
----------------------

select * from dbo.titles
where type = 'business'


select * from dbo.titles
where type = trim('business       ')


----------------------


select * from dbo.titles
where type = 'business' or type = 'psychology'

select * from dbo.titles
where type in ('business', 'psychology')

select * from dbo.titles
where type not in ('business', 'psychology')

select * from dbo.titles
where type <> 'business'

-------------------------

-- Parse(syntax checking)
-- Binding
-- Execution Plan(optimizer)
-- Execute

--------------------------
use AdventureWorksDW2019 
go

select FirstName, LastName, EnglishEducation from DimCustomer
where FirstName like 'Jen%'

select FirstName, LastName, EnglishEducation from DimCustomer
where FirstName like 'ad_m%'

select FirstName, LastName, EnglishEducation from DimCustomer
where FirstName like 'ad_[m,n,l]%'

select FirstName, LastName, EnglishEducation from DimCustomer
where FirstName like 'ad_[a-m]%'

select FirstName, LastName, EnglishEducation from DimCustomer
where FirstName like '%ad%'

select FirstName, LastName, EnglishEducation from DimCustomer
where FirstName like 'a[m-z]_[^m-z]%'


------------------
use pubs 
go

select * from dbo.titles
where price is null

select * from dbo.titles
where price is not null

select * from dbo.titles
where isnull(price, 0) not between 0 and 10

---------------------


select state, city from dbo.authors
union all
select state, city from dbo.publishers

select state, city from dbo.authors
union
select state, city from dbo.publishers

select state, city from dbo.authors
intersect
select state, city from dbo.publishers

select state, city from dbo.authors
except
select state, city from dbo.publishers

----------------------

select title, type, price into dbo.QueryResult from dbo.titles

-----------------

select state, city into dbo.Location from dbo.authors
union
select state, city from dbo.publishers
union
select state, city from dbo.stores

--------------------------


select Null as country, state, city from dbo.authors
union
select country,  state, city from dbo.publishers

---------------
-- order by
select title, type, price from dbo.titles
order by price

-- default ASC


select title, type, price from dbo.titles
order by price desc

select title, type, price from dbo.titles
order by price desc, type asc

select title, type, price from dbo.titles
order by 3 desc

select top 1 title, type, price from dbo.titles
order by price desc

select top 5 with ties title, type, price from dbo.titles
order by price desc

--------------------

-- GUID
select NEWID()

select top 70 percent * from AdventureWorksDW2019..DimCustomer
order by NEWID()

-------------

-- Distinct
select distinct type from titles

------------

-- Aggregate Function
select AVG(price) as AVG_Price from titles
select MIN(price) as Min_Price, MAX(price) as Max_Price from titles
select COUNT(price) as CNT_Price, AVG(price) as AVG_Price, SUM(price) as SUM_Price from titles

---------------
select COUNT(*)  from titles

---------------
-- Group By
select type, AVG(price) as AVG_Price from titles
group by type

---------

