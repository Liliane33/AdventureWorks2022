with part_ca_remise_pct as (
  select
    round(sum(SalesAmount), 2)    as CA,
    round(sum(DiscountAmount), 2) as Remises
  from `silver.dim_sales`
)
select
  CA,
  Remises,
  round(safe_divide(Remises, CA + Remises) * 100, 2) as part_remise_pct
from part_ca_remise_pct


