CREATE DATABASE IF NOT EXISTS igenius CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE igenius;

CREATE TABLE IF NOT EXISTS services (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  description TEXT,
  icon VARCHAR(20),
  sort_order INT NOT NULL DEFAULT 0,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS contact_messages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL,
  phone VARCHAR(20),
  subject VARCHAR(200),
  message TEXT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO services (title, description, icon, sort_order) VALUES
  ('Web Development', 'Responsive, fast and secure websites and web applications built with Vue, React and Nuxt.', '🌐', 1),
  ('Mobile App Development', 'Native and cross-platform mobile apps for Android and iOS with a focus on usability.', '📱', 2),
  ('Custom Software', 'Tailor-made business systems, dashboards and workflow automation.', '🧩', 3),
  ('Cloud & DevOps', 'Cloud setup, CI/CD pipelines, monitoring and infrastructure management.', '☁️', 4),
  ('UI/UX Design', 'User research, wireframes and interface design that people enjoy using.', '🎨', 5),
  ('Consulting & Support', 'Technology advisory, code reviews and ongoing maintenance for your products.', '🛠️', 6);
