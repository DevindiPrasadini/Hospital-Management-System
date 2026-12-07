USE hospitaldb;

CREATE TABLE theatre_booking (
theatre_booking_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
service_location_id BIGINT UNSIGNED NOT NULL,
encounter_id BIGINT UNSIGNED NOT NULL,
clinical_code_id BIGINT UNSIGNED,
scheduled_start DATETIME NOT NULL,
scheduled_end DATETIME NOT NULL,
actual_start DATETIME, actual_end DATETIME,
booking_status ENUM('BOOKED','CONFIRMED','IN_PROGRESS','COMPLETED','CANCELLED') NOT NULL DEFAULT 'BOOKED',
operative_notes LONGTEXT,
updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
CONSTRAINT fk_tb_location FOREIGN KEY (service_location_id) REFERENCES service_location(service_location_id),
CONSTRAINT fk_tb_proc FOREIGN KEY (clinical_code_id) REFERENCES clinical_code(clinical_code_id),
CHECK (scheduled_end > scheduled_start),
KEY ix_tb_loc_start (service_location_id, scheduled_start)
) ENGINE= InnoDB;

CREATE TABLE care_team_member (
care_team_member_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
admission_id BIGINT UNSIGNED,
theatre_booking_id BIGINT UNSIGNED,
clinician_id BIGINT UNSIGNED NOT NULL,
team_role VARCHAR(80) NOT NULL,
CONSTRAINT fk_ctm_adm FOREIGN KEY (admission_id) REFERENCES admission(admission_id),
CONSTRAINT fk_ctm_booking FOREIGN KEY (theatre_booking_id) REFERENCES theatre_booking(theatre_booking_id),
CONSTRAINT fk_ctm_clin FOREIGN KEY (clinician_id) REFERENCES clinician(clinician_id),
CHECK ((admission_id IS NOT NULL AND theatre_booking_id IS NULL) OR (admission_id IS NULL AND theatre_booking_id IS NOT NULL)),
UNIQUE KEY uq_ctm_adm (admission_id, clinician_id, team_role),
UNIQUE KEY uq_ctm_booking (theatre_booking_id, clinician_id, team_role)
)ENGINE=InnoDB;

CREATE TABLE referral (
referral_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
patient_id BIGINT UNSIGNED NOT NULL,
encounter_id BIGINT unsigned NOT NULL ,
referring_clinician_id BIGINT UNSIGNED NOT NULL,
receiving_department_id BIGINT UNSIGNED,
receiving_speciality_id BIGINT UNSIGNED,
external_provider VARCHAR(150),
priority_id BIGINT UNSIGNED NOT NULL,
referral_reason TEXT NOT NULL,
referred_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
referral_status ENUM('SENT','ACCEPTED','DECLINED','COMPLETED','CANCELLED') NOT NULL DEFAULT 'SENT',
outcome TEXT,
CONSTRAINT fk_ref_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
CONSTRAINT fk_ref_enc FOREIGN KEY (encounter_id) REFERENCES encounter(encounter_id),
CONSTRAINT fk_ref_clin FOREIGN KEY (referring_clinician_id) REFERENCES clinician(clinician_id),
CONSTRAINT fk_ref_dept  FOREIGN KEY (receiving_department_id) REFERENCES department(department_id),
CONSTRAINT fk_ref_spec FOREIGN KEY (receiving_speciality_id) REFERENCES speciality(speciality_id),
CONSTRAINT fk_ref_priority FOREIGN KEY (priority_id) REFERENCES reference_code(reference_id),
KEY ix_ref_patient (patient_id)
) ENGINE=InnoDB;

CREATE TABLE payer (
payer_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
payer_name VARCHAR(150) NOT NULL UNIQUE,
payer_type ENUM('GOVERNMENT','INSURANCE','CORPORATE','SELF_PAY','OTHER') NOT NULL,
contact_phone VARCHAR(30), contact_email VARCHAR(120)
) ENGINE=InnoDB; 

CREATE TABLE insurance_coverage (
coverage_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
patient_id BIGINT UNSIGNED NOT NULL,
payer_id BIGINT UNSIGNED NOT NULL,
policy_number VARCHAR(100) NOT NULL,
valid_from DATE, valid_to DATE, coverage_limit DECIMAL (14,2),
CONSTRAINT fk_cov_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
CONSTRAINT fk_cov_payer FOREIGN KEY (payer_id) REFERENCES payer(payer_id),
UNIQUE KEY uq_policy (payer_id, policy_number),
CHECK (valid_to IS NULL OR valid_from IS NULL OR valid_to >=valid_from)
) ENGINE=InnoDB;

