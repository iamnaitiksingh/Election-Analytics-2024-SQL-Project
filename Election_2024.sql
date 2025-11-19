CREATE TABLE constituencywise_details (
    "S.N." INT,
    "Candidate" VARCHAR(255),
    "Party" VARCHAR(255),
    "EVM Votes" INT,
    "Postal Votes" INT,
    "Total Votes" INT,
    "% of Votes" NUMERIC(5, 2), 
    "Constituency ID" VARCHAR(10)
);

select * from constituencywise_details

copy constituencywise_details FROM 'F:/01_SQL/Project/01/constituencywise_details.csv'
DELIMITER ',' 
CSV 
HEADER;

CREATE TABLE constituencywise_results (
    "S.No" INT,
    "Parliament Constituency" VARCHAR(100),
    "Constituency Name" VARCHAR(100),
    "Winning Candidate" VARCHAR(255),
    "Total Votes" INT,
    "Margin" INT,
    "Constituency ID" VARCHAR(10),
    "Party ID" INT
);

copy constituencywise_results FROM 'F:/01_SQL/Project/01/constituencywise_results.csv'
DELIMITER ',' 
CSV 
HEADER;

select * from constituencywise_results

CREATE TABLE partywise_results (
    Party VARCHAR(255),  
	Won INT,  
	"Party ID" INT 
);

copy partywise_results FROM 'F:/01_SQL/Project/01/partywise_results.csv'
DELIMITER ',' 
CSV 
HEADER;

select * from partywise_results

CREATE TABLE statewise_results (
    Constituency VARCHAR(100),
    "Const. No." INT,
    "Parliament Constituency" VARCHAR(100),
    "Leading Candidate" VARCHAR(255),
    "Trailing Candidate" VARCHAR(255),
    Margin BIGINT,
    Status VARCHAR(50),
    "State ID" VARCHAR(10),
    State VARCHAR(100)
);

copy statewise_results FROM 'F:/01_SQL/Project/01/statewise_results.csv'
DELIMITER ',' 
CSV 
HEADER;

select * from statewise_results

CREATE TABLE states (
    "State ID" VARCHAR(10), 
    State VARCHAR(100)      
);

copy states FROM 'F:/01_SQL/Project/01/states.csv'
DELIMITER ',' 
CSV 
HEADER;

select * from states

 
select * from constituencywise_details

select * from constituencywise_results

select * from partywise_results

select * from statewise_results

select * from states


--  PROBLEM STATMENT

-- 1  => Total Statement


SELECT  DISTINCT COUNT ("Parliament Constituency") AS Total_Seats
FROM constituencywise_results 


-- 2  => What is the total number of seats available for elections in each state 


SELECT
    s.State AS State_Name,
    COUNT(cr."Constituency ID") AS Total_Seats_Available
FROM
    constituencywise_results cr
JOIN
    statewise_results sr ON cr."Parliament Constituency" = sr."Parliament Constituency"
JOIN
    states s ON sr."State ID" = s."State ID"
GROUP BY
    s.State
ORDER BY
    s.State;


-- 3  =>	Total Seats Won by NDA Allianz 

select * from partywise_results

SELECT
    SUM(CASE
        WHEN "party" IN (
            'Bharatiya Janata Party - BJP',
            'Telugu Desam - TDP',
            'Janata Dal (United)-JD(U)',
            'Shiv Sena - SHS',
            'AJSU Party - AJSUP',
            'Apna Dal (Soneylal) - ADAL',
            'Asom Gana Parishad - AGP',
            'Hindustani Awam Morcha (Secular) - HAMS',
            'Janasena Party - JnP',
            'Janata Dal (Secular) - JD(S)',
            'Lok Janshakti Party(Ram Vilas) - LJPRV',
            'Nationalist Congress Party - NCP',
            'Rashtriya Lok Dal - RLD',
            'Sikkim Krantikari Morcha - SKM'
        ) THEN Won 
        ELSE 0
    END) AS NDA_Total_Seats_Won
FROM
    partywise_results;

	

--  4 => Seats Won by NDA Allianz Parties 

