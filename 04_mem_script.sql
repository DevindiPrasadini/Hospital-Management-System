USE hospitaldb;

CREATE TABLE clinical_order (
    order_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    public_id CHAR(36) NOT NULL DEFAULT (UUID()) UNIQUE,
    encounter_id BIGINT UNSIGNED NOT NULL,
    order_type VARCHAR(12) NOT NULL,
    ordered_by BIGINT UNSIGNED NOT NULL,
    priority_id BIGINT UNSIGNED,
    order_datetime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status ENUM('REQUESTED','APPROVED','IN_PROGRESS','COMPLETED','CANCELLED','REJECTED') NOT NULL DEFAULT 'REQUESTED',
    clinical_indication TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    update_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_co_enc FOREIGN KEY (encounter_id) REFERENCES encounter(encounter_id),
    CONSTRAINT fk_co_clin FOREIGN KEY (ordered_by) REFERENCES clinician(clinician_id),
    CONSTRAINT fk_co_priority FOREIGN KEY (priority_id) REFERENCES reference_code(reference_id),
    CHECK (order_type IN ('LAB','IMAGING','MEDICATION','OTHER')),
    UNIQUE KEY uq_order_type (order_id,order_type),
    KEY ix_co_encounter (encounter_id)
) ENGINE=InnoDB;

CREATE TABLE clinical_order_status_history(
    history_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT UNSIGNED NOT NULL,
    order_status ENUM('REQUESTED','APPROVED','IN_PROGRESS','COMPLETED','CANCELLED','REJECTED') NOT NULL,
    change_by BIGINT UNSIGNED NOT NULL,
    change_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    reason VARCHAR(255),
    CONSTRAINT fk_cosh_order FOREIGN KEY (order_id) REFERENCES clinical_order(order_id),
    CONSTRAINT fk_cosh_user FOREIGN KEY (change_by) REFERENCES user_account(user_id),
    KEY ix_cosh_order (order_id, change_at)
)   ENGINE=InnoDB;

CREATE TABLE lab_test (
    lab_test_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    test_code VARCHAR(40) NOT NULL UNIQUE,
    test_name VARCHAR(120) NOT NULL,
    specimen_type VARCHAR(60),
    code_system_id BIGINT UNSIGNED,
    standard_code VARCHAR(40),
    is_panel BOOLEAN NOT NULL DEFAULT FALSE,
    parent_panel_id BIGINT UNSIGNED,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_lt_system FOREIGN KEY (code_system_id) REFERENCES code_system(code_system_id),
    CONSTRAINT fk_lt_panel  FOREIGN KEY (parent_panel_id) REFERENCES lab_test(lab_test_id),
    CHECK (parent_panel_id IS NULL OR is_panel = FALSE)
) ENGINE=InnoDB;

CREATE TABLE lab_order (
    lab_order_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT UNSIGNED NOT NULL UNIQUE,
    order_type VARCHAR(12) NOT NULL DEFAULT 'LAB',
    lab_test_id BIGINT UNSIGNED NOT NULL,
    requested_at datetime not null default current_timestamp,
    priority ENUM('ROUTINE','URGENT','STAT') NOT NULL DEFAULT 'ROUTINE',
    CONSTRAINT fk_lo_order FOREIGN KEY (order_id) REFERENCES clinical_order(order_id),
    CONSTRAINT fk_lo_test FOREIGN KEY (lab_test_id) REFERENCES lab_test(lab_test_id),
CHECK (order_type = 'LAB')
) ENGINE=InnoDB;

CREATE TABLE specimen (
    specimen_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    lab_order_id BIGINT UNSIGNED NOT NULL,
    specimen_number VARCHAR(60) NOT NULL UNIQUE,
    specimen_type VARCHAR(60) NOT NULL,
    collected_by BIGINT UNSIGNED,
    collected_at DATETIME,
    received_at DATETIME,
    specimen_status ENUM('COLLECTED','RECEIVED','REJECTED','PROCESSED') NOT NULL DEFAULT 'COLLECTED',
    CONSTRAINT fk_spec_order FOREIGN KEY (lab_order_id) REFERENCES lab_order(lab_order_id),
    CONSTRAINT fk_spec_emp FOREIGN KEY (collected_by) REFERENCES employee(employee_id)
) ENGINE=InnoDB;

CREATE TABLE lab_reference_range (
    reference_range_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    lab_test_id BIGINT UNSIGNED NOT NULL,
    unit_id BIGINT UNSIGNED,
    age_min_years DECIMAL(5,2),
    age_max_years DECIMAL(5,2),
    sex ENUM('FEMALE','MALE','ANY') NOT NULL DEFAULT 'ANY',
    low_value DECIMAL(14,4),
    high_value DECIMAL(14,4),
    CONSTRAINT fk_lrr_test FOREIGN KEY (lab_test_id) REFERENCES lab_test(lab_test_id),
    CONSTRAINT fk_lrr_unit FOREIGN KEY (unit_id) REFERENCES unit_of_measure(unit_id),
    CHECK (low_value IS NULL OR high_value IS NULL OR high_value >= low_value)
) ENGINE=InnoDB;

