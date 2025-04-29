insert into student VALUES
(
    11111111, 'Bloggs', 'Fred', to_date('1-Jan_2003','dd-Mon-yyyy')
);
insert into unit VALUES
(
    'FIT9132', 'Introduction to Databases'
);
insert into enrolment VALUES
(
    11111111, 'FIT9132', to_date('2022','yyyy')
);
commit;

drop sequence student_seq;
create sequence student_seq start with 11111115 increment by 1;

insert into student VALUES
(
    student_seq.NEXTVAL, 'Mouse', 'Mickey', to_date('1-Jan_2003','dd-Mon-yyyy')
);

insert into enrolment VALUES
(
    student_seq.CURRVAL, 'FIT9132', to_date('2022','yyyy')
);
commit;

/*
advanced insert
*/
insert into student VALUES
(
    student_seq.NEXTVAL, 'Mouse', 'Minnie', to_date('1-Jan_2003','dd-Mon-yyyy')
);

insert into enrolment VALUES
(
    (select stu_nbr from student where upper(stu_lname) = upper('Mouse') and upper(stu_fname) = upper('Minnie')),
    (select unit_code from unit where upper(unitname) = upper('introduction to databases')),
     'FIT9132', to_date('2022','yyyy'), 1, null, null
);
commit;

drop table FIT9132_STUDENT cascade constraints purge
create table FIT9132_STUDENT as select * from enrolment where upper(unit_code) = 'FIT9132'

select * from cat;

select * from FIT9132_STUDENT;

update unit set unit_name = 'place holder unit' where upper(unit_code) = 'FIT9999';
commit;

update enrolment set enrol_mark = 75, enroll_grade ='D' where stu_nbr = 11111113
and enrol_semester = 1 and enrol_year = to_date('2023','yyyy')
and unit_code = (select unit_code from unit where upper(unit_name) = upper('Introduction to Databases'));
commit;

update enrolment set enrol_grade = 'N' where enrol_mark between 0 and 44;
commit;

ALTER TABLE enrolment
    DISABLE CONSTRAINT unit_enrolment_fk;
update unit set unit_code= 'FIT5161' where upper(unit_code) = 'FIT9161';
update enrolment set unit_code = 'FIT5161' where upper(unit_code) = 'FIT9161';
commit;
ALTER TABLE enrolment
    ENABLE CONSTRAINT unit_enrolment_fk;

/*
DELETE
*/
delete from enrolment where stu_nbr = '1111114' and enrol_year = to_date('2023','yyyy');
commit;

delete from unit where upper(unit_name) = upper('Student''s Life');
commit;

delete from enrolment where stu_nbr = '11111111';
delete from student where stu_nbr = '11111111';
commit;