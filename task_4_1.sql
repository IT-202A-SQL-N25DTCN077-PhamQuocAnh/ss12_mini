USE social_network_db;
-- 4.1 Truy vấn & Phân quyền (Views)
-- REQ-01: Hiển thị hồ sơ người dùng an toàn
CREATE VIEW vw_UserInfo AS
    SELECT 
        user_id, username, email, created_at
    FROM
        users;
-- select * from vw_UserInfo;
-- REQ-02: Báo cáo tương tác bài viết
-- drop view vw_PostStatistics;
CREATE VIEW vw_PostStatistics AS
    SELECT 
        p.post_id,
        u.username,
        p.content,
        COUNT(distinct cmt.comment_id) AS "Total Comments",
        COUNT(distinct l.user_id) AS "Total Likes"
    FROM
        posts p
			JOIN
         users u ON p.user_id = u.user_id
            LEFT JOIN
        comments cmt ON cmt.post_id = p.post_id
            LEFT JOIN
        likes l ON l.post_id = p.post_id
    GROUP BY p.post_id , u.username;
    
SELECT 
    *
FROM
    vw_PostStatistics;