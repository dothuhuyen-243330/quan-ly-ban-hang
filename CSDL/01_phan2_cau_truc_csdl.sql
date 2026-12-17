CREATE DATABASE JOKAuthenticOrderDB_Phan2;
GO

USE JOKAuthenticOrderDB_Phan2;
GO

CREATE TABLE TaiKhoan (
    MaTK INT PRIMARY KEY,
    TenDangNhap VARCHAR(50) NOT NULL UNIQUE,
    MatKhauHash VARCHAR(255) NOT NULL,
    VaiTro NVARCHAR(20) NOT NULL CHECK (VaiTro IN (N'QuanLy', N'NhanVien')),
    TrangThai BIT NOT NULL DEFAULT 1
);

CREATE TABLE NhanVien (
    MaNV INT PRIMARY KEY,
    MaTK INT NOT NULL UNIQUE,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15),
    ChucVu NVARCHAR(50) NOT NULL,
    FOREIGN KEY (MaTK) REFERENCES TaiKhoan(MaTK)
);

CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15) NOT NULL UNIQUE,
    KenhLienHe NVARCHAR(50),
    DiaChiNhanHang NVARCHAR(255)
);

CREATE TABLE HoSoKhachHang (
    MaKH INT PRIMARY KEY,
    KichThuocThuongDung NVARCHAR(30),
    SoThich NVARCHAR(255),
    GhiChuUuDai NVARCHAR(255),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH)
);

CREATE TABLE NhaCungCap (
    MaNCC INT PRIMARY KEY,
    TenNCC NVARCHAR(150) NOT NULL,
    ThongTinLienHe NVARCHAR(255)
);

CREATE TABLE SanPhamOrder (
    MaSP INT PRIMARY KEY,
    MaNCC INT NOT NULL,
    TenSP NVARCHAR(200) NOT NULL,
    ThuongHieu NVARCHAR(100),
    DuongDanThamKhao NVARCHAR(500),
    MauSac NVARCHAR(50),
    KichThuoc NVARCHAR(20),
    BangSizeThamKhao NVARCHAR(255),
    GiaNhapDuKien DECIMAL(18, 2) NOT NULL CHECK (GiaNhapDuKien >= 0),
    GiaBan DECIMAL(18, 2) NOT NULL CHECK (GiaBan >= 0),
    TinhTrang NVARCHAR(30) NOT NULL DEFAULT N'Hàng đặt trước'
        CHECK (TinhTrang IN (N'Còn hàng', N'Hết hàng', N'Hàng đặt trước')),
    FOREIGN KEY (MaNCC) REFERENCES NhaCungCap(MaNCC)
);

CREATE TABLE DonHangOrder (
    MaDon INT PRIMARY KEY,
    MaKH INT NOT NULL,
    MaNV INT NOT NULL,
    NgayTao DATETIME NOT NULL DEFAULT GETDATE(),
    NgayHangVeDuKien DATE,
    TongGiaTri DECIMAL(18, 2) NOT NULL DEFAULT 0 CHECK (TongGiaTri >= 0),
    TienDatCoc DECIMAL(18, 2) NOT NULL DEFAULT 0 CHECK (TienDatCoc >= 0),
    TienConPhaiThu DECIMAL(18, 2) NOT NULL DEFAULT 0 CHECK (TienConPhaiThu >= 0),
    TrangThai NVARCHAR(50) NOT NULL CHECK (TrangThai IN (
        N'Chờ xác nhận',
        N'Chờ đặt cọc',
        N'Đã đặt cọc',
        N'Đã đặt nhà cung cấp',
        N'Đang vận chuyển',
        N'Hàng đã về',
        N'Đang giao',
        N'Hoàn thành',
        N'Hủy',
        N'Hoàn tiền'
    )),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

CREATE TABLE ChiTietDonOrder (
    MaDon INT NOT NULL,
    MaSP INT NOT NULL,
    SoLuong INT NOT NULL CHECK (SoLuong > 0),
    MauSacDat NVARCHAR(50),
    KichThuocDat NVARCHAR(20),
    DonGiaBan DECIMAL(18, 2) NOT NULL CHECK (DonGiaBan >= 0),
    PRIMARY KEY (MaDon, MaSP),
    FOREIGN KEY (MaDon) REFERENCES DonHangOrder(MaDon),
    FOREIGN KEY (MaSP) REFERENCES SanPhamOrder(MaSP)
);

CREATE TABLE DonDatNhaCungCap (
    MaDatNCC INT PRIMARY KEY,
    MaDon INT NOT NULL,
    MaNCC INT NOT NULL,
    NgayDatNCC DATE NOT NULL,
    SoLuongDat INT NOT NULL CHECK (SoLuongDat > 0),
    SoLuongDaNhan INT NOT NULL DEFAULT 0 CHECK (SoLuongDaNhan >= 0),
    TrangThaiHang NVARCHAR(50) NOT NULL CHECK (TrangThaiHang IN (
        N'Chờ đặt nhà cung cấp',
        N'Đã đặt hàng',
        N'Nhà cung cấp xác nhận',
        N'Đang vận chuyển',
        N'Chờ hàng về shop',
        N'Hàng đã về',
        N'Sai mẫu hoặc lỗi'
    )),
    GhiChuLoi NVARCHAR(255),
    FOREIGN KEY (MaDon) REFERENCES DonHangOrder(MaDon),
    FOREIGN KEY (MaNCC) REFERENCES NhaCungCap(MaNCC)
);

CREATE TABLE ThanhToan (
    MaTT INT PRIMARY KEY,
    MaDon INT NOT NULL,
    LoaiThanhToan NVARCHAR(30) NOT NULL
        CHECK (LoaiThanhToan IN (N'DatCoc30', N'ThanhToanConLai', N'HoanTien')),
    SoTien DECIMAL(18, 2) NOT NULL CHECK (SoTien > 0),
    NgayThanhToan DATETIME NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (MaDon) REFERENCES DonHangOrder(MaDon)
);

CREATE TABLE ChiPhiDonOrder (
    MaChiPhi INT PRIMARY KEY,
    MaDon INT NOT NULL,
    ChiPhiMuaHang DECIMAL(18, 2) NOT NULL DEFAULT 0 CHECK (ChiPhiMuaHang >= 0),
    PhiVanChuyen DECIMAL(18, 2) NOT NULL DEFAULT 0 CHECK (PhiVanChuyen >= 0),
    NgayGhiNhan DATE NOT NULL,
    FOREIGN KEY (MaDon) REFERENCES DonHangOrder(MaDon)
);

CREATE TABLE LichSuThayDoi (
    MaLog INT PRIMARY KEY IDENTITY(1, 1),
    MaTK INT NOT NULL,
    BangTacDong NVARCHAR(50) NOT NULL,
    ThoiGian DATETIME NOT NULL DEFAULT GETDATE(),
    DuLieuTruoc NVARCHAR(MAX),
    DuLieuSau NVARCHAR(MAX),
    FOREIGN KEY (MaTK) REFERENCES TaiKhoan(MaTK)
);
GO
