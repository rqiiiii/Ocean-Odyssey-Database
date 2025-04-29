

ALTER TABLE UNIT
ADD credit_points NUMBER(2)
DEFAULT 6 not null
ADD CONSTRAINT chk_credit_points CHECK (credit_points IN (3, 6, 12));

CREATE TABLE COURSE (
    course_code CHAR(5),
    course_name VARCHAR2(50) NOT NULL,
    course_total_points NUMBER(3) 
);
COMMENT ON COLUMN course.course_code IS
    'Course Code';

COMMENT ON COLUMN course.course_name IS
    'Course Name';

COMMENT ON COLUMN course.course_total_points IS
    'Course total credit point';

alter table course add constraint course_pk primary key(course_code);

drop table course purge;

CREATE TABLE COURSE_UNIT (
    course_code VARCHAR2(10),
    unit_code VARCHAR2(10),
    PRIMARY KEY (course_code, unit_code),
    FOREIGN KEY (course_code) REFERENCES COURSE(course_code),
    FOREIGN KEY (unit_code) REFERENCES UNIT(unit_code)
);