SELECT
    Party AS Party_Name,  
    Won AS Seats_Won      
FROM
    partywise_results
WHERE
    Party IN (
        'Bharatiya Janata Party - BJP',
        'Telugu Desam - TDP',
        'Janata Dal (United) - JD(U)',
        'Shiv Sena - SHS',
        'AJSU Party - AJSUP',
        'Apna Dal (Soneylal) - ADAL',
        'Asom Gana Parishad - AGP',
        'Hindustani Awam Morcha (Secular) - HAMS',
        'Janasena Party - JnP',
        'Janata Dal (Secular) - JD(S)',
        'Lok Janshakti Party(Ram Vilas) - LJPRV',
        'Nationalist Congress Party - NCP',
        'Rashtriya Lok Dal - RLD',
        'Sikkim Krantikari Morcha - SKM'
    )
ORDER BY
    Seats_Won DESC;


-- 5 => Total Seats Won by I.N.D.I.A. Allianz 


SELECT
    SUM(CASE
        WHEN Party IN (
            'Indian National Congress - INC',
            'Aam Aadmi Party - AAAP',
            'All India Trinamool Congress - AITC',
            'Bharat Adivasi Party - BHRTADVSIP',
            'Communist Party of India (Marxist) - CPI(M)',
            'Communist Party of India (Marxist-Leninist) (Liberation) - CPI(ML)(L)',
            'Communist Party of India - CPI',
            'Dravida Munnetra Kazhagam - DMK',
            'Indian Union Muslim League - IUML',
            'Jammu & Kashmir National Conference - JKN',
            'Jharkhand Mukti Morcha - JMM',
            'Kerala Congress - KEC',
            'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
            'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
            'Rashtriya Janata Dal - RJD',
            'Rashtriya Loktantrik Party - RLTP',
            'Revolutionary Socialist Party - RSP',
            'Samajwadi Party - SP',
            'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
            'Viduthalai Chiruthaigal Katchi - VCK'
        ) THEN Won 
        ELSE 0
    END) AS INDIA_Total_Seats_Won
FROM
    partywise_results;



--   6 =>  Seats Won by I.N.D.I.A. Allianz Parties


SELECT Party AS Party_Name, Won AS Seats_Won FROM  partywise_results
WHERE
    Party IN (
        'Indian National Congress - INC',
        'Aam Aadmi Party - AAAP',
        'All India Trinamool Congress - AITC',
        'Bharat Adivasi Party - BHRTADVSIP',
        'Communist Party of India (Marxist) - CPI(M)',
        'Communist Party of India (Marxist-Leninist) (Liberation) - CPI(ML)(L)',
        'Communist Party of India - CPI',
        'Dravida Munnetra Kazhagam - DMK',
        'Indian Union Muslim League - IUML',
        'Jammu & Kashmir National Conference - JKN',  
        'Jharkhand Mukti Morcha - JMM',
        'Kerala Congress - KEC',
        'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
        'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
        'Rashtriya Janata Dal - RJD',
        'Rashtriya Loktantrik Party - RLTP',
        'Revolutionary Socialist Party - RSP',
        'Samajwadi Party - SP',
        'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
        'Viduthalai Chiruthaigal Katchi - VCK'
    )
ORDER BY
    Seats_Won DESC;


--   7 => Add new column field in table partywise_results to get the Party Allianz as NDA, I.N.D.I.A and OTHER 


select * from partywise_results

-- 1. ADD NEW COLUMN to the table
ALTER TABLE partywise_results
ADD party_alliance VARCHAR(50);

-- 2. UPDATE: Set alliance for I.N.D.I.A partners
UPDATE partywise_results
SET party_alliance = 'I.N.D.I.A'
WHERE party IN (
    'Indian National Congress - INC',
    'Aam Aadmi Party - AAAP',
    'All India Trinamool Congress - AITC',
    'Bharat Adivasi Party - BHRTADVSIP',
    'Communist Party of India (Marxist) - CPI(M)',
    'Communist Party of India (Marxist-Leninist) (Liberation) - CPI(ML)(L)',
    'Communist Party of India - CPI',
    'Dravida Munnetra Kazhagam - DMK',
    'Indian Union Muslim League - IUML',
    'Jammu & Kashmir National Conference - JKN',
    'Jharkhand Mukti Morcha - JMM',
    'Kerala Congress - KEC',
    'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
    'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
    'Rashtriya Janata Dal - RJD',
    'Rashtriya Loktantrik Party - RLTP',
    'Revolutionary Socialist Party - RSP',
    'Samajwadi Party - SP',
    'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
    'Viduthalai Chiruthaigal Katchi - VCK'
);

