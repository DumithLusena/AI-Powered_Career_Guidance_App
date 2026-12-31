CREATE DATABASE IF NOT EXISTS careerpath
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE careerpath;

CREATE TABLE job_roles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100) NOT NULL UNIQUE,
  summary VARCHAR(255) NOT NULL,
  description TEXT,
  isActive TINYINT(1) NOT NULL DEFAULT 1,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE skills (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(80) NOT NULL UNIQUE,
  category VARCHAR(50) NOT NULL,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE skill_aliases (
  id INT AUTO_INCREMENT PRIMARY KEY,
  skillId INT NOT NULL,
  alias VARCHAR(80) NOT NULL UNIQUE,
  FOREIGN KEY (skillId) REFERENCES skills(id) ON DELETE CASCADE
);

CREATE TABLE role_skills (
  roleId INT NOT NULL,
  skillId INT NOT NULL,
  weight TINYINT UNSIGNED NOT NULL DEFAULT 1,
  requiredLevel ENUM('Beginner','Intermediate','Advanced') NOT NULL DEFAULT 'Beginner',
  PRIMARY KEY (roleId, skillId),
  FOREIGN KEY (roleId) REFERENCES job_roles(id) ON DELETE CASCADE,
  FOREIGN KEY (skillId) REFERENCES skills(id) ON DELETE CASCADE
);

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  fullName VARCHAR(120) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  passwordHash VARCHAR(255) NOT NULL,
  passwordChangedAt DATETIME NULL,
  university VARCHAR(150) NULL,
  degree VARCHAR(150) NULL,
  currentYear VARCHAR(20) NULL,
  graduationDate DATE NULL,
  targetRoleId INT NULL,
  goalDate DATE NULL,
  weeklyHours TINYINT UNSIGNED NOT NULL DEFAULT 5,
  learningStyle VARCHAR(50) NOT NULL DEFAULT 'Hands-on projects',
  notificationsEnabled TINYINT(1) NOT NULL DEFAULT 1,
  reminderTime TIME NOT NULL DEFAULT '18:00:00',
  termsAcceptedAt DATETIME NOT NULL,
  aiConsentAt DATETIME NULL,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (targetRoleId) REFERENCES job_roles(id) ON DELETE SET NULL
);

CREATE TABLE password_resets (
  id INT AUTO_INCREMENT PRIMARY KEY,
  userId INT NOT NULL,
  codeHash VARCHAR(255) NOT NULL,
  attempts TINYINT UNSIGNED NOT NULL DEFAULT 0,
  expiresAt DATETIME NOT NULL,
  usedAt DATETIME NULL,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE user_skills (
  userId INT NOT NULL,
  skillId INT NOT NULL,
  level ENUM('Beginner','Intermediate','Advanced') NOT NULL DEFAULT 'Beginner',
  progress TINYINT UNSIGNED NOT NULL DEFAULT 0,
  source ENUM('manual','cv','roadmap') NOT NULL DEFAULT 'manual',
  updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (userId, skillId),
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (skillId) REFERENCES skills(id) ON DELETE CASCADE
);

CREATE TABLE cvs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  userId INT NOT NULL,
  originalName VARCHAR(255) NOT NULL,
  storedName VARCHAR(255) NOT NULL,
  fileSize INT UNSIGNED NOT NULL,
  redactedText MEDIUMTEXT NOT NULL,
  uploadedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_cvs_user (userId, uploadedAt),
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE cv_analyses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cvId INT NOT NULL,
  score TINYINT UNSIGNED NOT NULL,
  summary TEXT NOT NULL,
  atsPassed TINYINT(1) NOT NULL DEFAULT 0,
  suggestions JSON NOT NULL,
  experience JSON NULL,
  modelName VARCHAR(80) NOT NULL,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (cvId) REFERENCES cvs(id) ON DELETE CASCADE
);

CREATE TABLE cv_skills (
  id INT AUTO_INCREMENT PRIMARY KEY,
  analysisId INT NOT NULL,
  skillId INT NULL,
  rawName VARCHAR(80) NOT NULL,
  FOREIGN KEY (analysisId) REFERENCES cv_analyses(id) ON DELETE CASCADE,
  FOREIGN KEY (skillId) REFERENCES skills(id) ON DELETE SET NULL
);

CREATE TABLE learning_resources (
  id INT AUTO_INCREMENT PRIMARY KEY,
  skillId INT NOT NULL,
  title VARCHAR(200) NOT NULL,
  provider VARCHAR(100) NOT NULL,
  url VARCHAR(500) NOT NULL,
  type VARCHAR(50) NOT NULL,
  level ENUM('Beginner','Intermediate','Advanced') NOT NULL DEFAULT 'Beginner',
  durationMinutes SMALLINT UNSIGNED NOT NULL,
  description TEXT NOT NULL,
  learningPoints JSON NULL,
  practiceTask VARCHAR(500) NULL,
  FOREIGN KEY (skillId) REFERENCES skills(id) ON DELETE CASCADE
);

