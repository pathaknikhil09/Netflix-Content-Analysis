SCHEMAS of the NETFLIX 


create database netflix_analysis;

create table netflix (
	show_id int,
	type varchar(15),
	title varchar(150),
	director varchar(100),
	casts varchar(550),	
	country	varchar(50),
	date_added	date,
	release_year int,
	rating varchar(20),
	duration int,
	listed_in varchar(50)
);


select * from netflix limit 100 offset 100;
