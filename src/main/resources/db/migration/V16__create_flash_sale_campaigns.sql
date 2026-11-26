CREATE TABLE flash_sale_campaigns (
    id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    starts_at DATETIME(6) NOT NULL,
    ends_at DATETIME(6) NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NULL,
    PRIMARY KEY (id),
    KEY idx_flash_sale_status_window (status, starts_at, ends_at)
) ENGINE=InnoDB;

CREATE TABLE flash_sale_items (
    id BIGINT NOT NULL AUTO_INCREMENT,
    campaign_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    sale_price DECIMAL(15,2) NOT NULL,
    quota INT NOT NULL,
    reserved_quantity INT NOT NULL DEFAULT 0,
    sold_quantity INT NOT NULL DEFAULT 0,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NULL,
    PRIMARY KEY (id),
    CONSTRAINT uk_flash_sale_campaign_product UNIQUE (campaign_id, product_id),
    CONSTRAINT fk_flash_sale_item_campaign FOREIGN KEY (campaign_id) REFERENCES flash_sale_campaigns (id),
    CONSTRAINT fk_flash_sale_item_product FOREIGN KEY (product_id) REFERENCES product (id),
    KEY idx_flash_sale_product (product_id),
    KEY idx_flash_sale_campaign (campaign_id)
) ENGINE=InnoDB;

ALTER TABLE order_items
    ADD COLUMN flash_sale_item_id BIGINT NULL,
    ADD COLUMN flash_sale_state VARCHAR(16) NULL,
    ADD CONSTRAINT fk_order_item_flash_sale FOREIGN KEY (flash_sale_item_id) REFERENCES flash_sale_items (id),
    ADD KEY idx_order_item_flash_sale (flash_sale_item_id);
