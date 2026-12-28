--Tugas Bootcamp Sesi 5

--Tugas 3
--Evaluasi Kategori Produk
--Kategori dengan produk terbanyak
--Urutkan dari jumlah produk terbanyak
SELECT
  p.category,
  COUNT (p.id) AS Jumlah_Item
FROM
  `bigquery-public-data.thelook_ecommerce.products` AS p
GROUP BY 1
ORDER BY 2 DESC;



--Tugas 5
--Analisa Penjualan Per Kategori
--Menggabungkan tabel order_items dan tabel products
--Mengetahui kategori produk dengan nilai penjualan terbesar
SELECT
  p.category,
  SUM (oi.sale_price) AS Nilai_Transaksi_Per_Item
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p
  ON oi.product_id = p.id
GROUP BY 1
ORDER BY 2 DESC;
