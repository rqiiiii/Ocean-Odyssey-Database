/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T2-rm-insert.sql

--Student ID: 33521204
--Student Name: Gan Ruiqi

/* Comments for your marker:
Assumption:
Marathons often exprience delays and do not start on timme due to various factors. For instance,
a ceremony or speech that might take longer than planned, or large crowd of participants.

AI Assistance Declaration:
1. Tool Used: Chat gpt
2. How I Used It: Generated the average time taken for each event.
3. Modification: Made sure that the time given actually makes sense.
*/

-- Task 2 Load the COMPETITOR, ENTRY and TEAM tables with your own
-- test data following the data requirements expressed in the brief

-- =======================================
-- COMPETITOR
-- =======================================


INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 1,
           'Alice',
           'Tan',
           'F',
           TO_DATE('2000-03-15','YYYY-MM-DD'),
           'alice.tan@example.com',
           'Y',
           '0123456789' );


INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 2,
           'Nicholas',
           'Ho',
           'M',
           TO_DATE('2003-05-11','YYYY-MM-DD'),
           'nicHo@gmail.com',
           'Y',
           '0123201778' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 3,
           'Qiaoxin',
           'Ang',
           'F',
           TO_DATE('2004-10-30','YYYY-MM-DD'),
           'qang@gmail.com',
           'Y',
           '0122201248' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 4,
           'Jade',
           'Siau',
           'F',
           TO_DATE('2004-03-17','YYYY-MM-DD'),
           'jsiau@gmail.com',
           'Y',
           '0164207995' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 5,
           'Chris',
           'Chai',
           'M',
           TO_DATE('2004-01-06','YYYY-MM-DD'),
           'cchai@gmail.com',
           'Y',
           '0163204182' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 6,
           'Yunru',
           'Liew',
           'F',
           TO_DATE('2004-07-10','YYYY-MM-DD'),
           'yunliew@gmail.com',
           'N',
           '0174201120' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 7,
           'Michael',
           'Lee',
           'M',
           TO_DATE('1990-12-03','YYYY-MM-DD'),
           'michaellee@gmail.com',
           'N',
           '0192207897' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 8,
           'Jacob',
           'Tan',
           'M',
           TO_DATE('1985-04-15','YYYY-MM-DD'),
           'jacobtan@gmail.com',
           'N',
           '0104201101' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 9,
           'Emily',
           'Anderson',
           'F',
           TO_DATE('1991-12-01','YYYY-MM-DD'),
           'emilyanderson@gmail.com',
           'N',
           '0131641954' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 10,
           'Sarah',
           'Evans',
           'F',
           TO_DATE('1995-08-31','YYYY-MM-DD'),
           'evansarah@gmail.com',
           'N',
           '0168204156' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 11,
           'Daniel',
           'Ng',
           'M',
           TO_DATE('2002-09-22','YYYY-MM-DD'),
           'danielng@gmail.com',
           'Y',
           '0128231123' );


INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 12,
           'Mei',
           'Wong',
           'F',
           TO_DATE('2003-02-19','YYYY-MM-DD'),
           'meiwong@gmail.com',
           'Y',
           '0112311222' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 13,
           'Liam',
           'Chong',
           'M',
           TO_DATE('1999-06-10','YYYY-MM-DD'),
           'liamchong@gmail.com',
           'N',
           '0183004123' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 14,
           'Sophia',
           'Lim',
           'F',
           TO_DATE('2001-01-25','YYYY-MM-DD'),
           'sophialim@gmail.com',
           'Y',
           '0121236789' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 15,
           'Jason',
           'Teh',
           'M',
           TO_DATE('1998-11-30','YYYY-MM-DD'),
           'jasonteh@gmail.com',
           'N',
           '0178890023' );

COMMIT;

