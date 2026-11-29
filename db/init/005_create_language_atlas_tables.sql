CREATE TABLE IF NOT EXISTS areas (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS languages (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS scripts (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT
);

CREATE TABLE IF NOT EXISTS language_areas (
  language_id BIGINT NOT NULL,
  area_id BIGINT NOT NULL,
  important BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (language_id, area_id),
  FOREIGN KEY (language_id) REFERENCES languages (id),
  FOREIGN KEY (area_id) REFERENCES areas (id)
);

CREATE TABLE IF NOT EXISTS language_scripts (
  language_id BIGINT NOT NULL,
  script_id BIGINT NOT NULL,
  PRIMARY KEY (language_id, script_id),
  FOREIGN KEY (language_id) REFERENCES languages (id),
  FOREIGN KEY (script_id) REFERENCES scripts (id)
);

CREATE TABLE IF NOT EXISTS language_relations (
  language_id BIGINT NOT NULL,
  related_language_id BIGINT NOT NULL,
  relation_type VARCHAR(7) NOT NULL,
  PRIMARY KEY (language_id, related_language_id),
  FOREIGN KEY (language_id) REFERENCES languages (id),
  FOREIGN KEY (related_language_id) REFERENCES languages (id),
  -- Store the smaller ID first so each pair appears once.
  CHECK (language_id < related_language_id),
  -- Age labels describe related_language_id relative to language_id.
  CHECK (relation_type IN ('close', 'distant', 'old', 'young'))
);

CREATE TABLE IF NOT EXISTS script_areas (
  script_id BIGINT NOT NULL,
  area_id BIGINT NOT NULL,
  important BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (script_id, area_id),
  FOREIGN KEY (script_id) REFERENCES scripts (id),
  FOREIGN KEY (area_id) REFERENCES areas (id)
);
