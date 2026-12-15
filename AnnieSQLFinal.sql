/*************************************************/
/***** Final Project: Analyzing Data with SQL ****/
/*************************************************/

-- Using SQLFinal


-- How many customers bought each kind of candy?
SELECT
    p.product_name,
    p.brand,
    p.category,
    COUNT(*) AS totalPurchases
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY
    p.product_name,
    p.brand,
    p.category
ORDER BY totalPurchases DESC;

-- Dark Chocolate 60% is the most bought, followed by white, also 60%.


-- Which demographic buys the most chocolate?
-- So we know how to best do targeted advertising, of course.
SELECT
    c.gender,
    c.age,
    COUNT(*) AS totalPurchases
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY
    c.gender,
    c.age
ORDER BY totalPurchases DESC;

-- The result is men who are 40, or 63. so that's who the next targeted ad should be made for.

-- Monthly candy sales
SELECT
    cal.year,
    cal.month,
    SUM(s.quantity) AS totalCandySold,
    SUM(s.revenue) AS totalRevenue,
    COUNT(s.order_id) AS totalOrders
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN calendar cal ON s.order_date = cal.date
GROUP BY
    cal.year,
    cal.month
ORDER BY totalRevenue DESC;

-- I see mid-winter and mid-summer to be the high points. 
-- Perhaps winter due to holidays, and summer due to tourism?

-- Average weight of products by category, and total products
WITH productWeight AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        p.weight_g,
        p.cocoa_percent
    FROM products p
)
SELECT
    category,
    AVG(weight_g) AS avgWeight,
    COUNT(*) AS totalProducts
FROM productWeight
GROUP BY
    category
ORDER BY totalProducts DESC;

-- Praline has 53 products. does it also get the most profit?

-- Which category generates the most profit?
SELECT
    p.category,
    SUM(s.profit) AS totalProfit,
    COUNT(*) AS totalProducts
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY
    p.category
ORDER BY totalProfit DESC;

-- It does! I also see Milk makes the least profit, so it might be good to advertise it more.