create database ss3;
use ss3;
create table Categories(
cat_id int primary key auto_increment,
Cat_Name varchar(100) not null unique,
Cat_Description text,
Cat_status bool default 'false'
);
CREATE TABLE products (
pro_id CHAR(5) PRIMARY KEY,
pro_name VARCHAR(150) NOT NULL UNIQUE,
pro_price DECIMAL(10,2) NOT NULL CHECK (pro_price > 0),
pro_title VARCHAR(255) NOT NULL,
-- pro_status ENUM('Còn hang', 'Het hang', 'Đặt truoc') DEFAULT 'Còn hang',
pro_status VARCHAR(20) CHECK(pro_status in ('Con hang', 'Het hang', 'Dat truoc') ),
cat_id INT NOT NULL,
CONSTRAINT fk_category FOREIGN KEY (cat_id) REFERENCES categories(cat_id)

);
-- 1. thêm  vào trong bảng categories 1 dữ liệu 
insert into Categories(cat_name, cat_description, cat_status)
values ('Giày dép', 'Danh mục giày dép', 0);

-- 2. Thêm vào trong bảng Categories 2 dữ liệu 
insert into Categories(cat_name, cat_description, cat_status)
value ('Đồ công nghệ','Danh mục đồ công nghệ', 1),
	('Phụ kiện điện thoại','Danh mục phụ kiến điện thoại', 1);
-- 3. Thêm vao trong bang products 1 dữ liệu
INSERT INTO products(pro_id, pro_name, pro_status, cat_id, pro_price, pro_title)
VALUES ('P0001', 'Điện thoại Iphone X', 'Còn hang', 4, 12000000, 'Iphone X' )

-- 4. Cap nhat du lieu cho bang categories

-- Lưu ý: Khi dung UPDATE thì can phai xac đinh ban ghi can cap nhật.
-- Cần phải dùng mệnh đề WHERE để kiểm tra điều kiện cập nhật
-- Trong truong hợp khong dung WHERE thì se cap nhat cho toan bo ban ghi trong bang == > Tinh huong nguy hiem

SET SQL_SAFE_UPDATES = 0; -- Co chế bao ve cap nhat/xoa an toan

UPDATE categories
SET cat_name = "Danh muc quần áo nam",
		cat_status = 1
WHERE cat_id = 1;
-- 5. Xóa dữ liệu trong bảng
/*
Lưu y : Vì cau lenh DELETE se xoa tat ca ban ghi thoa man dieu kien cua menh de WHERE
nên hay su dung đieu kien hop ly de tranh viec xoa hang loạt ban ghi
*/
DELETE FROM categories
WHERE cat_id = 5;




SELECT * FROM categories;

-- 7. Lấy dữ liệu theo từng cột
SELECT cat_id, cat_name, cat_description, cat_status
FROM categories

-- 8. Lay cac du lieu khong bi trung lap
-- Lấy ra các sản phẩm có id bằng 2
SELECT distinct cat_id, 
FROM products

create table products(
	pro_id char(3),
    pro_name varchar(100) not null unique,
	pro_size enum("L","M","XL") not null,
    pro_price decimal(10,2) check(pro_price>0),
	primary key(pro_id)
);
insert into products(pro_id,pro_name,pro_size,pro_price)
values("P01", "Áo sơ mi trắng", "L"," 250000"),
("P02", "Quần Jean xanh", "M"," 450000"),
("P03", "Áo thun Basic", "XL"," 150000");
update products
set pro_price=400000
where pro_id="P02";

