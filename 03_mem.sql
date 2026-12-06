USE hospitaldb;

CREATE TABLE admission (
admission_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, 
encounter_id BIGINT UNSIGNED NOT NULL UNIQUE,
 admission_type ENUM('EMERGENCY','ELECTIVE','TRANSFER','OTHER') NOT NULL,
 admission_status enum('ADMITTED','DISCHARGED') not null default 'ADMITTED',
 admitted_at DATETIME NOT NULL,
 admitting_clinician_id BIGINT UNSIGNED NOT NULL,
 admission_reason TEXT,
 discharged_at datetime ,
 discharge_destination varchar(100),
 discharged_summary text,
 discharged_by bigint unsigned,
 updated_at datetime not null default current_timestamp on update current_timestamp ,
 CONSTRAINT fk_adm_enc FOREIGN KEY(encounter_id) REFERENCES encounter(encounter_id),
 CONSTRAINT fk_adm_clin FOREIGN KEY(admitting_clinician_id) REFERENCES clinician(clinician_id),
 constraint fk_adm_disch foreign key (discharged_by) references clinician(clinician_id),
 check (discharged_at is null or discharged_at >= admitted_at),
 key ix_adm_admitted (admitted_at)
 ) ENGINE=InnoDB;
 
CREATE TABLE bed_assignment (
bed_assignment_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 admission_id BIGINT UNSIGNED NOT NULL, 
 bed_id BIGINT UNSIGNED NOT NULL,
 assigned_from DATETIME NOT NULL,
 assigned_to DATETIME, 
 assigned_by BIGINT UNSIGNED,
 open_bed_id bigint unsigned generated always as (case when assigned_to is null then bed_id else null end) stored,
 open_admission_id bigint unsigned generated always as (case when assigned_to is null then admission_id else null end) stored,
 CONSTRAINT fk_ba_admission FOREIGN KEY(admission_id) REFERENCES admission(admission_id),
 CONSTRAINT fk_ba_bed FOREIGN KEY(bed_id) REFERENCES bed(bed_id),
 CONSTRAINT fk_ba_employee FOREIGN KEY(assigned_by) REFERENCES employee(employee_id),
 CHECK(assigned_to IS NULL OR assigned_to>assigned_from),
 unique key uq_ba_open_bed (open_bed_id),
 unique key uq_ba_open_admission (open_admission_id) ,
 key ix_ba_adm_from (admission_id, assigned_from),
 key ix_ba_bed_from (bed_id, assigned_from)
 ) ENGINE=InnoDB;
 
CREATE TABLE clinical_note (
note_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 encounter_id BIGINT UNSIGNED NOT NULL,
 note_type_id BIGINT UNSIGNED NOT NULL,
 author_user_id BIGINT UNSIGNED NOT NULL,
 note_text LONGTEXT NOT NULL,
 is_active boolean not null default True,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, 
 updated_at datetime not null default current_timestamp on update current_timestamp,
 CONSTRAINT fk_note_enc FOREIGN KEY(encounter_id) REFERENCES encounter(encounter_id),
 CONSTRAINT fk_note_type FOREIGN KEY(note_type_id) REFERENCES clinical_note_type(note_type_id),
 CONSTRAINT fk_note_user FOREIGN KEY(author_user_id) REFERENCES user_account(user_id),
 key ix_note_encounter (encounter_id)
 ) ENGINE=InnoDB;
 
CREATE TABLE clinical_note_amendment (
amendment_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 note_id BIGINT UNSIGNED NOT NULL,
 amended_by BIGINT UNSIGNED NOT NULL,
 amended_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 amendment_reason VARCHAR(255) NOT NULL, 
 revised_text LONGTEXT NOT NULL, 
 CONSTRAINT fk_amend_note FOREIGN KEY(note_id) REFERENCES clinical_note(note_id),
 CONSTRAINT fk_amend_user FOREIGN KEY(amended_by) REFERENCES user_account(user_id)
 ) ENGINE=InnoDB;
 
