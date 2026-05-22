-- tao database 
CREATE DATABASE logistics_db;
USE logistics_db;
-- tao bang 
-- bang shippers 
CREATE TABLE shippers ( 
driver_id INT PRIMARY KEY AUTO_INCREMENT,
full_name VARCHAR(100) NOT NULL,
phone_number VARCHAR(15) UNIQUE,
license_number VARCHAR(50),
rating VARCHAR(5),
CHECK (rating <= 5.0)
);
-- bang vehicle_details 
CREATE TABLE vehicle_details ( 
vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
driver_id INT,
license_plate VARCHAR(50) UNIQUE,
vehicle_type VARCHAR(50),
max_payload VARCHAR(255),
CHECK (max_payload > 0),
FOREIGN KEY (driver_id) REFERENCES shippers(driver_id)
);
-- bang shipments 
CREATE TABLE shipments ( 
shipment_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(100),
actual_weight INT,
CHECK (actual_weight > 0),
shipment_value DECIMAL(10,0),
shipment_status TEXT,
CHECK (shipment_status IN ('In Transit','Delivered','Returned'))
);
-- bang delicery_orders 
CREATE TABLE delivery_orders ( 
order_id INT PRIMARY KEY AUTO_INCREMENT,
shipment_id INT,
driver_id INT,
vehicle_id INT,
assigned_time DATETIME,
shipping_fee DECIMAL(12,0),
order_status TEXT ,
CHECK (order_status IN ('Pending','Processing','Finished','Cancelled')),
FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id),
FOREIGN KEY (driver_id) REFERENCES shippers(driver_id),
FOREIGN KEY (vehicle_id) REFERENCES vehicle_details(vehicle_id)
);
-- bang delivery_log 
CREATE TABLE delivery_log (
log_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
current_location DATETIME,
log_time DATETIME,
note TEXT,
FOREIGN KEY (order_id) REFERENCES delicery_orders(order_id)
);
-- thao tác dữ liệu DML 
-- bảng shippes 
INSERT INTO shippers VALUES
('1','Nguyen Van An','0901234567','C','4.8'),
('2','Tran Thi Binh','0912345678','A2','5.0'),
('3','Le Hoang Nam','0983456789','FC','4.2'),
('4','Pham Minh Duc','0354567890','B2','4.9'),
('5','Hoang Quoc Viet','0775678901','C','4.9');
-- bảng vehicle_details
INSERT INTO vehicle_details VALUES
('101','1','29C-123.45','Truck','3500'),
('102','2','59A-888.88','Motorbike','500'),
('103','3','15R-999.99','Container','32000'),
('104','4','39F-111.22','Truck','1500'),
('105','5','43C-444.55','Truck','5000');
-- bảng shipments
INSERT INTO shipments VALUES 
('5001','Smart TV Samsung 55 inch','25.5','15000000','In Transit'),
('5002','Laptop Dell XPS','2.0','35000000','Delivered'),
('5003','máy nén khí công nghiệp','450.5','120000000','In Transit'),
('5004','Thùng trái cây nhập khẩu','115.5','2500000','Returned'),
('5005','Máy giặt LG Inverter','70.0','9500000','In Transit');
-- bảng delivery_orders
INSERT INTO delivery_orders VALUES
('9001','5001','1','101','2024-05-20 08:00:00','2000000','Processsing'),
('9002','5002','2','102','2024-05-20 09:30:00','3500000','Finished'),
('9003','5003','3','103','2024-05-20 10:15:00','2500000','Processsing'),
('9004','5004','5','105','2024-05-21 07:00:00','1500000','Finished'),
('9005','5005','4','104','2024-05-21 08:45:00','2500000','Pending');
-- bảng delivery-log
INSERT INTO delivery_log VALUES
('1','9001','kho tổng(Hà Nội)','2024-05-20 08:15:00','rời kho'),
('2','9001','Trạm thu phí Phủ Lý','2024-05-20 10:00:00','đang giao'),
('3','9002','Quận 1,TP.HCM','2024-05-20 10:30:00','Đã đến điểm đích'),
('4','9003','Cảng Hải Phòng','2024-05-21 11:00:00','rời kho'),
('5','9004','kho hoàn hàng (Đà Nẵng','2024-05-21 14:00:00','Đã nhập kho trả hàng');
-- thao tác dữ liệu 
-- tăng phí vận chuyển
UPDATE delivery_orders o
JOIN  order_id od
ON o.oder_id = od.order_id
SET s.shipping_fee = s.shipping_fee * 1.1
WHERE o.order_status = 'Finished'
AND YEAR(p.manufacture_date) < 2000;
-- xoá các bản ghi 
DELETE FROM Delivery_log
WHERE log_time < '2024-05-21';
-- truy vấn dữ liệu cơ bản 
-- câu 1 
SELECT license_plate,vehicle_type,max_payload
FROM vehicle_details
WHERE max_payload > 5000 AND vehicle_type = 'Container';

-- câu 2 
SELECT full_name,phone_number
FROM shippers
WHERE (rating BETWEEN 4.5 AND 5.0 ) AND PHONE LIKE '090%';
-- c3 

