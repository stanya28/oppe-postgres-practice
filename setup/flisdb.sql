-- FLIS (Football League of India Simulation) database (practice data)

CREATE TABLE teams (
  team_id            VARCHAR(10) PRIMARY KEY,
  name               VARCHAR(80),
  city               VARCHAR(80),
  playground         VARCHAR(80),
  jersey_home_color  VARCHAR(80),
  jersey_away_color  VARCHAR(80)
);

CREATE TABLE players (
  player_id  VARCHAR(10) PRIMARY KEY,
  name       VARCHAR(80),
  dob        DATE,
  jersey_no  INTEGER,
  team_id    VARCHAR(10) REFERENCES teams (team_id)
);

CREATE TABLE managers (
  mgr_id   VARCHAR(10) PRIMARY KEY,
  name     VARCHAR(80),
  dob      DATE,
  team_id  VARCHAR(10) REFERENCES teams (team_id),
  since    DATE
);

CREATE TABLE referees (
  referee_id  VARCHAR(10) PRIMARY KEY,
  name        VARCHAR(80),
  dob         DATE
);

CREATE TABLE matches (
  match_num          VARCHAR(10) PRIMARY KEY,
  match_date         DATE,
  host_team_id       VARCHAR(10) REFERENCES teams (team_id),
  guest_team_id      VARCHAR(10) REFERENCES teams (team_id),
  host_team_score    INTEGER,
  guest_team_score   INTEGER
);

CREATE TABLE match_referees (
  match_num           VARCHAR(10) PRIMARY KEY REFERENCES matches (match_num),
  referee             VARCHAR(10) REFERENCES referees (referee_id),
  assistant_referee_1 VARCHAR(10) REFERENCES referees (referee_id),
  assistant_referee_2 VARCHAR(10) REFERENCES referees (referee_id),
  fourth_referee      VARCHAR(10) REFERENCES referees (referee_id)
);

INSERT INTO teams VALUES
('T0001', 'Mumbai Mavericks',   'Mumbai',    'Cooperage Ground',      'Blue',   'White'),
('T0002', 'Delhi Dynamos',      'Delhi',     'Ambedkar Stadium',      'Red',    'Black'),
('T0003', 'Amigos',             'Goa',       'Fatorda Stadium',       'Orange', 'Green'),
('T0004', 'Bengaluru Blasters', 'Bengaluru', 'Kanteerava Stadium',    'Navy',   'Yellow'),
('T0005', 'Kolkata Knights',    'Kolkata',   'Salt Lake Stadium',     'Maroon', 'Gold'),
('T0006', 'Chennai Chargers',   'Chennai',   'Nehru Stadium',         'Yellow', 'Blue');

INSERT INTO players VALUES
('P0001', 'Arjun Mehta',      '1998-03-14',  7, 'T0001'),
('P0002', 'Kabir Singh',      '1997-11-02', 10, 'T0001'),
('P0003', 'Rahul Bhatia',     '2000-06-21',  3, 'T0001'),
('P0004', 'Imran Khan',       '1996-01-09', 49, 'T0001'),
('P0005', 'Dev Patel',        '2001-08-30',  1, 'T0001'),
('P0006', 'Sandeep Rana',     '1999-04-17',  9, 'T0002'),
('P0007', 'Vikram Joshi',     '1995-12-25',  4, 'T0002'),
('P0008', 'Nikhil Kumar',     '2002-02-11', 11, 'T0002'),
('P0009', 'Aman Gupta',       '1998-07-07', 21, 'T0002'),
('P0010', 'Faizan Ali',       '2000-10-05',  5, 'T0002'),
('P0011', 'Joao Silva',       '1994-05-19', 49, 'T0003'),
('P0012', 'Carlos Mendes',    '1996-09-23',  8, 'T0003'),
('P0013', 'Pedro OLIVEIRA',   '1997-02-28', 17, 'T0003'),
('P0014', 'Ricardo Costa',    '1999-12-01',  6, 'T0003'),
('P0015', 'Luis Fernandes',   '2001-03-03',  2, 'T0003'),
('P0016', 'Ashwin Rao',       '1998-08-08', 14, 'T0004'),
('P0017', 'Tenzin Lepcha',    '2000-01-15', 23, 'T0004'),
('P0018', 'Manoj Pillai',     '1997-06-06', 12, 'T0004'),
('P0019', 'Siddharth Nair',   '1999-09-09', 19, 'T0004'),
('P0020', 'Harsh Vardhan',    '2002-04-04', 27, 'T0004'),
('P0021', 'Subhash Ghosh',    '1995-07-27', 15, 'T0005'),
('P0022', 'Arnab Saha',       '1998-11-11', 49, 'T0005'),
('P0023', 'Debjit Majumder',  '1996-02-14', 30, 'T0005'),
('P0024', 'Sourav Mondal',    '2000-12-12', 16, 'T0005'),
('P0025', 'Rohan Das',        '2001-05-25', 13, 'T0005'),
('P0026', 'Karthik Raja',     '1997-10-10', 18, 'T0006'),
('P0027', 'Vijay Kumar',      '1999-03-30', 22, 'T0006'),
('P0028', 'Senthil Murugan',  '1996-08-18', 25, 'T0006'),
('P0029', 'Anand Iyer',       '2000-07-04', 28, 'T0006'),
('P0030', 'Gokul Krishna',    '2002-01-26', 26, 'T0006'),
('P0031', 'Naveen Kumar',     '1999-02-02', 33, 'T0002'),
('P0032', 'Yash Thakur',      '2001-09-19', 31, 'T0004'),
('P0033', 'Zubair Ahmed',     '1998-04-24', 32, 'T0004'),
('P0034', 'Prakash Subramaniam', '1997-12-07', 34, 'T0006');