CREATE TABLE clinical_form_response (
response_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 form_id BIGINT UNSIGNED NOT NULL,
 encounter_id BIGINT UNSIGNED NOT NULL, 
 completed_by BIGINT UNSIGNED NOT NULL,
 response_data JSON NOT NULL,
 completed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_cfr_form FOREIGN KEY(form_id) REFERENCES clinical_form(form_id),
 CONSTRAINT fk_cfr_enc FOREIGN KEY(encounter_id) REFERENCES encounter(encounter_id),
 CONSTRAINT fk_cfr_user FOREIGN KEY(completed_by) REFERENCES user_account(user_id),
 key ix_cfr_encounter (encounter_id)
 ) ENGINE=InnoDB;
 
 create table clinical_code (
 clinical_code_id bigint unsigned auto_increment primary key,
 code_system_id bigint unsigned not null,
 code_kind enum('DIAGNOSIS','PROCEDURE') not null,
 code_value varchar(40) not null,
 description varchar(255) not null,
 is_active boolean not null default True,
 constraint fk_cc_system foreign key (code_system_id) references code_system(code_system_id),
 unique key uq_clinical_code (code_system_id, code_kind, code_value)
 )engine=InnoDB;
 
CREATE TABLE patient_problem (
problem_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, 
patient_id BIGINT UNSIGNED NOT NULL,
 clinical_code_id BIGINT UNSIGNED NOT NULL, 
 recorded_by BIGINT UNSIGNED NOT NULL,
 onset_date DATE, resolved_date DATE,
 problem_status ENUM('ACTIVE','RESOLVED','INACTIVE') NOT NULL DEFAULT 'ACTIVE',
 updated_at datetime not null default current_timestamp on update current_timestamp,
 CONSTRAINT fk_prob_patient FOREIGN KEY(patient_id) REFERENCES patient(patient_id),
 CONSTRAINT fk_prob_code FOREIGN KEY(clinical_code_id) REFERENCES clinical_code(clinical_code_id),
 CONSTRAINT fk_prob_clin FOREIGN KEY(recorded_by) REFERENCES clinician(clinician_id),
 CHECK(resolved_date IS NULL OR onset_date IS NULL OR resolved_date>=onset_date),
 key ix_prob_patient (patient_id)
 ) ENGINE=InnoDB;
 
CREATE TABLE encounter_diagnosis (
encounter_diagnosis_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 encounter_id BIGINT UNSIGNED NOT NULL,
 clinical_code_id BIGINT UNSIGNED NOT NULL,
 diagnosed_by BIGINT UNSIGNED NOT NULL,
 diagnosis_type ENUM('PRIMARY','SECONDARY') NOT NULL DEFAULT 'SECONDARY', 
 diagnosed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_edg_enc FOREIGN KEY(encounter_id) REFERENCES encounter(encounter_id),
 CONSTRAINT fk_edg_code FOREIGN KEY(clinical_code_id) REFERENCES clinical_code(clinical_code_id),
 CONSTRAINT fk_edg_clin FOREIGN KEY(diagnosed_by) REFERENCES clinician(clinician_id),
 UNIQUE uq_enc_diag (encounter_id,clinical_code_id)
 ) ENGINE=InnoDB;
 

CREATE TABLE patient_procedure (
patient_procedure_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 encounter_id BIGINT UNSIGNED NOT NULL,
 clinical_code_id BIGINT UNSIGNED NOT NULL,
 performed_by BIGINT UNSIGNED NOT NULL,
 performed_at DATETIME,
 procedure_notes TEXT,
 procedure_status ENUM('PLANNED','PERFORMED','CANCELLED') NOT NULL DEFAULT 'PLANNED',
 CONSTRAINT fk_pp_enc FOREIGN KEY(encounter_id) REFERENCES encounter(encounter_id),
 CONSTRAINT fk_pp_code FOREIGN KEY(clinical_code_id) REFERENCES clinical_code(clinical_code_id),
 CONSTRAINT fk_pp_clin FOREIGN KEY(performed_by) REFERENCES clinician(clinician_id)
 ) ENGINE=InnoDB;
 
CREATE TABLE allergy (
allergy_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 patient_id BIGINT UNSIGNED NOT NULL, 
 allergen VARCHAR(150) NOT NULL,
 reaction VARCHAR(255),
 severity ENUM('MILD','MODERATE','SEVERE','UNKNOWN') NOT NULL DEFAULT 'UNKNOWN',
 recorded_by BIGINT UNSIGNED, active BOOLEAN NOT NULL DEFAULT TRUE,
 CONSTRAINT fk_all_patient FOREIGN KEY(patient_id) REFERENCES patient(patient_id),
 CONSTRAINT fk_all_clin FOREIGN KEY(recorded_by) REFERENCES clinician(clinician_id),
 key ix_allergy_patient (patient_id)
 ) ENGINE=InnoDB;
 
