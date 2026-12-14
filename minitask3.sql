CREATE TABLE kategori (
  id_kategori UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  kategori VARCHAR(100) NOT NULL
);

CREATE TABLE rak_buku (
  id_rak_buku UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  rak_buku VARCHAR(100) NOT NULL
);

CREATE TABLE petugas (
  id_petugas UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  petugas VARCHAR(100) NOT NULL
);

CREATE TABLE peminjam (
  id_peminjam UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  peminjam VARCHAR(100) NOT NULL
);

CREATE TABLE buku (
  id_buku UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  buku VARCHAR(255) NOT NULL,
  id_kategori UUID NOT NULL,
  id_rak_buku UUID NOT NULL,

  CONSTRAINT fk_buku_kategori
      FOREIGN KEY (id_kategori)
      REFERENCES kategori(id_kategori),

  CONSTRAINT fk_buku_rak
      FOREIGN KEY (id_rak_buku)
      REFERENCES rak_buku(id_rak_buku)
);

CREATE TABLE peminjaman (
  id_peminjaman UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  id_peminjam UUID NOT NULL,
  id_petugas UUID NOT NULL,
  id_buku UUID NOT NULL,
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

INSERT INTO kategori (id_kategori, kategori) VALUES
('11111111-1111-4111-8111-111111111111', 'Pemrograman'),
('22222222-2222-4222-8222-222222222222', 'Database'),
('33333333-3333-4333-8333-333333333333', 'Web Development'),
('44444444-4444-4444-8444-444444444444', 'Jaringan Komputer'),
('55555555-5555-4555-8555-555555555555', 'Sistem Operasi'),
('66666666-6666-4666-8666-666666666666', 'Kecerdasan Buatan'),
('77777777-7777-4777-8777-777777777777', 'Keamanan Siber'),
('88888888-8888-4888-8888-888888888888', 'Desain Grafis'),
('99999999-9999-4999-8999-999999999999', 'Matematika'),
('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'Novel');

INSERT INTO rak_buku (id_rak_buku, rak_buku) VALUES
('11111111-aaaa-4111-8111-111111111111', 'Rak 01'),
('22222222-aaaa-4222-8222-222222222222', 'Rak 02'),
('33333333-aaaa-4333-8333-333333333333', 'Rak 03'),
('44444444-aaaa-4444-8444-444444444444', 'Rak 04'),
('55555555-aaaa-4555-8555-555555555555', 'Rak 05'),
('66666666-aaaa-4666-8666-666666666666', 'Rak 06'),
('77777777-aaaa-4777-8777-777777777777', 'Rak 07'),
('88888888-aaaa-4888-8888-888888888888', 'Rak 08'),
('99999999-aaaa-4999-8999-999999999999', 'Rak 09'),
('aaaaaaaa-bbbb-4aaa-8aaa-aaaaaaaaaaaa', 'Rak 10');

INSERT INTO petugas (id_petugas, petugas) VALUES
('11111111-bbbb-4111-8111-111111111111', 'Andi Saputra'),
('22222222-bbbb-4222-8222-222222222222', 'Budi Santoso'),
('33333333-bbbb-4333-8333-333333333333', 'Citra Lestari'),
('44444444-bbbb-4444-8444-444444444444', 'Dewi Anggraini'),
('55555555-bbbb-4555-8555-555555555555', 'Eko Prasetyo'),
('66666666-bbbb-4666-8666-666666666666', 'Fajar Ramadhan'),
('77777777-bbbb-4777-8777-777777777777', 'Gita Permata'),
('88888888-bbbb-4888-8888-888888888888', 'Hendra Wijaya'),
('99999999-bbbb-4999-8999-999999999999', 'Indah Sari'),
('aaaaaaaa-cccc-4aaa-8aaa-aaaaaaaaaaaa', 'Joko Susilo');

INSERT INTO peminjam (id_peminjam, peminjam) VALUES
('11111111-cccc-4111-8111-111111111111', 'Aldi Dwi Ardyansah'),
('22222222-cccc-4222-8222-222222222222', 'Rani Rahma'),
('33333333-cccc-4333-8333-333333333333', 'Rima Aviyani'),
('44444444-cccc-4444-8444-444444444444', 'Erin Karlina'),
('55555555-cccc-4555-8555-555555555555', 'Karmawan'),
('66666666-cccc-4666-8666-666666666666', 'Yulih'),
('77777777-cccc-4777-8777-777777777777', 'Wati Nurwati'),
('88888888-cccc-4888-8888-888888888888', 'Tatang'),
('99999999-cccc-4999-8999-999999999999', 'Totok Sugianto'),
('aaaaaaaa-dddd-4aaa-8aaa-aaaaaaaaaaaa', 'Marfuah');

INSERT INTO buku (id_buku, buku, id_kategori, id_rak_buku) VALUES
('11111111-dddd-4111-8111-111111111111', 'Belajar Go Programming', '11111111-1111-4111-8111-111111111111', '11111111-aaaa-4111-8111-111111111111'),
('22222222-dddd-4222-8222-222222222222', 'Mastering PostgreSQL', '22222222-2222-4222-8222-222222222222', '22222222-aaaa-4222-8222-222222222222'),
('33333333-dddd-4333-8333-333333333333', 'Modern Web Development', '33333333-3333-4333-8333-333333333333', '33333333-aaaa-4333-8333-333333333333'),
('44444444-dddd-4444-8444-444444444444', 'Dasar-Dasar Jaringan Komputer', '44444444-4444-4444-8444-444444444444', '44444444-aaaa-4444-8444-444444444444'),
('55555555-dddd-4555-8555-555555555555', 'Linux untuk Pemula', '55555555-5555-4555-8555-555555555555', '55555555-aaaa-4555-8555-555555555555'),
('66666666-dddd-4666-8666-666666666666', 'Artificial Intelligence', '66666666-6666-4666-8666-666666666666', '66666666-aaaa-4666-8666-666666666666'),
('77777777-dddd-4777-8777-777777777777', 'Cyber Security Fundamentals', '77777777-7777-4777-8777-777777777777', '77777777-aaaa-4777-8777-777777777777'),
('88888888-dddd-4888-8888-888888888888', 'Belajar Desain Grafis', '88888888-8888-4888-8888-888888888888', '88888888-aaaa-4888-8888-888888888888'),
('99999999-dddd-4999-8999-999999999999', 'Matematika Diskrit', '99999999-9999-4999-8999-999999999999', '99999999-aaaa-4999-8999-999999999999'),
('aaaaaaaa-eeee-4aaa-8aaa-aaaaaaaaaaaa', 'Laskar Pelangi', 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'aaaaaaaa-bbbb-4aaa-8aaa-aaaaaaaaaaaa');

INSERT INTO peminjaman (
  id_peminjam,
  id_petugas,
  id_buku,
  tanggal_peminjaman
) VALUES
('11111111-cccc-4111-8111-111111111111', '11111111-bbbb-4111-8111-111111111111', '11111111-dddd-4111-8111-111111111111', '2026-12-01'),
('22222222-cccc-4222-8222-222222222222', '22222222-bbbb-4222-8222-222222222222', '22222222-dddd-4222-8222-222222222222', '2026-12-02'),
('33333333-cccc-4333-8333-333333333333', '33333333-bbbb-4333-8333-333333333333', '33333333-dddd-4333-8333-333333333333', '2026-12-03'),
('44444444-cccc-4444-8444-444444444444', '44444444-bbbb-4444-8444-444444444444', '44444444-dddd-4444-8444-444444444444', '2026-12-04'),
('55555555-cccc-4555-8555-555555555555', '55555555-bbbb-4555-8555-555555555555', '55555555-dddd-4555-8555-555555555555', '2026-12-05'),
('66666666-cccc-4666-8666-666666666666', '66666666-bbbb-4666-8666-666666666666', '66666666-dddd-4666-8666-666666666666', '2026-12-06'),
('77777777-cccc-4777-8777-777777777777', '77777777-bbbb-4777-8777-777777777777', '77777777-dddd-4777-8777-777777777777', '2026-12-07'),
('88888888-cccc-4888-8888-888888888888', '88888888-bbbb-4888-8888-888888888888', '88888888-dddd-4888-8888-888888888888', '2026-12-08'),
('99999999-cccc-4999-8999-999999999999', '99999999-bbbb-4999-8999-999999999999', '99999999-dddd-4999-8999-999999999999', '2026-12-09'),
('aaaaaaaa-dddd-4aaa-8aaa-aaaaaaaaaaaa', 'aaaaaaaa-cccc-4aaa-8aaa-aaaaaaaaaaaa', 'aaaaaaaa-eeee-4aaa-8aaa-aaaaaaaaaaaa', '2026-12-10');