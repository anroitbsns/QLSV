CREATE DATABASE QuanLySinhVienDB;
GO

-- Sử dụng cơ sở dữ liệu vừa tạo
USE QuanLySinhVienDB;
GO

-- 1. Tạo bảng SinhVien
CREATE TABLE SinhVien (
    MaSV VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE,
    GioiTinh NVARCHAR(10),
    Email VARCHAR(100)
);
GO

-- 2. Tạo bảng MonHoc
CREATE TABLE MonHoc (
    MaMH VARCHAR(10) PRIMARY KEY,
    TenMH NVARCHAR(100) NOT NULL,
    SoTinChi INT CHECK (SoTinChi > 0)
);
GO

-- 3. Tạo bảng Diem (Có thiết lập khóa ngoại và ràng buộc toàn vẹn)
CREATE TABLE Diem (
    MaSV VARCHAR(10),
    MaMH VARCHAR(10),
    DiemQuaTrinh FLOAT CHECK (DiemQuaTrinh >= 0 AND DiemQuaTrinh <= 10),
    DiemThi FLOAT CHECK (DiemThi >= 0 AND DiemThi <= 10),
    
    -- Thiết lập Khóa chính gồm cặp (MaSV, MaMH) để một sinh viên không bị trùng điểm cùng một môn
    PRIMARY KEY (MaSV, MaMH),
    
    -- Thiết lập Ràng buộc Khóa ngoại liên kết với bảng SinhVien
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
        
    -- Thiết lập Ràng buộc Khóa ngoại liên kết với bảng MonHoc
    FOREIGN KEY (MaMH) REFERENCES MonHoc(MaMH) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);
GO

USE QuanLySinhVienDB;
GO

-- 1. Thêm dữ liệu mẫu vào bảng SinhVien
INSERT INTO SinhVien (MaSV, HoTen, NgaySinh, GioiTinh, Email) VALUES
('SV001', N'Nguyễn Văn An', '2005-03-12', N'Nam', 'an.nv@gmail.com'),
('SV002', N'Trần Thị Bình', '2005-07-25', N'Nữ', 'binh.tt@gmail.com'),
('SV003', N'Lê Hoàng Cường', '2005-01-15', N'Nam', 'cuong.lh@gmail.com'),
('SV004', N'Phạm Thị Dung', '2005-11-02', N'Nữ', 'dung.pt@gmail.com'),
('SV005', N'Hoàng Văn Em', '2005-05-20', N'Nam', 'em.hv@gmail.com');
GO

-- 2. Thêm dữ liệu mẫu vào bảng MonHoc
INSERT INTO MonHoc (MaMH, TenMH, SoTinChi) VALUES
('JAVA01', N'Lập trình Java căn bản', 3),
('CSDL01', N'Cơ sở dữ liệu SQL Server', 3),
('HTMLCSS', N'Lập trình Web Frontend', 2),
('OOP01', N'Lập trình hướng đối tượng C++', 3);
GO

-- 3. Thêm dữ liệu mẫu vào bảng Diem (Liên kết SinhVien và MonHoc)
INSERT INTO Diem (MaSV, MaMH, DiemQuaTrinh, DiemThi) VALUES
('SV001', 'JAVA01', 8.5, 9.0),
('SV001', 'CSDL01', 7.0, 8.0),
('SV002', 'JAVA01', 9.0, 9.5),
('SV002', 'HTMLCSS', 8.0, 8.5),
('SV003', 'CSDL01', 6.5, 7.0),
('SV003', 'OOP01', 5.5, 6.0),
('SV004', 'HTMLCSS', 9.5, 9.0),
('SV005', 'JAVA01', 4.0, 5.0);
GO

SELECT 
    sv.MaSV, 
    sv.HoTen, 
    mh.TenMH, 
    d.DiemQuaTrinh, 
    d.DiemThi, 
    (d.DiemQuaTrinh * 0.3 + d.DiemThi * 0.7) AS DiemTongKet
FROM Diem d
JOIN SinhVien sv ON d.MaSV = sv.MaSV
JOIN MonHoc mh ON d.MaMH = mh.MaMH;

USE master;
GO
-- Tạo login mới với mật khẩu '123456'
CREATE LOGIN admin WITH PASSWORD = '123456';
GO
-- Gán quyền cho database QuanLySinhVienDB
USE QuanLySinhVienDB;
GO
CREATE USER admin FOR LOGIN admin;
ALTER ROLE db_owner ADD MEMBER admin;
GO