INSERT INTO role (name, description)
VALUES ('CHAT_GUEST', 'Guest chat only')
ON DUPLICATE KEY UPDATE name = name;
