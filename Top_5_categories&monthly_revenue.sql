SELECT date_trunc('month', o.order_purchase_timestamp) AS month,
    COALESCE(pc.product_category_name_english, p.product_category_name, 'unknown') AS category,
    count(oi.order_item_id) AS quantity,
    sum(oi.price) AS revenue
   FROM order_items oi
     JOIN orders o ON o.order_id = oi.order_id
     JOIN products p ON oi.product_id = p.product_id
     LEFT JOIN product_category_english pc ON p.product_category_name = pc.product_category_name
  WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2017-01-01 00:00:00'::timestamp without time zone 
  AND o.order_purchase_timestamp < '2019-01-01 00:00:00'::timestamp without time zone
  GROUP BY (date_trunc('month', o.order_purchase_timestamp)), (COALESCE(pc.product_category_name_english, p.product_category_name, 'unknown'));