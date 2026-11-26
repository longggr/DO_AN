-- ============================================================
-- V15: Lưu vết hành trình vận đơn GHN (từng mốc kho / bưu cục)
-- Dữ liệu được ghi nhận từ Webhook GHN (trường Warehouse, Time, Status...)
-- ============================================================

SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS shipment_tracking_events (
    id BIGINT NOT NULL AUTO_INCREMENT,
    created_at DATETIME(6) NOT NULL,
    updated_at DATETIME(6) NULL,
    shipment_id BIGINT NOT NULL,
    status VARCHAR(50) NULL,
    status_name VARCHAR(150) NULL,
    warehouse VARCHAR(255) NULL,
    description VARCHAR(500) NULL,
    reason VARCHAR(500) NULL,
    event_time DATETIME(6) NOT NULL,
    PRIMARY KEY (id),
    KEY idx_shipment_tracking_events_shipment (shipment_id, event_time),
    CONSTRAINT fk_shipment_tracking_events_shipment FOREIGN KEY (shipment_id) REFERENCES shipments (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
