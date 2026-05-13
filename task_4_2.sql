USE social_network_db;

DELIMITER $$
CREATE PROCEDURE add_user(
	IN p_username VARCHAR(50),
    IN p_password VARCHAR(255),
    IN p_email VARCHAR(100),
    OUT p_status_message VARCHAR(100)
)

BEGIN
	IF EXISTS (SELECT 1 FROM users WHERE email = p_email) THEN 
		SET p_status_message = 'Email đã được sử dụng!';
	ELSE 
		INSERT INTO users(username, password, email) VALUE (p_username,p_password,p_email);
        SET p_status_message = 'Người dùng đã được thêm thành công!';
	END IF;
END$$

DELIMITER ;

-- DROP PROCEDURE IF EXISTS add_user;

CALL add_user('newuser','123456','quocanh@gmail.com',@msg);
SELECT @msg;

-- REQ-04: Đăng bài viết mới 

DELIMITER $$
CREATE PROCEDURE add_new_posts(
	IN p_user_id INT,
    IN p_content VARCHAR(1000),
    OUT p_post_id INT
)

BEGIN
	INSERT INTO posts(user_id,content ) VALUE (p_user_id,p_content);
	SELECT 
		post_id
	INTO p_post_id FROM
		posts
	ORDER BY post_id DESC
	LIMIT 1;
    
    -- Cach 2 SET p_post_id = LAST_INSERT_ID(); de lay ra ID vua duoc tao bang auto_increment
END$$

DELIMITER ;

-- drop procedure if exists add_new_posts;
CALL add_new_posts(1,'Hôm nay học Stored Procedure',@new_post_id);
SELECT @new_post_id;

-- REQ-05: Lấy danh sách bạn bè phân trang 

DELIMITER $$
CREATE PROCEDURE search_friend(
	IN p_user_id INT,
    IN p_limit INT,
    IN p_offset INT
)

BEGIN
	SELECT
		 u.username, u.email
	FROM
		friends f
	JOIN
		users u ON u.user_id = f.friend_id
	WHERE
		f.user_id = p_user_id
	AND 
		f.status = 'accepted'
	LIMIT P_LIMIT OFFSET P_OFFSET;
END$$

DELIMITER ;
-- drop procedure if exists search_friend;
-- TC01: user 1 có 2 bạn accepted
CALL search_friend(1, 10, 0);