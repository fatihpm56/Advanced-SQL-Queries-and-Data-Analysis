# Advanced SQL Queries and Data Analysis

Analisis data transaksi e-commerce menggunakan **PostgreSQL** dan **DBeaver**.

**Penulis:** Fatih Putra Maulana

## Isi project

| File | Keterangan |
|---|---|
| [advanced_sql_queries.sql](advanced_sql_queries.sql) | Data preparation dan query lima studi kasus |
| [data/dataset_ecomm.csv](data/dataset_ecomm.csv) | Dataset 1.000 transaksi |
| [insight.docx](insight.docx) | Insight tiap studi kasus |

## Studi kasus

| No | Topik | Teknik |
|---|---|---|
| 1 | String cleaning dan product label | `CONCAT`, `LEFT`, `RIGHT`, `UPPER`, `REPLACE` |
| 2 | Tren bulanan | `DATE_TRUNC`, `EXTRACT`, agregasi |
| 3 | Transaksi 7 hari terakhir | `INTERVAL`, `CURRENT_TIMESTAMP`, subquery |
| 4 | Transaksi di atas rata-rata | Subquery, CTE |
| 5 | Ranking produk, global dan per kategori | `ROW_NUMBER`, `DENSE_RANK`, `PARTITION BY` |

## Data preparation

Tabel mentah tidak diubah. Analisis memakai view `sales_clean`.

| Kondisi | Baris |
|---|---:|
| Data mentah | 1.000 |
| `Price` kosong (dikeluarkan) | 20 |
| `QuantitySold` negatif (dikeluarkan) | 76 |
| `QuantitySold` nol (dikeluarkan) | 13 |
| **Dianalisis** | **891** |

Baris dengan `Rating` kosong tetap dipakai karena rating tidak memengaruhi revenue.

## Hasil utama

- Total net revenue: 8.549.541
- 433 transaksi memiliki price di atas rata-rata.
- 340 transaksi memiliki net revenue di atas rata-rata.
- Lima produk dengan quantity terbanyak: Air Purifier (1.319), Basketball (1.311), Yoga Mat (1.201), Football (1.177), Coffee Maker (1.158).

## Catatan dan keterbatasan

- `QuantitySold` negatif bisa jadi retur, tetapi dataset tidak menjelaskannya. Angka di atas adalah penjualan kotor, bukan penjualan setelah retur.
- Sebagian besar nama produk muncul di lima kategori (misalnya Coffee Maker di Electronics dan Home & Garden), sehingga ranking per kategori perlu dibaca hati-hati.

## Cara menjalankan

1. Buat database di PostgreSQL.
2. Impor `data/dataset_ecomm.csv` dengan DBeaver sebagai tabel `dataset_ecomm`. Pertahankan nama kolom asli.
3. Jalankan `advanced_sql_queries.sql`. File ini membuat view `sales_clean` tanpa menghapus data mentah.
