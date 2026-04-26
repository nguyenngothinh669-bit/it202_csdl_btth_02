USE BOOKWORM_db ; 

INSERT INTO Authors (FullName , BirthYear , Nationality) 
VALUES 
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ'); 

USE BOOKWORM_db ; 
SELECT * FROM Authors ;  

INSERT INTO Books (Bookname , Category , Price , Publish_year , Author_id ) VALUES 
('Mắt Biếc', 'Văn học' , 110000,1900,1) , 
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 85000, 2008, 1),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 125000, 2010, 1),
('Án mạng trên chuyến tàu cao tốc Phương Đông', 'Trinh thám', 150000, 1934, 2),
('Vụ ám sát Roger Ackroyd', 'Trinh thám', 130000, 1926, 2),
('Đắc Nhân Tâm', 'Kỹ năng', 95000, 1936, 3),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 89000, 1948, 3),
('Kẻ hấp hối', 'Trinh thám', 145000, 1941, 2); 

SELECT * FROM Books ;  

INSERT INTO Customers (FullName, Email, Phone) VALUES 
('Nguyễn Văn A', 'vana@gmail.com', '0901234567'),
('Trần Thị B', 'thib@gmail.com', '0902345678'),
('Lê Văn C', 'vanc@gmail.com', '0903456789'),
('Phạm Minh D', 'minhd@gmail.com', '0904567890'),
('Hoàng Anh E', 'anhe@gmail.com', '0905678901');  

SELECT * FROM Customers ; 

INSERT INTO Customers (FullName, Email, Phone) VALUES 
('Lý Củ Chuối', 'anhe@gmail.com', '098888888') ; 

/* GIẢI THÍCH LỖI:
Khi chạy câu lệnh này, hệ thống sẽ trả về lỗi: 
"Error: Duplicate entry 'vana@gmail.com' for key 'customers.Email'"

Lý do: 
Trong lúc tạo bảng Customers, em đã thiết lập ràng buộc UNIQUE cho cột Email. 
Ràng buộc này ngăn chặn việc có hai dòng dữ liệu khác nhau nhưng lại dùng chung một địa chỉ Email.
Điều này giúp bảo vệ tính toàn vẹn của dữ liệu, tránh việc một khách hàng đăng ký nhiều tài khoản 
hoặc nhầm lẫn thông tin liên lạc trong hệ thống nhà sách.
*/ 