call frGetShopifyInventoryByMfrID()
/*
SELECT
CONCAT('PY-P-',p.`PelletID`) AS PY_NUM
,p.`Reference` AS SAGE_CODE
,p.`MPN` 
,p.`UPC`
,IF (FLOOR(SUM(ii.`FreeStock`)*.95) < 5, 0, FLOOR(SUM(ii.`FreeStock`)*.95)) AS FREE_STOCK
FROM Pellets p

LEFT JOIN ItemsInventory ii
ON ii.`UPC` = p.`UPC`
AND ii.`ItemCode` = p.`Reference`
AND ii.`WarehouseCode` IN ('OH01','UT01')

WHERE
p.`ManufacturerID` = 601


GROUP BY 
p.`Reference`
,p.`MPN` 
,p.`UPC`

ORDER BY p.`PelletID`
*/