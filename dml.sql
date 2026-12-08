USE ecommerce_db;

-- 1. Thêm 10 bản ghi vào bảng users (user_id từ 1 đến 10)
INSERT INTO users (username, email, fullname, status, password, avatar, phone, address, created_at, updated_at, is_deleted) VALUES
('minhanh01', 'minh.anh01@gmail.com', N'Nguyễn Minh Anh', TRUE, '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6G2l8x2Z5j1K9m3N7p4Q8r2S6t', 'https://cdn.example.com/avatars/u1.jpg', '0912345678', N'123 Trần Phú, Hà Đông, Hà Nội', '2026-11-01', '2026-11-05', FALSE),
('hoangnam99', 'hoangnam.dev@outlook.com', N'Trần Hoàng Nam', TRUE, '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6G2l8x2Z5j1K9m3N7p4Q8r2S6t', 'https://cdn.example.com/avatars/u2.jpg', '0987654321', N'45 Nguyễn Trãi, Thanh Xuân, Hà Nội', '2026-11-02', '2026-11-06', FALSE),
('thuylinh24', 'thuylinh2408@gmail.com', N'Lê Thùy Linh', TRUE, '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6G2l8x2Z5j1K9m3N7p4Q8r2S6t', NULL, '0905112233', N'88 Lê Lợi, Quận 1, TP. Hồ Chí Minh', '2026-11-03', NULL, FALSE),
('ducminh88', 'ducminh.hc@yahoo.com', N'Phạm Đức Minh', TRUE, '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6G2l8x2Z5j1K9m3N7p4Q8r2S6t', 'https://cdn.example.com/avatars/u4.jpg', '0934567890', N'19 Bạch Đằng, Hải Châu, Đà Nẵng', '2026-11-04', '2026-11-10', FALSE),
('phuongthao12', 'phuongthao.kt@gmail.com', N'Vũ Phương Thảo', FALSE, '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6G2l8x2Z5j1K9m3N7p4Q8r2S6t', NULL, '0978123456', N'210 Cầu Giấy, Cầu Giấy, Hà Nội', '2026-11-05', '2026-11-12', FALSE),
('quanghuy07', 'quanghuy07@gmail.com', N'Đỗ Quang Huy', TRUE, '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6G2l8x2Z5j1K9m3N7p4Q8r2S6t', 'https://cdn.example.com/avatars/u6.jpg', '0918273645', N'56 Võ Văn Ngân, Thủ Đức, TP. Hồ Chí Minh', '2026-11-06', NULL, FALSE),
('khanhvy10', 'khanhvy.media@gmail.com', N'Ngô Khánh Vy', TRUE, '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6G2l8x2Z5j1K9m3N7p4Q8r2S6t', 'https://cdn.example.com/avatars/u7.jpg', '0963852741', N'77 Điện Biên Phủ, Ba Đình, Hà Nội', '2026-11-07', '2026-11-15', FALSE),
('tuananh05', 'tuananh05@gmail.com', N'Bùi Tuấn Anh', TRUE, '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6G2l8x2Z5j1K9m3N7p4Q8r2S6t', NULL, '0941239876', N'302 Cách Mạng Tháng 8, Quận 3, TP. Hồ Chí Minh', '2026-11-08', NULL, FALSE),
('ngocbich03', 'ngocbich.shop@gmail.com', N'Đặng Ngọc Bích', TRUE, '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6G2l8x2Z5j1K9m3N7p4Q8r2S6t', 'https://cdn.example.com/avatars/u9.jpg', '0925678123', N'14 Hùng Vương, Ninh Kiều, Cần Thơ', '2026-11-09', '2026-11-18', FALSE),
('vietdung95', 'vietdung95@gmail.com', N'Hoàng Việt Dũng', FALSE, '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6G2l8x2Z5j1K9m3N7p4Q8r2S6t', NULL, '0982345987', N'65 Lạch Tray, Ngô Quyền, Hải Phòng', '2026-11-10', '2026-11-20', TRUE);

