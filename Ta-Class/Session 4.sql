-- Arta Mohammadbeigi

use Northwind
go

select 'Arta' 
select 'Arta' as Firstname
select 'Arta' as Firstname, 'Mohammadbeigi' as Lastname
select Firsname='Arta'
select 'Arta' Firstname

select 5 * 10
select 5 + 10

select N'آرتا' as N'نام خانوادگی'


select *from pubs.dbo.titles

use pubs
go

select * from dbo.titles

select 'Arta' + 'Mohammadbeigi' as Fullname

select 'Arta' + ' ' + 'Mohammadbeigi' as Fullname

select 'Arta' + SPACE(5) + 'Mohammadbeigi' as Fullname

select title, type, price from dbo.titles

select title, [type], price from dbo.titles

select title, [type], ISNULL(price, 0) from dbo.titles

select title, [type], ISNULL(cast(price  as varchar(20)), 'No Price') as price from dbo.titles

select title, price, type from dbo.titles

select au_fname + ' ' + au_lname as Fullname,
city From dbo.authors

select CONCAT(au_fname, ' ', au_lname) as Fullname From dbo.authors

use AdventureWorksDW2019
go

select FirstName, MiddleName, LastName from dbo.DimCustomer

select CONCAT(FirstName, ISNULL(MiddleName, ''), ' ' , LastName) as Fullname from DimCustomer

select CONCAT_WS(' ', FirstName, MiddleName, LastName) as Fullname from DimCustomer

select  * from pubs..authors

--firsname, lastname -> fullname
--address, state, city, zip -> address

-- Labeling
select  CONCAT_WS(' ', FirstName, LastName) as Fullname,
case When Gender = 'm' then 'male'
	 when Gender = 'f' then 'female'
	 else 'Unknown'
	 end as GenderGroup
from DimCustomer


select  CONCAT_WS(' ', FirstName, LastName) as Fullname,
BirthDate,
DATEDIFF(YEAR, BirthDate, GETDATE()) as Age
from DimCustomer

-- Bucketing
select  CONCAT_WS(' ', FirstName, LastName) as Fullname,
BirthDate,
DATEDIFF(YEAR, BirthDate, GETDATE()) as Age,
case when DATEDIFF(YEAR, BirthDate, GETDATE()) between 0 and 40 then 'Young' -- <=
		when DATEDIFF(YEAR, BirthDate, GETDATE()) between 41 and 60 then 'Old'
		when DATEDIFF(YEAR, BirthDate, GETDATE()) between 61 and 100 then 'Aged'
		else 'Out layer'
		end as 'Age Group'
from DimCustomer


--Database: pubs
--Table: Titles
--Column: title,  type, price -> if null then 0, 
--Bucketing: price (0-10) 'ارزان'
--				(11-20) 'متوسط'
--				(>= 21) 'گران'
--select * from pubs..titles
