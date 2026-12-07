USE hospitaldb;
CREATE TABLE patient (
     patient_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     public_id CHAR(36) NOT NULL DEFAULT (UUID()) UNIQUE,
     mrn VARCHAR(40) NOT NULL UNIQUE,
     first_name VARCHAR(80) NOT NULL,
     last_name VARCHAR(80) NOT NULL,
     date_of_birth DATE NOT NULL,
     gender_id BIGINT UNSIGNED NOT NULL,
     marital_status_id BIGINT UNSIGNED,
     preferred_language_id BIGINT UNSIGNED,
     preferred_channel ENUM('SMS','EMAIL','PHONE','POST','PORTAL') NOT NULL DEFAULT 'SMS',
     contact_opt_out boolean not null default false,
     is_deceased boolean not null default false,
     date_of_death date,
     is_active boolean not null default true,
     created_at datetime not null default current_timestamp,
     updated_at datetime not null default current_timestamp on update current_timestamp,
     constraint fk_patient_gender
         foreign key (gender_id) references reference_code(reference_id),
     constraint fk_patient_marital
         foreign key (marital_status_id) references reference_code(reference_id),
     constraint fk_patient_language
		 foreign key (preferred_language_id) references language(language_id),
	 check (date_of_death is null or is_deceased = true),
     key ix_patient_name_dob (last_name, date_of_birth)
) ENGINE=InnoDB;

CREATE TABLE patient_identifier (
    identifier_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    patient_id BIGINT UNSIGNED NOT NULL,
    identifier_type VARCHAR(40) NOT NULL,
    identifier_value VARCHAR(100) NOT NULL,
    issuing_authority VARCHAR(100),
    CONSTRAINT fk_pi_patient
		FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
        UNIQUE key uq_identifier (identifier_type, identifier_value)
) ENGINE=InnoDB;
        
CREATE TABLE patient_address (
     address_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     patient_id BIGINT UNSIGNED NOT NULL,
     address_type ENUM('HOME','POSTAL','WORK','OTHER') NOT NULL DEFAULT 'HOME',
     address_line1 VARCHAR(150) NOT NULL,
     address_line2 VARCHAR(150),
     city VARCHAR(80),
     district VARCHAR(80),
     postal_code VARCHAR(20),
     country_id bigint unsigned,
     is_current BOOLEAN NOT NULL DEFAULT TRUE,
     CONSTRAINT fk_pa_patient
		 FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
	 constraint fk_pa_country
         foreign key (country_id) references country(country_id),
     key ix_pa_patient(patient_id)
) ENGINE=InnoDB;
         
CREATE TABLE patient_contact (
	contact_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    patient_id BIGINT UNSIGNED NOT NULL,
    contact_name VARCHAR(150) NOT NULL,
    relationship VARCHAR(60),
    phone VARCHAR(30),
    email VARCHAR(120),
    is_next_of_kin BOOLEAN NOT NULL DEFAULT FALSE,
    is_emergency_contact BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_pc_patient
		FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
) ENGINE=InnoDB;

CREATE TABLE patient_alert (
	alert_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    patient_id BIGINT UNSIGNED NOT NULL,
    alert_type VARCHAR(60) NOT NULL,
    alert_text VARCHAR(500) NOT NULL,
    severity_id bigint unsigned not null,
    is_active boolean not null default true,
    created_at datetime not null default current_timestamp,
    updated_at datetime not null default current_timestamp on update current_timestamp,
    constraint fk_alert_patient
		foreign key (patient_id) references patient(patient_id),
	constraint fk_alert_severity
		foreign key (severity_id) references reference_code(reference_id),
	key ix_alert_patient (patient_id, is_active)
) ENGINE=InnoDB;

CREATE TABLE appointment_type (
    appointment_type_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL UNIQUE,
    default_duration_minutes SMALLINT UNSIGNED NOT NULL DEFAULT 30,
    description TEXT
) ENGINE=InnoDB;

CREATE TABLE appointment_slot (
	slot_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    clinician_id BIGINT UNSIGNED NOT NULL,
    service_location_id BIGINT UNSIGNED NOT NULL,
    slot_start DATETIME NOT NULL,
    slot_end DATETIME NOT NULL,
    slot_status ENUM('OPEN','BOOKED','BLOCKED','CANCELLED') NOT NULL DEFAULT 'OPEN',
    CONSTRAINT fk_slot_clinician
        FOREIGN KEY (clinician_id) REFERENCES clinician(clinician_id),
	CONSTRAINT fk_slot_location
        FOREIGN KEY (service_location_id) REFERENCES service_location(service_location_id),
        unique key uq_slot_clinician_start (clinician_id, slot_start),
        CHECK (slot_end > slot_start),
        key ix_slot_start (slot_start)
) ENGINE=InnoDB;

