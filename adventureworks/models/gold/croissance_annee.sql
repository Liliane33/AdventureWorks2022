with chiffre_affaire as (
  select
    extract(year from OrderDate) as annee,
    round(sum(SalesAmount), 2)   as CA
  from `silver.dim_sales`
  where extract(year from OrderDate) >= 2011
    and extract(month from OrderDate) <= 11      -- même période : janvier à novembre
  group by annee
),
CA_evolution as (
  select annee, CA,
         lag(CA) over (order by annee) as CA_annee_precedente
  from chiffre_affaire
)
select annee, CA, CA_annee_precedente,
       round(safe_divide(CA - CA_annee_precedente, CA_annee_precedente) * 100, 2) as croissance_pct
from CA_evolution
order by annee