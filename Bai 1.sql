CREATE DATABASE travel;
USE travel;

CREATE TABLE Bookings (
    id INT,
    city VARCHAR(50),
    total_price DECIMAL(12,2),
    status VARCHAR(20)
);

INSERT INTO Bookings (id, city, total_price, status) VALUES
(1, 'Đà Nẵng', 2000000000, 'COMPLETED'),
(2, 'Đà Nẵng', 3000000000, 'COMPLETED'),
(3, 'Đà Nẵng', 500000000, 'CANCELLED'),
(4, 'Nha Trang', 1000000000, 'COMPLETED'),
(5, 'Nha Trang', 2000000000, 'COMPLETED'),
(6, 'Hà Nội', 0, 'COMPLETED'),
(7, 'Hà Nội', 1500000000, 'PENDING');

-- Code sửa hoàn chỉnh 
SELECT 
    city, 
    SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;

-- Code đề bài 
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;

-- Vấn đề nằm ở dòng:
-- WHERE status = 'COMPLETED' AND SUM(total_price) > 0

-- Trong SQL, thứ tự thực thi logic không giống thứ tự viết. Thứ tự chuẩn là:

-- FROM
-- WHERE
-- GROUP BY
-- HAVING
-- SELECT
-- ORDER BY

-- Nhưng trong code 
-- WHERE chạy trước GROUP BY
-- SUM() là hàm tổng hợp (aggregate), chỉ có ý nghĩa sau khi đã GROUP
-- Khi engine chạy đến WHERE, chưa có SUM(total_price) để dùng → gây lỗi cú pháp.