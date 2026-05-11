
-- clean data
SELECT *
FROM Funnel_Analysis
WHERE `User ID` IS NOT NULL
  AND Event IS NOT NULL
  AND Channel IS NOT NULL
  AND Revenue IS NOT NULL
  AND `Event Time` IS NOT NULL;
--  Funnel data & conversion rate
SELECT 
    COUNT(DISTINCT CASE WHEN Event = 'Browse' THEN `User ID` END) AS browse_users,

    COUNT(DISTINCT CASE WHEN Event = 'Add to Cart' THEN `User ID` END) AS cart_users,

    COUNT(DISTINCT CASE WHEN Event = 'Checkout' THEN `User ID` END) AS checkout_users,

    COUNT(DISTINCT CASE WHEN Event = 'Purchase' THEN `User ID` END) AS purchase_users,

    -- Conversion Rates (safe division)
    ROUND(
        COUNT(DISTINCT CASE WHEN Event = 'Add to Cart' THEN `User ID` END) * 100.0 /
        NULLIF(COUNT(DISTINCT CASE WHEN Event = 'Browse' THEN `User ID` END), 0),2) AS browse_to_cart,

    ROUND(
        COUNT(DISTINCT CASE WHEN Event = 'Checkout' THEN `User ID` END) * 100.0 /
        NULLIF(COUNT(DISTINCT CASE WHEN Event = 'Add to Cart' THEN `User ID` END), 0),2) AS cart_to_checkout,

    ROUND(
        COUNT(DISTINCT CASE WHEN Event = 'Purchase' THEN `User ID` END) * 100.0 /
        NULLIF(COUNT(DISTINCT CASE WHEN Event = 'Checkout' THEN `User ID` END), 0),2) AS checkout_to_purchase

FROM Funnel_Analysis;
-- Channel Analysis
SELECT 
    Channel,
    COUNT(DISTINCT `User ID`) AS total_users,
    SUM(COALESCE(Revenue, 0)) AS total_revenue,
    
    -- Revenue per user
    ROUND(
        SUM(COALESCE(Revenue, 0)) /
        NULLIF(COUNT(DISTINCT `User ID`), 0),2) AS revenue_per_user

FROM Funnel_Analysis
GROUP BY Channel
ORDER BY total_revenue DESC;
-- drop-off analysis
WITH Funnel_Analysis AS (
    SELECT 
        COUNT(DISTINCT CASE WHEN Event = 'Browse' THEN `User ID` END) AS browse_users,
        COUNT(DISTINCT CASE WHEN Event = 'Add to Cart' THEN `User ID` END) AS cart_users,
        COUNT(DISTINCT CASE WHEN Event = 'Checkout' THEN `User ID` END) AS checkout_users,
        COUNT(DISTINCT CASE WHEN Event = 'Purchase' THEN `User ID` END) AS purchase_users
    FROM Funnel_Analysis
)

SELECT 
    browse_users,
    cart_users,
    checkout_users,
    purchase_users,

    -- Drop-off counts
    (browse_users - cart_users) AS drop_browse_to_cart,
    (cart_users - checkout_users) AS drop_cart_to_checkout,
    (checkout_users - purchase_users) AS drop_checkout_to_purchase,

    -- Drop-off percentages
    ROUND((browse_users - cart_users) * 100.0 / NULLIF(browse_users,0),2) AS drop_browse_to_cart,

    ROUND((cart_users - checkout_users) * 100.0 / NULLIF(cart_users,0),2) AS drop_cart_to_checkout,

    ROUND((checkout_users - purchase_users) * 100.0 / NULLIF(checkout_users,0),2) AS drop_checkout_to_purchase

FROM Funnel_Analysis;

-- Cohort data
SELECT 
    DATE_FORMAT(`Event Time`, '%Y-%m') AS month,
    COUNT(DISTINCT `User ID`) AS active_users,
    SUM(COALESCE(Revenue, 0)) AS monthly_revenue
FROM Funnel_Analysis
GROUP BY DATE_FORMAT(`Event Time`, '%Y-%m')
ORDER BY month;