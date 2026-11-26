CREATE TABLE newsletter_subscriber (
    id BIGINT NOT NULL AUTO_INCREMENT,
    email VARCHAR(254) NOT NULL,
    confirmed_at DATETIME(6) NULL,
    confirm_hash CHAR(64) NULL,
    confirm_requested_at DATETIME(6) NULL,
    unsubscribe_token CHAR(36) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_newsletter_email (email),
    UNIQUE KEY uk_newsletter_confirm_hash (confirm_hash),
    UNIQUE KEY uk_newsletter_unsubscribe_token (unsubscribe_token)
) ENGINE=InnoDB;

CREATE TABLE flash_sale_email_schedule (
    campaign_id BIGINT NOT NULL,
    send_at DATETIME(6) NOT NULL,
    expanded_at DATETIME(6) NULL,
    PRIMARY KEY (campaign_id),
    KEY idx_flash_email_send_at (send_at),
    CONSTRAINT fk_email_schedule_campaign FOREIGN KEY (campaign_id) REFERENCES flash_sale_campaigns(id)
) ENGINE=InnoDB;

CREATE TABLE flash_sale_email_delivery (
    campaign_id BIGINT NOT NULL,
    subscriber_id BIGINT NOT NULL,
    status VARCHAR(16) NOT NULL DEFAULT 'PENDING',
    attempted_at DATETIME(6) NULL,
    PRIMARY KEY (campaign_id, subscriber_id),
    KEY idx_flash_delivery_status (status, campaign_id),
    CONSTRAINT fk_email_delivery_schedule FOREIGN KEY (campaign_id) REFERENCES flash_sale_email_schedule(campaign_id),
    CONSTRAINT fk_email_delivery_subscriber FOREIGN KEY (subscriber_id) REFERENCES newsletter_subscriber(id)
) ENGINE=InnoDB;
