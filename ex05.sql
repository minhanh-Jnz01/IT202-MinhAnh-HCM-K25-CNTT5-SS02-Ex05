-- Giải pháp 1: Sửa cột trực tiếp
-- Giải pháp 2: Tạo cột mới thay thế

-- Lập bảng so sánh: 
-- Tiêu chí           | Giải pháp 1      | Giải pháp 2      
-- Độ đơn giản        | Đơn giản         | Phức tạp hơn     
-- Tốc độ             | Nhanh            | Chậm hơn         
-- An toàn dữ liệu    | Có rủi ro        | An toàn hơn      
-- Ảnh hưởng hệ thống | Có thể lock bảng | Ít ảnh hưởng hơn 

-- Chọn Giải pháp 2 vì: Bảng có 2 triệu bản ghi, Tránh rủi ro mất dữ liệu, Ít ảnh hưởng hệ thống

-- Thêm
ALTER TABLE USERS ADD Phone_new VARCHAR(15);
-- Lấy data
UPDATE USERS SET Phone_new = Phone;
-- xóa cũ
ALTER TABLE USERS DROP COLUMN Phone;
-- đổi tên-- 
ALTER TABLE USERS CHANGE Phone_new Phone VARCHAR(15);