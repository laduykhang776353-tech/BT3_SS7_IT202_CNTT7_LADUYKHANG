-- Dưới góc nhìn của 1 TECH LEAD: VÌ sao not Exist lại đúng trong trường hợp này
-- Trong hệ thống có:
--  5 triệu học viên
-- Bảng Payments có thể có hàng trục hoặc hang trăm triệu dòng
-- THì vấn đề không còn "Query chạy đúng hay không"
-- mà là Database phải đọc bao nhiêu dữ liệu 

-- Cơ chế 'Short-circuit' (Dừng sớm) 
-- Với mỗi học viên 
-- DB sẽ kiểm tra: " Có payment nào của người này trong năm 2024 không "
-- Nếu tìm thấy dòng phù hợp 
-- DB lập tức : Stop scan 
-- Không đọc tiếp nữa
-- Không cần đếms
-- Không cần load tất cả payment
-- không cần biết ngưởi đó mua 1 khóa hay mua nhiều khóa

-- NOT IN -> thường thiên hướng: Build full dataset first
-- => Nặng Ram + I/O

-- NOT EXSITS -> thiên hướng: Probe-and-stop
-- => Hợp cho dữ liệu lớn

-- Tóm lại 
-- Trong hệ thống 5tr users thì NOT EXISTS
-- An toàn với NULL
-- Tối ưu index tốt hơn
-- có short-circuit
-- giảm memory usage 
-- phù hợp anti-join ở scale lớn
-- => Bạn B thắng về mặt performance và stability.

-- Query hoàn chỉnh dung NOT EXISTS
SELECT s.email
FROM Students s 
WHERE NOT EXISTS (
	SELECT 1
    FROM Payments p
    WHERE p.Student_id = s.student_id
    AND YEAR (p.payment_date) = 2024
)