-- 3. UPDATE: Set alliance for NDA partners
UPDATE partywise_results
SET party_alliance = 'NDA'
WHERE party IN (
    'Bharatiya Janata Party - BJP',
    'Telugu Desam - TDP',
    'Janata Dal (United) - JD(U)',
    'Shiv Sena - SHS',
    'AJSU Party - AJSUP',
    'Apna Dal (Soneylal) - ADAL',
    'Asom Gana Parishad - AGP',
    'Hindustani Awam Morcha (Secular) - HAMS',
    'Janasena Party - JnP',
    'Janata Dal (Secular) - JD(S)',
    'Lok Janshakti Party(Ram Vilas) - LJPRV',
    'Nationalist Congress Party - NCP',
    'Rashtriya Lok Dal - RLD',
    'Sikkim Krantikari Morcha - SKM'
);

-- 4. UPDATE: Set remaining parties to 'OTHER'
UPDATE partywise_results
SET party_alliance = 'OTHER'
WHERE party_alliance IS NULL;



--   8 => Winning candidate's name, their party name, total votes, and the margin of victory for a specific state and constituency? 


select * from constituencywise_details

select * from constituencywise_results

select * from partywise_results

select * from statewise_results

select * from states


SELECT
    cr."Winning Candidate",  p.Party, p.party_alliance, cr."Total Votes",  cr."Margin", cr."Constituency Name",     
    s.State
FROM
    constituencywise_results cr
	
JOIN
    partywise_results p ON cr."Party ID" = p."Party ID"                          
JOIN
    statewise_results sr ON cr."Parliament Constituency" = sr."Parliament Constituency" 
JOIN
    states s ON sr."State ID" = s."State ID"                                       
WHERE
    s.State = 'Uttar Pradesh' AND cr."Constituency Name" = 'AMETHI';



--   9 => What is the distribution of EVM votes versus postal votes for candidates in a specific constituency? 


SELECT
    cd."Candidate",
    cd."Party",
    cd."EVM Votes",           
    cd."Postal Votes",        
    cd."Total Votes",        
    cr."Constituency Name"     
FROM
    constituencywise_details cd
JOIN
    constituencywise_results cr ON cd."Constituency ID" = cr."Constituency ID"  
WHERE
    cr."Constituency Name" = 'MATHURA'  
ORDER BY
    cd."Total Votes" DESC;  

--   10 =>  Which parties won the most seats in s State, and how many seats did each party win?

SELECT
    p.Party,
    COUNT(cr."Constituency ID") AS Seats_Won 
FROM
    constituencywise_results cr
JOIN
    partywise_results p ON cr."Party ID" = p."Party ID"                             
JOIN
    statewise_results sr ON cr."Parliament Constituency" = sr."Parliament Constituency"  
JOIN
    states s ON sr."State ID" = s."State ID"                                       
WHERE
    s.State = 'Uttar Pradesh'
GROUP BY
    p.Party
ORDER BY
    Seats_Won DESC;


--   11 => What is the total number of seats won by each party alliance (NDA, I.N.D.I.A, and OTHER) in each state for the India Elections 2024 


SELECT
    s.State AS State_Name,
    SUM(CASE WHEN p.party_alliance = 'NDA' THEN 1 ELSE 0 END) AS NDA_Seats_Won,
    SUM(CASE WHEN p.party_alliance = 'I.N.D.I.A' THEN 1 ELSE 0 END) AS INDIA_Seats_Won,
    SUM(CASE WHEN p.party_alliance = 'OTHER' THEN 1 ELSE 0 END) AS OTHER_Seats_Won
