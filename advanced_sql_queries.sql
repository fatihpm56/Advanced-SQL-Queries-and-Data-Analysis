select *
from dataset_ecomm a;

select column_name,
       data_type
from information_schema.columns
where table_name='dataset_ecomm';

--Data Preparation
select *
from dataset_ecomm
where "Price" is null
	or "Rating" is null;
	
select
    (count(*) - count("Price")) * 100.0 / count(*) as persentase_null_price,
    (count(*) - count("Rating")) * 100.0 / count(*) as persentase_null_rating
from dataset_ecomm;

delete from dataset_ecomm 
where "Price" is null or "Rating" is null;


--STUDI KASUS 1
select 
	"ProductID" ,
	"ProductName" ,
	concat(
	left("ProductName",3),
	'-',
	right("ProductID"::text,2)
	)
	as Product_Code
from dataset_ecomm;

select 
	"CustomerLocation" ,
	upper("CustomerLocation") upper_location
from dataset_ecomm;

select 
	"Category",
	replace("Category",'&','and') Category_Clean
from dataset_ecomm;

--STUDI KASUS 1
select
	"ProductName",
	"ProductID",
	concat(
	left("ProductName",3),
	'-',
	right("ProductID"::text,2)
	) product_code
	,
	
	"CustomerLocation",
	upper("CustomerLocation") upper_location
	,
	
	"Category",
	replace("Category", '&', 'and') category_clean
from dataset_ecomm;


--STUDI KASUS 2
select 
	"Price" ,
	"QuantitySold" ,
	"Discount" ,
	"Price" * "QuantitySold" * (1 - "Discount"/100.0) net_revenue
from dataset_ecomm;
	
select
	date_trunc('month', "PurchaseDate"::timestamp)::date tanggal,
	count(*) total_transaksi,
	sum("Price" * "QuantitySold" * (1 - "Discount"/100.0)) total_net_revenue
from dataset_ecomm 
group by 1
order by 1;

select 
	date_trunc('month', "PurchaseDate"::timestamp)::date tanggal,
	extract(month from "PurchaseDate"::timestamp) bulan,
	extract(year from "PurchaseDate"::timestamp) tahun,
	count(*) total_transaksi,
	sum("Price" * "QuantitySold" * (1 - "Discount"/100.0)) total_net_revenue
from dataset_ecomm 
group by 1, 2, 3
order by "tahun" asc, "bulan" asc;


--STUDI KASUS 3
select 
	"PurchaseDate"::timestamp::date tanggal,
	count(*) total_transaksi,
	sum("Price" * "QuantitySold" * (1 - "Discount"/100.0)) total_net_revenue
from dataset_ecomm
where "PurchaseDate"::timestamp >=(
	select 
	max("PurchaseDate"::timestamp) - interval '6 days'
	from dataset_ecomm
)
group by 1
order by tanggal asc;

select 
	"PurchaseDate"::timestamp::date tanggal,
	current_timestamp waktu_sistem
--	max("PurchaseDate"::timestamp::date) tanggal_terakhir
from dataset_ecomm 
group by 1
order by tanggal asc
;

--STUDI KASUS 4
--SubQuery
select *
from dataset_ecomm
where "Price" > (
	select 
		avg("Price")
	from dataset_ecomm 
);

select *
from dataset_ecomm
where "Price" * "QuantitySold" * (1 - "Discount"/100.0)
>
(
select 
	avg("Price" * "QuantitySold" * (1 - "Discount"/100.0))
from dataset_ecomm
);

--CTE
with revenue as (
select *,
	"Price" * "QuantitySold" * (1 - "Discount"/100.0) net_revenue
from dataset_ecomm
)
select *
from revenue
where net_revenue > (
select avg(net_revenue)
from revenue
);

with avg_price as (
select 
	avg("Price") ratarata_price
from dataset_ecomm
)
select *
from dataset_ecomm,
avg_price 
where "Price" > ratarata_price;


--STUDI KASUS 5
select 
	"ProductName" ,
	sum("QuantitySold") total_qty,
	row_number()over(order by sum("QuantitySold") desc) ranking
from dataset_ecomm
group by 1
order by ranking 
limit 10;


with product as(
select 
	"Category",
	"ProductName",
	sum("QuantitySold") total_qty
from dataset_ecomm 
group by 1,2
)
select *
from (
select *,
	dense_rank()over(partition by "Category" order by total_qty desc) ranking
from product)
where ranking <= 3
order by "Category", ranking;
