-- 01 Executive KPIs
SELECT count(*) bookings, sum(booking_value) FILTER(WHERE status='Fulfilled') gbv, sum(platform_revenue) revenue,sum(gross_profit) profit, round(100.0*count(*) FILTER(WHERE status='Cancelled')/count(*),2) cancellation_pct FROM booking_analysis;
-- 02 Monthly revenue
SELECT month,sum(platform_revenue) revenue FROM booking_analysis GROUP BY month ORDER BY month;
-- 03 Monthly growth
WITH m AS (SELECT month,sum(platform_revenue) revenue FROM booking_analysis GROUP BY month), p AS (SELECT *,lag(revenue) OVER(ORDER BY month) previous FROM m) SELECT *,round(100*(revenue-previous)/nullif(previous,0),2) growth_pct FROM p;
-- 04 Product performance
SELECT product_type,count(*) bookings,sum(platform_revenue) revenue,sum(gross_profit) profit FROM booking_analysis GROUP BY product_type ORDER BY profit DESC;
-- 05 Destination profitability
SELECT destination,sum(gross_profit) profit FROM booking_analysis GROUP BY destination ORDER BY profit DESC;
-- 06 Destination cancellation
SELECT destination,count(*) bookings,round(100.0*count(*) FILTER(WHERE status='Cancelled')/count(*),2) cancellation_pct FROM booking_analysis GROUP BY destination HAVING count(*)>=100 ORDER BY cancellation_pct DESC;
-- 07 Supplier reliability
SELECT supplier_name,count(*) bookings,round(100.0*count(*) FILTER(WHERE status='Fulfilled')/count(*),2) fulfilment_pct FROM booking_analysis GROUP BY supplier_name HAVING count(*)>=50 ORDER BY fulfilment_pct;
-- 08 Top agents
SELECT agency_name,sum(platform_revenue) revenue FROM booking_analysis GROUP BY agency_name ORDER BY revenue DESC LIMIT 10;
-- 09 Agent ranking
SELECT agency_name,sum(platform_revenue) revenue,dense_rank() OVER(ORDER BY sum(platform_revenue) DESC) revenue_rank FROM booking_analysis GROUP BY agency_name;
-- 10 Agent segmentation
WITH a AS (SELECT agent_id,sum(platform_revenue) revenue FROM booking_analysis GROUP BY agent_id) SELECT CASE WHEN revenue>=100000 THEN 'High' WHEN revenue>=30000 THEN 'Medium' ELSE 'Low' END segment,count(*) agents FROM a GROUP BY 1;
-- 11 Active agents per month
SELECT month,count(DISTINCT agent_id) active_agents FROM booking_analysis GROUP BY month ORDER BY month;
-- 12 Repeat agent rate
WITH a AS (SELECT agent_id,count(*) n FROM booking_analysis WHERE status='Fulfilled' GROUP BY agent_id) SELECT 100.0*count(*) FILTER(WHERE n>1)/nullif(count(*),0) repeat_pct FROM a;
-- 13 Inactive agents at dataset end
SELECT a.agent_id,a.agency_name,max(b.booking_date) last_booking FROM dim_agents a LEFT JOIN fact_bookings b USING(agent_id) GROUP BY a.agent_id,a.agency_name HAVING max(b.booking_date) < DATE '2025-11-01' OR max(b.booking_date) IS NULL;
-- 14 Refund exposure
SELECT destination,sum(refund_amount) refunds,avg(refund_days) avg_refund_days FROM booking_analysis WHERE status='Cancelled' GROUP BY destination ORDER BY refunds DESC;
-- 15 Cancellation reasons
SELECT cancellation_reason,count(*) cancellations FROM booking_analysis WHERE status='Cancelled' GROUP BY 1 ORDER BY 2 DESC;
-- 16 Average fulfilled booking value
SELECT product_type,round(avg(booking_value),2) average_value FROM booking_analysis WHERE status='Fulfilled' GROUP BY 1;
-- 17 Gross margin
SELECT product_type,round(100*sum(gross_profit)/nullif(sum(platform_revenue),0),2) margin_pct FROM booking_analysis GROUP BY 1;
-- 18 Geographic agent revenue
SELECT agent_city,sum(platform_revenue) revenue FROM booking_analysis GROUP BY 1 ORDER BY 2 DESC;
-- 19 Above average supplier revenue
WITH s AS (SELECT supplier_id,sum(platform_revenue) revenue FROM booking_analysis GROUP BY 1) SELECT * FROM s WHERE revenue>(SELECT avg(revenue) FROM s) ORDER BY revenue DESC;
-- 20 Year-over-year revenue
SELECT EXTRACT(YEAR FROM booking_date) AS "year",sum(platform_revenue) revenue,sum(gross_profit) profit FROM booking_analysis GROUP BY 1 ORDER BY 1;