FROM
    constituencywise_results cr
JOIN
    partywise_results p ON cr."Party ID" = p."Party ID"                             
JOIN
    statewise_results sr ON cr."Parliament Constituency" = sr."Parliament Constituency" 
JOIN
    states s ON sr."State ID" = s."State ID"                                      
WHERE
    p.party_alliance IN ('NDA', 'I.N.D.I.A', 'OTHER')
GROUP BY
    s.State
ORDER BY
    s.State;

--   12 => Which candidate received the highest number of EVM votes in each constituency (Top 10)? 

select * from constituencywise_details

select * from constituencywise_results

SELECT
    cr."Constituency Name",
    cd."Constituency ID",
    cd."Candidate",
    cd."EVM Votes"
FROM
    constituencywise_details cd
JOIN
    constituencywise_results cr ON cd."Constituency ID" = cr."Constituency ID"
WHERE
    cd."EVM Votes" = (
        SELECT MAX(cd1."EVM Votes")
        FROM constituencywise_details cd1
        WHERE cd1."Constituency ID" = cd."Constituency ID"
    ) 
ORDER BY
    cd."EVM Votes" DESC
LIMIT 10;




--   13 => 	Which candidate won and which candidate was the runner-up in each constituency of State for the 2024 elections? 


WITH RankedCandidates AS (
    SELECT
        cd."Constituency ID",          
        cd."Candidate",
        cd."Party",
        cd."EVM Votes",                 
        cd."Postal Votes",             
        cd."EVM Votes" + cd."Postal Votes" AS Total_Votes, 
        ROW_NUMBER() OVER (PARTITION BY cd."Constituency ID" ORDER BY (cd."EVM Votes" + cd."Postal Votes") DESC) AS VoteRank
    FROM
        constituencywise_details cd
    JOIN
        constituencywise_results cr ON cd."Constituency ID" = cr."Constituency ID" 
    JOIN
        statewise_results sr ON cr."Parliament Constituency" = sr."Parliament Constituency"  
    JOIN
        states s ON sr."State ID" = s."State ID"                                        
    WHERE
        s.State = 'Maharashtra'
)

-- Final selection query to pivot the results
SELECT
    cr."Constituency Name",  
    MAX(CASE WHEN rc.VoteRank = 1 THEN rc.Candidate END) AS Winning_Candidate,
    MAX(CASE WHEN rc.VoteRank = 2 THEN rc.Candidate END) AS Runnerup_Candidate
FROM
    RankedCandidates rc
JOIN
    constituencywise_results cr ON rc."Constituency ID" = cr."Constituency ID"
GROUP BY
    cr."Constituency Name" 
ORDER BY
    cr."Constituency Name";







WITH RankedCandidates AS (
    SELECT
        cd."Constituency ID",
        cd."Candidate",
        cd."Party",   
        cd."EVM Votes",
        cd."Postal Votes",
        cd."EVM Votes" + cd."Postal Votes" AS Total_Votes, 
        ROW_NUMBER() OVER (PARTITION BY cd."Constituency ID" ORDER BY (cd."EVM Votes" + cd."Postal Votes") DESC) AS VoteRank
    FROM
        constituencywise_details cd
    JOIN
        constituencywise_results cr ON cd."Constituency ID" = cr."Constituency ID"
    JOIN
        statewise_results sr ON cr."Parliament Constituency" = sr."Parliament Constituency"
    JOIN
        states s ON sr."State ID" = s."State ID"
    WHERE
        s.State = 'Maharashtra'
)

-- Final selection query to pivot the results
SELECT
    cr."Constituency Name",
    MAX(CASE WHEN rc.VoteRank = 1 THEN rc."Candidate" END) AS Winning_Candidate,   
    MAX(CASE WHEN rc.VoteRank = 2 THEN rc."Candidate" END) AS Runnerup_Candidate 
FROM
    RankedCandidates rc
JOIN
    constituencywise_results cr ON rc."Constituency ID" = cr."Constituency ID"
GROUP BY
    cr."Constituency Name"
ORDER BY
    cr."Constituency Name";





