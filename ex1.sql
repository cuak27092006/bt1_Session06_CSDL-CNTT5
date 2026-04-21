/* 
Bị lỗi
 Do thứ tự thực thi của SQL:
FROM → WHERE → GROUP BY → HAVING → SELECT
 Vấn đề nằm ở đây:
WHERE chạy TRƯỚC GROUP BY
Nhưng total_revenue = SUM(revenue) chỉ được tạo ra SAU GROUP BY
Khi WHERE chạy → chưa tồn tại SUM()
Database không hiểu total_revenue là gì
lỗi cú pháp
*/
 -- Cách sửa 
SELECT city, SUM(revenue) AS total_revenue
FROM Orders
GROUP BY city
HAVING SUM(revenue) > 0;