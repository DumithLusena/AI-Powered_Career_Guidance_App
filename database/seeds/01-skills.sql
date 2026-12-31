INSERT INTO skills (name, category) VALUES
  ('JavaScript', 'Programming'),
  ('TypeScript', 'Programming'),
  ('Python', 'Programming'),
  ('Java', 'Programming'),
  ('C#', 'Programming'),
  ('PHP', 'Programming'),
  ('Kotlin', 'Programming'),
  ('C++', 'Programming'),
  ('Bash', 'Programming'),
  ('HTML', 'Frontend'),
  ('CSS', 'Frontend'),
  ('React', 'Frontend'),
  ('Angular', 'Frontend'),
  ('Vue.js', 'Frontend'),
  ('Tailwind CSS', 'Frontend'),
  ('Bootstrap', 'Frontend'),
  ('Responsive Design', 'Frontend'),
  ('Node.js', 'Backend'),
  ('Express.js', 'Backend'),
  ('Spring Boot', 'Backend'),
  ('ASP.NET Core', 'Backend'),
  ('Laravel', 'Backend'),
  ('Django', 'Backend'),
  ('REST APIs', 'Backend'),
  ('GraphQL', 'Backend'),
  ('Authentication', 'Backend'),
  ('React Native', 'Mobile'),
  ('Flutter', 'Mobile'),
  ('Android Development', 'Mobile'),
  ('SQL', 'Database'),
  ('MySQL', 'Database'),
  ('PostgreSQL', 'Database'),
  ('MongoDB', 'Database'),
  ('Database Design', 'Database'),
  ('Git', 'Tools'),
  ('Postman', 'Tools'),
  ('Jira', 'Tools'),
  ('Figma', 'Tools'),
  ('Docker', 'Tools'),
  ('Linux', 'Tools'),
  ('CI/CD', 'Tools'),
  ('AWS', 'Cloud'),
  ('Azure', 'Cloud'),
  ('Google Cloud', 'Cloud'),
  ('Kubernetes', 'Cloud'),
  ('Testing', 'Testing'),
  ('Unit Testing', 'Testing'),
  ('Test Automation', 'Testing'),
  ('Selenium', 'Testing'),
  ('Test Case Design', 'Testing'),
  ('Excel', 'Data'),
  ('Power BI', 'Data'),
  ('Tableau', 'Data'),
  ('Pandas', 'Data'),
  ('NumPy', 'Data'),
  ('Data Visualization', 'Data'),
  ('Statistics', 'Data'),
  ('Machine Learning', 'Data'),
  ('Data Cleaning', 'Data'),
  ('Networking', 'Networking and support'),
  ('Troubleshooting', 'Networking and support'),
  ('Windows Administration', 'Networking and support'),
  ('Hardware', 'Networking and support'),
  ('Active Directory', 'Networking and support'),
  ('Cybersecurity', 'Networking and support'),
  ('User Research', 'Design'),
  ('Wireframing', 'Design'),
  ('Prototyping', 'Design'),
  ('UI Design', 'Design'),
  ('Accessibility', 'Design'),
  ('Communication', 'Professional'),
  ('Teamwork', 'Professional'),
  ('Problem Solving', 'Professional'),
  ('Agile', 'Professional'),
  ('Requirements Analysis', 'Professional'),
  ('Documentation', 'Professional'),
  ('Object-Oriented Programming', 'Professional'),
  ('Data Structures and Algorithms', 'Professional')
ON DUPLICATE KEY UPDATE category = VALUES(category);

