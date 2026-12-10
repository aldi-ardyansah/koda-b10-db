# Koda Academy Batch 10

## Database

### ERD Database e-Wallet (Mermaid)

```mermaid
erDiagram
  pengguna ||--o{ wallet : owns
  wallet ||--o{ transaksi : performs
  kategori_transaksi ||--o{ transaksi : categorizes
  metode_pembayaran ||--o{ transaksi : uses

pengguna {
  int id_pengguna PK
  string nama
  string email
  string password
  string nomor_telepon
}

wallet {
  int id_wallet PK
  int id_pengguna FK
  decimal saldo
  string status
}

transaksi {
  int id_transaksi PK
  int id_wallet FK
  int id_kategori FK
  int id_metode_pembayaran FK
  decimal nominal
  datetime tanggal_transaksi
  string keterangan
  string status
}

kategori_transaksi {
  int id_kategori PK
  string kategori
}

metode_pembayaran {
  int id_metode_pembayaran PK
  string metode_pembayaran
}
```

### ERD Database e-Wallet (DB Diagram)

```dbdiagram
Table pengguna {
  id_pengguna int [pk]
  nama string
  email string
  password string
  nomor_telepon string
}

Table wallet {
  id_wallet int [pk]
  id_pengguna int
  nomor_wallet string
  saldo decimal
  status string
}

Table transaksi {
  id_transaksi int [pk]
  id_wallet int
  id_kategori int
  id_metode_pembayaran int
  nominal decimal
  tanggal_transaksi datetime
  keterangan string
  status string
}

Table kategori_transaksi {
  id_kategori int [pk]
  kategori string
}

Table metode_pembayaran {
  id_metode_pembayaran int [pk]
  metode_pembayaran string
}

Ref: pengguna.id_pengguna < wallet.id_pengguna
Ref: wallet.id_wallet < transaksi.id_wallet
Ref: kategori_transaksi.id_kategori < transaksi.id_kategori
Ref: metode_pembayaran.id_metode_pembayaran < transaksi.id_metode_pembayaran
```