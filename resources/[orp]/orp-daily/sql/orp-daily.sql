CREATE TABLE IF NOT EXISTS `orp_daily_streaks` (
  `char_id`     VARCHAR(32)  NOT NULL,
  `last_day`    INT          NOT NULL,
  `streak`      INT          NOT NULL DEFAULT 1,
  `best`        INT          NOT NULL DEFAULT 1,
  `total`       INT          NOT NULL DEFAULT 1,
  `updated_at`  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`char_id`),
  CONSTRAINT `chk_daily_counts` CHECK (`streak` >= 1 AND `best` >= `streak` AND `total` >= 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
