Query 1: Show delivered orders
SELECT OrderID, CustomerID, Product, TotalPrice
FROM orders
WHERE OrderStatus = 'Delivered'
LIMIT 10;

OrderID, CustomerID, Product, TotalPrice
ORD200004, C81840, Printer, 2504.04
ORD200015, C39416, Printer, 473.96
ORD200021, C99023, Monitor, 1371.8
ORD200024, C17470, Laptop, 461.9
ORD200025, C42577, Monitor, 399.98
ORD200026, C21944, Laptop, 297.75
ORD200029, C33260, Desk, 1270.59
ORD200032, C12388, Tablet, 2683.6
ORD200038, C15924, Laptop, 245.89
ORD200039, C96664, Printer, 769.38



Query 2: Orders above 2000
SELECT OrderID, Product, TotalPrice
FROM orders
WHERE TotalPrice > 2000
ORDER BY TotalPrice DESC
LIMIT 10;

OrderID, Product, TotalPrice
ORD200789, Tablet, 3456.4
ORD201122, Monitor, 3390.95
ORD200632, Laptop, 3390.8
ORD200469, Chair, 3384.9
ORD200328, Tablet, 3370.2
ORD200107, Printer, 3353.75
ORD200326, Laptop, 3352.4
ORD201065, Printer, 3334.0
ORD201031, Phone, 3322.55
ORD200463, Laptop, 3313.9



Query 3: Orders from Instagram or Referral
SELECT OrderID, CustomerID, ReferralSource, TotalPrice
FROM orders
WHERE ReferralSource IN ('Instagram', 'Referral')
ORDER BY TotalPrice DESC
LIMIT 10;

OrderID, CustomerID, ReferralSource, TotalPrice
ORD200107, C16775, Instagram, 3353.75
ORD201065, C47778, Referral, 3334.0
ORD200463, C25276, Instagram, 3313.9
ORD200367, C13108, Instagram, 3293.85
ORD200527, C27202, Referral, 3267.35
ORD200540, C87281, Referral, 3243.25
ORD200086, C88205, Referral, 3215.15
ORD200296, C48453, Referral, 3194.0
ORD200010, C43443, Instagram, 3129.85
ORD200450, C36408, Instagram, 3075.5



Query 4: Orders with no coupon used
SELECT COUNT(*) AS OrdersWithoutCoupon
FROM orders
WHERE CouponCode IS NULL;

OrdersWithoutCoupon
309



Query 5: Number of orders per product
SELECT Product, COUNT(*) AS TotalOrders
FROM orders
GROUP BY Product
ORDER BY TotalOrders DESC;

Product, TotalOrders
Printer, 181
Tablet, 179
Chair, 178
Laptop, 173
Desk, 170
Monitor, 163
Phone, 156



Query 6: Total revenue per product
SELECT Product, SUM(TotalPrice) AS TotalRevenue
FROM orders
GROUP BY Product
ORDER BY TotalRevenue DESC;

Product, TotalRevenue
Chair, 195620.11
Printer, 195612.61
Laptop, 192126.56
Tablet, 186568.95
Monitor, 175651.41
Desk, 167459.93
Phone, 151722.39



Query 7: Average order value per payment method
SELECT PaymentMethod, AVG(TotalPrice) AS AvgOrderValue
FROM orders
GROUP BY PaymentMethod
ORDER BY AvgOrderValue DESC;

PaymentMethod, AvgOrderValue
Credit Card, 1127.55
Gift Card, 1070.97
Cash, 1056.04
Online, 1017.22
Debit Card, 1001.56


Query 8: Referral sources with more than 200 orders
SELECT ReferralSource, COUNT(*) AS OrderCount
FROM orders
GROUP BY ReferralSource
HAVING COUNT(*) > 200
ORDER BY OrderCount DESC;

ReferralSource, OrderCount
Instagram, 259
Email, 250
Google, 241
Facebook, 228
Referral, 222


Query 9: Laptop orders by status
SELECT OrderStatus, COUNT(*) AS Total
FROM orders
WHERE Product = 'Laptop'
GROUP BY OrderStatus
ORDER BY Total DESC;

OrderStatus, Total
Delivered, 40
Returned, 39
Cancelled, 35
Pending, 30
Shipped, 29


Query 10: Top 10 highest value orders
SELECT OrderID, CustomerID, Product, Quantity, TotalPrice
FROM orders
ORDER BY TotalPrice DESC
LIMIT 10;

OrderID, CustomerID, Product, Quantity, TotalPrice
ORD200789, C57276, Tablet, 5, 3456.4
ORD201122, C38840, Monitor, 5, 3390.95
ORD200632, C67260, Laptop, 5, 3390.8
ORD200469, C13877, Chair, 5, 3384.9
ORD200328, C18404, Tablet, 5, 3370.2
ORD200107, C16775, Printer, 5, 3353.75
ORD200326, C65986, Laptop, 5, 3352.4
ORD201065, C47778, Printer, 5, 3334.0
ORD201031, C59183, Phone, 5, 3322.55
ORD200463, C25276, Laptop, 5, 3313.9



Query 11: Overall summary of orders
SELECT
    COUNT(*) AS TotalOrders,
    SUM(TotalPrice) AS TotalRevenue,
    AVG(TotalPrice) AS AvgOrderValue
FROM orders;

TotalOrders, TotalRevenue, AvgOrderValue
1200, 1264761.96, 1053.97



Query 12: Revenue by year
SELECT YEAR(Date) AS OrderYear, SUM(TotalPrice) AS TotalRevenue
FROM orders
GROUP BY YEAR(Date)
ORDER BY OrderYear;

OrderYear, TotalRevenue
2023, 552643.24
2024, 480235.87
2025, 231882.85



Query 13: Customers with more than 1 order
SELECT CustomerID, COUNT(*) AS OrderCount
FROM orders
GROUP BY CustomerID
HAVING COUNT(*) > 1
ORDER BY OrderCount DESC
LIMIT 10;

CustomerID, OrderCount
C98474, 2
C97593, 2
C94569, 2
C91155, 2
C70659, 2
C56969, 2
C46651, 2
C38840, 2
C35852, 2
C21191, 2



Query 14: Orders by status
SELECT OrderStatus, COUNT(*) AS Total
FROM orders
GROUP BY OrderStatus
ORDER BY Total DESC;

OrderStatus, Total
Cancelled, 250
Returned, 247
Pending, 237
Shipped, 235
Delivered, 231

 C59183, Phone, 5, 3322.55
ORD200463, C25276, Laptop, 5, 3313.9



Query 11: Overall summary of orders
SELECT
    COUNT(*) AS TotalOrders,
    SUM(TotalPrice) AS TotalRevenue,
    AVG(TotalPrice) AS AvgOrderValue
FROM orders;

TotalOrders, TotalRevenue, AvgOrderValue
1200, 1264761.96, 1053.97



Query 12: Revenue by year
SELECT YEAR(Date) AS OrderYear, SUM(TotalPrice) AS TotalRevenue
FROM orders
GROUP BY YEAR(Date)
ORDER BY OrderYear;

OrderYear, TotalRevenue
2023, 552643.24
2024, 480235.87
2025, 231882.85



Query 13: Customers with more
