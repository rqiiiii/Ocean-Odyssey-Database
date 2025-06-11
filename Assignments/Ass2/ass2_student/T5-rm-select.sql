/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T5-rm-select.sql

--Student ID: 33521204
--Student Name: Gan Ruiqi


/* Comments for your marker:
*/


/* (a) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
SELECT t.team_name,
       to_char(
           t.carn_date,
           'DD-Mon-YYYY'
       ) AS carnival_date,
       TRIM(co.comp_fname)
       || ' '
       || TRIM(co.comp_lname) AS teamleader,
       (
           SELECT COUNT(*)
           FROM entry en2
           WHERE en2.team_id = t.team_id
       ) AS team_no_members
FROM team t
JOIN entry en
ON t.entry_no = en.entry_no
   AND t.event_id = en.event_id
JOIN competitor co
ON co.comp_no = en.comp_no
WHERE t.team_name = (
        SELECT team_name
        FROM team
        GROUP BY team_name
        HAVING COUNT(*) = (
            SELECT MAX(name_count)
            FROM (
                SELECT COUNT(*) AS name_count
                FROM team
                GROUP BY team_name
            )
            WHERE t.carn_date < sysdate
        )
    )
      AND t.carn_date < sysdate
GROUP BY t.team_name,
         t.carn_date,
         co.comp_fname,
         co.comp_lname,
         t.team_id
ORDER BY t.team_name,
         t.carn_date;


/* (b) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
SELECT et.eventtype_desc AS "Event",
       ca.carn_name
       || ' '
       || to_char(
           ca.carn_date,
           'Dy DD-Mon-YYYY'
       ) AS "Carnival",
       to_char(
           en.entry_elapsedtime,
           'hh24:mi:ss'
       ) AS "Current Record",
       to_char(
           co.comp_no,
           '00000'
       )
       || ' '
       || TRIM(co.comp_fname)
       || ' '
       || TRIM(co.comp_lname) AS "Competitor No and Name",
       floor(months_between(
           ca.carn_date,
           co.comp_dob
       ) / 12) AS "Age at Carnival"
FROM entry en
JOIN event ev
ON en.event_id = ev.event_id
JOIN eventtype et
ON ev.eventtype_code = et.eventtype_code
JOIN carnival ca
ON ev.carn_date = ca.carn_date
JOIN competitor co
ON en.comp_no = co.comp_no
WHERE en.entry_elapsedtime = (
    SELECT MIN(en2.entry_elapsedtime)
    FROM entry en2
    JOIN event ev2
    ON en2.event_id = ev2.event_id
    WHERE ev2.eventtype_code = ev.eventtype_code
)
ORDER BY et.eventtype_desc,
         co.comp_no;





/* (c) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT ca.carn_name AS "Carnival Name",
       to_char(
           ca.carn_date,
           'DD Mon YYYY'
       ) AS "Carnival Date",
       et.eventtype_desc AS "Event Description",
       CASE
           WHEN COUNT(en.event_id) > 0 THEN
               lpad(
                   to_char(count(en.event_id)),
                   15,
                   ' '
               )
           ELSE
               'Not offered'
       END AS "Number of Entries",
       CASE
           WHEN COUNT(en.event_id) > 0
                AND te.total_entries > 0 THEN
               lpad(
                   to_char(round(
                       (count(en.event_id) * 100.0) / te.total_entries,
                       2
                   )),
                   20,
                   ' '
               )
           ELSE
               ' '
       END AS "% of Carnival Entries"
FROM carnival ca
CROSS JOIN eventtype et
LEFT JOIN event ev
ON ev.carn_date = ca.carn_date
   AND ev.eventtype_code = et.eventtype_code
LEFT JOIN entry en
ON ev.event_id = en.event_id
LEFT JOIN (
    SELECT ca2.carn_name,
           ca2.carn_date,
           COUNT(en2.event_id) AS total_entries
    FROM carnival ca2
    LEFT JOIN event ev2
    ON ev2.carn_date = ca2.carn_date
    LEFT JOIN entry en2
    ON ev2.event_id = en2.event_id
    GROUP BY ca2.carn_name,
             ca2.carn_date
) te
ON te.carn_name = ca.carn_name
   AND te.carn_date = ca.carn_date
GROUP BY ca.carn_name,
         ca.carn_date,
         et.eventtype_desc,
         te.total_entries
ORDER BY ca.carn_date,
         CASE
             WHEN COUNT(en.event_id) > 0 THEN
                 1
             ELSE
                 0
         END,
         et.eventtype_desc DESC;