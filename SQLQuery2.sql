SELECT 
a.EmployeeKey,
a.FirstName,
a.LastName,
a.Title,
a.HireDate as contrataçao,
a.BirthDate as nascimento,
a.EmailAddress,
a.Phone,
a.MaritalStatus as estadocivil,
a.Gender as genero,
a.BaseRate as basesalarial,
a.DepartmentName,
a.StartDate,
a.EndDate
FROM dbo.DimEmployee as a
--------------------------------------------------------------------------------------------------
SELECT 
a.CustomerKey, 
a.FirstName, 
a.LastName, 
b.GeographyKey,
b.EnglishCountryRegionName as pais,
b.StateProvinceName as estado,
b.City as cidade,
a.BirthDate as nascimento, 
a.MaritalStatus as estadocivil, 
a.Gender as genero, 
a.EnglishEducation, 
a.EnglishOccupation, 
a.HouseOwnerFlag, 
a.NumberCarsOwned, 
a.AddressLine1, 
a.Phone, 
a.DateFirstPurchase,
c.ResellerName
FROM dbo.DimCustomer as a
LEFT JOIN dbo.DimGeography as b
ON a.GeographyKey = b.GeographyKey
LEFT JOIN dbo.DimReseller as c
ON b.GeographyKey = c.GeographyKey
----------------------------------------------------------------------------------------------

SELECT
    a.SalesOrderNumber,
    a.ProductKey,
    b.EnglishProductName,
    b.Color,
    ROUND(a.UnitPrice, 2) AS preco,
    a.OrderQuantity,
    ROUND(a.ExtendedAmount, 2) AS vendatotal, 
    d.SalesTerritoryCountry,
    a.EmployeeKey,
    a.OrderDate, 
    a.ShipDate 
FROM dbo.FactResellerSales AS a

LEFT JOIN dbo.DimProduct AS b
    ON a.ProductKey = b.ProductKey

LEFT JOIN dbo.DimSalesTerritory AS d
    ON a.SalesTerritoryKey = d.SalesTerritoryKey;
