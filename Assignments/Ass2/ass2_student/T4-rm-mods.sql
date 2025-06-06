--****PLEASE ENTER YOUR DETAILS BELOW****
--T4-rm-mods.sql

--Student ID: 33521204
--Student Name: Gan Ruiqi

/* Comments for your marker:




*/

--(a)
ALTER TABLE competitor
ADD completed_events NUMBER(3);

COMMENT ON COLUMN competitor.completed_events IS
    'Number of completed events for the competitor';

UPDATE competitor
SET completed_events = (
    SELECT COUNT(e.event_id)
    FROM entry e
    WHERE e.comp_no = competitor.comp_no
      AND e.entry_finishtime IS NOT NULL
);

DESC competitor

--(b)
DROP TABLE entrycharity CASCADE CONSTRAINTS PURGE;

DROP SEQUENCE entrycharity_id_seq;
CREATE SEQUENCE entrycharity_id_seq START WITH 1 INCREMENT BY 1;


CREATE TABLE entrycharity (
    entrycharity_id NUMBER(3) NOT NULL,
    entry_no NUMBER(5) NOT NULL,
    event_id NUMBER(5) NOT NULL,
    char_id NUMBER(3) NOT NULL,
    entrycharity_percentage NUMBER(3) NOT NULL 
);

COMMENT ON COLUMN entrycharity.entrycharity_id IS
    'Entry charity identifier (unique)';

COMMENT ON COLUMN entrycharity.entry_no IS 
    'Entry number supporting the charity';

COMMENT ON COLUMN entrycharity.char_id IS
    'Charity supported by the entrant';

COMMENT ON COLUMN entrycharity.entrycharity_percentage IS 
    'Percentage of funds allocated to each charity chosen by the entrant';

alter table entrycharity add constraint chk_entrycharity_percentage Check(entrycharity_percentage BETWEEN 0 AND 100);
alter table entrycharity add constraint entrycharity_pk primary key(entrycharity_id);

alter table entrycharity add constraint entry_entrycharity_fk FOREIGN key(entry_no, event_id)
references entry(entry_no, event_id);

alter table entrycharity add constraint charity_entrycharity_fk FOREIGN key(char_id)
references charity(char_id);

INSERT INTO entrycharity (
    entrycharity_id, 
    entry_no,
    event_id, 
    char_id, 
    entrycharity_percentage
    )
SELECT 
    entrycharity_id_seq.nextval,
    entry_no, 
    event_id,
    char_id, 
    100
FROM 
    entry
WHERE 
    char_id IS NOT NULL; 


ALTER TABLE entry DROP COLUMN char_id;

UPDATE entrycharity
SET entrycharity_percentage = 30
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
    Where upper(et.EVENTTYPE_DESC) = upper('5 km run')
    AND upper(ca.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
 )
AND char_id = 
(
    SELECT char_id
    FROM Charity
    WHERE upper(char_name) = upper('Beyond Blue')
);

INSERT INTO entrycharity(
    entrycharity_id, 
    entry_no,
    event_id, 
    char_id, 
    entrycharity_percentage
    )VALUES (
        entrycharity_id_seq.nextval,
        (
            Select entry_no
            From Entry en
            Join competitor co on en.comp_no = co.comp_no
            Where co.comp_phone = 0422412524
        ),
         (
            Select event_id
            from event ev
            Join eventtype et on et.EVENTTYPE_CODE = ev.EVENTTYPE_CODE
            Join carnival ca on ca.carn_date = ev.carn_date
            Where upper(et.EVENTTYPE_DESC) = upper('5 km run')
            AND upper(ca.CARN_NAME) = upper('RM WINTER SERIES CAULFIELD 2025')
        ),
        (
            SELECT char_id
            FROM Charity
            WHERE upper(char_name) = upper('RSPCA')
        ),
        70
    );

DESC entry;
DESC entrycharity;

COMMIT;