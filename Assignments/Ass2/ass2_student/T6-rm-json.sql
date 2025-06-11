/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T6-rm-json.sql

--Student ID: 33521204
--Student Name: Gan Ruiqi


/* Comments for your marker:

*/


-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer


SELECT JSON_OBJECT(
    '_id' VALUE t.team_id,
    'carn_name' VALUE ca.carn_name,
    'carn_date' VALUE to_char(t.carn_date,'DD-Mon-YYYY'),
    'team_name' VALUE t.team_name,
    'team_leader' VALUE JSON_OBJECT(
        'name' VALUE CASE
            WHEN co.comp_fname IS NULL and co.comp_lname IS NULL THEN '-'
            WHEN co.comp_fname IS NULL THEN trim(co.comp_lname)
            WHEN co.comp_lname IS NULL THEN trim(co.comp_fname)
            ELSE trim(co.comp_fname) ||' '|| trim(co.comp_lname)
        END,
        'phone' VALUE co.comp_phone,
        'email' VALUE co.comp_email
    ),
    'team_no_of_members' VALUE count(en2.comp_no),
    'team_members' VALUE JSON_ARRAYAGG(
        JSON_OBJECT(
            'competitor_name' VALUE CASE
                WHEN co2.comp_fname IS NULL and co2.comp_lname IS NULL THEN '-'
                WHEN co2.comp_fname IS NULL THEN trim(co2.comp_lname)
                WHEN co2.comp_lname IS NULL THEN trim(co2.comp_fname)
                ELSE trim(co2.comp_fname) ||' '|| trim(co2.comp_lname)
            END,
            'competitor_phone' VALUE co2.comp_phone,
            'event_type' VALUE et2.eventtype_desc,
            'entry_no' VALUE en2.entry_no,
            'starttime' VALUE nvl(TO_CHAR(en2.entry_starttime, 'HH24:MI:SS'),'-'),
            'finishtime' VALUE nvl(TO_CHAR(en2.entry_finishtime, 'HH24:MI:SS'),'-'),
            'elapsedtime' VALUE nvl(TO_CHAR(en2.entry_elapsedtime, 'HH24:MI:SS'),'-')
        )
    )FORMAT JSON)
||','
FROM team t
JOIN entry en ON t.event_id = en.event_id and en.entry_no = t.ENTRY_NO
JOIN competitor co ON en.comp_no = co.comp_no
JOIN carnival ca ON ca.carn_date = t.carn_date

JOIN entry en2 on t.team_id = en2.team_id
JOIN competitor co2 on co2.comp_no = en2.comp_no
JOIN event ev2 on ev2.event_id = en2.event_id  
JOIN eventtype et2 on et2.EVENTTYPE_CODE = ev2.EVENTTYPE_CODE
GROUP BY 
    t.team_id,
    t.team_name,
    ca.carn_name,
    t.carn_date, 
    co.comp_fname, 
    co.comp_lname,
    co.comp_phone, 
    co.comp_email;



