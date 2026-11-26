ALTER TABLE newsletter_subscriber
    ADD COLUMN topic VARCHAR(20) NOT NULL DEFAULT 'FLASH_SALE',
    DROP INDEX uk_newsletter_email,
    ADD UNIQUE KEY uk_newsletter_email_topic (email, topic),
    ADD KEY idx_newsletter_topic_confirmed (topic, confirmed_at);

CREATE TABLE product_news_item (
    product_id BIGINT NOT NULL,
    digest_date DATE NULL,
    PRIMARY KEY (product_id),
    KEY idx_product_news_date (digest_date),
    CONSTRAINT fk_product_news_product FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Existing products with a published status are not new arrivals.
INSERT INTO product_news_item (product_id)
SELECT id FROM product WHERE product_status <> 'DRAFT';

CREATE TABLE product_news_digest (
    digest_date DATE NOT NULL,
    prepared_at DATETIME(6) NULL,
    PRIMARY KEY (digest_date)
) ENGINE=InnoDB;

CREATE TABLE product_news_delivery (
    digest_date DATE NOT NULL,
    subscriber_id BIGINT NOT NULL,
    status VARCHAR(16) NOT NULL DEFAULT 'PENDING',
    attempted_at DATETIME(6) NULL,
    PRIMARY KEY (digest_date, subscriber_id),
    KEY idx_product_news_status (status, digest_date),
    CONSTRAINT fk_product_news_delivery_digest FOREIGN KEY (digest_date) REFERENCES product_news_digest(digest_date),
    CONSTRAINT fk_product_news_delivery_subscriber FOREIGN KEY (subscriber_id) REFERENCES newsletter_subscriber(id)
) ENGINE=InnoDB;
