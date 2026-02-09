--1--
SELECT * 
FROM messages
WHERE classroom_id = 1
ORDER BY created_at DESC
LIMIT 3;


-- π_message_id, classroom_id, sender_id, title, content, created_at (
--     σ_classroom_id=1 ∧ sender_role='teacher' (MESSAGES ⨝ USERS)
-- )
-- τ_created_at_DESC
-- LIMIT 3


---2

WITH RECURSIVE  allpost AS (
    SELECT post_id, classroom_id, author_id, parent_post_id, title, content, created_at
    FROM posts
    WHERE author_id = 1 AND parent_post_id IS NULL

    UNION ALL

    SELECT p.post_id, p.classroom_id, p.author_id, p.parent_post_id, p.title, p.content, p.created_at
    FROM posts p
    INNER JOIN allpost dt ON p.parent_post_id = dt.post_id
)
SELECT *
FROM allpost
ORDER BY created_at;


-- π_post_id, classroom_id, author_id, parent_post_id, title, content, created_at (
--     σ_author_id=1 ∧ parent_post_id IS NULL (
--         POSTS ⨝ POSTS AS replies
--     )
-- )




--3

SELECT u.user_id, u.username
FROM users u
JOIN group_user gu ON u.user_id = gu.user_id
JOIN groups g ON g.group_id = gu.group_id
WHERE g.group_id = 1
  AND u.role = 'student';


-- π_user_id, username (
--     σ_group_id=1 ∧ role='student' (
--         USERS ⨝ GROUP_USER ⨝ GROUPS
--     )
-- )



--4
SELECT COUNT(*) 
FROM groups;


-- γ_count(group_id) (GROUPS)