CREATE TABLE project_ideas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  roleId INT NOT NULL,
  title VARCHAR(150) NOT NULL,
  description TEXT NOT NULL,
  skills JSON NOT NULL,
  level ENUM('Beginner','Intermediate','Advanced') NOT NULL DEFAULT 'Beginner',
  minHours TINYINT UNSIGNED NOT NULL,
  maxHours TINYINT UNSIGNED NOT NULL,
  FOREIGN KEY (roleId) REFERENCES job_roles(id) ON DELETE CASCADE
);

CREATE TABLE roadmaps (
  id INT AUTO_INCREMENT PRIMARY KEY,
  userId INT NOT NULL,
  roleId INT NOT NULL,
  totalWeeks TINYINT UNSIGNED NOT NULL,
  isActive TINYINT(1) NOT NULL DEFAULT 1,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_roadmaps_user (userId, isActive),
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (roleId) REFERENCES job_roles(id)
);

CREATE TABLE roadmap_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  roadmapId INT NOT NULL,
  moduleOrder TINYINT UNSIGNED NOT NULL,
  moduleTitle VARCHAR(150) NOT NULL,
  startWeek TINYINT UNSIGNED NOT NULL,
  endWeek TINYINT UNSIGNED NOT NULL,
  itemOrder TINYINT UNSIGNED NOT NULL,
  resourceId INT NULL,
  projectId INT NULL,
  completedAt DATETIME NULL,
  INDEX idx_items_order (roadmapId, moduleOrder, itemOrder),
  FOREIGN KEY (roadmapId) REFERENCES roadmaps(id) ON DELETE CASCADE,
  FOREIGN KEY (resourceId) REFERENCES learning_resources(id) ON DELETE SET NULL,
  FOREIGN KEY (projectId) REFERENCES project_ideas(id) ON DELETE SET NULL
);

CREATE TABLE activity_log (
  id INT AUTO_INCREMENT PRIMARY KEY,
  userId INT NOT NULL,
  type ENUM('cv','lesson','project','interview') NOT NULL,
  referenceId INT NULL,
  minutes SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_activity_user (userId, createdAt),
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE readiness_history (
  userId INT NOT NULL,
  recordedOn DATE NOT NULL,
  cvScore TINYINT UNSIGNED NOT NULL DEFAULT 0,
  skillScore TINYINT UNSIGNED NOT NULL DEFAULT 0,
  interviewScore TINYINT UNSIGNED NOT NULL DEFAULT 0,
  readiness TINYINT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (userId, recordedOn),
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE interview_sessions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  userId INT NOT NULL,
  roleId INT NOT NULL,
  category ENUM('Technical','Behavioral','HR') NOT NULL,
  difficulty ENUM('Beginner','Intermediate','Advanced') NOT NULL,
  mode ENUM('text','voice') NOT NULL DEFAULT 'text',
  status ENUM('active','paused','completed') NOT NULL DEFAULT 'active',
  totalQuestions TINYINT UNSIGNED NOT NULL DEFAULT 7,
  currentQuestion TINYINT UNSIGNED NOT NULL DEFAULT 1,
  startedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  endedAt DATETIME NULL,
  INDEX idx_sessions_user (userId, startedAt),
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (roleId) REFERENCES job_roles(id)
);

CREATE TABLE interview_messages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  sessionId INT NOT NULL,
  sender ENUM('interviewer','user') NOT NULL,
  questionNumber TINYINT UNSIGNED NOT NULL,
  isFollowUp TINYINT(1) NOT NULL DEFAULT 0,
  content TEXT NOT NULL,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_messages_session (sessionId, id),
  FOREIGN KEY (sessionId) REFERENCES interview_sessions(id) ON DELETE CASCADE
);

CREATE TABLE interview_feedback (
  id INT AUTO_INCREMENT PRIMARY KEY,
  sessionId INT NOT NULL UNIQUE,
  overallScore TINYINT UNSIGNED NOT NULL,
  strengths JSON NOT NULL,
  improvements JSON NOT NULL,
  questionFeedback JSON NOT NULL,
  nextSteps JSON NOT NULL,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (sessionId) REFERENCES interview_sessions(id) ON DELETE CASCADE
);

CREATE TABLE notifications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  userId INT NOT NULL,
  type ENUM('insight','streak','cv','learning') NOT NULL,
  title VARCHAR(150) NOT NULL,
  message VARCHAR(500) NOT NULL,
  isRead TINYINT(1) NOT NULL DEFAULT 0,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_notifications_user (userId, isRead, createdAt),
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
);

SHOW TABLES;