CREATE TABLE charge_item (
charge_item_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
item_code VARCHAR(50) NOT NULL UNIQUE,
item_name VARCHAR(150) NOT NULL, item_category VARCHAR(80),
unit_price 	DECIMAL(12,2) NOT NULL,
is_active BOOLEAN NOT NULL DEFAULT TRUE,
CHECK (unit_price >=0)
) ENGINE=InnoDB;

CREATE TABLE invoice (
invoice_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
public_id CHAR(36) NOT NULL DEFAULT (UUID()) UNIQUE,
patient_id BIGINT UNSIGNED NOT NULL,
encounter_id BIGINT UNSIGNED,
coverage_id BIGINT UNSIGNED,
invoice_number VARCHAR(50) NOT NULL UNIQUE,
invoice_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
due_date DATE,
invoice_status ENUM('DRAFT','ISSUED','PART_PAID','PAID','VOID','OVERDUE') NOT NULL DEFAULT 'DRAFT',
voided_at DATETIME,
created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
CONSTRAINT fk_inv_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
CONSTRAINT fk_inv_enc FOREIGN KEY (encounter_id) REFERENCES encounter(encounter_id),
CONSTRAINT fk_inv_cov FOREIGN KEY (coverage_id) REFERENCES insurance_coverage(coverage_id),
KEY ix_inv_patient_status (patient_id, invoice_status)
) ENGINE=InnoDB;

CREATE TABLE invoice_line (
invoice_line_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
invoice_id BIGINT UNSIGNED NOT NULL,
charge_item_id BIGINT UNSIGNED NOT NULL,
description VARCHAR(225),
quantity DECIMAL (10,2) NOT NULL DEFAULT 1,
unit_price DECIMAL (12,2) NOT NULL, 
line_total DECIMAL (14,2) NOT NULL,
CONSTRAINT fk_il_invoice FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id),
CONSTRAINT fk_il_charge FOREIGN KEY (charge_item_id) REFERENCES charge_item(charge_item_id),
CHECK (quantity > 0 AND unit_price >= 0 AND line_total >=0)
) ENGINE=InnoDB;

CREATE TABLE payment_transaction (
transaction_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
invoice_id BIGINT UNSIGNED NOT NULL,
transaction_type ENUM('PAYMENT','ADJUSTMENT','REFUND') NOT NULL,
amount DECIMAL(14,2) NOT NULL,
payment_method_id BIGINT UNSIGNED NOT NULL,
transaction_reference VARCHAR(100),
transaction_datetime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
transaction_status ENUM ('PENDING','COMPLETED','FAILED','REVERSED') NOT NULL DEFAULT 'COMPLETED',
CONSTRAINT fk_pt_invoice FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id),
CONSTRAINT fk_pt_method FOREIGN KEY (payment_method_id) REFERENCES reference_code(reference_id),
CHECK (amount >=0),
KEY ix_pt_invoice (invoice_id)
) ENGINE=InnoDB;

CREATE TABLE supplier (
supplier_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
supplier_name VARCHAR(150) NOT NULL UNIQUE,
contact_person VARCHAR(120), phone VARCHAR(30), email VARCHAR(120), address TEXT
) ENGINE=InnoDB;

CREATE TABLE inventory_item (
item_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
category_id BIGINT UNSIGNED NOT NULL,
item_code VARCHAR(50) NOT NULL UNIQUE,
item_name VARCHAR(150) NOT NULL,
unit_id BIGINT UNSIGNED NOT NULL,
reorder_level DECIMAL(12,2) NOT NULL DEFAULT 0,
reorder_quantity DECIMAL(12,2) NOT NULL DEFAULT 0,
is_active BOOLEAN NOT NULL DEFAULT TRUE,
CONSTRAINT fk_item_category FOREIGN KEY (category_id) REFERENCES reference_code(reference_id),
CONSTRAINT fk_item_unit  FOREIGN KEY (unit_id) REFERENCES unit_of_measure(unit_id),
CHECK (reorder_level >= 0 AND reorder_quantity >= 0)
) ENGINE=InnoDB;

