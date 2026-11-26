-- ============================================================
-- V13__seed_product_reviews.sql
-- Khởi tạo người dùng đánh giá và seed dữ liệu nhận xét sản phẩm
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 1. Tạo các tài khoản khách hàng mẫu để gán đánh giá
INSERT INTO users (id, created_at, updated_at, username, email, password, role_name, status, auth_provider)
VALUES 
(9001, NOW(), NOW(), 'nguyen_van_hung', 'hung.nv@gmail.com', '$2a$10$e8wFv6.4P2u/v5jQW3bWzO1aT0pB5R2V8qL1wK4bJ2kL3nM6pQ8vG', 'CUSTOMER', 'ACTIVE', 'LOCAL'),
(9002, NOW(), NOW(), 'tran_minh_duc', 'duc.tm@gmail.com', '$2a$10$e8wFv6.4P2u/v5jQW3bWzO1aT0pB5R2V8qL1wK4bJ2kL3nM6pQ8vG', 'CUSTOMER', 'ACTIVE', 'LOCAL'),
(9003, NOW(), NOW(), 'le_hoang_long', 'long.lh@gmail.com', '$2a$10$e8wFv6.4P2u/v5jQW3bWzO1aT0pB5R2V8qL1wK4bJ2kL3nM6pQ8vG', 'CUSTOMER', 'ACTIVE', 'LOCAL'),
(9004, NOW(), NOW(), 'pham_thu_trang', 'trang.pt@gmail.com', '$2a$10$e8wFv6.4P2u/v5jQW3bWzO1aT0pB5R2V8qL1wK4bJ2kL3nM6pQ8vG', 'CUSTOMER', 'ACTIVE', 'LOCAL'),
(9005, NOW(), NOW(), 'hoang_tuan_anh', 'anh.ht@gmail.com', '$2a$10$e8wFv6.4P2u/v5jQW3bWzO1aT0pB5R2V8qL1wK4bJ2kL3nM6pQ8vG', 'CUSTOMER', 'ACTIVE', 'LOCAL'),
(9006, NOW(), NOW(), 'do_thi_mai', 'mai.dt@gmail.com', '$2a$10$e8wFv6.4P2u/v5jQW3bWzO1aT0pB5R2V8qL1wK4bJ2kL3nM6pQ8vG', 'CUSTOMER', 'ACTIVE', 'LOCAL')
ON DUPLICATE KEY UPDATE username = VALUES(username);

-- 2. Seed đánh giá chi tiết cho Áo cầu lông Li-Ning 3175 nữ - Trắng (ID 84)
INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
VALUES 
(84, 9004, 5, 'Áo mặc cực kỳ tôn dáng và thoáng mát', 'Chất vải thun mè co giãn 4 chiều mềm mịn, mặc lên form chuẩn thể thao ôm vừa vặn người. Đánh cầu suốt 2 tiếng mồ hôi ra nhiều nhưng áo thoát nhiệt nhanh, không bị dính vào da. Rất hài lòng với sản phẩm!', 1, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),
(84, 9006, 5, 'Chất lượng chính hãng Li-Ning chuẩn 100%', 'Đóng gói cẩn thận, nguyên tem mác chống giả. Màu trắng phối họa tiết đỏ lửa rất nổi bật trên sân. Size M chuẩn như bảng quy đổi size của shop.', 1, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),
(84, 9001, 4, 'Áo đẹp, đường may tỉ mỉ', 'Mua tặng bạn gái mặc đánh đôi cùng, bạn mình khen nức nở. Vải nhẹ tênh giặt máy không bị nhăn hay xù lông. Giao hàng hỏa tốc trong 2h rất ấn tượng.', 1, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW());

-- 3. Seed đánh giá chi tiết cho Victor Brave Sword 12 (BS12)
INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
SELECT p.id, 9001, 5, 'Huyền thoại phản tạt và tì đè lưới', 'Khung vát kim cương kiếm gió chém gió rít rất đã tai. Tốc độ vung vợt siêu thanh thoát, thủ phản tạt cực nhanh, đập cầu cắm sân. Đáng từng xu!', 1, DATE_SUB(NOW(), INTERVAL 2 DAY), NOW()
FROM product p WHERE p.slug LIKE '%brave-sword-12%' OR p.slug LIKE '%bs12%' LIMIT 1;

INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
SELECT p.id, 9002, 5, 'Cây vợt quốc dân đáng sở hữu', 'Đã mua cây thứ 2 tại SmashHub để đánh dự phòng. Shop căng cước BG65Ti 10.5kg chuẩn chỉ, căng 4 nút đẹp mắt. Cầm vừa tay không bị rung đầu.', 1, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()
FROM product p WHERE p.slug LIKE '%brave-sword-12%' OR p.slug LIKE '%bs12%' LIMIT 1;

INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
SELECT p.id, 9003, 4, 'Rất thích hợp cho đánh đôi', 'Cây này phản xạ cầu nhanh xuất sắc. Thân vợt hơi cứng xíu nhưng thuần tầm 2 buổi là quen. Đóng gói hộp xốp bóng khí rất an toàn.', 1, DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()
FROM product p WHERE p.slug LIKE '%brave-sword-12%' OR p.slug LIKE '%bs12%' LIMIT 1;