-- 2. Thêm 3 quyền vào bảng Role (role_id: 1 = ADMIN, 2 = USER, 3 = MANAGER)
INSERT INTO `Role` (role_name) VALUES
('ADMIN'),
('USER'),
('MANAGER');


-- 2b. Thêm 10 bản ghi vào bảng trung gian user_roles
INSERT INTO user_roles (user_id, role_id) VALUES
(1, 2), -- minhanh01: ROLE_ADMIN
(1, 1), -- minhanh01: ROLE_USER
(2, 1), -- hoangnam99: ROLE_USER
(3, 1), -- thuylinh24: ROLE_USER
(4, 1), -- ducminh88: ROLE_USER
(5, 1), -- phuongthao12: ROLE_USER
(6, 1), -- quanghuy07: ROLE_USER
(7, 1), -- khanhvy10: ROLE_USER
(8, 1), -- tuananh05: ROLE_USER
(9, 1); -- ngocbich03: ROLE_USER

-- 3. Thêm 10 bản ghi vào bảng Category (category_id từ 1 đến 10)
INSERT INTO Category (category_name, description, status) VALUES
(N'Điện thoại & Phụ kiện', N'Smartphone, ốp lưng, sạc nhanh, cáp kết nối', b'1'),
(N'Laptop & Văn phòng', N'Laptop học tập, làm việc, chuột, bàn phím cơ', b'1'),
(N'Âm thanh & Tai nghe', N'Tai nghe bluetooth, loa di động, micro thu âm', b'1'),
(N'Thời trang Nam', N'Áo thun, áo sơ mi, quần jean, áo khoác nam', b'1'),
(N'Thời trang Nữ', N'Váy, áo kiểu, chân váy, phụ kiện thời trang nữ', b'1'),
(N'Gia dụng thông minh', N'Robot hút bụi, nồi chiên không dầu, máy lọc không khí', b'1'),
(N'Mỹ phẩm & Chăm sóc da', N'Sữa rửa mặt, kem chống nắng, serum dưỡng da', b'1'),
(N'Thể thao & Dã ngoại', N'Bình giữ nhiệt, thảm tập yoga, balo leo núi', b'1'),
(N'Sách & Văn phòng phẩm', N'Sách kỹ năng, lập trình, sổ tay, bút viết', b'1'),
(N'Đồ chơi & Mẹ bé', N'Đồ chơi giáo dục, bình sữa, xe đẩy em bé', b'0');

-- 4. Thêm 10 bản ghi vào bảng products (product_id từ 1 đến 10)
INSERT INTO products (sku, product_name, description, unit_price, stock_quantity, image, category_id, created_at, updated_at) VALUES
('SKU-550e8400-e29b-41d4-a716-446655440001', N'Điện thoại Galaxy A55 5G 256GB', N'Màn hình Super AMOLED, camera chống rung quang học', 9490000.00, 35, 'https://cdn.example.com/products/p1.jpg', 1, '2026-11-02', '2026-11-15'),
('SKU-550e8400-e29b-41d4-a716-446655440002', N'Sạc nhanh GaN 65W 3 cổng', N'Tương thích laptop và điện thoại, thiết kế nhỏ gọn', 490000.00, 120, 'https://cdn.example.com/products/p2.jpg', 1, '2026-11-03', NULL),
('SKU-550e8400-e29b-41d4-a716-446655440003', N'Laptop Ultrabook 14 inch RAM 16GB', N'SSD 512GB, pin bền bỉ cho công việc văn phòng', 18990000.00, 18, 'https://cdn.example.com/products/p3.jpg', 2, '2026-11-04', '2026-11-16'),
('SKU-550e8400-e29b-41d4-a716-446655440004', N'Bàn phím cơ không dây 75%', N'Switch tactile gõ êm, kết nối Bluetooth và 2.4GHz', 1350000.00, 45, 'https://cdn.example.com/products/p4.jpg', 2, '2026-11-05', NULL),
('SKU-550e8400-e29b-41d4-a716-446655440005', N'Tai nghe chụp tai chống ồn chủ động', N'Thời lượng pin 35 giờ, đệm tai êm ái', 2190000.00, 28, 'https://cdn.example.com/products/p5.jpg', 3, '2026-11-06', '2026-11-19'),
('SKU-550e8400-e29b-41d4-a716-446655440006', N'Áo thun Polo Cotton 220gsm', N'Chất vải thoáng mát, đứng form, ít nhăn', 279000.00, 150, 'https://cdn.example.com/products/p6.jpg', 4, '2026-11-07', NULL),
('SKU-550e8400-e29b-41d4-a716-446655440007', N'Đầm midi dáng suông thanh lịch', N'Chất liệu lụa mềm mại, phù hợp đi làm và dạo phố', 540000.00, 40, 'https://cdn.example.com/products/p7.jpg', 5, '2026-11-08', '2026-11-21'),
('SKU-550e8400-e29b-41d4-a716-446655440008', N'Nồi chiên không dầu 6.5L', N'Lòng nồi chống dính dễ vệ sinh, bảng điều khiển cảm ứng', 1680000.00, 22, 'https://cdn.example.com/products/p8.jpg', 6, '2026-11-09', NULL),
('SKU-550e8400-e29b-41d4-a716-446655440009', N'Kem chống nắng SPF50+ PA++++', N'Kết cấu mỏng nhẹ, không để lại vệt trắng', 320000.00, 95, 'https://cdn.example.com/products/p9.jpg', 7, '2026-11-10', '2026-11-22'),
('SKU-550e8400-e29b-41d4-a716-446655440010', N'Bình giữ nhiệt inox 316 750ml', N'Giữ nóng lạnh lên đến 12 giờ, nắp chống rò rỉ', 295000.00, 80, 'https://cdn.example.com/products/p10.jpg', 8, '2026-11-11', NULL);