INSERT INTO skill_aliases (skillId, alias)
SELECT s.id, a.alias
FROM (
  SELECT 'JavaScript' AS skill, 'js' AS alias
  UNION ALL SELECT 'JavaScript', 'es6'
  UNION ALL SELECT 'JavaScript', 'ecmascript'
  UNION ALL SELECT 'TypeScript', 'ts'
  UNION ALL SELECT 'Python', 'python3'
  UNION ALL SELECT 'Java', 'core java'
  UNION ALL SELECT 'C#', 'csharp'
  UNION ALL SELECT 'C#', 'c sharp'
  UNION ALL SELECT 'C++', 'cpp'
  UNION ALL SELECT 'Bash', 'shell scripting'
  UNION ALL SELECT 'Bash', 'shell'
  UNION ALL SELECT 'HTML', 'html5'
  UNION ALL SELECT 'CSS', 'css3'
  UNION ALL SELECT 'React', 'reactjs'
  UNION ALL SELECT 'React', 'react.js'
  UNION ALL SELECT 'Angular', 'angularjs'
  UNION ALL SELECT 'Vue.js', 'vue'
  UNION ALL SELECT 'Vue.js', 'vuejs'
  UNION ALL SELECT 'Tailwind CSS', 'tailwind'
  UNION ALL SELECT 'Tailwind CSS', 'tailwindcss'
  UNION ALL SELECT 'Responsive Design', 'responsive web design'
  UNION ALL SELECT 'Node.js', 'node'
  UNION ALL SELECT 'Node.js', 'nodejs'
  UNION ALL SELECT 'Express.js', 'express'
  UNION ALL SELECT 'Express.js', 'expressjs'
  UNION ALL SELECT 'Spring Boot', 'spring'
  UNION ALL SELECT 'Spring Boot', 'springboot'
  UNION ALL SELECT 'ASP.NET Core', 'asp.net'
  UNION ALL SELECT 'ASP.NET Core', '.net'
  UNION ALL SELECT 'ASP.NET Core', '.net core'
  UNION ALL SELECT 'REST APIs', 'rest'
  UNION ALL SELECT 'REST APIs', 'rest api'
  UNION ALL SELECT 'REST APIs', 'restful api'
  UNION ALL SELECT 'REST APIs', 'restful apis'
  UNION ALL SELECT 'REST APIs', 'api development'
  UNION ALL SELECT 'Authentication', 'jwt'
  UNION ALL SELECT 'Authentication', 'oauth'
  UNION ALL SELECT 'React Native', 'react-native'
  UNION ALL SELECT 'Android Development', 'android'
  UNION ALL SELECT 'Android Development', 'android studio'
  UNION ALL SELECT 'MySQL', 'my sql'
  UNION ALL SELECT 'PostgreSQL', 'postgres'
  UNION ALL SELECT 'MongoDB', 'mongo'
  UNION ALL SELECT 'MongoDB', 'mongo db'
  UNION ALL SELECT 'Database Design', 'data modelling'
  UNION ALL SELECT 'Database Design', 'data modeling'
  UNION ALL SELECT 'Database Design', 'er modelling'
  UNION ALL SELECT 'Git', 'github'
  UNION ALL SELECT 'Git', 'gitlab'
  UNION ALL SELECT 'Git', 'version control'
  UNION ALL SELECT 'Docker', 'docker compose'
  UNION ALL SELECT 'Linux', 'ubuntu'
  UNION ALL SELECT 'CI/CD', 'ci cd'
  UNION ALL SELECT 'CI/CD', 'github actions'
  UNION ALL SELECT 'CI/CD', 'jenkins'
  UNION ALL SELECT 'AWS', 'amazon web services'
  UNION ALL SELECT 'Azure', 'microsoft azure'
  UNION ALL SELECT 'Google Cloud', 'gcp'
  UNION ALL SELECT 'Google Cloud', 'google cloud platform'
  UNION ALL SELECT 'Kubernetes', 'k8s'
  UNION ALL SELECT 'Testing', 'software testing'
  UNION ALL SELECT 'Testing', 'manual testing'
  UNION ALL SELECT 'Unit Testing', 'jest'
  UNION ALL SELECT 'Unit Testing', 'junit'
  UNION ALL SELECT 'Test Automation', 'automation testing'
  UNION ALL SELECT 'Test Automation', 'automated testing'
  UNION ALL SELECT 'Selenium', 'selenium webdriver'
  UNION ALL SELECT 'Test Case Design', 'test cases'
  UNION ALL SELECT 'Test Case Design', 'test planning'
  UNION ALL SELECT 'Excel', 'microsoft excel'
  UNION ALL SELECT 'Excel', 'ms excel'
  UNION ALL SELECT 'Excel', 'spreadsheets'
  UNION ALL SELECT 'Power BI', 'powerbi'
  UNION ALL SELECT 'Data Visualization', 'data visualisation'
  UNION ALL SELECT 'Machine Learning', 'ml'
  UNION ALL SELECT 'Data Cleaning', 'data preprocessing'
  UNION ALL SELECT 'Networking', 'computer networks'
  UNION ALL SELECT 'Networking', 'tcp/ip'
  UNION ALL SELECT 'Troubleshooting', 'technical support'
  UNION ALL SELECT 'Windows Administration', 'windows'
  UNION ALL SELECT 'Windows Administration', 'windows server'
  UNION ALL SELECT 'Hardware', 'computer hardware'
  UNION ALL SELECT 'Cybersecurity', 'information security'
  UNION ALL SELECT 'Cybersecurity', 'cyber security'
  UNION ALL SELECT 'User Research', 'ux research'
  UNION ALL SELECT 'Wireframing', 'wireframes'
  UNION ALL SELECT 'Prototyping', 'prototypes'
  UNION ALL SELECT 'UI Design', 'ui/ux'
  UNION ALL SELECT 'UI Design', 'ui/ux design'
  UNION ALL SELECT 'UI Design', 'ux design'
  UNION ALL SELECT 'Accessibility', 'wcag'
  UNION ALL SELECT 'Communication', 'communication skills'
  UNION ALL SELECT 'Teamwork', 'team work'
  UNION ALL SELECT 'Teamwork', 'collaboration'
  UNION ALL SELECT 'Problem Solving', 'problem-solving'
  UNION ALL SELECT 'Problem Solving', 'analytical skills'
  UNION ALL SELECT 'Agile', 'scrum'
  UNION ALL SELECT 'Agile', 'agile methodology'
  UNION ALL SELECT 'Requirements Analysis', 'requirements gathering'
  UNION ALL SELECT 'Requirements Analysis', 'requirement analysis'
  UNION ALL SELECT 'Documentation', 'technical writing'
  UNION ALL SELECT 'Object-Oriented Programming', 'oop'
  UNION ALL SELECT 'Object-Oriented Programming', 'object oriented programming'
  UNION ALL SELECT 'Data Structures and Algorithms', 'dsa'
  UNION ALL SELECT 'Data Structures and Algorithms', 'algorithms'
  UNION ALL SELECT 'Data Structures and Algorithms', 'data structures'
) AS a
INNER JOIN skills s ON s.name = a.skill
ON DUPLICATE KEY UPDATE skillId = VALUES(skillId);
