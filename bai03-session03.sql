

-- Chỉ chọn đúng các cột cần thiết để tối ưu hiệu năng (Tránh SELECT *)
SELECT FullName, Email
FROM CUSTOMERS
WHERE 
    -- 1. Lọc theo khu vực
    City = 'Hà Nội'
    
    -- 2. Lọc khách hàng "ngủ quên" (không mua hàng từ trước ngày 01/04/2026)
    AND LastPurchaseDate < '2026-04-01'
    
    -- 3. Loại bỏ bẫy dữ liệu: Email bị trống (Tránh gây lỗi hệ thống gửi mail)
    AND Email IS NOT NULL 
    AND Email <> '' -- Đảm bảo email không phải là chuỗi rỗng
    
    -- 4. Chỉ lấy khách hàng đang hoạt động (Loại bỏ tài khoản 'Locked')
    AND Status = 'Active';