-- 5. Thêm 10 bản ghi vào bảng orders (order_id từ 1 đến 10)
INSERT INTO orders (serial_number, user_id, total_price, status, note, receive_name, receive_address, receive_phone, created_at) VALUES
('ORD-9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb61', 1, 9980000.00, 'SUCCESS', N'Giao giờ hành chính', N'Nguyễn Minh Anh', N'123 Trần Phú, Hà Đông, Hà Nội', '0912345678', '2026-11-12'),
('ORD-9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb62', 2, 1350000.00, 'DELIVERY', N'Gọi trước khi giao 15 phút', N'Trần Hoàng Nam', N'45 Nguyễn Trãi, Thanh Xuân, Hà Nội', '0987654321', '2026-11-14'),
('ORD-9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb63', 3, 860000.00, 'CONFIRM', N'Đóng gói cẩn thận giúp mình', N'Lê Thùy Linh', N'88 Lê Lợi, Quận 1, TP. Hồ Chí Minh', '0905112233', '2026-11-16'),
('ORD-9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb64', 4, 2190000.00, 'SUCCESS', NULL, N'Phạm Đức Minh', N'19 Bạch Đằng, Hải Châu, Đà Nẵng', '0934567890', '2026-11-18'),
('ORD-9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb65', 6, 558000.00, 'WAITING', N'Giao tại lễ tân tòa nhà', N'Đỗ Quang Huy', N'56 Võ Văn Ngân, Thủ Đức, TP. Hồ Chí Minh', '0918273645', '2026-11-20'),
('ORD-9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb66', 7, 1680000.00, 'CANCEL', N'Khách đổi ý không mua nữa', N'Ngô Khánh Vy', N'77 Điện Biên Phủ, Ba Đình, Hà Nội', '0963852741', '2026-11-22'),
('ORD-9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb67', 8, 590000.00, 'SUCCESS', NULL, N'Bùi Tuấn Anh', N'302 Cách Mạng Tháng 8, Quận 3, TP. Hồ Chí Minh', '0941239876', '2026-11-24'),
('ORD-9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb68', 9, 640000.00, 'DELIVERY', N'Kiểm tra hàng trước khi thanh toán', N'Đặng Ngọc Bích', N'14 Hùng Vương, Ninh Kiều, Cần Thơ', '0925678123', '2026-11-26'),
('ORD-9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb69', 1, 279000.00, 'DENIED', N'Địa chỉ ngoài vùng hỗ trợ giao', N'Nguyễn Minh Anh', N'123 Trần Phú, Hà Đông, Hà Nội', '0912345678', '2026-11-28'),
('ORD-9b1deb4d-3b7d-4bad-9bdd-2b0d7b3dcb70', 3, 18990000.00, 'CONFIRM', N'Xuất hóa đơn điện tử', N'Lê Thùy Linh', N'88 Lê Lợi, Quận 1, TP. Hồ Chí Minh', '0905112233', '2026-12-01');

