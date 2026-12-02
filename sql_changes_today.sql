-- ============================================================
-- SQL CHANGES MADE TODAY (Update Live Database)
-- ============================================================
-- Run this snippet in your Supabase SQL Editor if you want to 
-- update your existing live database WITHOUT dropping tables.

-- 1. Update the admin password to Uniexo@2026a
UPDATE profiles 
SET password_hash = '$2b$10$f7Q78hPEi1eXTVxwTjVlJOaRhJEWAVjCd0YrJkM7NS47LZQEF8vsO' 
WHERE email = 'uniexo.in@gmail.com' AND role = 'admin';

-- 2. Clean up removed restriction columns if they were previously added
ALTER TABLE profiles DROP COLUMN IF EXISTS page_taken_down;
ALTER TABLE profiles DROP COLUMN IF EXISTS current_session_id;

