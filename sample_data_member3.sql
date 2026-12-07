
USE hospitaldb;

-- clinical_note_type
INSERT INTO `clinical_note_type` (`note_type_id`, `note_type_name`, `is_active`) VALUES (1,'Progress note',1);
INSERT INTO `clinical_note_type` (`note_type_id`, `note_type_name`, `is_active`) VALUES (2,'Consultation note',1);
INSERT INTO `clinical_note_type` (`note_type_id`, `note_type_name`, `is_active`) VALUES (3,'Operative note',1);
INSERT INTO `clinical_note_type` (`note_type_id`, `note_type_name`, `is_active`) VALUES (4,'Discharge summary',1);
INSERT INTO `clinical_note_type` (`note_type_id`, `note_type_name`, `is_active`) VALUES (5,'Nursing note',1);

-- clinical_form
INSERT INTO `clinical_form` (`form_id`, `form_name`, `form_description`) VALUES (1,'Nursing admission assessment','Baseline nursing assessment on admission');
INSERT INTO `clinical_form` (`form_id`, `form_name`, `form_description`) VALUES (2,'Falls risk screen','Falls risk scoring');

-- admission
INSERT INTO `admission` (`admission_id`, `encounter_id`, `admission_type`, `admission_status`, `admitted_at`, `admitting_clinician_id`, `admission_reason`, `discharged_at`, `discharge_destination`, `discharged_summary`, `discharged_by`, `updated_at`) VALUES (1,4,'EMERGENCY','DISCHARGED','2026-11-28 05:00:00',3,'Acute cholecystitis','2026-12-02 11:00:00','Home','Uncomplicated laparoscopic cholecystectomy; recovered well. Wound review in 2 weeks.',3,'2026-12-06 12:04:15');
INSERT INTO `admission` (`admission_id`, `encounter_id`, `admission_type`, `admission_status`, `admitted_at`, `admitting_clinician_id`, `admission_reason`, `discharged_at`, `discharge_destination`, `discharged_summary`, `discharged_by`, `updated_at`) VALUES (2,7,'ELECTIVE','ADMITTED','2026-12-03 14:00:00',1,'Community acquired pneumonia needing IV antibiotics',NULL,NULL,NULL,NULL,'2026-12-06 12:04:15');

-- bed_assignment
INSERT INTO `bed_assignment` (`bed_assignment_id`, `admission_id`, `bed_id`, `assigned_from`, `assigned_to`, `assigned_by`) VALUES (1,1,1,'2026-11-28 05:00:00','2026-11-30 08:00:00',4);
INSERT INTO `bed_assignment` (`bed_assignment_id`, `admission_id`, `bed_id`, `assigned_from`, `assigned_to`, `assigned_by`) VALUES (2,1,2,'2026-11-30 08:00:00','2026-12-02 11:00:00',4);
INSERT INTO `bed_assignment` (`bed_assignment_id`, `admission_id`, `bed_id`, `assigned_from`, `assigned_to`, `assigned_by`) VALUES (3,2,4,'2026-12-03 14:00:00',NULL,5);

