# Koda Academy Batch 10

## Database

### ERD Database Perpustakaan (Mermaid)

```mermaid
erDiagram

kategori ||--o{ buku : "bagian dari"
rak_buku ||--o{ buku : "berlokasi di"

peminjam ||--o{ peminjaman : "meminjam"
petugas ||--o{ peminjaman : "mencatat"
buku ||--o{ peminjaman : "dipinjam"

buku {
  int id_buku PK
  string buku
  int id_kategori FK
  int id_rak_buku FK
}

kategori {
  int id_kategori PK
  string kategori
}

rak_buku {
  int id_rak_buku PK
  string rak_buku
}

petugas {
  int id_petugas PK
  string petugas
}

peminjam {
  int id_peminjam PK
  string peminjam
}

peminjaman {
  int id_peminjaman PK
  int id_peminjam FK
  int id_petugas FK
  int id_buku FK
  string tanggal_peminjaman
}

```

### ERD Database Perpustakaan (DB Diagram)

```dbdiagram
Table buku {
  id_buku int [pk]
  buku string
  id_kategori int
  id_rak_buku int
}

Table kategori {
  id_kategori int [pk]
  kategori string
}

Table rak_buku {
  id_rak_buku int [pk]
  rak_buku string
}

Table petugas {
  id_petugas int [pk]
  petugas string
}

Table peminjam {
  id_peminjam int [pk]
  peminjam string
}

Table peminjaman {
  id_peminjaman int [pk]
  id_peminjam int
  id_petugas int
  id_buku int
}

Ref: "buku"."id_kategori" > "kategori"."id_kategori"
Ref: "rak_buku"."id_rak_buku" < "buku"."id_rak_buku"
Ref: "peminjam"."id_peminjam" < "peminjaman"."id_peminjam"
Ref: "petugas"."id_petugas" < "peminjaman"."id_petugas"
Ref: "buku"."id_buku" < "peminjaman"."id_buku"
```