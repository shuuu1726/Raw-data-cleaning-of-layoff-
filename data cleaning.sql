 

create table layoff_staging
like layoffs;

SELECT  * 
from layoff_staging;

INSERT layoff_staging
select *
from layoffs;

-- creating the cte function 
with duplicate_cte as(
select *,
row_number()
over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,country,funds_raised_millions) as row_num
from layoff_staging) 
select * from duplicate_cte where row_num>1;

    -- creating duplicate table  
CREATE TABLE `layoff_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select * from layoff_staging2;
insert into layoff_staging2
select * ,
row_number()over (partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,country,funds_raised_millions) as row_num
from layoff_staging;

select * from layoff_staging2;

select * from layoff_staging2
where row_num>1;


SET SQL_SAFE_UPDATES = 0;


delete 
from layoff_staging2
where row_num>1;
select * from layoff_staging2; 




-- standardizing data

select company,trim(company)
from layoff_staging2;

update layoff_staging2
set company=trim(company);

select distinct(industry)
from layoff_staging2;


select industry 
from layoff_staging2
where industry like'crypto%';

update layoff_staging2
set industry='crypto'
where industry like 'crypto%';


select distinct(industry)
from layoff_staging2;

select distinct(country) from layoff_staging2;

select country,trim(TRAILING '.'from country)
from layoff_staging2;

update layoff_staging2 
set country=trim(TRAILING '.' from country)
where country like'United States%';

select distinct(country) 
from layoff_staging2
order by country 
;


#select str_to_date(`date`,'%m%d%y') from layoff_staging2 ; mistake 
SELECT STR_TO_DATE(`date`, '%m/%d/%Y') 
FROM layoff_staging2;

update layoff_staging2
set `date`=str_to_date(`date`,'%m/%d/%Y');

SELECT `date` from layoff_staging2;


alter table layoff_staging2
modify column `date` date;

-- Removing null values
select * from layoff_staging2 
where total_laid_off is null
and percentage_laid_off is null;

select * 
from layoff_staging2
where industry is null 
or industry=' ';


select * from layoff_staging2
where industry='Airbnb';
 
select distinct(industry) from layoff_staging order by industry;


select * from layoff_staging2
where total_laid_off is null and
percentage_laid_off is null;

delete  from layoff_staging2
where total_laid_off is null and
percentage_laid_off is null;

select *  from layoff_staging2 ;
-- removing the added row_num column
alter table layoff_staging2
drop column row_num;