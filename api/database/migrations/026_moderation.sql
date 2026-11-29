-- Content moderation: moderators (listed in MODERATOR_EMAILS) can hide or delete stories,
-- delete comments and ban accounts. Signed-in users can report stories and comments.
ALTER TABLE users
  ADD COLUMN banned_at TIMESTAMP NULL,
  ADD COLUMN banned_reason VARCHAR(255) NULL;

ALTER TABLE posts
  ADD COLUMN hidden_at TIMESTAMP NULL,
  ADD COLUMN hidden_by_user_id BIGINT UNSIGNED NULL;

CREATE TABLE content_reports (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  reporter_user_id BIGINT UNSIGNED NOT NULL,
  target_type VARCHAR(10) NOT NULL,
  target_id BIGINT UNSIGNED NOT NULL,
  reason VARCHAR(20) NOT NULL,
  note VARCHAR(500) NULL,
  status VARCHAR(10) NOT NULL DEFAULT 'open',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  resolved_at TIMESTAMP NULL,
  resolved_by_user_id BIGINT UNSIGNED NULL,
  UNIQUE KEY uq_content_reports_reporter_target (reporter_user_id, target_type, target_id),
  INDEX idx_content_reports_open (status, target_type, target_id),
  CONSTRAINT fk_content_reports_reporter FOREIGN KEY (reporter_user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_content_reports_resolver FOREIGN KEY (resolved_by_user_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
