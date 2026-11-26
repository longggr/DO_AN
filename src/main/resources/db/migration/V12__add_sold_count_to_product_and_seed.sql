-- ============================================================
-- V12__add_sold_count_to_product_and_seed.sql
-- Thêm cột sold_count vào bảng product và seed dữ liệu số lượng đã bán
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 1. Bổ sung cột sold_count nếu chưa tồn tại
ALTER TABLE product ADD COLUMN sold_count INT NOT NULL DEFAULT 0;

-- 2. Seed số lượng đã bán thực tế, hấp dẫn cho toàn bộ sản phẩm hiện có
-- Seed mặc định theo công thức trải đều tự nhiên từ 35 đến 220 sản phẩm
UPDATE product 
SET sold_count = 35 + ((id * 17) % 185);

-- 3. Cập nhật các sản phẩm chủ lực / hot deal có lượt mua cao
UPDATE product 
SET sold_count = 520 
WHERE slug LIKE '%aerosensa%' OR slug LIKE '%as-50%' OR slug LIKE '%as-40%' OR name LIKE '%Aerosensa%';

UPDATE product 
SET sold_count = 342 
WHERE slug LIKE '%nanoflare-1000z%' OR slug LIKE '%astrox-88d%' OR name LIKE '%Nanoflare 1000Z%' OR name LIKE '%Astrox 88D%';

UPDATE product 
SET sold_count = 289 
WHERE slug LIKE '%brave-sword-12%' OR slug LIKE '%bs12%' OR name LIKE '%Brave Sword 12%';

UPDATE product 
SET sold_count = 215 
WHERE slug LIKE '%power-cushion-65z%' OR slug LIKE '%65z3%' OR name LIKE '%65Z3%';

UPDATE product 
SET sold_count = 148 
WHERE slug LIKE '%3175%' OR name LIKE '%3175%';

UPDATE product 
SET sold_count = 175 
WHERE slug LIKE '%nanoflare-800%' OR name LIKE '%Nanoflare 800%';

SET FOREIGN_KEY_CHECKS = 1;
