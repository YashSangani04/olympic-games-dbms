# ﻿PROCEDUES: 

# 1. Assign Coach to Team

#Explanation : Takes the ‘in_coach_id’ & ‘in_team_id’ as input from the user. Make sure that the coach_id and team_id should #be the xisting one. 

#Logic : The procedure checks if the coach exists in Coach Tale, If not it shows CUSTOM ERROR using SIGNAL, if coach does #exists, it updates the coach’s team id with the new inputed one. 

# Uses : 1.Facilitates smooth onboarding of new coaches
# 2. Supports team management automation.



DELIMITER //

CREATE PROCEDURE AssignCoachToTeam(
    IN in_coach_id INT, 
    IN in_team_id VARCHAR(50)
)
BEGIN
    DECLARE coach_exists INT;

    -- Check if the coach exists in the Coach table
    SELECT COUNT(*) INTO coach_exists 
    FROM Coach 
    WHERE coach_id = in_coach_id;

    -- If the coach does not exist, raise an error
    IF coach_exists = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Coach does not exist.';
    ELSE
        -- Assign the coach to the team by updating the Coach table
        UPDATE Coach
        SET team_id = in_team_id
        WHERE coach_id = in_coach_id;
    END IF;
END //

DELIMITER ;

CALL AssignCoachToTeam(1543567, 'ARCWTEAM3---IND01');
SELECT * FROM Coach WHERE coach_id = 1543567;










# 2. Get Teams By Country

# Explanation : It basically makes a list of all teams associated with the input country.   

# Use Cases : 1. It is used to generate country-specific team rosters for analysis
                   2. Quickly identify sports and athlete particiaption by specific country

DELIMITER //

CREATE PROCEDURE GetTeamsByCountry(
    IN in_country_code VARCHAR(10)
)
BEGIN
    -- Retrieve the list of teams by country code
    SELECT 
        team_name, 
        num_athletes, 
        sports_name
    FROM 
        Teams
    WHERE 
        country_code = in_country_code;
END //

DELIMITER ;

CALL GetTeamsByCountry('AUS');
