/*
Database Teaching Team
applied9_sql_basic.sql

student id: 
student name:
last modified date:

*/

/* Part A - Retrieving data from a single table */

-- A1
SELECT unitcode, unitname, unitdesc
from uni.UNIT
order by unitcode;

-- A2
Select stuid, stufname, stulname, studob, stuaddress, stuphone, stuemail
from uni.student
WHERE upper(stuaddress) LIKE upper('%Caulfield');

-- A3
SELECT stuid,stufname,stulname,studob,stuaddress,stuphone,stuemail
FROM uni.student
WHERE stulname LIKE 'M%'
ORDER BY stuid;

-- A4
SELECT stuid, stulname, stufname, stuaddress
FROM uni.student
where upper(stulname) like 'S%'
and lower(stufname) like '%i%'
order by stuid;

-- A5


-- A6
Select unitcode, ofsemester
from uni.OFFERING
where to_char(ofyear, 'yyyy') = '2021'
order by unitcode, ofsemester;

-- A7
Select ofyear, ofsemester, unitcode
from uni.ENROLMENT
where ofsemester = 2
and to_char(ofyear, 'yyyy') = '2019'
or to_char(ofyear,'yyyy') = '2020'
order by OFYEAR, UNITCODE;


-- A8
select stuid, unitcode, enrolmark
from UNI.ENROLMENT
where ofsemester = 2
and to_char(ofyear,'yyyy') = '2021'
and enrolmark < 50
order by stuid, unitcode;

-- A9
select stuid, enrolmark, enrolgrade, unitcode
from uni.ENROLMENT
where unitcode = 'FIT3176'
and enrolmark is null
and enrolgrade is null
order by stuid;


/* Part B - Retrieving data from multiple tables */

-- B1
select unitcode, ofsemester, 
stafffname, stafflname
from uni.offering o join uni.staff s
on o.staffid = s.staffid
where to_char(ofyear,'yyyy') = '2021'
order by ofsemester, unitcode;

select unitcode, ofsemester, 
stafffname, stafflname
from uni.offering join uni.staff
using(staffid) /*Spelling of the key is the same*/
where to_char(ofyear,'yyyy') = '2021'
order by ofsemester, unitcode;

select unitcode, ofsemester, 
stafffname, stafflname
from uni.offering natural join uni.staff
where to_char(ofyear,'yyyy') = '2021'
order by ofsemester, unitcode;

-- B2
select unitcode, unitname, 
ofyear, ofsemester
from uni.UNIT natural join uni.enrolment
order by unitcode;

-- B3
select stuid,
stufname ||' '|| stulname as student, /*if i rename to one word then no need ""*/
unitname
from uni.student
join uni.enrolment using(stuid)
join uni.unit using(unitcode)
where ofsemester = 1
and to_char(ofyear,'yyyy') = '2021'
order by unitname,stuid;

-- B4


-- B5


-- B6
select unitcode, unitname,
ofsemester, 
to_char(ofyear,'yyyy') as year,
nvl(to_char(enrolmark, '990'),'N/A') as mark, 
-- 9 means optional 0 means madatory so this means max is 3 num and min 1 number
-- 000
-- 55 -> 055
-- 900
-- 55 -> 55
-- 990
-- 55-> 55
nvl(enrolgrade,'N/A') as grade
from uni.UNIT
join uni.enrolment using(unitcode)
join uni.student using(stuid)
where upper(stufname) = upper('Brier')
and upper(stulname) = upper('Kilgour')
order by year, ofsemester, unitcode; 

-- B7


-- B8


-- B9


-- B10
