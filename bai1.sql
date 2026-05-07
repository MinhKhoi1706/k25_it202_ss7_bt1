SELECT title, price
FROM Courses
WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);	
-- Dấu = chỉ dùng cho Scalar Subquery (subquery trả về 1 giá trị)
-- Nhưng instructor_id = 5 hiện có nhiều khóa học
-- => subquery trả về nhiều dòng nên gây lỗi:
-- "Subquery returns more than 1 row"
-- sửa lại cho đúng
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);
