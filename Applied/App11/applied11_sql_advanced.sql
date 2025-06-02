/*
Database Teaching Team
applied11_sql_advanced.sql

student id: 
student name:
last modified date:

*/
--1
select unitcode, unitname,
to_char(ofyear,'yyyy') as year,
ofsemester,
enrolmark,
case upper(enrolgrade)
    when 'N' then 'Fail'
    when 'P' then 'Pass'
    when 'C' then 'Credit'
    when 'D' then 'Distinction'
    when 'HD' then 'High Distinction'
end as explained_grade
from uni.enrolment
join uni.unit using(unitcode)
join uni.student using(stuid)
where upper(stufname) = upper('Claudette')
and upper(stulname) = upper('Serman')
order by year, ofsemester, unitcode;



--2



--3


--4
-- got aggregate then need group by
/* Using outer join */
select unitcode, unitname,
count(prerequnitcode)
from uni.PREREQ
right join uni.unit using(unitcode)
group by unitcode, unitname
having count(prerequnitcode) = 0
order by unitcode;


/* Using set operator MINUS */
select unitcode, unitname
from uni.unit 
MINUS
select unitcode, unitname
from uni.unit join uni.prereq using(unitcode)
order by unitcode;

/* Using subquery */
select unitcode, unitname
from uni.unit
where unitcode not in(
    select unitcode from uni.prereq
)
order by unitcode;


--5



--6



--7



--8
select staffid,
stafffname ||''|| stafflname as staffname,
'Lecture' as Type,
count(unitcode) as no_of_classes,
sum(clduration) as total_hours,
to_char(sum(clduration) * 75.6, '$900') as weekly_payment
from uni.schedclass
join uni.staff using (staffid)
where upper(cltype) ='L'
and ofsemester = 1
and to_char(ofyear,'yyyy') = '2020'
group by staffid,
stafffname ||''|| stafflname
UNION
select staffid,
stafffname ||''|| stafflname as staffname,
'Tutorial' as Type,
count(unitcode) as no_of_classes,
sum(clduration) as total_hours,
lpad(to_char(sum(clduration) * 42.85, '$900'),14,'') as weekly_payment
from uni.schedclass
join uni.staff using (staffid)
where upper(cltype) ='T'
and ofsemester = 1
and to_char(ofyear,'yyyy') = '2020'
group by staffid,
stafffname ||''|| stafflname
order by staffid, type;
    
--9


    
--10







