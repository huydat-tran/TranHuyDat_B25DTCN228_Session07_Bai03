-- CƠ chế dừng sớm khi mà nó kiểm tra xem là thằng ở bảng A có tồn tại trong bảng B không, có thì dừng lại luôn không cần phải đi hết
-- Vì ở đây có 5 triệu bản ghi thì cách EXISTS sẽ tối ưu hiệu năng cực kì tốt thay vì dùng IN vì nó  sẽ quét đi quét lại bản ghi
SELECT 
    s.email
FROM 
    Students s
WHERE 
    NOT EXISTS (
        SELECT 1 
        FROM Payments p 
        WHERE p.student_id = s.id
          AND p.payment_date >= '2024-01-01' 
          AND p.payment_date < '2025-01-01'
    );