-- Основная таблица постов
CREATE TABLE Posts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    author_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (author_id) REFERENCES Accounts(id)
);

-- Таблица новостей (расширяет Posts)
CREATE TABLE News (
    id INT PRIMARY KEY,
    source VARCHAR(255) NOT NULL,
    is_breaking BOOLEAN DEFAULT FALSE,
    published_at TIMESTAMP NULL,
    expiration_date DATE NULL,
    FOREIGN KEY (id) REFERENCES Posts(id) ON DELETE CASCADE
);

-- Таблица игр
CREATE TABLE Games (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    genre VARCHAR(100),
    release_date DATE,
    developer VARCHAR(255),
    price DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Связь аккаунтов с играми
CREATE TABLE Account_Games (
    account_id INT,
    game_id INT,
    purchased_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    play_time INT DEFAULT 0,
    last_played TIMESTAMP NULL,
    rating TINYINT CHECK (rating >= 1 AND rating <= 5),
    PRIMARY KEY (account_id, game_id),
    FOREIGN KEY (account_id) REFERENCES Accounts(id) ON DELETE CASCADE,
    FOREIGN KEY (game_id) REFERENCES Games(id) ON DELETE CASCADE
);