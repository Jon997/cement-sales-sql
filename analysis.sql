-- 1. How many sales are there, and what is the total revenue?
select count(item_id) as number_of_sales,
       sum(final_price) as total_revenue
from sales;

-- The company made 3,000 sales worth about 1.82 billion in total.

-- 2. How much revenue comes from products, and how much from services?
select case left(item_id, 1)
           when 't' then 'Products'
           when 'u' then 'Services'
       end as sale_type,
       count(*) as number_of_sales,
       sum(final_price) as total_revenue
from sales
group by sale_type
order by total_revenue desc;

-- Services are 16% of all sales, but bring in only 1.4% of the revenue.

-- 3. What are the top 5 products by revenue?
select i.name as product,
       sum(s.final_price) as total_revenue
from sales s
join items i on i.id = s.item_id
where i.is_actual = 1
group by product
order by total_revenue desc
limit 5;

-- The top 5 products are within about 3% of each other, so no single product dominates sales.

-- 4. How much revenue can't be matched to a named salesperson?
select count(*) as unmatched_sales,
       count(distinct s.salesman_id) as unmatched_salespeople,
       sum(s.final_price) as unmatched_revenue
from sales s
Left join salesman m on m.id = s.salesman_id
where m.id is null;

-- 81% of revenue belongs to 81 salespeople who are missing from the salesman table,
-- so any report on individual salespeople covers less than a fifth of the revenue.

-- 5. Which salespeople earn more than their department's average?
-- (only the 19 salespeople listed in the salesman table)
with revenue as (
    select m.name, m.department_id,
           sum(s.final_price) as total_revenue
    from sales s
    join salesman m on m.id = s.salesman_id
    group by m.name, m.department_id
),
compared as (
    select *,
           round(avg(total_revenue) over (partition by department_id)) as department_average
    from revenue
)
select *
from compared
where total_revenue > department_average
order by department_id, total_revenue desc;

-- 10 of the 19 named salespeople beat their department's average. Melissa Stewart leads, 39% above hers.