CREATE TABLE stock_movement (
movement_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
item_id BIGINT UNSIGNED NOT NULL,
from_location_id BIGINT UNSIGNED, to_location_id BIGINT UNSIGNED,
movement_type ENUM('RECEIPT','ISSUE','TRANSFER','ADJUSTMENT','RETURN') NOT NULL,
quantity DECIMAL(14,2) NOT NULL,
moved_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
moved_by BIGINT UNSIGNED,
purchase_order_id BIGINT UNSIGNED NULL,
reference_text VARCHAR(120),
CONSTRAINT fk_sm_item FOREIGN KEY (item_id) REFERENCES inventory_item(item_id),
CONSTRAINT fk_sm_from  FOREIGN KEY (from_location_id) REFERENCES service_location(service_location_id),
CONSTRAINT fk_sm_to  FOREIGN KEY (to_location_id) REFERENCES service_location(service_location_id),
CONSTRAINT fk_sm_employee FOREIGN KEY (moved_by) REFERENCES employee(employee_id),
CHECK (quantity > 0),
CHECK (from_location_id IS NOT NULL OR to_location_id IS NOT NULL),
KEY ix_sm_item_time (item_id, moved_at)
) ENGINE=InnoDB;

CREATE TABLE purchase_order (
purchase_order_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
supplier_id BIGINT UNSIGNED NOT NULL,
order_number VARCHAR(50) NOT NULL UNIQUE,
ordered_by BIGINT UNSIGNED NOT NULL,
ordered_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
expected_date DATE,
po_status ENUM('DRAFT','SUBMITTED','PART_RECEIVED','RECEIVED','CANCELLED') NOT NULL DEFAULT 'DRAFT',
CONSTRAINT fk_po_supplier FOREIGN KEY (supplier_id) REFERENCES supplier(supplier_id),
CONSTRAINT fk_po_employee FOREIGN KEY (ordered_by) REFERENCES employee(employee_id)
) ENGINE=InnoDB;

ALTER TABLE stock_movement
ADD CONSTRAINT fk_sm_po FOREIGN KEY (purchase_order_id) REFERENCES purchase_order(purchase_order_id);

CREATE TABLE purchase_order_line (
po_line_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
purchase_order_id BIGINT UNSIGNED NOT NULL,
item_id BIGINT UNSIGNED NOT NULL,
quantity_ordered DECIMAL(14,2) NOT NULL,
unit_cost DECIMAL(12,2) NOT NULL,
quantity_received DECIMAL(14,2) NOT NULL DEFAULT 0,
CONSTRAINT fk_pol_po FOREIGN KEY (purchase_order_id) REFERENCES purchase_order(purchase_order_id),
CONSTRAINT fk_pol_item FOREIGN KEY (item_id) REFERENCES inventory_item(item_id),
UNIQUE KEY uq_po_item (purchase_order_id, item_id),
CHECK (quantity_ordered > 0 AND unit_cost >= 0 AND quantity_received >= 0 AND quantity_received <= quantity_ordered)
) ENGINE=InnoDB;

CREATE VIEW v_stock_balance AS
SELECT i.item_id, i.item_code, i.item_name, l.service_location_id,
SUM(CASE WHEN m.to_location_id = l.service_location_id THEN m.quantity ELSE 0 END)
-SUM(CASE WHEN m.from_location_id = l.service_location_id THEN m.quantity ELSE 0 END) AS quantity_on_hand,
i.reorder_level
FROM stock_movement m
JOIN inventory_item i ON i.item_id = m.item_id
JOIN service_location l ON l.service_location_id IN (m.from_location_id, m.to_location_id)
GROUP BY i.item_id, i.item_code, i.item_name, l.service_location_id, i.reorder_level;

CREATE TABLE document (
document_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
public_id CHAR(36) NOT NULL DEFAULT (UUID()) UNIQUE,
patient_id BIGINT UNSIGNED,
encounter_id BIGINT UNSIGNED,
uploaded_by BIGINT UNSIGNED NOT NULL,
document_type_id BIGINT UNSIGNED NOT NULL,
file_name VARCHAR(255) NOT NULL,
storage_uri VARCHAR(1000) NOT NULL,
mime_type VARCHAR(100),
checksum_sha256 CHAR(64),
retention_until DATE,
voided_at DATETIME,
uploaded_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
CONSTRAINT fk_doc_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
CONSTRAINT fk_doc_enc FOREIGN KEY (encounter_id) REFERENCES encounter(encounter_id),
CONSTRAINT fk_doc_user FOREIGN KEY (uploaded_by) REFERENCES user_account(user_id),
CONSTRAINT fk_doc_type FOREIGN KEY (document_type_id) REFERENCES reference_code(reference_id),
CHECK (patient_id IS NOT NULL OR encounter_id IS NOT NULL),
KEY ix_doc_patient (patient_id), KEY ix_doc_encounter (encounter_id)
) ENGINE=InnoDB;

