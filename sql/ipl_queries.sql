--MOST WIS BY TEAMS
SELECT winner,COUNT(WINNER) AS 'NO. OF WINS' FROM matches GROUP BY WINNER ORDER BY COUNT(WINNER) DESC;

--IMPACT OF TOSS
SELECT toss_decision,COUNT(*) AS total_matches,
SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) AS won_match,
ROUND(100.0 * SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) / COUNT(*), 1) AS win_percentage
FROM matches
GROUP BY toss_decision
ORDER BY win_percentage DESC;

--TOP 10 RUN SCORER
SELECT TOP 10 batter,SUM(CAST(BATSMAN_RUNS AS INT)) AS TOTAL_RUNS FROM deliveries GROUP BY batter ORDER BY TOTAL_RUNS DESC

--TOP 10 BOWLERS
SELECT TOP 10 bowler, COUNT(*) AS total_wickets
FROM deliveries
WHERE dismissal_kind IS NOT NULL AND dismissal_kind NOT IN ( 'run out', 'retired hurt', 'obstructing the field' )
GROUP BY bowler
ORDER BY total_wickets DESC;

--SEASON WISE RUNS
SELECT Y.season,(SUM(CAST(TOTAL_RUNS AS INT))/COUNT(DISTINCT Y.ID)) AS AVG_RUNS FROM deliveries X JOIN matches Y ON X.match_id=Y.id GROUP BY Y.season ORDER BY Y.season 

--MOST MATCHES BY VENUE
SELECT TOP 10 venue,COUNT(ID) AS 'NO. OF MATCHES' FROM matches GROUP BY venue ORDER BY [NO. OF MATCHES] DESC

--WIN % OF EACH TEAM
SELECT 
    team,
    total_matches,
    total_wins,
    ROUND(100.0 * total_wins / total_matches, 1) AS win_percentage
FROM (
    SELECT 
        team1 AS team,
        COUNT(*) AS total_matches,
        SUM(CASE WHEN winner = team1 THEN 1 ELSE 0 END) AS total_wins
    FROM matches
    GROUP BY team1
) AS team_stats
ORDER BY win_percentage DESC;

--CHAMPION TEAM PER SEASON
SELECT winner,COUNT(WINNER) AS 'NO. OF TITLES' FROM matches WHERE match_type= 'FINAL' GROUP BY winner ORDER BY [NO. OF TITLES] DESC

--MOST MATCHES WIN IN EACH SEASON
SELECT season, winner, wins
FROM (
    SELECT 
        season,
        winner,
        COUNT(winner) AS wins,
        RANK() OVER (PARTITION BY season ORDER BY COUNT(winner) DESC) AS rnk
    FROM matches
    GROUP BY season, winner
) AS ranked
WHERE rnk = 1
ORDER BY season;

