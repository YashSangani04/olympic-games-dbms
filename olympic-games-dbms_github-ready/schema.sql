-- Olympic Games DBMS schema
-- Generated from original assignment files (sanitised)

SET FOREIGN_KEY_CHECKS=0;

DROP TABLE IF EXISTS Collected;
DROP TABLE IF EXISTS Total_Medals;
DROP TABLE IF EXISTS Medals;
DROP TABLE IF EXISTS Events;
DROP TABLE IF EXISTS Venues;
DROP TABLE IF EXISTS Coach;
DROP TABLE IF EXISTS athletes;
DROP TABLE IF EXISTS Teams;
DROP TABLE IF EXISTS Country;
SET FOREIGN_KEY_CHECKS=1;

CREATE TABLE Country (
  country_code VARCHAR(10) PRIMARY KEY NOT NULL COMMENT 'Unique ID for each Country',
  country_name VARCHAR(100) COMMENT 'Name of The Country',
  tag VARCHAR(50)
) COMMENT = 'Detail of the Country';
CREATE TABLE Teams (
  team_id VARCHAR(50) PRIMARY KEY NOT NULL COMMENT 'Unique id for each team',
  team_name VARCHAR(255) NOT NULL COMMENT 'Name of the TEAM',
  country_code VARCHAR(15) NOT NULL COMMENT 'Country Code of the Country represented by the TEAM' ,
  country VARCHAR(100) NOT NULL,
  num_athletes INT NOT NULL,
  sports_name VARCHAR(50) NOT NULL COMMENT 'Name of the sport of the team',
  events VARCHAR(50),
  CONSTRAINT fk_country_team FOREIGN KEY (country_code) 
      REFERENCES Country(country_code) 
      ON DELETE CASCADE 
      ON UPDATE RESTRICT
)COMMENT = 'TABLE FOR TEAM ENTITY';
CREATE TABLE athletes (
  athlete_id VARCHAR(50) PRIMARY KEY NOT NULL COMMENT 'Unique identifier of the Athlete',
  athlete_name VARCHAR(250) NOT NULL COMMENT 'Name of the Athlete',
  athlete_gender VARCHAR(15) COMMENT 'Gender of an Athlete',
  country_code VARCHAR(15) NOT NULL COMMENT 'SHORT-FORM OF THE COUNTRY IMPORTED FROM COUNTRY Table',
  country VARCHAR(100) NOT NULL COMMENT ' Name of the Country Represented by the Athlete',
  sports_name VARCHAR(100) NOT NULL COMMENT 'Name of the sport participated by athlete',
  events VARCHAR(100) NOT NULL COMMENT 'Name of the event',
  birth_date DATE NOT NULL COMMENT 'Birthdate of the athlete',
  coach VARCHAR(250) COMMENT 'Name of the coach of the athlete IF ANY',
  team_id VARCHAR(50) COMMENT 'Team_id imported from Teams Table',
  CONSTRAINT fk_team_athlete FOREIGN KEY (team_id) 
      REFERENCES Teams(team_id) 
      ON DELETE CASCADE 
      ON UPDATE RESTRICT,
  CONSTRAINT fk_country_athlete FOREIGN KEY (country_code) 
      REFERENCES Country(country_code) 
      ON DELETE CASCADE 
      ON UPDATE RESTRICT
) COMMENT = 'Table holding the details of Athletes';
CREATE TABLE Coach (
  coach_id INT PRIMARY KEY NOT NULL COMMENT 'Unique idntity provide to each coach',
  coach_name VARCHAR(250) NOT NULL COMMENT 'Name of the Coach',
  gender VARCHAR(10) NOT NULL COMMENT 'Gender of the Coach',
  team_id VARCHAR(50) COMMENT 'Team id if the coach is supporting any teams',
  sports_name VARCHAR(100),
  country_code VARCHAR(15) NOT NULL,
  country VARCHAR(100) NOT NULL COMMENT 'Name of Country of the Coach',
  CONSTRAINT fk_team_coach FOREIGN KEY (team_id) 
      REFERENCES Teams(team_id) 
      ON DELETE CASCADE 
      ON UPDATE RESTRICT,
  CONSTRAINT fk_country_coach FOREIGN KEY (country_code) 
      REFERENCES Country(country_code) 
      ON DELETE CASCADE 
) COMMENT = 'Table Storing the Data of ALL COACHES of country INDIA & Australia';
CREATE TABLE Venues (
  venue_name VARCHAR(255) PRIMARY KEY NOT NULL COMMENT 'Name of the VENUE',
  start_date DATETIME NOT NULL COMMENT 'STARTING DATE and TIME',
  v_tag VARCHAR(100) UNIQUE NOT NULL COMMENT 'VENUE TAG'
) COMMENT = 'TABLE WITH THE STORED DATA OF VENUES of tHE olympics 2024';
CREATE TABLE Events (
  event_name VARCHAR(255) NOT NULL COMMENT 'Name of the EVENT',
  venue_name VARCHAR(255) NOT NULL COMMENT 'Name of the Venue, the event is organised',
  start_dt DATETIME NOT NULL COMMENT 'START TIME OF THE EVENT',
  end_dt DATETIME NOT NULL COMMENT 'END TIME OF THE EVENT',
  sport VARCHAR(100) NOT NULL COMMENT 'Name of the sport to be played at the Event',
  sport_code VARCHAR(10) NOT NULL COMMENT 'Code of that Sport',
  coach_id INT NOT NULL COMMENT 'Coach id of the coach attending the event',
  CONSTRAINT pk_event PRIMARY KEY  (event_name, sport, end_dt),
  CONSTRAINT fk_venue_event FOREIGN KEY (venue_name) 
      REFERENCES Venues(venue_name) 
      ON DELETE CASCADE 
      ON UPDATE RESTRICT,
  CONSTRAINT fk_coach_event FOREIGN KEY (coach_id) 
      REFERENCES Coach(coach_id) 
      ON DELETE CASCADE 
      ON UPDATE RESTRICT
) COMMENT = 'This Table stored the information of the EVENTS of the Olympics 2024';
CREATE TABLE Medals (
  m_date DATE NOT NULL COMMENT 'Date when the medal was awarded',
  m_type VARCHAR(50) NOT NULL COMMENT 'Type of the medal (Gold, Silver, Bronze)',
  winner_name VARCHAR(255) NOT NULL COMMENT 'Name of the medal winner',
  m_id VARCHAR(50) PRIMARY KEY NOT NULL COMMENT 'ID of the winner or team (Foreign Key from Athletes)',
  sport VARCHAR(100) NOT NULL COMMENT 'Sport name of the medal awarded',
  event VARCHAR(255) NOT NULL COMMENT 'Event in which the medal was won',
  CONSTRAINT fk_athlete_medal FOREIGN KEY (m_id)
      REFERENCES athletes(athlete_id)
      ON DELETE CASCADE
      ON UPDATE RESTRICT
) COMMENT = 'This table stores information about medals won at the Olympics 2024';
CREATE TABLE Total_Medals (
  country_code VARCHAR(10) NOT NULL COMMENT 'Country code, imported as primary and foreign key',
  country_name VARCHAR(255) NOT NULL COMMENT 'Name of the country',
  Gold_Medals INT NOT NULL COMMENT 'Number of gold medals won by the country',
  Silver_Medals INT NOT NULL COMMENT 'Number of silver medals won by the country',
  Bronze_Medals INT NOT NULL COMMENT 'Number of bronze medals won by the country',
  Total_Medals INT NOT NULL COMMENT 'Total number of medals won by the country',
  CONSTRAINT pk_country PRIMARY KEY (country_code),
  CONSTRAINT fk_country_code FOREIGN KEY (country_code)
      REFERENCES Country(country_code)
      ON DELETE CASCADE
      ON UPDATE RESTRICT
) COMMENT = 'This table stores the total medals tally for each country in the Olympics 2024';
CREATE TABLE Collected (
  team_id VARCHAR(50) NOT NULL COMMENT 'ID of the team that won the medal',
  medal_type VARCHAR(50) NOT NULL COMMENT 'Type of the medal (Gold, Silver, Bronze)',
  CONSTRAINT pk_team_medal PRIMARY KEY (team_id, medal_type),
  CONSTRAINT fk_team_id FOREIGN KEY (team_id)
      REFERENCES Teams(team_id)
      ON DELETE CASCADE
      ON UPDATE RESTRICT
) COMMENT = 'This table stores the medals collected by each team in the Olympics 2024';