USE SESSION05;


SELECT *,
	CASE
		WHEN total_amount  > 4000000 then 'NGUY HIỂM' 
        ELSE 'Bình thường'
	END AS 'Alert_Level'
FROM Orders
	
WHERE total_amount BETWEEN 2000000 AND 5000000 
AND status <> 'CANCELLED' 
AND (note LIKE '%gấp%' OR user_id IS NULL) 
ORDER BY total_amount DESC
LIMIT 20
OFFSET 40;

-- Cái bẫy: Trong SQL, toán tử AND có độ ưu tiên cao hơn OR. Nếu bạn viết như sau (không có dấu ngoặc):
-- WHERE total_amount BETWEEN ... AND status <> 'CANCELLED' AND note LIKE '%gấp%' OR user_id IS NULL

-- Hệ thống sẽ hiểu là:

-- (Đơn hàng từ 2tr - 5tr VÀ không bị hủy VÀ có ghi chú "gấp")

-- HOẶC (Bất kỳ đơn hàng nào có user_id là NULL)

-- Điều này khiến các đơn hàng ảo (user_id là NULL) có giá trị 10 triệu hoặc đã bị hủy vẫn lọt vào danh sách, phá vỡ hoàn toàn yêu cầu 1 và 2.

-- Kỹ thuật khóa chặt: Sử dụng cặp dấu ngoặc đơn ( ) để nhóm các điều kiện OR lại với nhau. Việc này ép SQL phải xử lý logic "Bộ lọc kép" thành một khối thống nhất, sau đó mới kết hợp với các điều kiện bắt buộc bằng toán tử AND.

-- Quy trình chống bẫy đầu vào: Phân trang Trang 3. Viết công thức toán học tính OFFSET. Nếu Client API bị lỗi và truyền xuống tham số Page = 0 hoặc Page = -5, bạn sẽ chặn bằng code ở tầng Backend (if/else) như thế nào trước khi gọi SQL?

-- NẾU page <= 0 thì e sẽ set page = 1
-- em sẽ tính toán số pages có thể hiển thị được dựa trên số phần tử xuất hiện mỗi trang, và chỉ cho nó chuyển qua lại trong 1 số trang mà nó có thể hiển
-- EM CÓ CÔNG THỨC TÍNH BẰNG TotalPage = (p-1) * n
