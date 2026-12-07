create database if not exists hospitaldb;

use hospitaldb;
 
create table hospital (
hospital_id bigint unsigned auto_increment primary key ,
hospital_name varchar(150) not null, 
registration_no varchar(60) unique not null,
phone varchar(30) not null,
email varchar(120),
address text,
created_at timestamp not null default current_timestamp,
updated_at datetime not null default current_timestamp on update current_timestamp
) engine=InnoDB;

create table hospital_site (
site_id bigint unsigned auto_increment primary key,
hospital_id bigint unsigned not null,
site_name varchar(120) not null,
address text,
phone varchar(30) ,
is_active boolean not null default True,
constraint fk_site_hospital foreign key (hospital_id) references hospital(hospital_id)
)engine=InnoDB;

create table building (
building_id bigint unsigned auto_increment primary key,
site_id bigint unsigned not null,
building_name varchar(120) not null,
constraint fk_building_site foreign key (site_id) references hospital_site(site_id),
unique key uq_building (site_id, building_name)
)engine=InnoDB;

create table floor (
floor_id bigint unsigned auto_increment primary key,
building_id bigint unsigned not null,
floor_name varchar(60) not null,
floor_number int not null,
constraint fk_floor_building foreign key (building_id) references  building(building_id), 
unique uq_floor (building_id,floor_number)
)engine=InnoDB; 

create table department (
department_id bigint unsigned auto_increment primary key ,
hospital_id bigint unsigned not null,
department_name varchar(120) not null,
is_active boolean not null default True,
description text,
constraint fk_department_hospital foreign key (hospital_id) references hospital(hospital_id),
unique uq_department (hospital_id, department_name)
)engine=InnoDB;

create table speciality (
speciality_id bigint unsigned auto_increment primary key,
speciality_name varchar(120) not null unique,
description text
)engine=InnoDB;

create table service_location (
service_location_id bigint unsigned auto_increment primary key,
site_id bigint unsigned not null,
department_id bigint unsigned,
floor_id bigint unsigned,
location_name varchar(120) not null,
location_type ENUM('CLINIC','WARD','EMERGENCY','THEATRE','LAB','IMAGING','PHARMACY','OTHER') not null,
location_status enum('AVAILABLE','IN_USE','MAINTENANCE','CLOSED')NOT NULL DEFAULT 'AVAILABLE',
is_active boolean not null default True,
constraint fk_sl_site foreign key(site_id) references hospital_site(site_id),
constraint fk_sl_dept foreign key(department_id) references department(department_id),
constraint fk_sl_floor foreign key(floor_id) references floor(floor_id),
unique key uq_service_location (site_id, location_name),
key ix_sl_type (location_type)
)engine=InnoDB;

create table ward (
ward_id bigint unsigned auto_increment primary key,
service_location_id bigint unsigned not null unique,
ward_name varchar(120) not null,
gender_policy ENUM('ANY','MALE','FEMALE')not null default 'ANY', 
constraint fk_ward_location foreign key(service_location_id) references service_location(service_location_id)
)engine=InnoDB;

create table room (
room_id bigint unsigned auto_increment primary key,
ward_id bigint unsigned not null,
room_number varchar(30) not null,
room_type varchar(60),
constraint fk_room_ward foreign key(ward_id) references ward(ward_id),
unique key uq_room (ward_id,room_number)
)engine=InnoDB;

create table bed(
bed_id bigint unsigned auto_increment primary key,
room_id bigint unsigned not null,
bed_number varchar(30) not null,
bed_status ENUM('AVAILABLE','OCCUPIED','MAINTENANCE','CLOSED') not null default 'AVAILABLE',
constraint fk_bed_room foreign key(room_id) references room(room_id),
 unique key uq_bed (room_id,bed_number)
)engine=InnoDB;



create table employee (
employee_id bigint unsigned auto_increment primary key,
employee_no varchar(40) not null unique,
first_name varchar(80) not null,
last_name varchar(80) not null,
date_of_birth date,
gender_id bigint unsigned,
professional_role_id bigint unsigned not null,
phone varchar(30),
email varchar(120) unique,
hire_date date,
employee_status ENUM('ACTIVE','INACTIVE','ON_LEAVE','TERMINATED')not null default 'ACTIVE',
is_active boolean not null default True,
created_at datetime not null default current_timestamp,
updated_at datetime not null default current_timestamp on update current_timestamp,
constraint fk_emp_gender foreign key (gender_id) references reference_code(reference_id),
constraint fk_emp_role foreign key (professional_role_id) references reference_code(reference_id),
key ix_employee_name (last_name, first_name)
)engine=InnoDB;

create table clinician (
clinician_id bigint  unsigned auto_increment primary key,
employee_id bigint unsigned not null unique,
speciality_id bigint unsigned,
professional_role_id bigint unsigned not null,
registration_no varchar(80) unique,
constraint fk_clinician_employee foreign key(employee_id) references employee(employee_id),
constraint fk_clinician_speciality foreign key(speciality_id) references speciality(speciality_id)

)engine=InnoDB;

create table employee_department (
employee_id bigint unsigned not null,
department_id bigint unsigned not null, 
is_primary boolean not null default false,
assigned_from date,
assigned_to date,
primary key(employee_id,department_id),
constraint fk_ed_employee foreign key(employee_id) references employee(employee_id),
constraint fk_ed_department foreign key(department_id) references department(department_id),
check(assigned_to is null or assigned_from is null or assigned_to>=assigned_from)
)engine=InnoDB;

create table staff_schedule (
schedule_id bigint unsigned auto_increment primary key,
employee_id bigint unsigned not null,
service_location_id bigint unsigned,
shift_start datetime not null,
shift_end datetime not null,
schedule_status ENUM('PLANNED','CONFIRMED','CANCELLED','COMPLETED') not null default 'PLANNED',
constraint fk_schedule_employee foreign key(employee_id) references employee(employee_id),
constraint fk_schedule_location foreign key(service_location_id) references service_location(service_location_id),
check(shift_end>shift_start),
key ix_schedule_emp_start (employee_id, shift_start)
)engine=InnoDB;

create table user_account (
user_id bigint unsigned auto_increment primary key,
employee_id bigint unsigned unique,
username varchar(80) not null unique,
password_hash varchar(255) not null,
account_status enum('ACTIVE','LOCKED','DISABLED') not null default 'ACTIVE',
last_login datetime,
is_active boolean not null default True,
created_at timestamp not null default current_timestamp ,
updated_at datetime not null default current_timestamp on update current_timestamp,
constraint fk_user_employee foreign key(employee_id) references employee(employee_id)
)engine=InnoDB;

create table access_role (
role_id bigint unsigned auto_increment primary key,
role_name varchar(80) not null unique,
description text
)engine=InnoDB;

create table permission (
permission_id bigint unsigned auto_increment primary key,
permission_code varchar(100) not null unique,
description varchar(255)
)engine=InnoDB;

create table user_role(
user_id bigint unsigned not null,
role_id bigint unsigned not null,
assigned_at timestamp not null default current_timestamp,
primary key(user_id,role_id),
constraint fk_ur_user foreign key(user_id) references user_account(user_id),
constraint fk_ur_role foreign key(role_id) references access_role(role_id)
)engine=InnoDB;

create table role_permission (
role_id bigint unsigned not null,
permission_id bigint unsigned not null,
primary key(role_id,permission_id),
constraint fk_rp_role foreign key(role_id) references access_role(role_id),
constraint fk_rp_permission foreign key(permission_id) references permission(permission_id)
)engine=InnoDB;
