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
  string nomor_wallet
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