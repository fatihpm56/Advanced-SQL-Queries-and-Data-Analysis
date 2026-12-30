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

151 baris dengan `Price` atau `Rating` kosong dihapus, tersisa 849 transaksi.

## Hasil utama

- Total net revenue: 7.408.930
- 417 transaksi memiliki price di atas rata-rata.
- 327 transaksi memiliki net revenue di atas rata-rata.
- Lima produk dengan quantity terbanyak: Air Purifier (1.196), Tablet (1.090), Badminton Set (1.045), Basketball (1.045), Microwave (1.023).

## Catatan data

Setelah data preparation masih ada 68 transaksi dengan `QuantitySold` negatif dan 12 bernilai nol. Baris tersebut tetap diikutkan dalam perhitungan.

## Cara menjalankan

1. Buat database di PostgreSQL.
2. Impor `data/dataset_ecomm.csv` dengan DBeaver sebagai tabel `dataset_ecomm`. Pertahankan nama kolom asli.
3. Jalankan `advanced_sql_queries.sql`. Perhatikan bahwa file ini berisi perintah `DELETE` untuk data preparation.