CREATE TABLE notification_template (
template_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
template_name VARCHAR(100) NOT NULL UNIQUE,
notification_type_id BIGINT UNSIGNED NOT NULL,
channel ENUM('SMS','EMAIL','PORTAL','PUSH') NOT NULL,
subject VARCHAR(255), body_template TEXT NOT NULL,
CONSTRAINT fk_nt_type FOREIGN KEY (notification_type_id) REFERENCES reference_code(reference_id)
) ENGINE=InnoDB;

CREATE TABLE notification (
notification_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
template_id BIGINT UNSIGNED, patient_id BIGINT UNSIGNED, user_id BIGINT UNSIGNED,
channel ENUM('SMS','EMAIL','PORTAL','PUSH') NOT NULL,
recipient VARCHAR(180) NOT NULL, message_body TEXT NOT NULL,
delivery_status ENUM('QUEUED','SENT','DELIVERED','FAILED','READ') NOT NULL DEFAULT 'QUEUED',
created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, sent_at DATETIME,
CONSTRAINT fk_not_template FOREIGN KEY (template_id) REFERENCES notification_template(template_id),
CONSTRAINT fk_not_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
CONSTRAINT fk_not_user FOREIGN KEY (user_id) REFERENCES user_account(user_id),
CHECK (patient_id IS NOT NULL OR user_id IS NOT NULL)
) ENGINE=InnoDB;

CREATE TABLE consent (
consent_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
patient_id BIGINT UNSIGNED NOT NULL,
consent_type_id BIGINT UNSIGNED NOT NULL,  
consent_status ENUM('GRANTED','REFUSED','WITHDRAWN','PENDING') NOT NULL,
obtained_by BIGINT UNSIGNED,
obtained_at DATETIME, expires_at DATETIME, consent_notes TEXT,
CONSTRAINT fk_consent_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
CONSTRAINT fk_consent_type FOREIGN KEY (consent_type_id) REFERENCES reference_code(reference_id),
CONSTRAINT fk_consent_employee FOREIGN KEY (obtained_by) REFERENCES employee(employee_id),
KEY ix_consent_patient (patient_id, consent_type_id)
) ENGINE=InnoDB;

CREATE TABLE audit_log (
audit_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
user_id BIGINT UNSIGNED,
audit_event_type_id BIGINT UNSIGNED NOT NULL,
table_name VARCHAR(100) NOT NULL,
record_id VARCHAR(80),
action_datetime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
old_values JSON, new_values JSON,
ip_address VARCHAR(45),
CONSTRAINT fk_audit_user FOREIGN KEY (user_id) REFERENCES user_account(user_id),
CONSTRAINT fk_audit_type FOREIGN KEY (audit_event_type_id) REFERENCES reference_code(reference_id),
KEY ix_audit_record (table_name, record_id),
KEY ix_audit_user_time (user_id, action_datetime)
) ENGINE=InnoDB;

CREATE TABLE access_event (
access_event_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
user_id BIGINT UNSIGNED NOT NULL,
patient_id BIGINT UNSIGNED,
event_type ENUM('VIEW','CREATE','UPDATE','DELETE','EXPORT','PRINT') NOT NULL,
event_datetime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
access_reason VARCHAR(255), ip_address VARCHAR(45),
CONSTRAINT fk_ae_user FOREIGN KEY (user_id) REFERENCES user_account(user_id),
CONSTRAINT fk_ae_patient FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
KEY ix_ae_patient_time (patient_id, event_datetime)
) ENGINE=InnoDB;

CREATE TABLE user_session (
session_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
user_id BIGINT UNSIGNED NOT NULL,
session_token_hash VARCHAR(255) NOT NULL UNIQUE,
started_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
expires_at DATETIME NOT NULL, ended_at DATETIME,
ip_address VARCHAR(45),
CONSTRAINT fk_session_user FOREIGN KEY (user_id) REFERENCES user_account(user_id),
CHECK (expires_at > started_at)
) ENGINE=InnoDB;



  