CREATE TABLE observation_type (
observation_type_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 observation_name VARCHAR(80) NOT NULL UNIQUE,
 code_system_id bigint unsigned,
 code_value varchar(40),
 default_unit_id BIGINT UNSIGNED,
 constraint fk_ot_system foreign key (code_system_id) references code_system(code_system_id),
 CONSTRAINT fk_ot_unit FOREIGN KEY(default_unit_id) REFERENCES unit_of_measure(unit_id),
 unique key uq_obs_type_code (code_system_id, code_value)
 ) ENGINE=InnoDB;

CREATE TABLE observation (
observation_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 patient_id BIGINT UNSIGNED NOT NULL,
 encounter_id BIGINT UNSIGNED,
 observation_type_id BIGINT UNSIGNED NOT NULL,
 recorded_by BIGINT UNSIGNED NOT NULL,
 observed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 numeric_value DECIMAL(12,3),
 text_value VARCHAR(255),
 unit_id BIGINT UNSIGNED,
 CONSTRAINT fk_obs_patient FOREIGN KEY(patient_id) REFERENCES patient(patient_id),
 CONSTRAINT fk_obs_enc FOREIGN KEY(encounter_id) REFERENCES encounter(encounter_id), 
 CONSTRAINT fk_obs_type FOREIGN KEY(observation_type_id) REFERENCES observation_type(observation_type_id), 
 CONSTRAINT fk_obs_clin FOREIGN KEY(recorded_by) REFERENCES clinician(clinician_id),
 CONSTRAINT fk_obs_unit FOREIGN KEY(unit_id) REFERENCES unit_of_measure(unit_id),
 CHECK(numeric_value IS NOT NULL OR text_value IS NOT NULL),
 key ix_obs_patient_time (patient_id, observed_at),
 key ix_obs_encounter (encounter_id)
 ) ENGINE=InnoDB;
 
CREATE TABLE nursing_care_plan (
care_plan_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 encounter_id BIGINT UNSIGNED NOT NULL,
 created_by BIGINT UNSIGNED NOT NULL,
 goal TEXT NOT NULL,
 interventions TEXT,
 plan_status ENUM('ACTIVE','COMPLETED','CANCELLED') NOT NULL DEFAULT 'ACTIVE',
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_ncp_enc FOREIGN KEY(encounter_id) REFERENCES encounter(encounter_id),
 CONSTRAINT fk_ncp_emp FOREIGN KEY(created_by) REFERENCES employee(employee_id)
 ) ENGINE=InnoDB;

CREATE TABLE nursing_task (
nursing_task_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 care_plan_id BIGINT UNSIGNED NOT NULL,
 assigned_to BIGINT UNSIGNED,
 task_description TEXT NOT NULL,
 due_at DATETIME, 
 completed_at DATETIME,
 task_status ENUM('PENDING','IN_PROGRESS','COMPLETED','CANCELLED') NOT NULL DEFAULT 'PENDING',
 CONSTRAINT fk_nt_plan FOREIGN KEY(care_plan_id) REFERENCES nursing_care_plan(care_plan_id),
 CONSTRAINT fk_nt_emp FOREIGN KEY(assigned_to) REFERENCES employee(employee_id)
 ) ENGINE=InnoDB;
 
CREATE TABLE fluid_balance (
fluid_balance_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 encounter_id BIGINT UNSIGNED NOT NULL,
 recorded_by BIGINT UNSIGNED NOT NULL,
 recorded_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 intake_ml DECIMAL(10,2) NOT NULL DEFAULT 0,
 output_ml DECIMAL(10,2) NOT NULL DEFAULT 0,
 notes TEXT,
 CONSTRAINT fk_fb_enc FOREIGN KEY(encounter_id) REFERENCES encounter(encounter_id),
 CONSTRAINT fk_fb_emp FOREIGN KEY(recorded_by) REFERENCES employee(employee_id),
 CHECK(intake_ml>=0 AND output_ml>=0)
 ) ENGINE=InnoDB;

create table clinical_note_type (
note_type_id bigint unsigned auto_increment primary key,
note_type_name varchar(100) not null unique,
is_active boolean not null default True
)engine=InnoDB;

create table clinical_form (
form_type_id bigint unsigned auto_increment primary key,
form_name varchar(120) not null unique, form_description text
)engine=InnoDB;