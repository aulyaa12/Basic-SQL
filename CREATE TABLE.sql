CREATE TABLE profil_siswa (
    no_siswa INT PRIMARY KEY,
    nama_lengkap VARCHAR(50),
    tanggal_lahir DATE,
    jenis_kelamin CHAR(1),
    email VARCHAR(100) UNIQUE,
    no_telp VARCHAR(15),
    alamat TEXT,
    indeks_prestasi_kumulatif DECIMAL(3, 2),
    waktu_pendaftaran TIMESTAMP,
    is_active BOOLEAN
);

INSERT INTO profil_siswa (
    no_siswa,
    nama_lengkap,
    tanggal_lahir,
    jenis_kelamin,
    email,
    no_telp,
    alamat,
    indeks_prestasi_kumulatif,
    waktu_pendaftaran,
    is_active
) VALUES (
    1, 'Aulya Rakhmawati', '2005-11-10', 'P', 'aulya@gmail.com', '081247309765', 'Desa Kuraa', 3.99, '2023-09-09 00:00:00', TRUE);

SELECT * FROM profil_siswa;
SELECT COUNT(*) FROM profil_siswa;

-- DROP TABLE jika sudah tidak diperlukan
drop table profil_siswa ;


