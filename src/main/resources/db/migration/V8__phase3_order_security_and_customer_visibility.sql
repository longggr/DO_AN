-- ============================================================
-- V8__phase3_order_security_and_customer_visibility.sql
-- Giai đoạn 3: Phân quyền hiển thị tin nhắn (Admin Summary riêng tư) và Lý do Handoff
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 1. Bổ sung cờ visible_to_customer vào bảng chat_messages để lưu tin tóm tắt SYSTEM chỉ Admin thấy
ALTER TABLE chat_messages
    ADD COLUMN visible_to_customer BOOLEAN NOT NULL DEFAULT TRUE AFTER is_read;

CREATE INDEX idx_chat_messages_visible_cust ON chat_messages (conversation_id, visible_to_customer, created_at DESC);

-- 2. Bổ sung cột handoff_reason vào bảng conversations để lưu vết lý do chuyển giao người
ALTER TABLE conversations
    ADD COLUMN handoff_reason VARCHAR(100) NULL AFTER handler_mode;

CREATE INDEX idx_conversations_handoff_reason ON conversations (handoff_reason);

SET FOREIGN_KEY_CHECKS = 1;

