USE JOKAuthenticOrderDB_Phan2;
GO

INSERT INTO TaiKhoan (MaTK, TenDangNhap, MatKhauHash, VaiTro, TrangThai) VALUES
(1, 'quanly01', 'hash_quanly_01', N'QuanLy', 1),
(2, 'nhanvien01', 'hash_nhanvien_01', N'NhanVien', 1),
(3, 'nhanvien02', 'hash_nhanvien_02', N'NhanVien', 1);

INSERT INTO NhanVien (MaNV, MaTK, HoTen, SoDienThoai, ChucVu) VALUES
(1, 1, N'Trần Minh Quân', '0901000001', N'Quản lý cửa hàng'),
(2, 2, N'Lê Thu Hà', '0901000002', N'Nhân viên bán hàng'),
(3, 3, N'Phạm Quốc Bảo', '0901000003', N'Nhân viên bán hàng');

INSERT INTO KhachHang (MaKH, HoTen, SoDienThoai, KenhLienHe, DiaChiNhanHang) VALUES
(1, N'Nguyễn Lan Anh', '0912345601', N'Facebook', N'Cầu Giấy, Hà Nội'),
(2, N'Đặng Hoàng Nam', '0912345602', N'Zalo', N'Đống Đa, Hà Nội'),
(3, N'Vũ Ngọc Mai', '0912345603', N'Instagram', N'Hai Bà Trưng, Hà Nội'),
(4, N'Bùi Tuấn Kiệt', '0912345604', N'Facebook', N'Thanh Xuân, Hà Nội');

INSERT INTO HoSoKhachHang (MaKH, KichThuocThuongDung, SoThich, GhiChuUuDai) VALUES
(1, N'S', N'Áo khoác dáng ngắn, tông trung tính', N'Khách quen giảm 5%'),
(2, N'L', N'Hoodie oversize, streetwear', N'Ưu tiên báo sớm mẫu mới'),
(3, N'M', N'Túi xách và phụ kiện', N'Miễn phí giao nội thành'),
(4, N'M', N'Áo sơ mi tối giản', NULL);

INSERT INTO NhaCungCap (MaNCC, TenNCC, ThongTinLienHe) VALUES
(1, N'Seoul Fashion Wholesale', N'KakaoTalk: seoulfw_kr'),
(2, N'Tokyo Streetwear Supply', N'Email: order@tokyostreet.example');

INSERT INTO SanPhamOrder (MaSP, MaNCC, TenSP, ThuongHieu, DuongDanThamKhao, MauSac, KichThuoc, BangSizeThamKhao, GiaNhapDuKien, GiaBan, TinhTrang) VALUES
(1, 1, N'Áo khoác dạ ngắn cổ trụ', N'Mardi', N'https://example.com/sp-01', N'Đen', N'S', N'S: 155-163cm, 45-52kg', 1400000, 2000000, N'Hàng đặt trước'),
(2, 2, N'Hoodie nỉ bông oversize', N'Beams', N'https://example.com/sp-02', N'Xám', N'L', N'L: 172-180cm, 68-78kg', 1100000, 1600000, N'Hàng đặt trước'),
(3, 1, N'Túi đeo vai da tổng hợp', N'Stand Oil', N'https://example.com/sp-03', N'Nâu', N'Freesize', N'Freesize', 950000, 1500000, N'Hàng đặt trước'),
(4, 2, N'Áo sơ mi oxford dáng rộng', N'Uniqlo U', N'https://example.com/sp-04', N'Trắng', N'M', N'M: 165-174cm, 58-68kg', 650000, 1000000, N'Hàng đặt trước');

INSERT INTO DonHangOrder (MaDon, MaKH, MaNV, NgayTao, NgayHangVeDuKien, TongGiaTri, TienDatCoc, TienConPhaiThu, TrangThai) VALUES
(101, 1, 2, '2026-12-05 09:30:00', '2026-12-15', 2000000, 600000, 1400000, N'Đang vận chuyển'),
(102, 2, 3, '2026-12-12 14:15:00', '2026-12-23', 1600000, 480000, 1120000, N'Đã đặt nhà cung cấp'),
(103, 3, 2, '2026-11-28 16:00:00', '2026-12-08', 1500000, 450000, 0, N'Hoàn thành'),
(104, 4, 3, '2026-12-16 10:20:00', '2026-12-27', 1000000, 0, 1000000, N'Chờ đặt cọc');

INSERT INTO ChiTietDonOrder (MaDon, MaSP, SoLuong, MauSacDat, KichThuocDat, DonGiaBan) VALUES
(101, 1, 1, N'Đen', N'S', 2000000),
(102, 2, 1, N'Xám', N'L', 1600000),
(103, 3, 1, N'Nâu', N'Freesize', 1500000),
(104, 4, 1, N'Trắng', N'M', 1000000);

INSERT INTO DonDatNhaCungCap (MaDatNCC, MaDon, MaNCC, NgayDatNCC, SoLuongDat, SoLuongDaNhan, TrangThaiHang, GhiChuLoi) VALUES
(1, 101, 1, '2026-12-05', 1, 0, N'Đang vận chuyển', NULL),
(2, 102, 2, '2026-12-12', 1, 0, N'Nhà cung cấp xác nhận', NULL),
(3, 103, 1, '2026-11-28', 1, 1, N'Hàng đã về', NULL);

INSERT INTO ThanhToan (MaTT, MaDon, LoaiThanhToan, SoTien, NgayThanhToan) VALUES
(1, 101, N'DatCoc30', 600000, '2026-12-05 10:00:00'),
(2, 102, N'DatCoc30', 480000, '2026-12-12 15:00:00'),
(3, 103, N'DatCoc30', 450000, '2026-11-28 16:30:00'),
(4, 103, N'ThanhToanConLai', 1050000, '2026-12-08 11:00:00');

INSERT INTO ChiPhiDonOrder (MaChiPhi, MaDon, ChiPhiMuaHang, PhiVanChuyen, NgayGhiNhan) VALUES
(1, 101, 1400000, 120000, '2026-12-05'),
(2, 102, 1100000, 110000, '2026-12-12'),
(3, 103, 950000, 90000, '2026-11-28'),
(4, 104, 650000, 80000, '2026-12-16');

INSERT INTO LichSuThayDoi (MaTK, BangTacDong, DuLieuTruoc, DuLieuSau) VALUES
(1, N'DonHangOrder', N'MaDon=101; TrangThai=Đã đặt cọc', N'MaDon=101; TrangThai=Đang vận chuyển'),
(1, N'DonHangOrder', N'MaDon=103; TrangThai=Đang giao', N'MaDon=103; TrangThai=Hoàn thành');
GO
