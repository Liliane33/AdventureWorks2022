select
  p.ProductKey,
  ProductSubcategoryKey,
  ProductCategoryKey,
  p.EnglishProductName,
  coalesce(s.EnglishProductSubcategoryName, 'Non classé') as EnglishProductSubcategoryName,
  coalesce(c.EnglishProductCategoryName, 'Non classé')    as EnglishProductCategoryName,
  p.StandardCost,
  p.Color,
  p.ModelName,
  p.StartDate,
  p.EndDate,
  p.Status
from {{source('bronze', 'DimProduct')}} as p
left join {{source('bronze', 'DimProductSubcategory')}} as s
  using (ProductSubcategoryKey)
left join {{source('bronze', 'DimProductCategory')}} as c
  using (ProductCategoryKey)