CREATE TABLE lab_result (
    lab_result_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    specimen_id BIGINT UNSIGNED NOT NULL,
    lab_test_id BIGINT UNSIGNED NOT NULL,
    result_value VARCHAR(255) NOT NULL,
    unit_id BIGINT UNSIGNED,
    abnormal_flag ENUM('NORMAL','LOW','HIGH','CRITICAL','UNKNOWN') NOT NULL DEFAULT 'UNKNOWN',
    reference_range_id BIGINT UNSIGNED,
    verified_by BIGINT UNSIGNED,
    result_datetime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    verification_datetime DATETIME,
    CONSTRAINT fk_lr_spec FOREIGN KEY (specimen_id) REFERENCES specimen(specimen_id),
    CONSTRAINT fk_lr_test FOREIGN KEY (lab_test_id) REFERENCES lab_test(lab_test_id),
    CONSTRAINT fk_lr_unit FOREIGN KEY (unit_id) REFERENCES unit_of_measure(unit_id),
    CONSTRAINT fk_lr_range FOREIGN KEY (reference_range_id) REFERENCES lab_reference_range(reference_range_id),
    CONSTRAINT fk_lr_clin FOREIGN KEY (verified_by) REFERENCES clinician(clinician_id),
    key ix_lr_specimen (specimen_id)
) ENGINE=InnoDB;

CREATE TABLE imaging_catalogue (
    imaging_catalogue_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    procedure_code VARCHAR(40) NOT NULL UNIQUE,
    procedure_name VARCHAR(120) NOT NULL,
    modality ENUM('XRAY','CT','MRI','ULTRASOUND','MAMMOGRAPHY','OTHER') NOT NULL,
    description TEXT,
    code_system_id bigint unsigned,
    standard_code varchar(40),
    constraint fk_ic_system foreign key(code_system_id) references code_system(code_system_id)
) ENGINE=InnoDB;

CREATE TABLE imaging_order (
    imaging_order_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT UNSIGNED NOT NULL UNIQUE,
    order_type varchar(12) not null ,
    imaging_catalogue_id BIGINT UNSIGNED NOT NULL,
    scheduled_at DATETIME,
    report_text longtext,
    report_uri bigint unsigned,
    reported_at DATETIME,
    reported_by bigint unsigned,
    imaging_status ENUM('REQUESTED','SCHEDULED','PERFORMED','REPORTED','CANCELLED') NOT NULL DEFAULT 'REQUESTED',
    external_study_id VARCHAR(100) UNIQUE,
    CONSTRAINT fk_io_order FOREIGN KEY (order_id) REFERENCES clinical_order(order_id),
    CONSTRAINT fk_io_catalogue FOREIGN KEY (imaging_catalogue_id) REFERENCES imaging_catalogue(imaging_catalogue_id),
    constraint fk_io_reporter foreign key (reported_by) references clinician(clinician_id),
    check( order_type = 'IMAGING'),
    check (reported_at is null or reported_by is not null)
) ENGINE=InnoDB;


CREATE TABLE medication (
    medication_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    medication_code VARCHAR(50) UNIQUE,
    code_system_id bigint unsigned,
    standard_code varchar(40),
    generic_name VARCHAR(150) NOT NULL,
    brand_name VARCHAR(150),
    strength VARCHAR(60),
    dosage_form VARCHAR(60),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    constraint fk_med_system foreign key (code_system_id) references code_system(code_system_id)
) ENGINE=InnoDB;

CREATE TABLE prescription (
    prescription_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT UNSIGNED NOT NULL UNIQUE,
    order_type varchar(12) not null default 'MEDICATION',
    medication_id BIGINT UNSIGNED NOT NULL,
    dose_amount decimal(10,3) NOT NULL,
    dose_unit_id bigint unsigned not null,
    rout_ide bigint unsigned NOT NULL,
    frequency_id bigint unsigned NOT NULL,
    duration_days SMALLINT UNSIGNED,
    quantity DECIMAL(10,2),
    instructions TEXT,
    medication_status enum('ACTIVE','COMPLETED','STOPPED','ON_HOLD') not null default 'ACTIVE',
    started_at datetime ,
    stopped_at datetime,
    CONSTRAINT fk_rx_order FOREIGN KEY (order_id) REFERENCES clinical_order(order_id),
    CONSTRAINT fk_rx_med FOREIGN KEY (medication_id) REFERENCES medication(medication_id),
    constraint fk_rx_unit foreign key (dose_unit_id) references reference_code(reference_id),
    constraint fk_rx_freq foreign key (frequency_id) references reference_code(reference_id),
    check (order_type = 'MEDICATION'),
    check (dose_amount > 0),
    key ix_rx_medication (medication_id)
) ENGINE=InnoDB;

CREATE TABLE medication_administration (
    administration_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    prescription_id BIGINT UNSIGNED NOT NULL,
    administered_by BIGINT UNSIGNED NOT NULL,
    administered_at DATETIME NOT NULL,
    dose_given VARCHAR(80) NOT NULL,
    administration_status ENUM('GIVEN','OMITTED','REFUSED','HELD') NOT NULL,
    notes TEXT,
    CONSTRAINT fk_ma_rx FOREIGN KEY (prescription_id) REFERENCES prescription(prescription_id),
  CONSTRAINT fk_ma_emp FOREIGN KEY (administered_by) REFERENCES employee(employee_id),
  key ix_ma_rx_time (prescription_id,administered_at)
) ENGINE=InnoDB;

CREATE TABLE pharmacy_dispense (
    dispense_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    prescription_id BIGINT UNSIGNED NOT NULL,
    dispensed_by BIGINT UNSIGNED NOT NULL,
    dispensed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    quantity_dispensed DECIMAL(10,2) NOT NULL,
    dispense_status ENUM('DISPENSED','PARTIAL','CANCELLED') NOT NULL DEFAULT 'DISPENSED',
    notes TEXT,
    CONSTRAINT fk_pd_rx FOREIGN KEY (prescription_id) REFERENCES prescription(prescription_id),
    CONSTRAINT fk_pd_emp FOREIGN KEY (dispensed_by) REFERENCES employee(employee_id),
    CHECK (quantity_dispensed >= 0)
) ENGINE=InnoDB;

alter table prescription rename column rout_ide to route_id;