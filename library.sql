-- Library database (practice data) for the ISBN question

CREATE TABLE book_catalogue (
  ISBN_no    VARCHAR(20) PRIMARY KEY,
  title      VARCHAR(100),
  publisher  VARCHAR(60),
  year       INT
);

INSERT INTO book_catalogue VALUES
('9789352921171', 'Data Structures Using Python',   'Oxford University Press', 2016),
('9789351343202', 'Database System Concepts',       'McGraw Hill',             2016),
('9789353333380', 'Operating System Concepts',      'Wiley',                   2016),
('9780131103627', 'The C Programming Language',     'Prentice Hall',           2004),
('9780262033848', 'Introduction to Algorithms',     'MIT Press',               2008),
('9788120340077', 'Computer Networks',              'PHI Learning',            2008),
('9789332549449', 'Software Engineering',           'Pearson',                 2012),
('9781491957660', 'Python for Data Analysis',       'O''Reilly',               2020),
('9789355421993', 'Learning SQL',                   'Shroff',                  2024);
