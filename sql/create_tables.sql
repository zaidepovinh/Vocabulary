-- ==========================================
-- 1) TẠO DATABASE
-- ==========================================
CREATE DATABASE IF NOT EXISTS vocabulary_db;
USE vocabulary_db;

-- ==========================================
-- 2) USERS ─ (ĐĂNG KÝ, ĐĂNG NHẬP, PROFILE, ADMIN)
-- ==========================================
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    avatar VARCHAR(255) DEFAULT NULL,
    bio TEXT DEFAULT NULL,
    role ENUM('user','admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 3) SAVED WORDS ─ (LƯU TỪ VỰNG)
-- ==========================================
CREATE TABLE saved_words (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    word VARCHAR(100) NOT NULL,
    saved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ==========================================
-- 4) SEARCH HISTORY ─ (LỊCH SỬ TRA CỨU)
-- ==========================================
CREATE TABLE search_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    word VARCHAR(100) NOT NULL,
    searched_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ==========================================
-- 5) TOPICS ─ (CHỦ ĐỀ TỪ VỰNG)
-- ==========================================
CREATE TABLE topics (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 6) TOPIC WORDS ─ (TỪ TRONG CHỦ ĐỀ)
-- ==========================================
CREATE TABLE topic_words (
    id INT AUTO_INCREMENT PRIMARY KEY,
    topic_id INT NOT NULL,
    word VARCHAR(100) NOT NULL,
    FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE
);

-- ==========================================
-- 7) QUIZ RESULTS ─ (KẾT QUẢ QUIZ)
-- ==========================================
CREATE TABLE quiz_results (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    score INT NOT NULL,
    total_questions INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ==========================================
-- 8) LOCAL WORDS ─ (DỮ LIỆU OXFORD CSV IMPORT)
-- Dùng để: hiển thị nghĩa mà không cần API, flashcard theo chủ đề
-- ==========================================
CREATE TABLE local_words (
    id INT AUTO_INCREMENT PRIMARY KEY,
    word VARCHAR(100) NOT NULL,
    part_of_speech VARCHAR(50),
    ipa VARCHAR(100),
    audio_link VARCHAR(255),
    senses TEXT,
    level VARCHAR(10),
    oxford_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
