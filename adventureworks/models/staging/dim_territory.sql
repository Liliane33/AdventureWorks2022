select SalesTerritoryKey,
SalesTerritoryRegion AS Region, 
SalesTerritoryCountry AS Country,
SalesTerritoryGroup AS TerritoryGroup
from {{source('bronze', 'DimSalesTerritory')}}
where SalesTerritoryRegion != 'NA'
