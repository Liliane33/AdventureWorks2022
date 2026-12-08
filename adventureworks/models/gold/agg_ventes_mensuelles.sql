with evolution_vente AS(
  select extract(year FROM OrderDate) as annee,
  extract(month from OrderDate) as mois,
  round(sum(SalesAmount),2) as CA,
  sum(Quantity) as Quantity,
  round(sum(SalesAmount) - sum(TotalProductCost),2) as Marge_brute
  from {{ ref('dim_sales') }} 
  group by annee, mois
  
)
select annee, mois,
CA, Quantity, marge_brute,
safe_divide(marge_brute, CA) AS Marge_brute_pourcentage
from evolution_vente