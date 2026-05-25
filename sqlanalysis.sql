-- Netflix data analysis questions 


-- Q.1 Most popular genre each year

select 
	year,
	listed_in as genre,
	total_count
	from (
		select
		extract(YEAR from date_added) as year,
		listed_in,
		count(*) as total_count,
		rank() over(partition by extract(YEAR from date_added)
		order by count(*) desc
		) as rank
		from netflix
		where date_added is not null
		group by year, listed_in
	) t
where rank = 1
order by year;


-- Q.2 Top 5 countries producing content

SELECT
    country,count(*) AS total_count
    FROM netflix
    GROUP BY country
    ORDER BY total_count DESC
    LIMIT 5;


-- Q.3 Top-rated show in each genre

SELECT
	genre,
	title,
	rating,
	total_show
	FROM (
		SELECT
	    listed_in AS genre,
		title,
		rating,
		COUNT(*) OVER(PARTITION BY listed_in) AS total_show,
		ROW_NUMBER() OVER(PARTITION BY listed_in ORDER BY rating DESC) AS rnk FROM netflix 
	) t
	WHERE rnk = 1;


-- Q. 4. Running total of shows added yearly.

SELECT
	year,
	count(*) AS yearly_count,
	SUM(count(*)) OVER(ORDER BY year) AS running_total
FROM(
	SELECT
	EXTRACT(YEAR FROM date_added) AS year
	FROM netflix	
	)t
GROUP BY year
ORDER BY year;


-- Q.5 Percentage contribution of each genre.

SELECT
	listed_in AS genre,
	count(*) AS total,
	ROUND(count(*) * 100.0 / SUM(count(*)) OVER(), 2) AS percentage
FROM netflix
GROUP BY listed_in;


-- Q.6 6. Difference between consecutive years.

SELECT
	year,
	COUNT(*) AS total_show,
	COUNT(*) - LAG(COUNT(*)) OVER(ORDER BY year) AS difference
FROM (
	SELECT 
	EXTRACT(YEAR FROM date_added) AS year
	FROM netflix
)t
GROUP BY year
ORDER BY year;

-- Q.7. Average duration of movies.

SELECT
	listed_in,
	ROUND(AVG(duration),2) AS Average_duration
FROM netflix
WHERE type = 'Movie'
GROUP BY listed_in;


-- Q.8 Count Movies vs TV Shows.

SELECT
	type,
	COUNT(*) AS total_count
FROM NETFLIX
GROUP BY type;


-- Q. 9 Top 10 directors.

SELECT DISTINCT
	director,
	COUNT(*) AS total
FROM netflix
WHERE director IS NOT NULL
GROUP BY director
ORDER BY total DESC
LIMIT 10;


-- Q.10. Most common rating
SELECT 
	rating,COUNT(*) AS total
FROM netflix
GROUP BY rating
ORDER BY total DESC
LIMIT 1;


-- Q.11. What is the average release year of Netflix content for each country
SELECT
	country,ROUND(AVG(release_year), 2) AS avg_year
FROM netflix
GROUP BY country
ORDER BY avg_year DESC;


-- Q.12 Shows added each month.
SELECT
	EXTRACT(MONTH FROM date_added) AS month,
	COUNT(*) AS total
FROM netflix
GROUP BY month
ORDER BY month;


-- Q.13. Which movies are longer than the average movie duration.
SELECT 
	title,duration
FROM netflix
WHERE type = 'Movie'
AND duration > 
(SELECT AVG(duration) FROM netflix 
WHERE type  = 'Movie')
ORDER BY duration DESC;



-- Q.14 WAQ First Second Third most common rating
SELECT 
	rating
FROM (
	SELECT 
		rating,
		COUNT(*) AS total,
		RANK() OVER(ORDER BY COUNT(*) DESC) AS rnk
		FROM netflix
		GROUP BY rating
) t
WHERE rnk IN(1,2,3);


-- Q.15 Actors in multiple genres
SELECT
	casts
FROM netflix
GROUP BY casts
HAVING COUNT(DISTINCT listed_in) > 1;


-- Q.16 Which directors have worked across multiple countries on Netflix.
SELECT
	director
FROM netflix
WHERE director IS NOT NULL
GROUP BY director
HAVING COUNT(DISTINCT country) > 1;


-- Q.17. Which actor and director pair has collaborated most frequently on Netflix.
SELECT 
	casts, director,
	COUNT(*) AS total
FROM netflix
WHERE casts IS NOT NULL AND director IS NOT NULL
GROUP BY casts , director
ORDER BY total DESC
LIMIT 1;


-- Q.18 Which country has the most recent content on average (based on release year).
SELECT
	country,
	ROUND(AVG(release_year), 2) AS avg_year
FROM netflix
GROUP BY country
ORDER BY avg_year DESC
LIMIT 1;



