/*
Database Teaching Team
applied10_sql_intermediate.sql

student id: 
student name:
last modified date:

*/

--1
select max(enrolmark) as maximum_mark
from uni.ENROLMENT
where ofsemester = 2
and to_char(ofyear,'yyyy') = '2019'
and upper(unitcode) ='FIT9136';

--2
select to_char(avg(enrolmark),'990.00') as average_mark
from uni.ENROLMENT
where ofsemester =2
and to_char(ofyear, 'yyyy') = '2020'
and upper(unitcode) = 'FIT2094';

--3
select to_char(ofyear, 'yyyy') as year,
ofsemester,
to_char(avg(enrolmark),'990.00') as average_mark
from uni.enrolment
where upper(unitcode) = 'FIT9136'
group by  to_char(ofyear,'yyyy'), ofsemester
order by year, ofsemester;

--4
-- a. 
SELECT COUNT(stuid) AS student_count
FROM uni.ENROLMENT
WHERE upper(unitcode) = 'FIT1045'
and to_char(ofyear,'yyyy') = '2019';

-- b. Repeat students are only counted once across 2019
SELECT COUNT(distinct stuid) AS student_count
FROM uni.ENROLMENT
WHERE upper(unitcode) = 'FIT1045'
and to_char(ofyear,'yyyy') = '2019';


--5
select COUNT(unitcode)
from uni.prereq
where upper(unitcode) = 'FIT5145';

--6
select unitcode, ofsemester,
count(unitcode) AS unit_count
from uni.enrolment
where to_char(ofyear,'yyyy') ='2019'
group by unitcode, ofsemester
order by unit_count,unitcode,ofsemester;

--7
select count()


--8



--9
select prerequnitcode,unitname,
count(p.unitcode) 
from uni.prereq p
join uni.unit u on prerequnitcode = u.unitcode
group by prerequnitcode,unitname
order by prerequnitcode;


--10
select unitcode,unitname
-- count(stuid)
from uni.enrolment
join uni.unit using(unitcode)
where ofsemester = 2
and to_char(ofyear,'yyyy') = 2021
and upper(enrolgrade) = 'DEF'
group by unitcode,unitname
having count(stuid) >= 2
order by unitcode;

--11
-- select stuid,
-- stufname ||''|| stulname as full_name,
-- to_char(studob, 'dd-Mon-yyyy' as date_of_birth)
-- from uni.student
-- join uni.enrolment using(stuid)
-- where upper(unitcode) ='FIT9132' 
-- and studob=(
--     select min(studob),
--     from uni.student;
--     join uni.enrolment using(stuid)
--     where upper(unitcode) = 'FIT9132'
-- )
-- order by stuid;
SELECT stuid,
       stufname || ' ' || stulname AS full_name,
       TO_CHAR(studob, 'dd-Mon-yyyy') AS date_of_birth
FROM uni.student
JOIN uni.enrolment USING (stuid)
WHERE UPPER(unitcode) = 'FIT9132'
  AND studob = (
    SELECT MIN(studob)
    FROM uni.student
    JOIN uni.enrolment USING (stuid)
    WHERE UPPER(unitcode) = 'FIT9132'
)
ORDER BY stuid;



--12
select unitcode, ofsemester, count(stuid) as no_of_student
from uni.enrolment
where to_char(ofyear,'yyyy') = '2019'
group by unitcode, ofsemester
having count(stuid) = (
    select max(count(stuid)) --, unitcode, ofsemester
    from uni.enrolment
    where to_char(ofyear,'yyyy') = '2019'
    group by unitcode, ofsemester
)
order by ofsemester, unitcode;



--13







