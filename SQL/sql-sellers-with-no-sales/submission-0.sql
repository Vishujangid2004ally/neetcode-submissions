-- Write your query below
select s1.seller_name from seller s1
where s1.seller_id not in (
    select seller_id from orders
    where sale_date >= '2020-01-01' and sale_date <= '2020-12-31'
)
order by s1.seller_name ASC;