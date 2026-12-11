CREATE DATABASE IF NOT EXISTS mynewshub;
USE mynewshub;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS articles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    category_id INT,
    author VARCHAR(100) NOT NULL,
    image VARCHAR(255),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id)
        ON DELETE SET NULL
);

INSERT IGNORE INTO categories (name) VALUES
('Politics'),
('Sports'),
('Technology'),
('Entertainment'),
('Business'),
('Science');

INSERT INTO articles (title, category_id, author, image, content)
SELECT 'India Advances in Green Energy Mission',
       (SELECT id FROM categories WHERE name = 'Politics'),
       'My NewsHub', '',
       'India continues to expand solar, wind and renewable energy capacity across states to support cleaner power generation and long-term sustainability goals.'
WHERE NOT EXISTS (SELECT 1 FROM articles WHERE title = 'India Advances in Green Energy Mission');

INSERT INTO articles (title, category_id, author, image, content)
SELECT 'India''s Growth Story',
       (SELECT id FROM categories WHERE name = 'Business'),
       'My NewsHub', '',
       'Strong domestic demand, digital infrastructure and manufacturing investments continue to drive steady economic growth across key industries.'
WHERE NOT EXISTS (SELECT 1 FROM articles WHERE title = 'India''s Growth Story');

INSERT INTO articles (title, category_id, author, image, content)
SELECT 'Champion Team Wins',
       (SELECT id FROM categories WHERE name = 'Sports'),
       'My NewsHub', '',
       'An energetic final match ended with a decisive victory as the defending champions delivered a strong performance in front of home supporters.'
WHERE NOT EXISTS (SELECT 1 FROM articles WHERE title = 'Champion Team Wins');

INSERT INTO articles (title, category_id, author, image, content)
SELECT 'New Tech Innovations',
       (SELECT id FROM categories WHERE name = 'Technology'),
       'My NewsHub', '',
       'Developers and researchers are introducing smarter software tools and connected devices that make everyday work faster and more accessible.'
WHERE NOT EXISTS (SELECT 1 FROM articles WHERE title = 'New Tech Innovations');
