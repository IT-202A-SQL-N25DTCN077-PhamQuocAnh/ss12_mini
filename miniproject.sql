CREATE DATABASE social_network_db;

USE social_network_db;

-- 1. Users
CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. Posts
CREATE TABLE Posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE 
);

CREATE INDEX idx_post_created_at ON posts(created_at);

-- 3. Comments
CREATE TABLE Comments (
    comment_id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (post_id) REFERENCES Posts(post_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE  
);

-- 4. Friends
CREATE TABLE Friends (
    user_id INT NOT NULL,
    friend_id INT NOT NULL,
    status VARCHAR(20) NOT NULL,

    PRIMARY KEY (user_id, friend_id),

    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (friend_id) REFERENCES Users(user_id) ON DELETE CASCADE  ,

    CHECK (status IN ('pending', 'accepted')),
    CHECK (user_id <> friend_id)
);

-- 5. Likes
CREATE TABLE Likes (
    user_id INT NOT NULL,
    post_id INT NOT NULL,

    PRIMARY KEY (user_id, post_id),

    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE  ,
    FOREIGN KEY (post_id) REFERENCES Posts(post_id)
);

-- insert du lieu
-- USERS
INSERT INTO users (username, password, email) VALUES
('anhdev', 'hashed_123', 'anhdev@gmail.com'),
('binhnguyen', 'hashed_456', 'binh@gmail.com'),
('chile', 'hashed_789', 'chi@gmail.com'),
('dungtran', 'hashed_abc', 'dung@gmail.com');

-- POSTS
INSERT INTO posts (user_id, content) VALUES
(1, 'Xin chào mọi người, đây là bài viết đầu tiên của tôi.'),
(1, 'Hôm nay học MySQL View và Stored Procedure.'),
(2, 'Ai đang học lập trình CSDL không?'),
(3, 'Bài viết này chưa có tương tác nào.');

-- COMMENTS
INSERT INTO comments (post_id, user_id, content) VALUES
(1, 2, 'Bài viết hay quá!'),
(1, 3, 'Chào mừng bạn đến với mạng xã hội.'),
(2, 2, 'Mình cũng đang học phần này.'),
(3, 1, 'Có mình đang học nè.');

-- LIKES
INSERT INTO likes (user_id, post_id) VALUES
(2, 1),
(3, 1),
(4, 1),
(2, 2),
(1, 3);

-- FRIENDS
INSERT INTO friends (user_id, friend_id, status) VALUES
(1, 2, 'accepted'),
(1, 3, 'accepted'),
(1, 4, 'pending'),
(2, 3, 'accepted'),
(3, 4, 'pending');
