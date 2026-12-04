-- Q2: Do high-revenue sellers get better reviews?
-- Dataset: Brazilian E-Commerce (Olist)

-- run before query if timeout occurs
-- SET SESSION net_read_timeout = 600;
-- SET SESSION net_write_timeout = 600;

WITH order_sellers_review AS (
    SELECT DISTINCT 
		orders.order_id, 
        order_reviews.review_score AS review_score, 
        order_items.seller_id AS seller_id,
        order_reviews.review_id
	FROM order_reviews
    JOIN order_items ON order_reviews.order_id = order_items.order_id
    JOIN orders ON order_items.order_id = orders.order_id
    WHERE orders.order_status = 'delivered'
),
revenue_per_seller AS (
    SELECT
        order_items.seller_id AS seller_id,
        ROUND(SUM(order_items.price) + SUM(order_items.freight_value), 2) AS revenue
    FROM order_items
    JOIN orders ON orders.order_id = order_items.order_id
    WHERE orders.order_status = 'delivered'
    GROUP BY order_items.seller_id
),
revenue_tiles AS (
    SELECT
        seller_id,
        revenue,
        NTILE(4) OVER (ORDER BY revenue) AS revenue_tiles
    FROM revenue_per_seller
),
average_review_score AS (
    SELECT
        seller_id,
        ROUND(AVG(review_score), 2) AS avg_score
    FROM order_sellers_review
    GROUP BY seller_id
)
SELECT
    average_review_score.seller_id,
    avg_score,
    revenue,
    CASE
        WHEN revenue_tiles = 4 THEN 'high_revenue'
        WHEN revenue_tiles = 3 THEN 'medium_revenue'
        WHEN revenue_tiles = 2 THEN 'medium_revenue'
        ELSE 'low_revenue'
    END AS revenue_tiers
FROM revenue_tiles
JOIN average_review_score ON revenue_tiles.seller_id = average_review_score.seller_id
ORDER BY revenue_tiles DESC, avg_score DESC;

-- Q2 check: one-item vs multi-item order review scores


WITH item_counts_table AS (
	SELECT 
		ord.order_id, 
		COUNT(ori.order_item_id) item_count
	FROM orders ord
	JOIN order_items ori ON ord.order_id = ori.order_id
	WHERE order_status = 'delivered'
	GROUP BY ord.order_id
),
review_scores AS (
	SELECT 
		ic.order_id, 
		ic.item_count, 
        ROUND(AVG(review_score), 2) review_scores
	FROM item_counts_table ic
	JOIN order_reviews orr ON ic.order_id = orr.order_id
    GROUP BY ic.order_id
),
One_item_vs_multi_item AS (
SELECT
	CASE WHEN item_count > 1 THEN 'multi_items' ELSE 'one_item' END AS item_label,
    item_count,
    review_scores
FROM review_scores
)
SELECT item_label, COUNT(item_count) AS order_count, ROUND(AVG(review_scores), 2) AS avg_review_score
FROM One_item_vs_multi_item
GROUP BY item_label
;
