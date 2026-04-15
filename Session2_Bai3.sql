CREATE DATABASE session3;
USE session3;

/*
	- Ở bảng CUSTOMERS ( khách hàng ) sẽ có 4 cột:
		+ id : số nguyên, và là khóa chính
        + tên: ko được để trống
        + email : không được để trống
        + tuổi: phải lướn hơn 0 
	-> Phải tạo ra trước bảng order
    
    - Ở bảng ORDERS ( đơn hàng ) sẽ có 4 cột:
		+ id: số nguyên và là khóa chính
        + ngày đặt: nếu không nhập mặc định sẽ là ngày hiện tại
        + tổng tiền đặt hàng, không được để trống, phải là số dương
        + id của người mua hàng sẽ được lấy từ bảng CUSTOMERS
*/
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Age INT CHECK (Age > 0)
);

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY,
    OrderDate DATE DEFAULT (CURRENT_DATE),
    TotalAmount DECIMAL(10,2) NOT NULL CHECK (TotalAmount > 0),
    CustomerID INT NOT NULL,
    
    FOREIGN KEY (CustomerID)
    REFERENCES CUSTOMERS(CustomerID)
);