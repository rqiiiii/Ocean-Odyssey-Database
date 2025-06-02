/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T1-rm-schema.sql

--Student ID: Gan Ruiqi
--Student Name: 33521204

/* Comments for your marker:




*/

/* drop table statements - do not remove*/

DROP TABLE competitor CASCADE CONSTRAINTS PURGE;

DROP TABLE entry CASCADE CONSTRAINTS PURGE;

DROP TABLE team CASCADE CONSTRAINTS PURGE;

/* end of drop table statements*/

-- Task 1 Add Create table statements for the Missing TABLES below.
-- Ensure all column comments, and constraints (other than FK's)are included.
-- FK constraints are to be added at the end of this script

-- COMPETITOR
CREATE TABLE competitor (
    comp_no        NUMBER(5) NOT NULL,
    comp_fname     VARCHAR(30),
    comp_lname     VARCHAR(30),
    comp_gender    CHAR(1) NOT NULL,
    comp_dob       DATE NOT NULL,
    comp_email     VARCHAR(50) NOT NULL,
    comp_unistatus CHAR(1) NOT NULL,
    comp_phone     CHAR(10) NOT NULL

);

COMMENT ON COLUMN competitor.comp_no IS
    'Unique identifier for a competitor';

COMMENT ON COLUMN competitor.comp_fname IS
    'Competitor''s first name';

COMMENT ON COLUMN competitor.comp_lname IS
    'Competitor''s last name';

COMMENT ON COLUMN competitor.comp_gender IS
    'Competitor''s gender (''M'' for male, ''F'' for female, or ''U'' for ''Undisclosed'')';

COMMENT ON COLUMN competitor.comp_dob IS
    'Competitor''s date of birth';

COMMENT ON COLUMN competitor.comp_email IS
    'Competitor''s email - unique for each competitor';

COMMENT ON COLUMN competitor.comp_unistatus IS
    'Competitor is a university student or staff(''Y'' for Yes or ''N'' for No)';

COMMENT ON COLUMN competitor.comp_phone IS
    'Competitor''s phone number - unique for each competitor';

/* Add COMPETITOR constraints here */
alter table competitor add constraint chk_compgender CHECK(comp_gender IN ('M','F','U'));
alter table competitor add constraint chk_compunistatus CHECK(comp_unistatus IN ('Y','N'))
alter table competitor add constraint competitor_pk PRIMARY key(comp_no);
alter table competitor add CONSTRAINT competitor_un UNIQUE(comp_email, comp_phone);

--ENTRY
CREATE TABLE entry (
    event_id           NUMBER(6) NOT NULL,
    entry_no           NUMBER(5) NOT NULL,
    entry_starttime    DATE,
    entry_finishtime   DATE,
    entry_elapsedtime  DATE,
    comp_no            NUMBER(5) NOT NULL,
    team_id            NUMBER(3),
    char_id            NUMBER(3) 
);

COMMENT ON COLUMN entry.event_id IS
    'Event identifier (unique)';
    
COMMENT ON COLUMN entry.entry_no IS
    'Entry number (unique only within an event)';

COMMENT ON COLUMN entry.entry_starttime IS
    'The entrant''s start time (time only), stored using the format of hh24:mi:ss';

COMMENT ON COLUMN entry.entry_finishtime IS
    'The entrant''s finish time (time only), stored using the format of hh24:mi:ss';

COMMENT ON COLUMN entry.entry_elapsedtime IS
    'The time the entrant took to complete the event, stored using format of hh24:mi:ss (e.g. 01:25:30 for 1 hour 25 minutes and 30 seconds)';

COMMENT ON COLUMN entry.comp_no IS
    'Unique identifier for a competitor';

COMMENT ON COLUMN entry.team_id IS
    'Team identifier (unique)';

COMMENT ON COLUMN entry.char_id IS
    'Charity identifier (unique)';

/* Add ENTRY constraints here */
alter table entry add constraint entry_pk primary key(event_id, entry_no);

alter table entry add constraint entry_fk1 FOREIGN key(comp_no)
references competitor(comp_no);

alter table entry add constraint entry_fk2 FOREIGN key(team_id)
references team(team_id);

alter table entry add constraint entry_fk3 FOREIGN key(char_id)
references charity(char_id);

alter table entry add constraint entry_fk4 FOREIGN key(event_id)
references event(event_id);

--TEAM
CREATE TABLE team (
    team_id    NUMBER(3) NOT NULL,
    team_name  VARCHAR(30) NOT NULL,
    carn_date  DATE NOT NULL,
    event_id   NUMBER(6) NOT NULL,
    entry_no   NUMBER(5) NOT NULL
);

COMMENT ON COLUMN team.team_id IS
    'Team identifier (unique)';

COMMENT ON COLUMN team.team_name IS
    'Team name';

COMMENT ON COLUMN team.carn_date IS
    'Carnival date for the team';

COMMENT ON COLUMN team.event_id IS
    'Event identifier (unique)';

COMMENT ON COLUMN team.entry_no IS
    'Entry number (unique only within an event)';

/* Add TEAM constraints here */
alter table team add constraint team_pk primary key(team_id)
alter table team add constraint team_un UNIQUE(team_name, carn_date)

alter table team add constraint team_fk1 FOREIGN key(carn_date)
references carnival(carn_date);

-- alter table team add constraint team_fk2 FOREIGN key(event_id)
-- references event(event_id);

alter table team add constraint team_fk3 FOREIGN key(event_id, entry_no)
references entry(event_id, entry_no)


-- Add all missing FK Constraints below here
