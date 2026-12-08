with territoire_ca as (
  select t.Region, t.Country, 
  t.TerritoryGroup as Groupe,
  round(sum(s.SalesAmount),2) as CA
  from {{ ref('dim_sales') }} as s 
  left join {{ ref('dim_territory') }} as t 
  using(SalesTerritoryKey)
  group by t.Region, t.Country, 
  t.TerritoryGroup
)

select*from territoire_ca
order by CA DESC