-- 4. Seed đánh giá chi tiết cho Yonex Nanoflare 1000Z
INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
SELECT p.id, 9005, 5, 'Kỷ lục tốc độ đập cầu 565 km/h không làm thất vọng', 'Đầu vợt nhẹ nhưng thoát lực cực mạnh, vung vợt tàng hình. Các quả smash dứt điểm dồn ép đối thủ hiệu quả cực cao. Cực kỳ đáng tiền!', 1, DATE_SUB(NOW(), INTERVAL 1 DAY), NOW()
FROM product p WHERE p.slug LIKE '%nanoflare-1000z%' LIMIT 1;

INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
SELECT p.id, 9002, 5, 'Chính hãng Yonex tem Sunrise', 'Check code Sunrise chính hãng an tâm tuyệt đối. Mặt vợt nhỏ gọn điểm ngọt sắc nét. SmashHub giao hàng trong ngày quá tiện lợi.', 1, DATE_SUB(NOW(), INTERVAL 8 DAY), NOW()
FROM product p WHERE p.slug LIKE '%nanoflare-1000z%' LIMIT 1;

-- 5. Seed đánh giá chi tiết cho Giày Yonex Power Cushion 65Z3
INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
SELECT p.id, 9003, 5, 'Đệm Power Cushion êm ái, bám sân tuyệt đối', 'Đã dùng qua nhiều dòng giày nhưng 65Z3 vẫn là chân ái. Đế bám thảm không trơn trượt, tiếp đất sau khi bật đập cầu rất êm, không ê gót hay mỏi gối.', 1, DATE_SUB(NOW(), INTERVAL 4 DAY), NOW()
FROM product p WHERE p.slug LIKE '%power-cushion-65z%' OR p.slug LIKE '%65z3%' LIMIT 1;

INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
SELECT p.id, 9004, 5, 'Form giày ôm chân chắc chắn', 'Thiết kế thanh chống lật cổ chân tạo cảm giác rất an toàn khi di chuyển chéo góc. Màu sắc sang trọng, thông thoáng khí tốt.', 1, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()
FROM product p WHERE p.slug LIKE '%power-cushion-65z%' OR p.slug LIKE '%65z3%' LIMIT 1;

-- 6. Seed đánh giá cho Ống cầu Yonex Aerosensa 50 (AS50)
INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
SELECT p.id, 9001, 5, 'Cầu thi đấu quốc tế đỉnh chóp', 'Đường cầu bay đầm, chuẩn xác và không bị lắc. 1 quả cầu đánh được 1-2 set căng thẳng mà lông vẫn giữ nguyên cấu trúc. Mua theo lốc tiết kiệm.', 1, DATE_SUB(NOW(), INTERVAL 6 DAY), NOW()
FROM product p WHERE p.slug LIKE '%aerosensa%' OR p.slug LIKE '%as-50%' LIMIT 1;

-- 7. Seed tự động 2 đánh giá tích cực cho các sản phẩm còn lại để không có sản phẩm nào bị trống
INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
SELECT 
    p.id,
    CASE WHEN (p.id % 5 = 0) THEN 9001 WHEN (p.id % 5 = 1) THEN 9002 WHEN (p.id % 5 = 2) THEN 9003 WHEN (p.id % 5 = 3) THEN 9004 ELSE 9005 END,
    5,
    'Sản phẩm chính hãng chất lượng cao',
    CONCAT('Trải nghiệm thực tế sử dụng ', p.name, ' rất tuyệt vời. Đóng gói kỹ càng, giao hàng nhanh chóng, đúng mô tả của SmashHub.'),
    1,
    DATE_SUB(NOW(), INTERVAL (p.id % 20 + 2) DAY),
    NOW()
FROM product p
WHERE p.id NOT IN (SELECT DISTINCT product_id FROM reviews);

INSERT INTO reviews (product_id, user_id, rating, title, comment, verified_purchase, created_at, updated_at)
SELECT 
    p.id,
    CASE WHEN (p.id % 5 = 0) THEN 9006 WHEN (p.id % 5 = 1) THEN 9005 WHEN (p.id % 5 = 2) THEN 9004 WHEN (p.id % 5 = 3) THEN 9003 ELSE 9002 END,
    CASE WHEN (p.id % 4 = 0) THEN 4 ELSE 5 END,
    'Hài lòng về chất lượng và dịch vụ',
    CONCAT('Đã nhận được ', p.name, ', hàng đẹp chuẩn chỉ, nhân viên hỗ trợ tư vấn rất nhiệt tình. Sẽ tiếp tục ủng hộ SmashHub trong tương lai.'),
    1,
    DATE_SUB(NOW(), INTERVAL (p.id % 15 + 1) DAY),
    NOW()
FROM product p
WHERE (SELECT COUNT(*) FROM reviews r WHERE r.product_id = p.id) < 2;

SET FOREIGN_KEY_CHECKS = 1;
