--SELECT u.FullName, SUM(t.Amount) AS TotalAmount
--FROM Users u
--JOIN Transactions t ON t.UserID = u.UserID
--WHERE t.TransactionDate >= '2026-06-01' AND t.TransactionDate < '2026-07-01'
--GROUP BY u.UserID, u.FullName
--HAVING SUM(t.Amount) > 10000
--ORDER BY TotalAmount DESC;

--SELECT DeliveryId, CourierName, DeliveryCost,
--    CASE
--        WHEN DeliveryCost > 200 AND DistanceKm > 15 THEN 'Premium'
--        WHEN CurrentStatus = 'Cancelled' THEN 'Loss'
--        ELSE 'Standard'
--    END AS DeliveryCategory
--FROM Deliveries;

--SELECT u.City, u.FullName, d.DeliveryCost,  ROW_NUMBER() OVER (PARTITION BY u.City ORDER BY DeliveryCost DESC) AS RowNum
--FROM Users u
--JOIN Deliveries d ON d.UserId = u.UserId;

