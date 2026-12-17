USE TokoRetailDB;
GO

-- Latihan 1: CREATE TABLE Sederhana (Tabel Produk)
CREATE TABLE Produk (
    ProdukID INT,
    SKU VARCHAR(15),
    NamaProduk VARCHAR(100),
    Harga DECIMAL(10, 2),
    Stok INT
);
GO

EXEC sp_help 'Produk';
GO

-- Latihan 2: CREATE TABLE dengan CONSTRAINT (Tabel Pelanggan)
CREATE TABLE Pelanggan (
    PelangganID INT IDENTITY(1,1) PRIMARY KEY,
    NamaDepan VARCHAR(50) NOT NULL,
    NamaBelakang VARCHAR(50) NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    TanggalDaftar DATE DEFAULT GETDATE()
);
GO

EXEC sp_help 'Pelanggan';
GO

-- Latihan 3: CREATE TABLE dengan FOREIGN KEY (Tabel PesananHeader)
CREATE TABLE PesananHeader (
    PesananID INT IDENTITY(1,1) PRIMARY KEY,
    TanggalPesanan DATETIME2 NOT NULL,
    PelangganID INT NOT NULL,
    StatusPesanan VARCHAR(10) NOT NULL,

    CONSTRAINT FK_Pesanan_Pelanggan
        FOREIGN KEY (PelangganID)
        REFERENCES Pelanggan (PelangganID),

    CONSTRAINT CHK_StatusPesanan
        CHECK (StatusPesanan IN ('Baru', 'Proses', 'Selesai'))
);
GO

EXEC sp_help 'PesananHeader';
GO

-- Latihan 4: ALTER TABLE (Modifikasi Struktur)
ALTER TABLE Produk
ALTER COLUMN ProdukID INT NOT NULL;
GO

ALTER TABLE Produk
ADD CONSTRAINT PK_Produk PRIMARY KEY (ProdukID);
GO

ALTER TABLE Pelanggan
ADD NoTelepon VARCHAR(20) NULL;
GO

ALTER TABLE Produk
ALTER COLUMN Harga DECIMAL(10, 2) NOT NULL;
GO

EXEC sp_help 'Produk';
GO
EXEC sp_help 'Pelanggan';
GO

-- Latihan 5: DROP TABLE dan Manajemen Dependensi
CREATE TABLE PesananDetail (
    PesananDetailID INT IDENTITY(1,1) PRIMARY KEY,
    PesananID INT NOT NULL,
    ProdukID INT NOT NULL,
    Jumlah INT NOT NULL,

    CONSTRAINT FK_Detail_Header
        FOREIGN KEY (PesananID) REFERENCES PesananHeader (PesananID),

    CONSTRAINT FK_Detail_Produk
        FOREIGN KEY (ProdukID) REFERENCES Produk (ProdukID)
);
GO

-- 2. Coba hapus tabel Pelanggan (GAGAL)
PRINT 'Mencoba menghapus Pelanggan... (Harusnya Gagal)';
DROP TABLE Pelanggan;
GO

-- 3. Coba hapus tabel PesananHeader (GAGAL)
PRINT 'Mencoba menghapus PesananHeader... (Harusnya Gagal)';
DROP TABLE PesananHeader;
GO

-- 4. Hapus tabel secara berurutan (dari anak ke induk)
PRINT 'Menghapus PesananDetail (tabel anak) terlebih dahulu...';
DROP TABLE PesananDetail;
GO

PRINT 'Menghapus PesananHeader (tabel induk dari detail)...';
DROP TABLE PesananHeader;
GO

PRINT 'Menghapus Pelanggan (tabel induk dari header)...';
DROP TABLE Pelanggan;
GO

PRINT 'Semua tabel pesanan dan pelanggan berhasil dihapus.';
GO

-- ==========================================
-- TANTANGAN LAINNYA (Bagian V.B Modul)
-- ==========================================
USE TokoRetailDB;
GO

-- 1. Buat ulang tabel dari Latihan 1-3 (bersihkan dulu jika masih ada)
DROP TABLE IF EXISTS PesananDetail;
GO
DROP TABLE IF EXISTS PesananHeader;
GO
DROP TABLE IF EXISTS Pelanggan;
GO
DROP TABLE IF EXISTS Produk;
GO

CREATE TABLE Produk (
    ProdukID INT NOT NULL PRIMARY KEY,
    SKU VARCHAR(15),
    NamaProduk VARCHAR(100),
    Harga DECIMAL(10, 2) NOT NULL,
    Stok INT
);
GO

CREATE TABLE Pelanggan (
    PelangganID INT IDENTITY(1,1) PRIMARY KEY,
    NamaDepan VARCHAR(50) NOT NULL,
    NamaBelakang VARCHAR(50) NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    TanggalDaftar DATE DEFAULT GETDATE()
);
GO

CREATE TABLE PesananHeader (
    PesananID INT IDENTITY(1,1) PRIMARY KEY,
    TanggalPesanan DATETIME2 NOT NULL,
    PelangganID INT NOT NULL,
    StatusPesanan VARCHAR(10) NOT NULL,

    CONSTRAINT FK_Pesanan_Pelanggan
        FOREIGN KEY (PelangganID)
        REFERENCES Pelanggan (PelangganID),

    CONSTRAINT CHK_StatusPesanan
        CHECK (StatusPesanan IN ('Baru', 'Proses', 'Selesai'))
);
GO

-- 2. Buat tabel KategoriProduk
DROP TABLE IF EXISTS KategoriProduk;
GO

CREATE TABLE KategoriProduk (
    KategoriID INT PRIMARY KEY,
    NamaKategori VARCHAR(50) NOT NULL
);
GO

-- 3. Tambahkan kolom KategoriID ke tabel Produk
ALTER TABLE Produk
ADD KategoriID INT NULL;
GO

-- 4. Tambahkan FOREIGN KEY dari Produk (KategoriID) ke KategoriProduk (KategoriID)
ALTER TABLE Produk
ADD CONSTRAINT FK_Produk_Kategori
    FOREIGN KEY (KategoriID)
    REFERENCES KategoriProduk (KategoriID);
GO