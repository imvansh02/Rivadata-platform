create or replace table  rivadataplatform.dataproduct.dim_student(
    student_key bigint not null,
    student_id string not null,
    student_name string not null,
    email string not null,
    city string,
    country string,
    phone_no string,
    linkedin_link string,
    github_link string,
    created_at timestamp not null,
    
    constraint pk_dim_student
        primary key (student_key)
);

INSERT INTO rivadataplatform.dataproduct.dim_student (
    student_key,
    student_id,
    student_name,
    email,
    city,
    country,
    phone_no,
    linkedin_link,
    github_link,
    created_at
)

SELECT 
row_number() over (
    order by cast(student_id as bigint)
) as student_key,
student_id,
name as student_name,
email, 
city, 
country, 
phone_no,
linkedin_link,
github_link,
created_at

from rivadataplatform.landing.students