-- 6. Thêm 10 bản ghi vào bảng order_details
INSERT INTO order_details (order_id, product_id, name, unit_price, order_quantity) VALUES
(1, 1, N'Điện thoại Galaxy A55 5G 256GB', 9490000.00, 1),
(1, 2, N'Sạc nhanh GaN 65W 3 cổng', 490000.00, 1),
(2, 4, N'Bàn phím cơ không dây 75%', 1350000.00, 1),
(3, 7, N'Đầm midi dáng suông thanh lịch', 540000.00, 1),
(3, 9, N'Kem chống nắng SPF50+ PA++++', 320000.00, 1),
(4, 5, N'Tai nghe chụp tai chống ồn chủ động', 2190000.00, 1),
(5, 6, N'Áo thun Polo Cotton 220gsm', 279000.00, 2),
(6, 8, N'Nồi chiên không dầu 6.5L', 1680000.00, 1),
(7, 10, N'Bình giữ nhiệt inox 316 750ml', 295000.00, 2),
(8, 9, N'Kem chống nắng SPF50+ PA++++', 320000.00, 2);

-- 7. Thêm 10 bản ghi vào bảng shoping_cart
INSERT INTO shoping_cart (product_id, user_id, order_quantity) VALUES
(2, 1, 1),
(4, 1, 1),
(3, 2, 1),
(5, 3, 1),
(6, 4, 3),
(9, 4, 1),
(8, 6, 1),
(10, 7, 2),
(1, 8, 1),
(7, 9, 1);

-- 8. Thêm 10 bản ghi vào bảng Address
INSERT INTO Address (user_id, full_address, phone, receive_name) VALUES
(1, N'123 Trần Phú, Mỗ Lao, Hà Đông, Hà Nội', '0912345678', N'Nguyễn Minh Anh'),
(1, N'Tòa HH2A, Khu đô thị Linh Đàm, Hoàng Mai, Hà Nội', '0912345678', N'Nguyễn Minh Anh'),
(2, N'45 Nguyễn Trãi, Thanh Xuân Trung, Thanh Xuân, Hà Nội', '0987654321', N'Trần Hoàng Nam'),
(3, N'88 Lê Lợi, Bến Nghé, Quận 1, TP. Hồ Chí Minh', '0905112233', N'Lê Thùy Linh'),
(4, N'19 Bạch Đằng, Thạch Thang, Hải Châu, Đà Nẵng', '0934567890', N'Phạm Đức Minh'),
(5, N'210 Cầu Giấy, Quan Hoa, Cầu Giấy, Hà Nội', '0978123456', N'Vũ Phương Thảo'),
(6, N'56 Võ Văn Ngân, Linh Chiểu, Thủ Đức, TP. Hồ Chí Minh', '0918273645', N'Đỗ Quang Huy'),
(7, N'77 Điện Biên Phủ, Điện Biên, Ba Đình, Hà Nội', '0963852741', N'Ngô Khánh Vy'),
(8, N'302 Cách Mạng Tháng 8, Phường 10, Quận 3, TP. Hồ Chí Minh', '0941239876', N'Bùi Tuấn Anh'),
(9, N'14 Hùng Vương, Thới Bình, Ninh Kiều, Cần Thơ', '0925678123', N'Đặng Ngọc Bích');

-- 9. Thêm 10 bản ghi vào bảng Wish_List
INSERT INTO Wish_List (user_id, product_id) VALUES
(1, 3),
(1, 5),
(2, 1),
(2, 4),
(3, 7),
(4, 8),
(6, 2),
(7, 9),
(8, 10),
(9, 6);