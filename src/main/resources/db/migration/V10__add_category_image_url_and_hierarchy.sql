-- V10: Add image_url to category table and structure categories hierarchy

ALTER TABLE category ADD COLUMN image_url VARCHAR(1024) NULL AFTER display_order;

-- Ensure Parent Categories
INSERT INTO category (id, name, slug, parent_id, display_order, image_url, created_at, updated_at)
VALUES (16, 'Trang phục & Khác', 'trang-phuc-khac', NULL, 5, 'https://cdn.shopvnb.com/uploads/gallery/ao-cau-long-beyono-top-cl25-nam-trang-chinh-hang_1789761214.webp', NOW(), NOW())
ON DUPLICATE KEY UPDATE 
    name = VALUES(name), 
    slug = VALUES(slug), 
    parent_id = VALUES(parent_id), 
    display_order = VALUES(display_order), 
    image_url = VALUES(image_url),
    updated_at = NOW();

UPDATE category SET 
    name = 'Vợt cầu lông', 
    slug = 'vot-cau-long', 
    parent_id = NULL, 
    display_order = 1, 
    image_url = 'https://cdn.shopvnb.com/uploads/gallery/vot-cau-long-yonex-astrox-99-pro-trang-ma-jp_1695687382.webp'
WHERE id = 1;

UPDATE category SET 
    name = 'Giày cầu lông', 
    slug = 'giay-cau-long', 
    parent_id = NULL, 
    display_order = 2, 
    image_url = 'https://cdn.shopvnb.com/uploads/san_pham/giay-cau-long-yonex-shb-65z3-wide-xanh-navy-new-2022-2.webp'
WHERE id = 2;

UPDATE category SET 
    name = 'Balo & Túi cầu lông', 
    slug = 'balo-tui-cau-long', 
    parent_id = NULL, 
    display_order = 3, 
    image_url = 'https://cdn.shopvnb.com/uploads/san_pham/tui-cau-long-yonex-ba92231-gc_1740799460.webp'
WHERE id = 3;

UPDATE category SET 
    name = 'Phụ kiện cầu lông', 
    slug = 'phu-kien-cau-long', 
    parent_id = NULL, 
    display_order = 4, 
    image_url = 'https://cdn.shopvnb.com/uploads/san_pham/ong-cau-long-yonex-as50-1.webp'
WHERE id = 4;

-- Ensure Sub Categories
UPDATE category SET name = 'Vợt thiên công', slug = 'vot-thien-cong', parent_id = 1, display_order = 1, image_url = 'https://cdn.shopvnb.com/uploads/san_pham/vot-cau-long-yonex-astrox-100zz-kurenai-do-new-2021-5.webp' WHERE id = 5;
UPDATE category SET name = 'Vợt công thủ toàn diện', slug = 'vot-cong-thu-toan-dien', parent_id = 1, display_order = 2, image_url = 'https://cdn.shopvnb.com/uploads/san_pham/vot-cau-long-yonex-arcsaber-11-pro-chinh-hang-1.webp' WHERE id = 6;
UPDATE category SET name = 'Vợt phản tạt thủ tốc độ', slug = 'vot-phan-tat-thu-toc-do', parent_id = 1, display_order = 3, image_url = 'https://cdn.shopvnb.com/uploads/gallery/vot-cau-long-yonex-nanoflare-1000z-chinh-hang_1724879816.webp' WHERE id = 7;

UPDATE category SET name = 'Giày chuyên dụng đệm êm', slug = 'giay-chuyen-dung-dem-em', parent_id = 2, display_order = 1, image_url = 'https://cdn.shopvnb.com/uploads/san_pham/giay-cau-long-yonex-shb-65z3-wide-xanh-navy-new-2022-2.webp' WHERE id = 8;
UPDATE category SET name = 'Giày tốc độ siêu nhẹ', slug = 'giay-toc-do-sieu-nhe', parent_id = 2, display_order = 2, image_url = 'https://cdn.shopvnb.com/uploads/san_pham/giay-cau-long-yonex-aerus-z2-men-cam-hong-chinh-hang-2.webp' WHERE id = 9;
UPDATE category SET name = 'Giày form chân bè Wide', slug = 'giay-form-chan-be-wide', parent_id = 2, display_order = 3, image_url = 'https://cdn.shopvnb.com/uploads/san_pham/giay-cau-long-victor-p9200-ntd_1793842400.webp' WHERE id = 10;

UPDATE category SET name = 'Balo cầu lông đa năng', slug = 'balo-cau-long-da-nang', parent_id = 3, display_order = 1, image_url = 'https://cdn.shopvnb.com/uploads/san_pham/balo-cau-long-yonex-ba92212sex-do-chinh-hang-1.webp' WHERE id = 11;
UPDATE category SET name = 'Túi vợt chuyên nghiệp 6-9 ngăn', slug = 'tui-vot-chuyen-nghiep', parent_id = 3, display_order = 2, image_url = 'https://cdn.shopvnb.com/uploads/san_pham/tui-cau-long-victor-br-9611-lzj-den-limited-2.webp' WHERE id = 12;

UPDATE category SET name = 'Quả cầu lông thi đấu', slug = 'qua-cau-long-thi-dau', parent_id = 4, display_order = 1, image_url = 'https://cdn.shopvnb.com/uploads/san_pham/ong-cau-long-yonex-as50-1.webp' WHERE id = 13;
UPDATE category SET name = 'Cước đan vợt', slug = 'cuoc-dan-vot', parent_id = 4, display_order = 2, image_url = 'https://cdn.shopify.com/s/files/1/1238/5608/products/yonex-bg-66-ultimax-badminton-string-1.jpg' WHERE id = 14;
UPDATE category SET name = 'Quấn cán vợt', slug = 'quan-can-vot', parent_id = 4, display_order = 3, image_url = 'https://cdn.shopvnb.com/uploads/gallery/2quan-can-yonex-xin-ac102-30-ex-tui-2-cuon_1784161474.webp' WHERE id = 15;
