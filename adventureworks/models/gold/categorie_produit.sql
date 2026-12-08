with categorie_produit as (
  select p.EnglishProductName as produit,
  p.EnglishProductCategoryName AS categorie,
  round(sum(s.SalesAmount),2) as CA,
   round(sum(s.SalesAmount) - sum(s.TotalProductCost),2) as Marge_brute
   from {{ ref('dim_sales') }} as s 
   left join {{ ref('dim_product') }} as P 
   using(ProductKey) 
   group by p.EnglishProductName,
  p.EnglishProductCategoryName
)

select*from categorie_produit
order by
marge_brute ASC

