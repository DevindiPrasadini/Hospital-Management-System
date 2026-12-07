use hospitaldb;

create table reference_code (
reference_id bigint unsigned auto_increment primary key,
category varchar(40) not null,
code varchar(40) not null,
display_name varchar(120) not null,
sort_order smallint unsigned not null default 0,
is_active boolean not null default True,
unique key qu_reference_category_code (category, code)
)engine=InnoDB;

create table code_system (
code_system_id bigint unsigned auto_increment primary key,
system_code varchar(30) not null unique,
system_name varchar(120) not null,
system_version varchar(30),
system_uri varchar(255),
is_active boolean not null default True
)engine=InnoDB;

create table country (
country_id bigint unsigned auto_increment primary key,
iso_code varchar(2) not null unique,
country_name varchar(100) not null unique
)engine=InnoDB;

create table language (
language_id bigint unsigned auto_increment primary key,
iso_code varchar(80) not null unique
)engine= InnoDB;

create table unit_of_measure (
unit_id bigint unsigned auto_increment primary key,
unit_code varchar(20) not null unique,
unit_name varchar(80) not null
)engine=InnoDB;

alter table language
modify iso_code varchar(8) not null,
add column language_name varchar(80) null after iso_code;
