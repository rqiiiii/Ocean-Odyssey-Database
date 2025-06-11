--****PLEASE ENTER YOUR DETAILS BELOW****
--T4-rm-mods.sql

--Student ID: 33521204
--Student Name: Gan Ruiqi

/* Comments for your marker:




*/

--(a)
ALTER TABLE competitor ADD comp_completed_events NUMBER(3);

COMMENT ON COLUMN competitor.comp_completed_events IS
    'Number of completed events for the competitor';

UPDATE competitor
SET
    comp_completed_events = (
        SELECT COUNT(e.event_id)
        FROM entry e
        WHERE e.comp_no = competitor.comp_no
              AND e.entry_finishtime IS NOT NULL
    );

DESC competitor;

SELECT comp_no,
       comp_fname,
       comp_lname,
       comp_completed_events
FROM competitor;

COMMIT;

--(b)
DROP TABLE entrycharity CASCADE CONSTRAINTS PURGE;

DROP SEQUENCE entrycharity_id_seq;
CREATE SEQUENCE entrycharity_id_seq START WITH 1 INCREMENT BY 1;

CREATE TABLE entrycharity (
    entrycharity_id         NUMBER(3) NOT NULL,
    entry_no                NUMBER(5) NOT NULL,
    event_id                NUMBER(5) NOT NULL,
    char_id                 NUMBER(3) NOT NULL,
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

ALTER TABLE entrycharity
    ADD CONSTRAINT chk_entrycharity_percentage CHECK ( entrycharity_percentage BETWEEN
    0 AND 100 );
ALTER TABLE entrycharity ADD CONSTRAINT entrycharity_pk PRIMARY KEY ( entrycharity_id
);
ALTER TABLE entrycharity
    ADD CONSTRAINT entrycharity_nk UNIQUE ( event_id,
                                            entry_no,
                                            char_id );

ALTER TABLE entrycharity
    ADD CONSTRAINT entry_entrycharity_fk
        FOREIGN KEY ( entry_no,
                      event_id )
            REFERENCES entry ( entry_no,
                               event_id );

ALTER TABLE entrycharity
    ADD CONSTRAINT charity_entrycharity_fk FOREIGN KEY ( char_id )
        REFERENCES charity ( char_id );

INSERT INTO entrycharity (
    entrycharity_id,
    entry_no,
    event_id,
    char_id,
    entrycharity_percentage
)
    SELECT entrycharity_id_seq.NEXTVAL,
           entry_no,
           event_id,
           char_id,
           100
    FROM entry
    WHERE char_id IS NOT NULL;

ALTER TABLE entry DROP COLUMN char_id;

DESC entry;
DESC entrycharity;

SELECT *
FROM entry;

SELECT *
FROM entrycharity;

COMMIT;