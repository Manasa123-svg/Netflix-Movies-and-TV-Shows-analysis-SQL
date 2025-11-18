# Netflix-Movies-and-TV-Shows-analysis-SQL

**Project Overview:** Netflix Data Analysis 

**1. Introduction**

This project focuses on analyzing a comprehensive dataset of Netflix's movies and TV shows. The goal is to extract valuable insights and answer various business questions based on the content, directors, actors, ratings, and release years. The project involves setting up a database, cleaning the data, and performing exploratory data analysis (EDA) using advanced SQL queries.

**2. Objectives**

**Data Management:** Create a structured database and table to house the raw data.

**Data Cleaning:** Identify and remove records with missing values to ensure data accuracy.

**Exploratory Analysis:** Uncover trends in content types (Movies vs. TV Shows), genres, and production countries.

**Content Insights:** Analyze content duration, ratings, and release patterns.

**Keyword Analysis:** Categorize content based on specific keywords in descriptions.

**3. Technologies Used**

**Database:** PostgreSQL (indicated by functions like unnest, string_to_array, split_part, to_date).

**Language:** SQL (DDL, DML, DQL).

# 4. Database Schema

A table named netflix was created with the following columns:

**show_id:** Unique identifier for the content.

**type:** Type of content (Movie or TV Show).

**title:** Name of the content.

**director:** Director(s) of the content.

**casts:** Main actors appearing in the content.

**country:** Country of origin.

**date_added:** Date the content was added to Netflix.

**release_year:** Original release year.

**rating:** Content rating (e.g., TV-MA, PG-13).

**duration:** Duration in minutes (Movies) or seasons (TV Shows).

**listed_in:** Genre/Category.

# 5. Project Steps & Methodology

# Phase 1: Data Setup & Cleaning

**Table Creation:** Defined the schema with appropriate data types.

**Identifying Nulls:** Checked for missing values across all columns (show_id, type, title, etc.).

**Data Cleaning:** Removed rows containing NULL values to maintain data integrity for the analysis.

# Phase 2: Exploratory Data Analysis (Key Business Problems Solved)

The following specific business questions were addressed using SQL queries:

**Content Distribution:** Counted and compared the number of Movies vs. TV Shows.

**Rating Analysis:** Determined the most common rating for both Movies and TV Shows.

**Release Year Analysis:** Retrieved all movies released in specific years (e.g., 2020).

**Geographic Insights:** Identified the top 5 countries contributing the most content using string manipulation to handle multiple countries per row.

**Duration Analysis:** Found the longest movie in the dataset.

**Recency:** Extracted content added to Netflix in the last 5 years.

**Director Search:** Tracked all content directed by specific directors (e.g., Rajiv Chilaka), handling cases where multiple directors were listed.

**TV Show Seasons:** Identified long-running TV shows with more than 5 seasons.

**Genre Statistics:** Counted the volume of content per genre.

**Regional Trends (India):**  Calculated the average number of content releases per year specifically for India.

**Specific Content Search:** Listed all Documentaries.

**Data Quality Checks:** Identified content entries missing director information.

**Actor Analysis:** Analyzed how many movies a specific actor (e.g., Salman Khan) appeared in within the last 10 years.

**Top Actors:** Identified the top 10 actors with the most movie appearances in India.

**Content Labeling (Sentiment Analysis):** Categorized content as "Bad" (containing 'Kill' or 'Violence') or "Good" based on the description text.

# 6. Key SQL Techniques Utilized

**String Functions:** SPLIT_PART, STRING_TO_ARRAY, UNNEST (to handle comma-separated values in columns like casts, country, and listed_in).

**Window Functions:** ROW_NUMBER() (used to find the most common ratings).

**Date Functions:** TO_DATE, CURRENT_DATE, EXTRACT, INTERVAL.

**Conditional Logic:** CASE WHEN statements for content categorization.

**Aggregations:** COUNT, GROUP BY, ORDER BY.

# Business Impact

This analysis provides data-driven insights that can directly impact business decisions. By understanding which types of content, genres, and actors perform best, the company can:

**Reduce Risk:** Make smarter, data-backed decisions on content acquisition and production.

**Enhance Marketing:** Target promotional campaigns more effectively based on regional preferences and popular trends.

**Improve User Experience:** Better understand content categories to improve on-platform recommendations for viewers.

# Business Recommendations

Based on the analysis, here are actionable recommendations:

**Invest in Top Markets:** Increase investment in content from the top 5 content-producing countries, as they are proven sources of popular shows and movies.

**Focus on Popular Genres:**  Prioritize acquiring and producing content in the most popular genres (e.g., International TV Shows, Dramas, Comedies) to meet subscriber demand.

**Collaborate with Top Talent:** Partner with actors who appear most frequently in successful regional content (like the top 10 actors in India) to attract local audiences.

**Cater to Binge-Watchers:** Continue producing TV shows with multiple seasons, as data shows a significant portion of the library consists of long-running series.

**Refine Content Labeling:** Use the description-based keyword analysis (e.g., 'violence', 'kill') to enhance content warnings and parental controls, improving user trust.

#  Conclusion
This project demonstrates the ability to clean, manipulate, and query complex datasets. By handling nested data (strings with multiple values) and performing temporal and categorical analysis, valuable insights into the Netflix content library were generated.
