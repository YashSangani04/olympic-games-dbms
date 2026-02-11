-- Q.1 List all athletes born before the year 2000 along with their respective sport and countries

SELECT athlete_name, sports_name, country
FROM athletes
WHERE birth_date < '2000-01-01';


-- Q.2 Find countries that have only won silver or bronze medals but no gold.

SELECT country_name
FROM Total_Medals
WHERE Gold_Medals = 0 AND (Silver_Medals > 0 OR Bronze_Medals > 0);


-- Q.3 List all venues and total number of events hosted on respective venues.

SELECT v.venue_name, COUNT(e.event_name) AS total_events
FROM Venues v
RIGHT JOIN Events e ON v.venue_name = e.venue_name
GROUP BY v.venue_name;


-- Q.4  List all athletes and their medals, including those who have not won any medals.

SELECT a.athlete_name, a.country, m.m_type AS medal_type
FROM athletes a
LEFT OUTER JOIN Medals m ON a.athlete_id = m.m_id;


-- Q.5 Find all athletes who share the same coach but belong to different teams.

SELECT a1.athlete_name AS athlete1, a2.athlete_name AS athlete2, a1.coach
FROM athletes a1
JOIN athletes a2 ON a1.coach = a2.coach
WHERE a1.team_id <> a2.team_id;


-- Q.6 List the Teams with team_id, medal type, sport name and date who won a medal

SELECT t.country_code, w.team_id, w.medal_type, m.sport, m.m_date
FROM Collected w
JOIN Teams t ON w.team_id = t.team_id
JOIN Medals m ON w.medal_type = m.m_type
ORDER BY m.m_date;


-- Q.7 Identify all sports where teams from Australia have participated.

SELECT DISTINCT sports_name
FROM Teams
WHERE country_code = 'AUS';




-- Q.8 List all athletes who won medals along with the type of medal.

SELECT a.athlete_name, m.m_type
FROM athletes a
JOIN Medals m ON a.athlete_id = m.m_id
ORDER BY a.athlete_name;


-- Q.9 Retrieve countries with more than 3 teams, showing total teams and average number of athletes per team.

SELECT country, total_teams, avg_athletes
FROM (
    SELECT country, 
           COUNT(team_id) AS total_teams, 
           AVG(num_athletes) AS avg_athletes
    FROM Teams
    GROUP BY country
) AS team_summary
WHERE total_teams > 3;


-- Q.10 Retrive the events happeing at Bercy Arena from the date 27/7/2024 to 10/8/2024. 

SELECT event_name,start_dt, end_dt
FROM Events
WHERE venue_name = 'Bercy Arena'
AND start_dt BETWEEN '2024-07-27' AND '2024-08-10';



CREATE INDEX idx_country_team ON Teams(country_code, team_id);
SHOW INDEX FROM athletes;

CREATE INDEX idx_medal_type ON Medals(m_type);
SHOW INDEX FROM Medals;



