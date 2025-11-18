


create database netflix analysis;

DROP TABLE IF EXISTS NETFLIX;

CREATE TABLE netflix(
	show_id	VARCHAR(5),
	type    VARCHAR(10),
	title	VARCHAR(250),
	director VARCHAR(550),
	casts	VARCHAR(1050),
	country	VARCHAR(550),
	date_added	VARCHAR(55),
	release_year	INT,
	rating	VARCHAR(15),
	duration	VARCHAR(100),
	listed_in	VARCHAR(400),
	description VARCHAR(550)
);

select * from netflix;

--find the null values

select * from netflix
where 
show_id is null
or
type is null
or
title is null
or
director is null
or
casts is null
or 
country is null
or
date_added is null
or 
release_year is null
or 
rating is null
or 
duration is null
or
listed_in is null
or
description is null

-- remove the null values

delete  from netflix
where 
show_id is null
or
type is null
or
title is null
or
director is null
or
casts is null
or 
country is null
or
date_added is null
or 
release_year is null
or 
rating is null
or 
duration is null
or
listed_in is null
or
description is null

-- count the rows

select count(*) as total_rows from netflix;

'''1. Count the number of Movies vs TV Shows'''

  select * from netflix;

  select 
  type,
  count(*)
  from netflix
  group by type

 '''2. Find the most common rating for movies and TV shows'''
   
  select type,
  rating,
  common_rating
  from
  (
   select
   type,
   rating,
   count(*) as common_rating,
   row_number() over(partition by type order by count(*) desc) as rn
   from netflix
   group by 1,2)
   where rn=1
   
  '''3. List all movies released in a specific year (e.g., 2020)''' 

    select *
	from netflix
	where type='Movie'
	and
	release_year='2020'

'''4. Find the top 5 countries with the most content on Netflix'''

    select * from
	(
	select 
	unnest(string_to_array(country,',')) as country,
	count(*) as most_content
	from netflix
	group by 1
	)
	where country is not null
	order by most_content desc
	limit 5

	'''5. Identify the longest movie'''

	select
	*
	from netflix
	where type='Movie'
	and duration is not null
	order by split_part(duration,' ',1)::int desc
	limit 1

   '''6. Find content added in the last 5 years'''

     select *
	 from netflix
	 where
	 to_date(date_added,'month dd,yyyy')>= current_date -interval '5 years'

   '''7. Find all the movies/TV shows by director 'Rajiv Chilaka'!'''
       
	   select *
	   from
	   (
       select *,
	   unnest(string_to_array(director,',')) as director_name
	   from netflix
	   )
	   where director_name='Rajiv Chilaka'


	   '''8. List all TV shows with more than 5 seasons'''

	   select *
	   from netflix
	   where type='TV Show'
	   and split_part(duration,' ',1)::int > 5

	 '''9. Count the number of content items in each genre'''

	    select
		unnest(string_to_array(listed_in,',')) as content,
		count(*) as number_of_content
		from netflix
		group by 1
		order by number_of_content desc
		
     '''10.Find each year and the average numbers of content release in India on netflix.
         return top 5 year with highest avg content release! '''
		 
         select
		 country,
		 release_year,
		 count(show_id) as total_release,
		 round(count(show_id)::numeric/
		 (select count(show_id) from netflix where country='India')::numeric * 100,1
		 ) as avg_release
		 from netflix
		 where country='India'
		 group by 1,2
		 order by avg_release desc
		 limit 5

     '''11. List all movies that are documentaries'''

	   select *
	   from netflix
	   where type='Movie'
	   and listed_in='Documentaries'
		 
    '''12. Find all content without a director'''

	  select * from netflix
	  where director is null

	  '''13. Find how many movies actor 'Salman Khan' appeared in last 10 years!'''

	   select *
	   from netflix
	   where 
	   casts like '%Salman Khan%'
	   and
	   release_year>extract(year from current_date ) -10

     '''14. Find the top 10 actors who have appeared in the highest number of movies produced in India.'''

	
	   select
	   unnest(string_to_array(casts,',')) as actor_name,
	   count(*) as movies_count
	   from netflix
	   where type='Movie'
	   and country='India'
	   group by 1
	   order by  movies_count desc
	   limit 10

    '''15.Categorize the content based on the presence of the keywords 'kill' and 'violence' in 
       the description field. Label content containing these keywords as 'Bad' and all other 
        content as 'Good'. Count how many items fall into each category.'''

       select
	   content,
	   type,
	   count(*) 
	   from
	   (
	   select *,
	   case
	   when  description like '%Kill%' or description like '%Violence%' THEN 'Bad'
	   else 'Good'
	   end as content
	   from netflix)
	   group by 1,2
	   order by count(*)




	

	

		 
	  
	   