INSERT INTO managers VALUES
('M0001', 'Sanjay Sen',        '1975-04-12', 'T0001', '2021-06-01'),
('M0002', 'Ashley Westwood',   '1977-08-03', 'T0002', '2022-01-15'),
('M0003', 'Manolo Marquez',    '1969-10-21', 'T0003', '2020-07-01'),
('M0004', 'Gerard Zaragoza',   '1982-02-09', 'T0004', '2023-05-20'),
('M0005', 'Bibiano Fernandes', '1980-12-30', 'T0005', '2019-08-10'),
('M0006', 'Owen Coyle',        '1966-07-14', 'T0006', '2021-11-05');

INSERT INTO referees VALUES
('R0001', 'Kennedy Sapam',          '1985-02-14'),
('R0002', 'Asit Kumar Sarkar',      '1982-09-30'),
('R0003', 'Pranjal Banerjee',       '1988-05-05'),
('R0004', 'Rowan Arumughan',        '1986-11-23'),
('R0005', 'Crystal John',           '1990-03-17'),
('R0006', 'Venkatesh Ramachandran', '1984-07-08'),
('R0007', 'Santosh Kumar Jha',      '1987-01-29'),
('R0008', 'Harish Kundu',           '1991-06-12');

INSERT INTO matches VALUES
('M001', '2024-01-06', 'T0001', 'T0002', 2, 1),
('M002', '2024-01-13', 'T0003', 'T0005', 1, 1),
('M003', '2024-01-20', 'T0006', 'T0001', 0, 3),
('M004', '2024-01-27', 'T0004', 'T0002', 2, 2),
('M005', '2024-02-03', 'T0005', 'T0006', 3, 0),
('M006', '2024-02-10', 'T0002', 'T0003', 1, 2),
('M007', '2024-02-17', 'T0001', 'T0004', 1, 0),
('M008', '2024-02-24', 'T0003', 'T0006', 4, 2),
('M009', '2024-03-02', 'T0002', 'T0004', 0, 1),
('M010', '2024-03-09', 'T0005', 'T0001', 2, 2);

INSERT INTO match_referees VALUES
('M001', 'R0001', 'R0003', 'R0004', 'R0008'),
('M002', 'R0002', 'R0005', 'R0006', 'R0003'),
('M003', 'R0006', 'R0001', 'R0008', 'R0005'),
('M004', 'R0007', 'R0004', 'R0003', 'R0002'),
('M005', 'R0003', 'R0002', 'R0001', 'R0007'),
('M006', 'R0005', 'R0007', 'R0002', 'R0004'),
('M007', 'R0002', 'R0006', 'R0005', 'R0001'),
('M008', 'R0004', 'R0008', 'R0007', 'R0006'),
('M009', 'R0001', 'R0002', 'R0006', 'R0003'),
('M010', 'R0008', 'R0003', 'R0004', 'R0005');
