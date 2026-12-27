--Tugas Bootcamp 5
--Tugas 1
SELECT
  p.name,
  p.category,
  p.department,
  p.brand,
  p.retail_price,
FROM
  `bigquery-public-data.thelook_ecommerce.products` AS p
ORDER BY 4 ASC
LIMIT 20;

--Tugas 2
SELECT
  p.name,
  p.category,
  p.brand,
  p.retail_price,
FROM
  `bigquery-public-data.thelook_ecommerce.products` AS p
WHERE p.retail_price > 100
ORDER BY 4 DESC;

--Tugas 3
SELECT
  p.category,
  COUNT (p.id) AS Jumlah_Item
FROM
  `bigquery-public-data.thelook_ecommerce.products` AS p
GROUP BY 1
ORDER BY 2 DESC;

--Tugas 4
SELECT
  oi.order_id,
  oi.user_id,
  oi.status,
  oi.created_at,
  u.first_name,
  u.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders` AS oi           --Tabel 1
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` AS u       --Tabel 2
  ON oi.user_id = u.id;

--Tugas 5
SELECT
  p.category,
  SUM (oi.sale_price) AS Nilai_Transaksi_Per_Item
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p
  ON oi.product_id = p.id
GROUP BY 1
ORDER BY 2 DESC;
