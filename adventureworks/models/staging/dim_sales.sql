select ProductKey, ResellerKey, EmployeeKey,
  SalesTerritoryKey,
  OrderDate,
  SalesOrderNumber,
  OrderQuantity AS Quantity,
  UnitPrice,  
  ProductStandardCost,
  TotalProductCost,
   DiscountAmount,
  SalesAmount
  from {{source('bronze', 'FactResellerSales')}} 
