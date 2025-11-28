DROP DATABASE CarRentalDB;
CREATE DATABASE CarRentalDB;
USE CarRentalDB;

-- Bảng Customers
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(255)
);

-- Bảng Cars
CREATE TABLE Cars (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    model VARCHAR(100),
    brand VARCHAR(50),
    daily_rate DECIMAL(10,2),
    status VARCHAR(20)
);

-- Bảng Rentals
CREATE TABLE Rentals (
    rental_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    car_id INT,
    rental_date DATE,
    return_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (car_id) REFERENCES Cars(car_id)
);
-- Dữ liệu bảng Customes
INSERT INTO Customers (customer_name, email, phone, address) VALUES
('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'Quang Ninh'),
('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Nghe An'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'TP HCM');
-- Dữ liệu bảng Cars
INSERT INTO Cars (model, brand, daily_rate, status) VALUES
('Toyota Vios', 'Toyota', 800000, 'Rented'),
('Honda City', 'Honda', 850000, 'Rented'),
('Mazda 3', 'Mazda', 900000, 'Rented'),
('Hyundai Accent', 'Hyundai', 750000, 'Rented'),
('Kia Cerato', 'Kia', 800000, 'Rented'),
('VinFast Lux A', 'VinFast', 1200000, 'Rented'),
('Toyota Camry', 'Toyota', 1500000, 'Rented'),
('Mercedes C300', 'Mercedes', 2500000, 'Rented'),
('Ford Ranger', 'Ford', 1000000, 'Rented'),
('Kia Morning', 'Kia', 500000, 'Maintenance');
-- Dữ liệu bảng Rentals
INSERT INTO Rentals (customer_id, car_id, rental_date, return_date) VALUES
(1, 1, '2024-01-10', '2024-01-12'),
(2, 2, '2024-01-11', '2024-01-13'),
(3, 3, '2024-01-12', '2024-01-15'),
(4, 4, '2024-01-13', '2024-01-16'),
(5, 5, '2024-01-14', '2024-01-18'),
(6, 6, '2024-01-15', '2024-01-20'),
(7, 7, '2024-01-16', '2024-01-22'),
(8, 8, '2024-01-17', '2024-01-25'),
(9, 9, '2024-01-18', '2024-01-28'),
(10, 10, '2023-12-01', '2023-12-05');
SET SQL_SAFE_UPDATES = 0;
-- Cập nhật giá thuê theo ngày (daily_rate) của xe "Toyota Camry" thành 1600000.
UPDATE Cars
SET daily_rate = 1600000
WHERE model = 'Toyota Camry';
-- Cập nhật ngày trả xe (return_date) của hợp đồng có rental_id = 1 thành '2024-01-15'.
UPDATE Rentals
SET return_date = '2024-01-15'
WHERE rental_id = 1;
-- Xóa các hợp đồng thuê trong bảng Rentals có ngày bắt đầu thuê (rental_date) trước ngày '2024-01-01'.
DELETE FROM Rentals
WHERE rental_date < '2024-01-01';
-- Xóa xe có tên mẫu (model) là "Kia Morning" khỏi bảng Cars.
DELETE FROM Cars
WHERE model = 'Kia Morning';
-- Lấy ra danh sách các xe thuộc hãng (brand) là "Toyota".
SELECT * 
FROM Cars WHERE brand = 'Toyota';
-- Lấy ra danh sách các khách hàng có địa chỉ (address) chứa chữ "Noi".
SELECT * 
FROM Customers WHERE address LIKE '%Noi%';
-- Lấy ra danh sách các xe có giá thuê (daily_rate) lớn hơn 1,000,000.
SELECT 
* FROM Cars WHERE daily_rate > 1000000;

--  Lấy ra danh sách các xe sắp xếp theo giá thuê giảm dần.
SELECT *
 FROM Cars ORDER BY daily_rate DESC;

-- Lấy ra 5 hợp đồng thuê xe mới nhất.
SELECT 
* FROM Rentals ORDER BY rental_date DESC LIMIT 5;

-- Lấy ra danh sách gồm: Tên khách hàng (customer_name), Tên mẫu xe (model), Giá thuê (daily_rate) và Ngày bắt đầu thuê (rental_date).
SELECT c.customer_name, ca.model, ca.daily_rate, r.rental_date
FROM Rentals r
JOIN Customers c ON r.customer_id = c.customer_id
JOIN Cars ca ON r.car_id = ca.car_id;

-- Lấy ra tên mẫu xe và hãng xe mà khách hàng "Nguyen Van An" đã thuê.
SELECT ca.model, ca.brand
FROM Rentals r
JOIN Cars ca ON r.car_id = ca.car_id
JOIN Customers c ON r.customer_id = c.customer_id
WHERE c.customer_name = 'Nguyen Van An';

-- Hiển thị tên khách hàng và tên xe của những hợp đồng có ngày trả xe sau ngày '2024-01-20'.
SELECT c.customer_name, ca.model
FROM Rentals r
JOIN Customers c ON r.customer_id = c.customer_id
JOIN Cars ca ON r.car_id = ca.car_id
WHERE r.return_date > '2024-01-20';

-- Hiển thị danh sách các xe thuộc hãng "Kia" và tên khách hàng đang thuê chúng
SELECT ca.model, c.customer_name
FROM Rentals r
JOIN Cars ca ON r.car_id = ca.car_id
JOIN Customers c ON r.customer_id = c.customer_id
WHERE ca.brand = 'Kia';

-- Thống kê số lượng xe của mỗi hãng (brand). (Ví dụ: Toyota: 2, Honda: 1...).
SELECT brand, COUNT(*) AS so_luong_xe
FROM Cars
GROUP BY brand;

-- Tính giá thuê trung bình (daily_rate) của tất cả các xe trong hệ thống.
SELECT AVG(daily_rate) AS gia_thue_trung_binh FROM Cars;

-- Tìm những hãng xe (brand) có từ 2 xe trở lên trong danh sách.
SELECT brand, COUNT(*) AS so_luong
FROM Cars
GROUP BY brand
HAVING COUNT(*) >= 2;

-- Tìm thông tin xe (model, daily_rate) có giá thuê cao nhất.
SELECT model, daily_rate
FROM Cars
WHERE daily_rate = (SELECT MAX(daily_rate) FROM Cars);

-- Lấy ra danh sách các khách hàng không thuê bất cứ xe nào.
SELECT customer_name
FROM Customers
WHERE customer_id NOT IN (SELECT customer_id FROM Rentals);



