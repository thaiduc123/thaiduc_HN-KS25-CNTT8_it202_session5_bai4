use cntt8_session5;
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10 , 2 ) NOT NULL,
    status VARCHAR(50) NOT NULL,
    cancel_reason VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO Orders (
    customer_id,
    total_amount,
    status,
    cancel_reason
)
VALUES
(101, 120000, 'CANCELLED', 'KHACH_HUY'),
(102, 250000, 'CANCELLED', 'QUAN_DONG_CUA'),
(103, 175000, 'CANCELLED', 'KHONG_CO_TAI_XE'),
(104, 99000,  'CANCELLED', 'BOM_HANG'),
(105, 300000, 'CANCELLED', NULL),
(106, 450000, 'SUCCESS', NULL);
/*
Giải pháp 1: Sử dụng liên tiếp các toán tử = kết hợp với logic OR.
-Dài, lặp lại nhiều
-Rất khó bảo trì
-Nguy cơ bug cao hơn
Giải pháp 2: Sử dụng toán tử tập hợp IN (...).
-Gọn, dễ đọc
-Chỉ cần thêm phần tử vào danh sách
-Nguy cơ bug thấp hơn
*/
/*
 Nếu bạn nhét trực tiếp chữ NULL vào bên trong danh sách của hàm IN
 không hoạt động, vì cancel_reason = NULL không trả về TRUE mà trả về UNKNOWN
*/
SELECT 
    order_id, customer_id, cancel_reason
FROM
    Orders
WHERE
    cancel_reason IN ('KHACH_HUY' , 'QUAN_DONG_CUA',
        'KHONG_CO_TAI_XE',
        'BOM_HANG')
        OR cancel_reason IS NULL;