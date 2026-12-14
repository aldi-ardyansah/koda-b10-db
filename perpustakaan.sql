CREATE TABLE kategori (
  id_kategori SERIAL PRIMARY KEY,
  kategori VARCHAR(100) NOT NULL
);

CREATE TABLE rak_buku (
  id_rak_buku SERIAL PRIMARY KEY,
  rak_buku VARCHAR(100) NOT NULL
);

CREATE TABLE petugas (
  id_petugas SERIAL PRIMARY KEY,
  petugas VARCHAR(100) NOT NULL
);

CREATE TABLE peminjam (
  id_peminjam SERIAL PRIMARY KEY,
  peminjam VARCHAR(100) NOT NULL
);

CREATE TABLE buku (
  id_buku SERIAL PRIMARY KEY,
  buku VARCHAR(255) NOT NULL,
  id_kategori INT NOT NULL,
  id_rak_buku INT NOT NULL,

  CONSTRAINT fk_buku_kategori
      FOREIGN KEY (id_kategori)
      REFERENCES kategori(id_kategori),

  CONSTRAINT fk_buku_rak
      FOREIGN KEY (id_rak_buku)
      REFERENCES rak_buku(id_rak_buku)
);

CREATE TABLE peminjaman (
  id_peminjaman SERIAL PRIMARY KEY,
  id_peminjam INT NOT NULL,
  id_petugas INT NOT NULL,
  id_buku INT NOT NULL,
  tanggal_peminjaman DATE NOT NULL,

  CONSTRAINT fk_peminjaman_peminjam
      FOREIGN KEY (id_peminjam)
      REFERENCES peminjam(id_peminjam),

  CONSTRAINT fk_peminjaman_petugas
      FOREIGN KEY (id_petugas)
      REFERENCES petugas(id_petugas),

  CONSTRAINT fk_peminjaman_buku
      FOREIGN KEY (id_buku)
      REFERENCES buku(id_buku)
);

INSERT INTO kategori (kategori) VALUES
('Pemrograman'),
('Database'),
('Web Development'),
('Jaringan Komputer'),
('Sistem Operasi'),
('Kecerdasan Buatan'),
('Keamanan Siber'),
('Desain Grafis'),
('Matematika'),
('Novel');

INSERT INTO rak_buku (rak_buku) VALUES
('Rak 01'),
('Rak 02'),
('Rak 03'),
('Rak 04'),
('Rak 05'),
('Rak 06'),
('Rak 07'),
('Rak 08'),
('Rak 09'),
('Rak 10');

INSERT INTO petugas (petugas) VALUES
('Andi Saputra'),
('Budi Santoso'),
('Citra Lestari'),
('Dewi Anggraini'),
('Eko Prasetyo'),
('Fajar Ramadhan'),
('Gita Permata'),
('Hendra Wijaya'),
('Indah Sari'),
('Joko Susilo');

INSERT INTO peminjam (peminjam) VALUES
('Aldi Dwi Ardyansah'),
('Rani Rahma'),
('Rima Aviyani'),
('Erin Karlina'),
('Karmawan'),
('Yulih'),
('Wati Nurwati'),
('Tatang'),
('Totok Sugianto'),
('Marfuah');

INSERT INTO buku (buku, id_kategori, id_rak_buku) VALUES
('Belajar Go Programming', 1, 1),
('Mastering PostgreSQL', 2, 2),
('Modern Web Development', 3, 3),
('Dasar-Dasar Jaringan Komputer', 4, 4),
('Linux untuk Pemula', 5, 5),
('Artificial Intelligence', 6, 6),
('Cyber Security Fundamentals', 7, 7),
('Belajar Desain Grafis', 8, 8),
('Matematika Diskrit', 9, 9),
('Laskar Pelangi', 10, 10);

INSERT INTO peminjaman (
  id_peminjam,
  id_petugas,
  id_buku,
  tanggal_peminjaman
) VALUES
(1, 1, 1, '2026-12-01'),
(2, 2, 2, '2026-12-02'),
(3, 3, 3, '2026-12-03'),
(4, 4, 4, '2026-12-04'),
(5, 5, 5, '2026-12-05'),
(6, 6, 6, '2026-12-06'),
(7, 7, 7, '2026-12-07'),
(8, 8, 8, '2026-12-08'),
(9, 9, 9, '2026-12-09'),
(10, 10, 10, '2026-12-10');