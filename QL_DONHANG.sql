-- LƯU Ý: Nếu bạn đã tạo Database TMU ở bài tập trước, bạn KHÔNG cần chạy lại lệnh CREATE DATABASE nữa.
-- Chỉ cần đảm bảo bạn đang kết nối đúng vào Database TMU trước khi chạy các lệnh dưới đây.
-- (Ví dụ dùng lệnh \c TMU trong psql)

-- 1. Tạo Schema BT9
--CREATE SCHEMA BT9;

-- 2. Tạo bảng OrderInfo bên trong Schema BT9
CREATE TABLE BT9.OrderInfo (
                               id SERIAL PRIMARY KEY,
                               customer_id INT,
                               order_date DATE,
                               total NUMERIC(10,2),
                               status VARCHAR(20)

-- Yêu cầu 1: Thêm 5 đơn hàng mẫu với tổng tiền khác nhau

INSERT INTO BT9.OrderInfo (customer_id, order_date, total, status)
VALUES
    (1, '2024-10-05', 750000.00, 'Completed'),
    (2, '2024-10-15', 450000.00, 'Pending'),
    (3, '2024-09-20', 1200000.00, 'Processing'),
    (4, '2024-10-25', 300000.00, 'Cancelled'),
    (5, '2024-11-02', 850000.00, 'Pending');


-- Yêu cầu 2: Truy vấn các đơn hàng có tổng tiền > 500,000

SELECT * FROM BT9.OrderInfo
WHERE total > 500000;

-- Yêu cầu 3: Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024

SELECT * FROM BT9.OrderInfo
WHERE order_date BETWEEN '2024-10-01' AND '2024-10-31';

-- Yêu cầu 4: Liệt kê các đơn hàng có trạng thái khác “Completed”

SELECT * FROM BT9.OrderInfo
WHERE status != 'Completed';

-- (Lưu ý: Bạn cũng có thể dùng cú pháp WHERE status <> 'Completed', cả 2 đều đúng)

-- Yêu cầu 5: Lấy 2 đơn hàng mới nhất

SELECT * FROM BT9.OrderInfo
ORDER BY order_date DESC
LIMIT 2;