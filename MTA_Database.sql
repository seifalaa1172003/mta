create database MTA_Ridership 
on primary (
	name= MTA_Ridership,
	filename='C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS03\MSSQL\DATA\MTA_Ridership.mdf',
	size=10 MB,
	maxsize=30MB,
	filegrowth= 5MB
	)log on (
	name= MTA_Ridership_log,
	filename='C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS03\MSSQL\DATA\MTA_Ridership_log.ldf',
	size=5MB,
	maxsize=30MB,
	filegrowth=5MB
	)
use MTA_Ridership
create table [Fact MTA Ridership] (
	[Date] date,
	Transportation varchar(50) not null,
	[Total Estimated Ridership] int default 0 CONSTRAINT CK_Num CHECK([Total Estimated Ridership] >= 0),
	[% of Comparable Pre-Pandemic Day] Decimal default 0,
	FOREIGN KEY ([Date]) references [Dim Date] ([Date]),
	)
create table [Dim Date](
	[Date] date constraint PK_Date primary key,
	[Year] smallint not null,
	[No.Month] tinyint not null,
	[Month Name] varchar(20) not null,
	[Quarter] tinyint not null
	)
bulk insert [Fact MTA Ridership] from 'C:\Users\shahd\OneDrive\Documents\DEPI\Final-project\Fact_MTA_Daily_Ridership.csv' with( fieldterminator = ',' )

bulk insert [Dim Date] from 'C:\Users\shahd\OneDrive\Documents\DEPI\Final-project\Dim_Date.csv' with( fieldterminator = ',' )

