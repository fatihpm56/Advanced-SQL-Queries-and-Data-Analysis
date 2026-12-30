-- Data preparation: tabel mentah tidak diubah (tanpa DELETE).
-- Dikeluarkan: Price kosong dan QuantitySold <= 0 (tidak bisa dipastikan sebagai penjualan).
-- Rating kosong tetap dipakai karena tidak memengaruhi revenue.
CREATE OR REPLACE VIEW sales_clean AS
SELECT *,
       "Price" * "QuantitySold" * (1 - "Discount" / 100.0) AS net_revenue
FROM dataset_ecomm
WHERE "Price" IS NOT NULL
  AND "QuantitySold" > 0;

-- Ringkasan baris yang dikeluarkan
SELECT COUNT(*) AS total_baris,
       COUNT(*) FILTER (WHERE "Price" IS NULL) AS price_kosong,
       COUNT(*) FILTER (WHERE "Price" IS NOT NULL AND "QuantitySold" < 0) AS qty_negatif,
       COUNT(*) FILTER (WHERE "Price" IS NOT NULL AND "QuantitySold" = 0) AS qty_nol
FROM dataset_ecomm;

-- STUDI KASUS 1: string cleaning dan product label
SELECT "ProductID", "ProductName",
       CONCAT(LEFT("ProductName", 3), '-', RIGHT("ProductID"::text, 2)) AS product_code,
       UPPER("CustomerLocation") AS upper_location,
       REPLACE("Category", '&', 'and') AS category_clean
FROM sales_clean;

-- STUDI KASUS 2: tren bulanan
SELECT DATE_TRUNC('month', "PurchaseDate"::timestamp)::date AS bulan,
       COUNT(*) AS total_transaksi,
       SUM(net_revenue) AS total_net_revenue
FROM sales_clean
GROUP BY 1
ORDER BY 1;

-- STUDI KASUS 3: 7 hari terakhir dalam data
SELECT "PurchaseDate"::date AS tanggal,
       COUNT(*) AS total_transaksi,
       SUM(net_revenue) AS total_net_revenue
FROM sales_clean
WHERE "PurchaseDate"::date >= (SELECT MAX("PurchaseDate"::date) - 6 FROM sales_clean)
GROUP BY 1
ORDER BY 1;

-- STUDI KASUS 4: di atas rata-rata (subquery)
SELECT *
FROM sales_clean
WHERE "Price" > (SELECT AVG("Price") FROM sales_clean);

-- STUDI KASUS 4: di atas rata-rata (CTE)
WITH rata AS (
    SELECT AVG(net_revenue) AS avg_net_revenue FROM sales_clean
)
SELECT s.*
FROM sales_clean s
CROSS JOIN rata r
WHERE s.net_revenue > r.avg_net_revenue;

-- STUDI KASUS 5: ranking global
SELECT "ProductName",
       SUM("QuantitySold") AS total_qty,
       ROW_NUMBER() OVER (ORDER BY SUM("QuantitySold") DESC, "ProductName") AS ranking
FROM sales_clean
GROUP BY "ProductName"
ORDER BY ranking
LIMIT 10;

-- STUDI KASUS 5: top 3 per kategori
WITH product AS (
    SELECT "Category", "ProductName", SUM("QuantitySold") AS total_qty
    FROM sales_clean
    GROUP BY 1, 2
), ranked AS (
    SELECT *, DENSE_RANK() OVER (PARTITION BY "Category" ORDER BY total_qty DESC) AS ranking
    FROM product
)
SELECT *
FROM ranked
WHERE ranking <= 3
ORDER BY "Category", ranking, "ProductName";
