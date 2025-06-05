--****PLEASE ENTER YOUR DETAILS BELOW****
--T3-rm-dm.sql

--Student ID: 33521204
--Student Name: Gan Ruiqi

/* Comments for your marker:




*/

--(a)
DROP SEQUENCE comp_no_seq;
DROP SEQUENCE team_id_seq;

CREATE SEQUENCE comp_no_seq START WITH 100 INCREMENT BY 5;
CREATE SEQUENCE team_id_seq START WITH 100 INCREMENT BY 5;

--(b)
INSERT INTO competitor(
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
    ) VALUES (comp_no_seq.nextval,
              'Keith',
              'Rose', 
              'F', 
              TO_DATE('2002-06-28', 'YYYY-MM-DD'), 
              'keirose@gmail.com', 
              'Y', 
              '0422141112');

INSERT INTO entry(
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
    ) VALUES (
                (
                    Select event_id
                    FROM Event e
                    JOIN EVENTType t on e.EVENTTYPE_CODE = t.EVENTTYPE_CODE
                    JOIN CARNIVAL c on e.CARN_DATE = c.CARN_DATE
                    WHERE upper(t.EVENTTYPE_DESC) = upper('10 km run')
                    AND upper(c.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
                ),  
                (
                    Select nvl(max(entry_no),0) + 1
                    from entry en 
                    Where en.event_id = (
                        Select event_id
                        From event ev
                        JOIN EVENTType et on ev.EVENTTYPE_CODE = et.EVENTTYPE_CODE
                        JOIN CARNIVAL c on ev.CARN_DATE = c.CARN_DATE
                        WHERE upper(et.EVENTTYPE_DESC) = upper('10 km run')
                        AND upper(c.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
                    )
                ),
                null, 
                null, 
                null,
                comp_no_seq.currval,
                null,
                (
                    SELECT char_id
                    FROM Charity
                    WHERE upper(char_name) = upper('Salvation Army')
                ));

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
    )VALUES (
                (  
                    Select max(TEAM_ID) + 1
                    From team
                ),
                'Super Runners',
                TO_DATE('2025-06-29', 'YYYY-MM-DD'),
                (
                    Select event_id
                    FROM Event ev
                    JOIN EVENTType et on ev.EVENTTYPE_CODE = et.EVENTTYPE_CODE
                    JOIN CARNIVAL c on ev.CARN_DATE = c.CARN_DATE
                    WHERE upper(et.EVENTTYPE_DESC) = upper('10 km run')
                    AND upper(c.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
                ),
                (
                    Select entry_no
                    from entry en
                    JOIN competitor co on co.comp_no = en.comp_no
                    JOIN event ev on ev.event_id = en.event_ID
                    JOIN carnival ca on ca.carn_date = ev.CARN_DATE
                    JOIN eventtype et on et.EVENTTYPE_CODE = ev.EVENTTYPE_CODE
                    WHERE co.COMP_PHONE = 0422141112
                    AND upper(et.EVENTTYPE_DESC) = upper('10 km run')
                    AND upper(ca.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
                ));

UPDATE entry
SET team_id = 
(
    Select team_id
    from team
    where upper(team_name) = upper('Super Runners')
)

WHERE entry_no = 
(
    Select entry_no
    From Entry en
    Join competitor co on en.comp_no = co.comp_no
    Where co.comp_phone = 0422141112
)
 AND event_id = 
 (
    Select event_id
    from event ev
    Join eventtype et on et.EVENTTYPE_CODE = ev.EVENTTYPE_CODE
    Join carnival ca on ca.carn_date = ev.carn_date
    Where upper(et.EVENTTYPE_DESC) = upper('10 km run')
    AND upper(ca.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
 );


INSERT INTO competitor(
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
    ) VALUES (comp_no_seq.nextval,
              'Jackson',
              'Bull', 
              'M', 
              TO_DATE('2001-01-16', 'YYYY-MM-DD'), 
              'jacksonb@gmail.com', 
              'Y', 
              '0422412524');

INSERT INTO entry(
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
    ) VALUES (
                (
                    Select event_id
                    FROM Event ev
                    JOIN EVENTType et on ev.EVENTTYPE_CODE = et.EVENTTYPE_CODE
                    JOIN CARNIVAL c on ev.CARN_DATE = c.CARN_DATE
                    WHERE upper(et.EVENTTYPE_DESC) = upper('10 km run')
                    AND upper(c.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
                ),  
                (
                    Select nvl(max(entry_no),0) + 1
                    from entry en 
                    Where en.event_id = (
                        Select event_id
                        From event ev
                        JOIN EVENTType et on ev.EVENTTYPE_CODE = et.EVENTTYPE_CODE
                        JOIN CARNIVAL c on ev.CARN_DATE = c.CARN_DATE
                        WHERE upper(et.EVENTTYPE_DESC) = upper('10 km run')
                        AND upper(c.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
                    )
                ),
                null, 
                null, 
                null,
                comp_no_seq.currval,
                null,
                (
                    SELECT char_id
                    FROM Charity
                    WHERE upper(char_name) = upper('RSPCA')
                ));

UPDATE entry
SET team_id = 
(
    Select team_id
    from team
    where upper(team_name) = upper('Super Runners')
)
WHERE entry_no =
(
    Select entry_no
    From Entry en
    Join competitor co on en.comp_no = co.comp_no
    Where co.comp_phone = 0422412524
)
AND event_id = (
    Select event_id
    from event ev
    Join eventtype et on et.EVENTTYPE_CODE = ev.EVENTTYPE_CODE
    Join carnival ca on ca.carn_date = ev.carn_date
    Where upper(et.EVENTTYPE_DESC) = upper('10 km run')
    AND upper(ca.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
);

--(c)
UPDATE entry
SET event_id =
(
     Select event_id
    from event ev
    Join eventtype et on et.EVENTTYPE_CODE = ev.EVENTTYPE_CODE
    Join carnival ca on ca.carn_date = ev.carn_date
    Where upper(et.EVENTTYPE_DESC) = upper('5 km run')
    AND upper(ca.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
),
entry_no = 
(
    Select nvl(max(entry_no),0) + 1
    from entry en 
    Where en.event_id = 
    (
        Select event_id
        From event ev
        JOIN EVENTType et on ev.EVENTTYPE_CODE = et.EVENTTYPE_CODE
        JOIN CARNIVAL c on ev.CARN_DATE = c.CARN_DATE
        WHERE upper(et.EVENTTYPE_DESC) = upper('5 km run')
        AND upper(c.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
    )
),
char_id = 
(
    SELECT char_id
    FROM Charity
    WHERE upper(char_name) = upper('Beyond Blue')
)
WHERE entry_no =
(
    Select entry_no
    From Entry en
    Join competitor co on en.comp_no = co.comp_no
    Where co.comp_phone = 0422412524
)
 AND event_id =
 (
    Select event_id
    from event ev
    Join eventtype et on et.EVENTTYPE_CODE = ev.EVENTTYPE_CODE
    Join carnival ca on ca.carn_date = ev.carn_date
    Where upper(et.EVENTTYPE_DESC) = upper('10 km run')
    AND upper(ca.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
 );

COMMIT;

--(d)

UPDATE entry
SET team_id = null
WHERE team_id = 
(
    SELECT team_id
    FROM team
    WHERE upper(team_name) = upper('Super Runners')
);

DELETE FROM team
WHERE team_id = 
(
    SELECT team_id
    FROM team
    WHERE upper(team_name) = upper('Super Runners')
);

DELETE FROM entry
WHERE event_id = 
(
    SELECT event_id
    FROM event ev
    JOIN eventtype et ON et.EVENTTYPE_CODE = ev.EVENTTYPE_CODE
    JOIN carnival ca ON ca.carn_date = ev.carn_date
    WHERE upper(et.EVENTTYPE_DESC) = upper('10 km run')
    AND upper(ca.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
 )
AND entry_no = 
(
    SELECT entry_no
    FROM Entry en
    JOIN competitor co on en.comp_no = co.comp_no
    WHERE co.comp_phone = 0422141112
);

COMMIT;