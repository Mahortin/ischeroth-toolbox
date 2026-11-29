-- Create attributes table
CREATE TABLE IF NOT EXISTS attributes (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  short_name VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  value INTEGER NOT NULL,
  increased BOOLEAN NOT NULL
);

-- Create skills table
CREATE TABLE IF NOT EXISTS skills (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  value INTEGER NOT NULL,
  increased BOOLEAN NOT NULL,
  skill_group VARCHAR(255) NOT NULL,
  divisor INTEGER NOT NULL,
  attributes VARCHAR(255) NOT NULL
);
