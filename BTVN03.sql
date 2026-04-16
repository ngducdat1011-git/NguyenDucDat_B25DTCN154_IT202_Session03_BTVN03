-- Input cần quét là bảng CUSTOMERS, output chỉ bao gồm FullName, Email
-- Sử dụng SELECT* là sai vì chỉ cần SELECT 2 cột là FullName và Email 
-- Không được để trống tên, email, city, gender, DOB, address
CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY,
FullName VARCHAR(100) NOT NULL,
Email VARCHAR(100) NOT NULL,
City VARCHAR(50) NOT NULL,
LastPurchaseDate DATE,
Status VARCHAR(20) DEFAULT ='Active',
Gender VARCHAR(10) NOT NULL,
Date0fBirth DATE NOT NULL,
Points INT,
Address VARCHAR(255) NOT NULL
);
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
('Nguyen Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active' ),
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active' ),
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active' ),
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked' ), 
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active' );

SELECT FullName, Email FROM CUSTOMERS 
WHERE 
	City = 'Hà Nội'
    AND LastPurchaseDate < '2025-10-1'
    AND Email IS NOT NULL
    AND STATUS = 'Active';