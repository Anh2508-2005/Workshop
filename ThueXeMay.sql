create database ThueXeMay;
use ThueXeMay;

create table TaiKhoan (
    ID int identity(1,1) primary key,
    Username varchar(50) unique not null,
    Password varchar(50) not null,
    Role int default 0
);

create table LoaiXe (
    ID int identity(1,1) primary key,
    TenLoai nvarchar(50) not null
);

create table KhachHang(
    ID int identity(1,1) primary key,
    TaiKhoanID int unique,
    HoTen nvarchar(100) not null,
    SoDienThoai varchar(15) not null,
    CCCD varchar(20) not null unique,
    DiaChi nvarchar(255),
    foreign key (TaiKhoanID) references TaiKhoan(ID)
);

create table XeMay (
    ID int identity(1,1) primary key,
    TenXe nvarchar(100) not null,
    LoaiID int not null,
    BienSo varchar(20) not null unique,
    GiaThueNgay int not null,
    TrangThai nvarchar(50) default N'Sẵn sàng',
    HinhAnh varchar(255),
    MoTa nvarchar(max),
    foreign key (LoaiID) references LoaiXe(ID)
);


create table DonThue (
    ID int identity(1,1) primary key,
    KhachID int not null,
    XeID int not null,
    NgayNhan date not null,
    NgayTra date not null,
    TongTien int,
    TrangThaiDon nvarchar(50) default N'Chờ duyệt',
    foreign key (KhachID) references KhachHang(ID),
    foreign key (XeID) references XeMay(ID)
);