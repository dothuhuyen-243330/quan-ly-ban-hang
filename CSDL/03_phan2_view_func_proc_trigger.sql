USE JOKAuthenticOrderDB_Phan2;
GO

CREATE OR ALTER VIEW vw_TongHopTaiChinhPhan2 AS
SELECT
    d.MaDon,
    k.HoTen AS TenKhachHang,
    d.TrangThai,
    d.TongGiaTri AS DoanhThu,
    d.TienDatCoc,
    d.TienConPhaiThu,
    COALESCE(c.ChiPhiMuaHang, 0) AS ChiPhiMuaHang,
    COALESCE(c.PhiVanChuyen, 0) AS PhiVanChuyen,
    d.TongGiaTri - COALESCE(c.ChiPhiMuaHang, 0) - COALESCE(c.PhiVanChuyen, 0) AS LoiNhuanDuKien
FROM DonHangOrder d
INNER JOIN KhachHang k ON d.MaKH = k.MaKH
LEFT JOIN ChiPhiDonOrder c ON d.MaDon = c.MaDon;
GO

CREATE OR ALTER FUNCTION fn_TinhTienDatCoc30 (@TongGiaTri DECIMAL(18, 2))
RETURNS DECIMAL(18, 2)
AS
BEGIN
    RETURN ROUND(@TongGiaTri * 0.30, 2);
END;
GO

CREATE OR ALTER PROCEDURE sp_TraCuuTapTrungDonOrder
    @TuKhoa NVARCHAR(100) = NULL,
    @TrangThai NVARCHAR(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        d.MaDon,
        k.HoTen AS TenKhachHang,
        k.SoDienThoai,
        d.NgayTao,
        d.NgayHangVeDuKien,
        d.TongGiaTri,
        d.TienDatCoc,
        d.TienConPhaiThu,
        d.TrangThai
    FROM DonHangOrder d
    INNER JOIN KhachHang k ON d.MaKH = k.MaKH
    WHERE (@TuKhoa IS NULL
           OR CAST(d.MaDon AS NVARCHAR(20)) = @TuKhoa
           OR k.HoTen LIKE N'%' + @TuKhoa + N'%'
           OR k.SoDienThoai LIKE '%' + @TuKhoa + '%')
      AND (@TrangThai IS NULL OR d.TrangThai = @TrangThai)
    ORDER BY d.NgayTao DESC;
END;
GO

CREATE OR ALTER PROCEDURE sp_DuyetSuaTrangThaiDon
    @MaTK INT,
    @MaDon INT,
    @TrangThaiMoi NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM TaiKhoan WHERE MaTK = @MaTK AND VaiTro = N'QuanLy' AND TrangThai = 1)
    BEGIN
        THROW 50001, N'Chỉ tài khoản Quản lý mới được phép phê duyệt chỉnh sửa đơn đã lưu.', 1;
    END

    DECLARE @TrangThaiCu NVARCHAR(50);
    SELECT @TrangThaiCu = TrangThai FROM DonHangOrder WHERE MaDon = @MaDon;

    UPDATE DonHangOrder
    SET TrangThai = @TrangThaiMoi
    WHERE MaDon = @MaDon;

    INSERT INTO LichSuThayDoi (MaTK, BangTacDong, DuLieuTruoc, DuLieuSau)
    VALUES (
        @MaTK,
        N'DonHangOrder',
        CONCAT(N'MaDon=', @MaDon, N'; TrangThai=', @TrangThaiCu),
        CONCAT(N'MaDon=', @MaDon, N'; TrangThai=', @TrangThaiMoi)
    );
END;
GO

CREATE OR ALTER TRIGGER trg_TinhDatCoc30KhiTaoDon
ON DonHangOrder
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE d
    SET
        TienDatCoc = dbo.fn_TinhTienDatCoc30(i.TongGiaTri),
        TienConPhaiThu = i.TongGiaTri - dbo.fn_TinhTienDatCoc30(i.TongGiaTri)
    FROM DonHangOrder d
    INNER JOIN inserted i ON d.MaDon = i.MaDon;
END;
GO
