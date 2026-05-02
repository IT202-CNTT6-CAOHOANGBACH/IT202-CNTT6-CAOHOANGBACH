CREATE DATABASE CINEMAGIC;
USE CINEMAGIC;

CREATE TABLE Phim (
    MaPhim INT PRIMARY KEY,
    TenPhim NVARCHAR(100),
    DoTuoi INT
);

CREATE TABLE PhongChieu (
    MaPhong INT PRIMARY KEY,
    TenPhong NVARCHAR(50),
    TrangThai NVARCHAR(50)
);

CREATE TABLE LichChieu (
    MaLich INT PRIMARY KEY,
    MaPhim INT,
    MaPhong INT,
    ThoiGian DATETIME,
    FOREIGN KEY (MaPhim) REFERENCES Phim(MaPhim),
    FOREIGN KEY (MaPhong) REFERENCES PhongChieu(MaPhong)
);

CREATE TABLE Ve (
    MaVe INT PRIMARY KEY,
    MaLich INT,
    SoGhe NVARCHAR(10),
    GiaVe INT,
    FOREIGN KEY (MaLich) REFERENCES LichChieu(MaLich)
);

INSERT INTO Phim (MaPhim, TenPhim, DoTuoi)
VALUES
(1, 'Avengers: Secret Wars', 13),
(2, 'Fast & Furious 11', 16),
(3, 'The Conjuring 4', 18),
(4, 'Kung Fu Panda 4', 0);

INSERT INTO PhongChieu (MaPhong, TenPhong, TrangThai)
VALUES
(1, 'Phong 1', 'Hoat dong'),
(2, 'Phong 2', 'Bao tri'),
(3, 'Phong 3', 'Hoat dong');

INSERT INTO LichChieu (MaLich, MaPhim, MaPhong, ThoiGian)
VALUES
(1, 1, 1, '2026-05-01 10:00:00'),
(2, 2, 1, '2026-05-01 13:00:00'),
(3, 3, 3, '2026-05-01 15:00:00'),
(4, 4, 3, '2026-05-01 18:00:00'),
(5, 1, 1, '2026-05-01 20:00:00');

INSERT INTO Ve (MaVe, MaLich, SoGhe, GiaVe)
VALUES
(1, 1, 'A1', 80000),
(2, 1, 'A2', 80000),
(3, 2, 'B1', 90000),
(4, 2, 'B2', 90000),
(5, 3, 'C1', 100000),
(6, 3, 'C2', 100000),
(7, 4, 'D1', 70000),
(8, 4, 'D2', 70000),
(9, 5, 'E1', 80000),
(10, 5, 'E2', 80000);

UPDATE PhongChieu
SET TrangThai = 'Bao tri'
WHERE MaPhong = 1;

UPDATE LichChieu
SET MaPhong = 2
WHERE MaPhong = 1;

DELETE FROM Ve
WHERE SoDienThoai = '0987654321';

DELETE FROM Ve
WHERE MaLich IN (
    SELECT MaLich FROM LichChieu WHERE MaPhim = 3
);

DELETE FROM LichChieu
WHERE MaPhim = 3;

DELETE FROM Phim
WHERE MaPhim = 3;