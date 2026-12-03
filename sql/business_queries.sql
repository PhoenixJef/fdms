
-- Query 1: How many pilot exist?

SELECT COUNT(*) FROM pilot;

-- Query 2: How many missions exist?

SELECT COUNT(*) FROM mission;

-- Query 3: Which pilot is responsible for which mission?

SELECT m.mission_name, p.first_name
FROM pilot p
JOIN mission m
ON p.pilot_id = m.pilot_in_command_id;

-- Query 4: Which client requested which mission ? 

SELECT c.company_name, m.mission_name
FROM client c
JOIN mission m
ON c.client_id = m.client_id;

-- Query 5: Which UAV was used on which mission?

SELECT u.model, m.mission_name 
FROM mission m
JOIN flight f
ON m.mission_id = f.mission_id
JOIN uav u
ON f.aircraft_id = u.aircraft_id;