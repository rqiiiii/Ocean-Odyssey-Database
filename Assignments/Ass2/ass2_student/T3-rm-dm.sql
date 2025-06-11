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
INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( comp_no_seq.NEXTVAL,
           'Keith',
           'Rose',
           'F',
           TO_DATE('2002-06-28','YYYY-MM-DD'),
           'keirose@gmail.com',
           'Y',
           '0422141112' );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( (
    SELECT event_id
    FROM event ev
    JOIN eventtype et
    ON ev.eventtype_code = et.eventtype_code
    JOIN carnival ca
    ON ev.carn_date = ca.carn_date
    WHERE upper(et.eventtype_desc) = upper('10 km run')
          AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
),
           (
               SELECT nvl(
                   max(entry_no),
                   0
               ) + 1
               FROM entry en
               WHERE en.event_id = (
                   SELECT event_id
                   FROM event ev
                   JOIN eventtype et
                   ON ev.eventtype_code = et.eventtype_code
                   JOIN carnival ca
                   ON ev.carn_date = ca.carn_date
                   WHERE upper(et.eventtype_desc) = upper('10 km run')
                         AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025'
                         )
               )
           ),
           NULL,
           NULL,
           NULL,
           comp_no_seq.CURRVAL,
           NULL,
           (
               SELECT char_id
               FROM charity
               WHERE upper(char_name) = upper('Salvation Army')
           ) );

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( (
    SELECT MAX(team_id) + 1
    FROM team
),
           'Super Runners',
           TO_DATE('2025-06-29','YYYY-MM-DD'),
           (
               SELECT event_id
               FROM event ev
               JOIN eventtype et
               ON ev.eventtype_code = et.eventtype_code
               JOIN carnival ca
               ON ev.carn_date = ca.carn_date
               WHERE upper(et.eventtype_desc) = upper('10 km run')
                     AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025'
                     )
           ),
           (
               SELECT entry_no
               FROM entry en
               JOIN competitor co
               ON co.comp_no = en.comp_no
               JOIN event ev
               ON ev.event_id = en.event_id
               JOIN carnival ca
               ON ca.carn_date = ev.carn_date
               JOIN eventtype et
               ON et.eventtype_code = ev.eventtype_code
               WHERE co.comp_phone = 0422141112
                     AND upper(et.eventtype_desc) = upper('10 km run')
                     AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025'
                     )
           ) );

UPDATE entry
SET
    team_id = (
        SELECT team_id
        FROM team
        WHERE upper(team_name) = upper('Super Runners')
    )
WHERE entry_no = (
        SELECT entry_no
        FROM entry en
        JOIN competitor co
        ON en.comp_no = co.comp_no
        WHERE co.comp_phone = 0422141112
    )
      AND event_id = (
    SELECT event_id
    FROM event ev
    JOIN eventtype et
    ON et.eventtype_code = ev.eventtype_code
    JOIN carnival ca
    ON ca.carn_date = ev.carn_date
    WHERE upper(et.eventtype_desc) = upper('10 km run')
          AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
);


INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( comp_no_seq.NEXTVAL,
           'Jackson',
           'Bull',
           'M',
           TO_DATE('2001-01-16','YYYY-MM-DD'),
           'jacksonb@gmail.com',
           'Y',
           '0422412524' );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( (
    SELECT event_id
    FROM event ev
    JOIN eventtype et
    ON ev.eventtype_code = et.eventtype_code
    JOIN carnival ca
    ON ev.carn_date = ca.carn_date
    WHERE upper(et.eventtype_desc) = upper('10 km run')
          AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
),
           (
               SELECT nvl(
                   max(entry_no),
                   0
               ) + 1
               FROM entry en
               WHERE en.event_id = (
                   SELECT event_id
                   FROM event ev
                   JOIN eventtype et
                   ON ev.eventtype_code = et.eventtype_code
                   JOIN carnival ca
                   ON ev.carn_date = ca.carn_date
                   WHERE upper(et.eventtype_desc) = upper('10 km run')
                         AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025'
                         )
               )
           ),
           NULL,
           NULL,
           NULL,
           comp_no_seq.CURRVAL,
           NULL,
           (
               SELECT char_id
               FROM charity
               WHERE upper(char_name) = upper('RSPCA')
           ) );

UPDATE entry
SET
    team_id = (
        SELECT team_id
        FROM team
        WHERE upper(team_name) = upper('Super Runners')
    )
WHERE entry_no = (
        SELECT entry_no
        FROM entry en
        JOIN competitor co
        ON en.comp_no = co.comp_no
        WHERE co.comp_phone = 0422412524
    )
      AND event_id = (
    SELECT event_id
    FROM event ev
    JOIN eventtype et
    ON et.eventtype_code = ev.eventtype_code
    JOIN carnival ca
    ON ca.carn_date = ev.carn_date
    WHERE upper(et.eventtype_desc) = upper('10 km run')
          AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
);

COMMIT;

--(c)
UPDATE entry
SET event_id = (
    SELECT event_id
    FROM event ev
    JOIN eventtype et
    ON et.eventtype_code = ev.eventtype_code
    JOIN carnival ca
    ON ca.carn_date = ev.carn_date
    WHERE upper(et.eventtype_desc) = upper('5 km run')
          AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
),
    entry_no = (
        SELECT nvl(
            max(entry_no),
            0
        ) + 1
        FROM entry en
        WHERE en.event_id = (
            SELECT event_id
            FROM event ev
            JOIN eventtype et
            ON ev.eventtype_code = et.eventtype_code
            JOIN carnival c
            ON ev.carn_date = c.carn_date
            WHERE upper(et.eventtype_desc) = upper('5 km run')
                  AND upper(c.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
        )
    ),
    char_id = (
        SELECT char_id
        FROM charity
        WHERE upper(char_name) = upper('Beyond Blue')
    )
WHERE entry_no = (
        SELECT entry_no
        FROM entry en
        JOIN competitor co
        ON en.comp_no = co.comp_no
        WHERE co.comp_phone = 0422412524
    )
      AND event_id = (
    SELECT event_id
    FROM event ev
    JOIN eventtype et
    ON et.eventtype_code = ev.eventtype_code
    JOIN carnival ca
    ON ca.carn_date = ev.carn_date
    WHERE upper(et.eventtype_desc) = upper('10 km run')
          AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
);

COMMIT;

--(d)
UPDATE entry
SET
    team_id = NULL
WHERE team_id = (
    SELECT team_id
    FROM team
    WHERE upper(team_name) = upper('Super Runners')
);

DELETE FROM team
WHERE team_id = (
    SELECT team_id
    FROM team
    WHERE upper(team_name) = upper('Super Runners')
);

DELETE FROM entry
WHERE event_id = (
        SELECT event_id
        FROM event ev
        JOIN eventtype et
        ON et.eventtype_code = ev.eventtype_code
        JOIN carnival ca
        ON ca.carn_date = ev.carn_date
        WHERE upper(et.eventtype_desc) = upper('10 km run')
              AND upper(ca.carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
    )
      AND entry_no = (
    SELECT entry_no
    FROM entry en
    JOIN competitor co
    ON en.comp_no = co.comp_no
    WHERE co.comp_phone = 0422141112
);

COMMIT;