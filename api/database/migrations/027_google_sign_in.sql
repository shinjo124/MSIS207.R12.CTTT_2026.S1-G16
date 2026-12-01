-- Sign in with Google instead of Clerk. Each account is linked to its Google subject ID ("sub").
-- clerk_user_id stays for old rows and seed data, but new Google accounts leave it empty.
ALTER TABLE users MODIFY COLUMN clerk_user_id VARCHAR(255) NULL;
ALTER TABLE users ADD COLUMN google_sub VARCHAR(255) NULL AFTER clerk_user_id;
ALTER TABLE users ADD UNIQUE KEY uq_users_google_sub (google_sub);
