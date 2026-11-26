-- ============================================================
-- V14__add_image_urls_to_reviews.sql
-- Thêm cột image_urls cho đánh giá sản phẩm và cập nhật ảnh mẫu
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

ALTER TABLE reviews ADD COLUMN image_urls TEXT NULL AFTER comment;

-- Cập nhật ảnh đánh giá thực tế cho Áo Li-Ning 3175 nữ (ID 84)
UPDATE reviews 
SET image_urls = '["https://images.unsplash.com/photo-1574629810360-7efbbe195018?auto=format&fit=crop&w=800&q=80", "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=800&q=80"]'
WHERE product_id = 84 AND rating = 5;

-- Cập nhật ảnh đánh giá cho vợt Yonex Nanoflare 1000Z
UPDATE reviews r
JOIN product p ON r.product_id = p.id
SET r.image_urls = '["https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?auto=format&fit=crop&w=800&q=80"]'
WHERE p.slug LIKE '%nanoflare-1000z%';

-- Cập nhật ảnh đánh giá cho Giày Yonex Power Cushion 65Z3
UPDATE reviews r
JOIN product p ON r.product_id = p.id
SET r.image_urls = '["https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=800&q=80"]'
WHERE (p.slug LIKE '%power-cushion-65z%' OR p.slug LIKE '%65z3%');

SET FOREIGN_KEY_CHECKS = 1;