-- clinical_note
INSERT INTO `clinical_note` (`note_id`, `encounter_id`, `note_type_id`, `author_user_id`, `note_text`, `is_active`, `created_at`, `updated_at`) VALUES (1,1,2,1,'45-year-old woman with exertional chest pain for 2 weeks. ECG normal. Troponin negative. Started low-dose aspirin.',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `clinical_note` (`note_id`, `encounter_id`, `note_type_id`, `author_user_id`, `note_text`, `is_active`, `created_at`, `updated_at`) VALUES (2,2,1,1,'Diabetes review. Blood pressure borderline. Advised diet, repeat HbA1c in 3 months.',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `clinical_note` (`note_id`, `encounter_id`, `note_type_id`, `author_user_id`, `note_text`, `is_active`, `created_at`, `updated_at`) VALUES (3,3,1,2,'RUQ pain, fever, positive Murphy sign. Ultrasound requested. Surgical team informed.',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `clinical_note` (`note_id`, `encounter_id`, `note_type_id`, `author_user_id`, `note_text`, `is_active`, `created_at`, `updated_at`) VALUES (4,4,3,3,'Laparoscopic cholecystectomy under GA. No complications. Specimen sent.',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `clinical_note` (`note_id`, `encounter_id`, `note_type_id`, `author_user_id`, `note_text`, `is_active`, `created_at`, `updated_at`) VALUES (5,4,4,3,'Discharge summary: recovered, tolerating diet, wounds clean.',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `clinical_note` (`note_id`, `encounter_id`, `note_type_id`, `author_user_id`, `note_text`, `is_active`, `created_at`, `updated_at`) VALUES (6,7,1,1,'Productive cough, fever, right basal crackles. Started IV then oral antibiotics.',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `clinical_note` (`note_id`, `encounter_id`, `note_type_id`, `author_user_id`, `note_text`, `is_active`, `created_at`, `updated_at`) VALUES (7,4,5,4,'Pain controlled, mobilising with assistance, wounds dry.',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');

-- clinical_note_amendment
INSERT INTO `clinical_note_amendment` (`amendment_id`, `note_id`, `amended_by`, `amended_at`, `amendment_reason`, `revised_text`) VALUES (1,1,1,'2026-12-06 12:04:15','Corrected duration of symptoms','45-year-old woman with exertional chest pain for 3 weeks. ECG normal. Troponin negative. Started low-dose aspirin.');

-- clinical_form_response
INSERT INTO `clinical_form_response` (`response_id`, `form_id`, `encounter_id`, `completed_by`, `response_data`, `completed_at`) VALUES (1,1,4,4,'{\"mobility\":\"assisted\",\"skin\":\"intact\",\"pain_score\":7,\"diet\":\"nil by mouth\"}','2026-12-06 12:04:15');
INSERT INTO `clinical_form_response` (`response_id`, `form_id`, `encounter_id`, `completed_by`, `response_data`, `completed_at`) VALUES (2,2,7,4,'{\"score\":5,\"risk\":\"moderate\",\"interventions\":[\"bed rails\",\"call bell in reach\"]}','2026-12-06 12:04:15');
INSERT INTO `clinical_form_response` (`response_id`, `form_id`, `encounter_id`, `completed_by`, `response_data`, `completed_at`) VALUES (3,2,5,5,'{\"score\":9,\"risk\":\"high\",\"interventions\":[\"supervised mobilisation\"]}','2026-12-06 12:04:15');

-- clinical_code
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (1,1,'DIAGNOSIS','I10','Essential (primary) hypertension',1);
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (2,1,'DIAGNOSIS','I20.9','Angina pectoris, unspecified',1);
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (3,1,'DIAGNOSIS','R07.4','Chest pain, unspecified',1);
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (4,1,'DIAGNOSIS','E11.9','Type 2 diabetes mellitus without complications',1);
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (5,1,'DIAGNOSIS','K80.2','Calculus of gallbladder without cholecystitis',1);
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (6,1,'DIAGNOSIS','K81.0','Acute cholecystitis',1);
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (7,1,'DIAGNOSIS','J18.9','Pneumonia, unspecified',1);
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (8,1,'DIAGNOSIS','R10.4','Other and unspecified abdominal pain',1);
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (9,2,'PROCEDURE','29303009','Electrocardiographic procedure',1);
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (10,2,'PROCEDURE','45595009','Laparoscopic cholecystectomy',1);
INSERT INTO `clinical_code` (`clinical_code_id`, `code_system_id`, `code_kind`, `code_value`, `description`, `is_active`) VALUES (11,2,'PROCEDURE','399208008','Plain chest X-ray',1);

-- patient_problem
INSERT INTO `patient_problem` (`problem_id`, `patient_id`, `clinical_code_id`, `recorded_by`, `onset_date`, `resolved_date`, `problem_status`, `updated_at`) VALUES (1,1,1,1,'2024-06-01',NULL,'ACTIVE','2026-12-06 12:04:15');
INSERT INTO `patient_problem` (`problem_id`, `patient_id`, `clinical_code_id`, `recorded_by`, `onset_date`, `resolved_date`, `problem_status`, `updated_at`) VALUES (2,3,4,1,'2019-03-10',NULL,'ACTIVE','2026-12-06 12:04:15');
INSERT INTO `patient_problem` (`problem_id`, `patient_id`, `clinical_code_id`, `recorded_by`, `onset_date`, `resolved_date`, `problem_status`, `updated_at`) VALUES (3,3,1,1,'2021-08-15',NULL,'ACTIVE','2026-12-06 12:04:15');
INSERT INTO `patient_problem` (`problem_id`, `patient_id`, `clinical_code_id`, `recorded_by`, `onset_date`, `resolved_date`, `problem_status`, `updated_at`) VALUES (4,4,5,3,'2026-11-28','2026-12-02','RESOLVED','2026-12-06 12:04:15');
INSERT INTO `patient_problem` (`problem_id`, `patient_id`, `clinical_code_id`, `recorded_by`, `onset_date`, `resolved_date`, `problem_status`, `updated_at`) VALUES (5,8,1,2,'2015-01-01',NULL,'ACTIVE','2026-12-06 12:04:15');

-- encounter_diagnosis
INSERT INTO `encounter_diagnosis` (`encounter_diagnosis_id`, `encounter_id`, `clinical_code_id`, `diagnosed_by`, `diagnosis_type`, `diagnosed_at`) VALUES (1,1,3,1,'PRIMARY','2026-12-06 12:04:15');
INSERT INTO `encounter_diagnosis` (`encounter_diagnosis_id`, `encounter_id`, `clinical_code_id`, `diagnosed_by`, `diagnosis_type`, `diagnosed_at`) VALUES (2,1,1,1,'SECONDARY','2026-12-06 12:04:15');
INSERT INTO `encounter_diagnosis` (`encounter_diagnosis_id`, `encounter_id`, `clinical_code_id`, `diagnosed_by`, `diagnosis_type`, `diagnosed_at`) VALUES (3,2,4,1,'PRIMARY','2026-12-06 12:04:15');
INSERT INTO `encounter_diagnosis` (`encounter_diagnosis_id`, `encounter_id`, `clinical_code_id`, `diagnosed_by`, `diagnosis_type`, `diagnosed_at`) VALUES (4,2,1,1,'SECONDARY','2026-12-06 12:04:15');
INSERT INTO `encounter_diagnosis` (`encounter_diagnosis_id`, `encounter_id`, `clinical_code_id`, `diagnosed_by`, `diagnosis_type`, `diagnosed_at`) VALUES (5,3,8,2,'PRIMARY','2026-12-06 12:04:15');
INSERT INTO `encounter_diagnosis` (`encounter_diagnosis_id`, `encounter_id`, `clinical_code_id`, `diagnosed_by`, `diagnosis_type`, `diagnosed_at`) VALUES (6,4,6,3,'PRIMARY','2026-12-06 12:04:15');
INSERT INTO `encounter_diagnosis` (`encounter_diagnosis_id`, `encounter_id`, `clinical_code_id`, `diagnosed_by`, `diagnosis_type`, `diagnosed_at`) VALUES (7,4,5,3,'SECONDARY','2026-12-06 12:04:15');
INSERT INTO `encounter_diagnosis` (`encounter_diagnosis_id`, `encounter_id`, `clinical_code_id`, `diagnosed_by`, `diagnosis_type`, `diagnosed_at`) VALUES (8,7,7,1,'PRIMARY','2026-12-06 12:04:15');

-- patient_procedure
INSERT INTO `patient_procedure` (`patient_procedure_id`, `encounter_id`, `clinical_code_id`, `performed_by`, `performed_at`, `procedure_notes`, `procedure_status`) VALUES (1,1,9,5,'2026-11-24 09:20:00','Resting 12-lead ECG normal','PERFORMED');
INSERT INTO `patient_procedure` (`patient_procedure_id`, `encounter_id`, `clinical_code_id`, `performed_by`, `performed_at`, `procedure_notes`, `procedure_status`) VALUES (2,4,10,3,'2026-11-29 08:15:00','Laparoscopic, 4 ports, uneventful','PERFORMED');
INSERT INTO `patient_procedure` (`patient_procedure_id`, `encounter_id`, `clinical_code_id`, `performed_by`, `performed_at`, `procedure_notes`, `procedure_status`) VALUES (3,1,11,4,'2026-11-24 09:50:00','Chest X-ray PA','PERFORMED');

-- allergy
INSERT INTO `allergy` (`allergy_id`, `patient_id`, `allergen`, `reaction`, `severity`, `recorded_by`, `active`) VALUES (1,4,'Penicillin','Rash and swelling','SEVERE',3,1);
INSERT INTO `allergy` (`allergy_id`, `patient_id`, `allergen`, `reaction`, `severity`, `recorded_by`, `active`) VALUES (2,1,'Sulfonamides','Skin rash','MODERATE',1,1);
INSERT INTO `allergy` (`allergy_id`, `patient_id`, `allergen`, `reaction`, `severity`, `recorded_by`, `active`) VALUES (3,8,'NSAIDs','Stomach upset','MILD',2,1);

-- observation_type
INSERT INTO `observation_type` (`observation_type_id`, `observation_name`, `code_system_id`, `code_value`, `default_unit_id`) VALUES (1,'Heart rate',3,'8867-4',2);
INSERT INTO `observation_type` (`observation_type_id`, `observation_name`, `code_system_id`, `code_value`, `default_unit_id`) VALUES (2,'Systolic blood pressure',3,'8480-6',1);
INSERT INTO `observation_type` (`observation_type_id`, `observation_name`, `code_system_id`, `code_value`, `default_unit_id`) VALUES (3,'Diastolic blood pressure',3,'8462-4',1);
INSERT INTO `observation_type` (`observation_type_id`, `observation_name`, `code_system_id`, `code_value`, `default_unit_id`) VALUES (4,'Body temperature',3,'8310-5',4);
INSERT INTO `observation_type` (`observation_type_id`, `observation_name`, `code_system_id`, `code_value`, `default_unit_id`) VALUES (5,'Oxygen saturation',3,'59408-5',5);
INSERT INTO `observation_type` (`observation_type_id`, `observation_name`, `code_system_id`, `code_value`, `default_unit_id`) VALUES (6,'Respiratory rate',3,'9279-1',3);
INSERT INTO `observation_type` (`observation_type_id`, `observation_name`, `code_system_id`, `code_value`, `default_unit_id`) VALUES (7,'Body weight',3,'29463-7',6);

-- observation
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (1,1,1,1,5,'2026-11-24 09:05:00',78.000,NULL,2);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (2,1,1,2,5,'2026-11-24 09:05:00',138.000,NULL,1);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (3,1,1,3,5,'2026-11-24 09:05:00',88.000,NULL,1);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (4,4,3,4,6,'2026-11-28 02:20:00',38.400,NULL,4);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (5,4,3,1,6,'2026-11-28 02:20:00',104.000,NULL,2);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (6,4,3,5,6,'2026-11-28 02:20:00',96.000,NULL,5);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (7,4,4,4,5,'2026-11-28 08:00:00',37.900,NULL,4);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (8,4,4,4,5,'2026-11-29 08:00:00',37.200,NULL,4);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (9,4,4,4,5,'2026-11-30 08:00:00',36.800,NULL,4);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (10,4,4,7,5,'2026-11-28 06:00:00',82.000,NULL,6);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (11,6,7,4,5,'2026-12-03 14:10:00',38.900,NULL,4);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (12,6,7,5,5,'2026-12-03 14:10:00',91.000,NULL,5);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (13,6,7,6,5,'2026-12-03 14:10:00',26.000,NULL,3);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (14,6,7,5,5,'2026-12-04 08:00:00',94.000,NULL,5);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (15,6,7,4,5,'2026-12-04 08:00:00',38.100,NULL,4);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (16,8,5,2,6,'2026-11-30 15:35:00',150.000,NULL,1);
INSERT INTO `observation` (`observation_id`, `patient_id`, `encounter_id`, `observation_type_id`, `recorded_by`, `observed_at`, `numeric_value`, `text_value`, `unit_id`) VALUES (17,10,6,1,6,'2026-11-20 22:06:00',0.000,NULL,2);

-- nursing_care_plan
INSERT INTO `nursing_care_plan` (`care_plan_id`, `encounter_id`, `created_by`, `goal`, `interventions`, `plan_status`, `created_at`) VALUES (1,4,4,'Post-operative pain controlled and early mobilisation','Analgesia per chart; assisted walking twice daily','COMPLETED','2026-12-06 12:04:15');
INSERT INTO `nursing_care_plan` (`care_plan_id`, `encounter_id`, `created_by`, `goal`, `interventions`, `plan_status`, `created_at`) VALUES (2,7,4,'Oxygen saturation above 94 percent and fever resolved','Oxygen therapy, 4-hourly observations, fluids','ACTIVE','2026-12-06 12:04:15');

-- nursing_task
INSERT INTO `nursing_task` (`nursing_task_id`, `care_plan_id`, `assigned_to`, `task_description`, `due_at`, `completed_at`, `task_status`) VALUES (1,1,4,'Assist first walk','2026-11-30 10:00:00','2026-11-30 10:10:00','COMPLETED');
INSERT INTO `nursing_task` (`nursing_task_id`, `care_plan_id`, `assigned_to`, `task_description`, `due_at`, `completed_at`, `task_status`) VALUES (2,2,5,'4-hourly observations','2026-12-05 12:00:00',NULL,'PENDING');
INSERT INTO `nursing_task` (`nursing_task_id`, `care_plan_id`, `assigned_to`, `task_description`, `due_at`, `completed_at`, `task_status`) VALUES (3,2,4,'Encourage oral fluids and record intake','2026-12-05 18:00:00',NULL,'IN_PROGRESS');

-- fluid_balance
INSERT INTO `fluid_balance` (`fluid_balance_id`, `encounter_id`, `recorded_by`, `recorded_at`, `intake_ml`, `output_ml`, `notes`) VALUES (1,4,4,'2026-11-29 20:00:00',2200.00,1800.00,'Post-op day 0');
INSERT INTO `fluid_balance` (`fluid_balance_id`, `encounter_id`, `recorded_by`, `recorded_at`, `intake_ml`, `output_ml`, `notes`) VALUES (2,4,4,'2026-11-30 20:00:00',2500.00,2100.00,NULL);
INSERT INTO `fluid_balance` (`fluid_balance_id`, `encounter_id`, `recorded_by`, `recorded_at`, `intake_ml`, `output_ml`, `notes`) VALUES (3,7,4,'2026-12-04 20:00:00',1800.00,1200.00,'Reduced urine output - monitor');