CREATE TABLE appointment (
    appointment_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    public_id char(36) not null default (uuid()) unique,
    patient_id BIGINT UNSIGNED NOT NULL,
    slot_id BIGINT UNSIGNED NOT NULL,
    appointment_type_id BIGINT UNSIGNED NOT NULL,
    referral_source_id BIGINT UNSIGNED,
    booked_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    appointment_status ENUM('BOOKED','CONFIRMED','ARRIVED','COMPLETED','CANCELLED','NO_SHOW') NOT NULL DEFAULT 'BOOKED',
    cancellation_reason VARCHAR(255),
    updated_at datetime not null default current_timestamp on update current_timestamp,
 
    -- prevents double booking
    active_slot_id bigint unsigned generated always as
		(case
            when appointment_status in ('CANCELLED','NO_SHOW')
            then null
            else slot_id
		end) stored,
        
    CONSTRAINT fk_appt_patient 
		FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
	CONSTRAINT fk_appt_slot
		FOREIGN KEY (slot_id) REFERENCES appointment_slot(slot_id),
	CONSTRAINT fk_appt_type
        FOREIGN KEY (appointment_type_id) REFERENCES appointment_type(appointment_type_id),
	CONSTRAINT fk_appt_source
		FOREIGN KEY (referral_source_id) REFERENCES reference_code(reference_id),
	unique key uq_appt_active_slot (active_slot_id),
    key ix_appt_patient (patient_id, booked_at)
) ENGINE=InnoDB;

CREATE TABLE encounter (
    encounter_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    public_id char(36) not null default (uuid()) unique,
    patient_id BIGINT UNSIGNED NOT NULL,
    clinician_id BIGINT UNSIGNED,
    department_id BIGINT UNSIGNED,
    appointment_id BIGINT UNSIGNED UNIQUE,
    encounter_type ENUM('OUTPATIENT','INPATIENT','EMERGENCY','OTHER') NOT NULL,
    start_datetime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    end_datetime DATETIME,
    reason_for_visit TEXT,
    follow_up_instructions text,
    encounter_status ENUM('OPEN','IN_PROGRESS','CLOSED') NOT NULL DEFAULT 'OPEN',
    is_active boolean not null default true,
    updated_at datetime not null default current_timestamp on update current_timestamp,
    CONSTRAINT fk_enc_patient
        FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
	CONSTRAINT fk_enc_clinician
		FOREIGN KEY (clinician_id) REFERENCES clinician(clinician_id),
	CONSTRAINT fk_enc_department
		FOREIGN KEY (department_id) REFERENCES department(department_id),
	CONSTRAINT fk_enc_appointment
        FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id),
	CHECK (end_datetime IS NULL OR end_datetime >= start_datetime),
    key ix_enc_patient_start (patient_id, start_datetime),
    key ix_enc_clinician (clinician_id)
) ENGINE=InnoDB;

CREATE TABLE emergency_visit (
    emergency_visit_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    encounter_id BIGINT UNSIGNED NOT NULL UNIQUE,
    arrival_datetime DATETIME NOT NULL,
    arrival_mode VARCHAR(60),
    chief_complaint TEXT NOT NULL,
    service_location_id BIGINT UNSIGNED,
    triage_acuity tinyint unsigned,
    triaged_by bigint unsigned,
    triaged_at datetime,
    triage_notes text,
    disposition ENUM('ADMITTED','DISCHARGED','TRANSFERRED','LEFT','DECEASED','PENDING') NOT NULL DEFAULT 'PENDING',
    CONSTRAINT fk_ev_encounter
        FOREIGN KEY (encounter_id) REFERENCES encounter(encounter_id),
	CONSTRAINT fk_ev_location
        Foreign key (service_location_id) REFERENCES service_location(service_location_id),
	constraint fk_ev_triager
        foreign key (triaged_by) references employee(employee_id),
	check (triage_acuity is null or triage_acuity between 1 and 5)
	) ENGINE=InnoDB;
    