-- =======================================
-- ENTRY
-- =======================================
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 1,
           1,
           TO_DATE('08:01:33','HH24:MI:SS'),
           TO_DATE('08:40:21','HH24:MI:SS'),
           TO_DATE('00:38:48','HH24:MI:SS'),
           1,
           NULL,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 9,
           1,
           TO_DATE('08:02:11','HH24:MI:SS'),
           TO_DATE('10:33:34','HH24:MI:SS'),
           TO_DATE('02:31:23','HH24:MI:SS'),
           4,
           NULL,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 5,
           1,
           TO_DATE('08:01:49','HH24:MI:SS'),
           TO_DATE('10:22:14','HH24:MI:SS'),
           TO_DATE('02:20:25','HH24:MI:SS'),
           4,
           NULL,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 2,
           1,
           TO_DATE('08:31:16','HH24:MI:SS'),
           TO_DATE('09:12:11','HH24:MI:SS'),
           TO_DATE('00:40:55','HH24:MI:SS'),
           3,
           NULL,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 9,
           2,
           TO_DATE('08:02:21','HH24:MI:SS'),
           TO_DATE('11:21:11','HH24:MI:SS'),
           TO_DATE('03:18:50','HH24:MI:SS'),
           3,
           NULL,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 1,
           2,
           TO_DATE('08:30:50','HH24:MI:SS'),
           TO_DATE('09:21:34','HH24:MI:SS'),
           TO_DATE('00:50:44','HH24:MI:SS'),
           6,
           NULL,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 5,
           2,
           TO_DATE('08:02:25','HH24:MI:SS'),
           TO_DATE('10:42:21','HH24:MI:SS'),
           TO_DATE('02:39:56','HH24:MI:SS'),
           3,
           NULL,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 1,
           3,
           TO_DATE('09:31:51','HH24:MI:SS'),
           TO_DATE('09:58:51','HH24:MI:SS'),
           TO_DATE('00:27:00','HH24:MI:SS'),
           2,
           NULL,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 1,
           4,
           TO_DATE('09:31:53','HH24:MI:SS'),
           TO_DATE('09:58:51','HH24:MI:SS'),
           TO_DATE('00:26:58','HH24:MI:SS'),
           11,
           NULL,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 2,
           2,
           TO_DATE('08:32:17','HH24:MI:SS'),
           TO_DATE('09:47:42','HH24:MI:SS'),
           TO_DATE('01:15:25','HH24:MI:SS'),
           5,
           NULL,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 4,
           1,
           TO_DATE('08:32:31','HH24:MI:SS'),
           TO_DATE('09:59:28','HH24:MI:SS'),
           TO_DATE('01:26:57','HH24:MI:SS'),
           6,
           NULL,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 6,
           1,
           TO_DATE('08:31:02','HH24:MI:SS'),
           TO_DATE('08:57:15','HH24:MI:SS'),
           TO_DATE('00:26:13','HH24:MI:SS'),
           7,
           NULL,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 7,
           1,
           TO_DATE('08:31:00','HH24:MI:SS'),
           TO_DATE('08:59:48','HH24:MI:SS'),
           TO_DATE('00:28:48','HH24:MI:SS'),
           8,
           NULL,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 6,
           2,
           TO_DATE('08:31:07','HH24:MI:SS'),
           TO_DATE('09:03:12','HH24:MI:SS'),
           TO_DATE('00:32:05','HH24:MI:SS'),
           9,
           NULL,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 2,
           3,
           TO_DATE('08:30:50','HH24:MI:SS'),
           TO_DATE('09:37:18','HH24:MI:SS'),
           TO_DATE('01:06:28','HH24:MI:SS'),
           10,
           NULL,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 5,
           3,
           TO_DATE('08:02:12','HH24:MI:SS'),
           TO_DATE('11:18:14','HH24:MI:SS'),
           TO_DATE('03:16:02','HH24:MI:SS'),
           11,
           NULL,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 9,
           3,
           TO_DATE('08:01:13','HH24:MI:SS'),
           TO_DATE('10:57:36','HH24:MI:SS'),
           TO_DATE('02:56:23','HH24:MI:SS'),
           12,
           NULL,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 4,
           2,
           TO_DATE('08:31:14','HH24:MI:SS'),
           TO_DATE('09:27:59','HH24:MI:SS'),
           TO_DATE('00:56:45','HH24:MI:SS'),
           13,
           NULL,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 6,
           3,
           TO_DATE('08:30:41','HH24:MI:SS'),
           TO_DATE('09:02:17','HH24:MI:SS'),
           TO_DATE('00:31:36','HH24:MI:SS'),
           14,
           NULL,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 4,
           3,
           TO_DATE('08:31:06','HH24:MI:SS'),
           TO_DATE('09:02:17','HH24:MI:SS'),
           TO_DATE('00:31:11','HH24:MI:SS'),
           8,
           NULL,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 9,
           4,
           TO_DATE('08:01:24','HH24:MI:SS'),
           TO_DATE('10:54:48','HH24:MI:SS'),
           TO_DATE('02:53:24','HH24:MI:SS'),
           1,
           NULL,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 2,
           4,
           TO_DATE('08:31:02','HH24:MI:SS'),
           TO_DATE('09:28:27','HH24:MI:SS'),
           TO_DATE('00:57:25','HH24:MI:SS'),
           12,
           NULL,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 2,
           5,
           NULL,
           NULL,
           NULL,
           12,
           NULL,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 5,
           4,
           NULL,
           NULL,
           NULL,
           2,
           NULL,
           4 );


INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 6,
           4,
           TO_DATE('08:31:51','HH24:MI:SS'),
           TO_DATE('08:51:16','HH24:MI:SS'),
           TO_DATE('00:19:25','HH24:MI:SS'),
           2,
           NULL,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 2,
           6,
           TO_DATE('08:31:37','HH24:MI:SS'),
           TO_DATE('09:07:54','HH24:MI:SS'),
           TO_DATE('00:36:17','HH24:MI:SS'),
           8,
           NULL,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 4,
           4,
           TO_DATE('08:32:01','HH24:MI:SS'),
           TO_DATE('09:41:02','HH24:MI:SS'),
           TO_DATE('01:09:01','HH24:MI:SS'),
           1,
           NULL,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 9,
           5,
           TO_DATE('08:01:15','HH24:MI:SS'),
           TO_DATE('11:11:13','HH24:MI:SS'),
           TO_DATE('03:09:58','HH24:MI:SS'),
           11,
           NULL,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 5,
           5,
           TO_DATE('08:01:13','HH24:MI:SS'),
           TO_DATE('11:04:11','HH24:MI:SS'),
           TO_DATE('03:02:58','HH24:MI:SS'),
           2,
           NULL,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES ( 9,
           6,
           TO_DATE('08:01:41','HH24:MI:SS'),
           TO_DATE('11:19:34','HH24:MI:SS'),
           TO_DATE('03:17:53','HH24:MI:SS'),
           14,
           NULL,
           1 );

-- =======================================
-- TEAM
-- =======================================
INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( 1,
           'Miles of Smiles',
           (
               SELECT carn_date
               FROM event
               WHERE event_id = 1
           ),
           1,
           1 );


INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( 2,
           'Chasing Dreams',
           (
               SELECT carn_date
               FROM event
               WHERE event_id = 2
           ),
           2,
           5 );

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( 3,
           'Road Runners',
           (
               SELECT carn_date
               FROM event
               WHERE event_id = 5
           ),
           5,
           1 );

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( 4,
           'Road Runners',
           (
               SELECT carn_date
               FROM event
               WHERE event_id = 9
           ),
           9,
           3 );

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( 5,
           'Road Runners',
           (
               SELECT carn_date
               FROM event
               WHERE event_id = 2
           ),
           2,
           3 );

COMMIT;

/* Update Group Leader */
UPDATE entry
SET
    team_id = 1
WHERE entry_no = 1
      AND event_id = 1;

UPDATE entry
SET
    team_id = 2
WHERE entry_no = 2
      AND event_id = 5;

UPDATE entry
SET
    team_id = 3
WHERE entry_no = 1
      AND event_id = 4;

UPDATE entry
SET
    team_id = 4
WHERE entry_no = 3
      AND event_id = 9;

UPDATE entry
SET
    team_id = 5
WHERE entry_no = 3
      AND event_id = 2;

COMMIT;

/*
Update Group Member
*/
UPDATE entry
SET
    team_id = 1
WHERE entry_no = 1
      AND event_id = 2;

UPDATE entry
SET
    team_id = 1
WHERE entry_no = 2
      AND event_id = 1;

UPDATE entry
SET
    team_id = 1
WHERE entry_no = 2
      AND event_id = 2;

UPDATE entry
SET
    team_id = 2
WHERE entry_no = 1
      AND event_id = 5;

UPDATE entry
SET
    team_id = 2
WHERE entry_no = 3
      AND event_id = 4;

UPDATE entry
SET
    team_id = 2
WHERE entry_no = 4
      AND event_id = 4;

UPDATE entry
SET
    team_id = 3
WHERE entry_no = 2
      AND event_id = 4;

UPDATE entry
SET
    team_id = 4
WHERE entry_no = 1
      AND event_id = 9;

UPDATE entry
SET
    team_id = 4
WHERE entry_no = 5
      AND event_id = 9;

UPDATE entry
SET
    team_id = 5
WHERE entry_no = 4
      AND event_id = 1;

COMMIT;