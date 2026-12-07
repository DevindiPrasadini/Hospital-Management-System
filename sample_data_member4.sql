
USE hospitaldb;

-- clinical_order
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (1,'0edfda72-f13f-11f1-84f7-02fc00000001',1,'LAB',1,12,'2026-11-24 09:10:00','COMPLETED','Rule out myocardial injury',1,'2026-12-06 12:04:15');
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (2,'0edfdb87-f13f-11f1-84f7-02fc00000001',1,'IMAGING',1,10,'2026-11-24 09:15:00','COMPLETED','Chest pain work-up',1,'2026-12-06 12:04:15');
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (3,'0edfdc4f-f13f-11f1-84f7-02fc00000001',1,'MEDICATION',1,10,'2026-11-24 09:30:00','COMPLETED','Secondary prevention',1,'2026-12-06 12:04:15');
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (4,'0edfdca3-f13f-11f1-84f7-02fc00000001',4,'LAB',3,11,'2026-11-28 06:00:00','COMPLETED','Pre-operative bloods',1,'2026-12-06 12:04:15');
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (5,'0edfdceb-f13f-11f1-84f7-02fc00000001',4,'IMAGING',3,11,'2026-11-28 06:10:00','COMPLETED','Confirm gallstones',1,'2026-12-06 12:04:15');
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (6,'0edfdd3a-f13f-11f1-84f7-02fc00000001',4,'MEDICATION',3,11,'2026-11-28 06:30:00','COMPLETED','Peri-operative antibiotics',1,'2026-12-06 12:04:15');
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (7,'0edfdd8c-f13f-11f1-84f7-02fc00000001',7,'LAB',1,11,'2026-12-03 14:20:00','IN_PROGRESS','Inflammatory marker',1,'2026-12-06 12:04:15');
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (8,'0edfddcf-f13f-11f1-84f7-02fc00000001',7,'MEDICATION',1,10,'2026-12-03 14:30:00','IN_PROGRESS','Pneumonia treatment',1,'2026-12-06 12:04:15');
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (9,'0edfde15-f13f-11f1-84f7-02fc00000001',3,'LAB',2,12,'2026-11-28 02:25:00','COMPLETED','Exclude hyperglycaemia',1,'2026-12-06 12:04:15');
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (10,'0edfde5a-f13f-11f1-84f7-02fc00000001',3,'MEDICATION',2,12,'2026-11-28 02:30:00','COMPLETED','Pain relief',1,'2026-12-06 12:04:15');
INSERT INTO `clinical_order` (`order_id`, `public_id`, `encounter_id`, `order_type`, `ordered_by`, `priority_id`, `order_datetime`, `order_status`, `clinical_indication`, `is_active`, `update_at`) VALUES (11,'0edfde95-f13f-11f1-84f7-02fc00000001',2,'LAB',1,10,'2026-11-25 09:10:00','CANCELLED','Duplicate request',1,'2026-12-06 12:04:15');

-- clinical_order_status_history
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (1,1,'REQUESTED',1,'2026-11-24 09:10:00',NULL);
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (2,1,'IN_PROGRESS',7,'2026-11-24 09:20:00','Specimen received');
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (3,1,'COMPLETED',7,'2026-11-24 10:05:00','Result verified');
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (4,4,'REQUESTED',3,'2026-11-28 06:00:00',NULL);
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (5,4,'COMPLETED',7,'2026-11-28 07:30:00','Result verified');
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (6,7,'REQUESTED',1,'2026-12-03 14:20:00',NULL);
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (7,7,'IN_PROGRESS',7,'2026-12-03 15:00:00','Specimen received');
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (8,11,'REQUESTED',1,'2026-11-25 09:10:00',NULL);
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (9,11,'CANCELLED',1,'2026-11-25 09:12:00','Duplicate of earlier request');
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (10,6,'REQUESTED',3,'2026-11-28 06:30:00',NULL);
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (11,6,'APPROVED',6,'2026-11-28 06:40:00','Pharmacist verified');
INSERT INTO `clinical_order_status_history` (`history_id`, `order_id`, `order_status`, `change_by`, `change_at`, `reason`) VALUES (12,6,'COMPLETED',6,'2026-12-02 09:00:00','Course finished');

-- lab_test
INSERT INTO `lab_test` (`lab_test_id`, `test_code`, `test_name`, `specimen_type`, `code_system_id`, `standard_code`, `is_panel`, `parent_panel_id`, `description`, `is_active`) VALUES (1,'LAB-CBC','Complete blood count panel','Blood',3,'58410-2',1,NULL,NULL,1);
INSERT INTO `lab_test` (`lab_test_id`, `test_code`, `test_name`, `specimen_type`, `code_system_id`, `standard_code`, `is_panel`, `parent_panel_id`, `description`, `is_active`) VALUES (2,'LAB-HGB','Haemoglobin','Blood',3,'718-7',0,1,NULL,1);
INSERT INTO `lab_test` (`lab_test_id`, `test_code`, `test_name`, `specimen_type`, `code_system_id`, `standard_code`, `is_panel`, `parent_panel_id`, `description`, `is_active`) VALUES (3,'LAB-WBC','White cell count','Blood',3,'6690-2',0,1,NULL,1);
INSERT INTO `lab_test` (`lab_test_id`, `test_code`, `test_name`, `specimen_type`, `code_system_id`, `standard_code`, `is_panel`, `parent_panel_id`, `description`, `is_active`) VALUES (4,'LAB-PLT','Platelet count','Blood',3,'777-3',0,1,NULL,1);
INSERT INTO `lab_test` (`lab_test_id`, `test_code`, `test_name`, `specimen_type`, `code_system_id`, `standard_code`, `is_panel`, `parent_panel_id`, `description`, `is_active`) VALUES (5,'LAB-GLU','Random plasma glucose','Blood',3,'2345-7',0,NULL,NULL,1);
INSERT INTO `lab_test` (`lab_test_id`, `test_code`, `test_name`, `specimen_type`, `code_system_id`, `standard_code`, `is_panel`, `parent_panel_id`, `description`, `is_active`) VALUES (6,'LAB-TROP','Troponin I','Blood',3,'10839-9',0,NULL,NULL,1);
INSERT INTO `lab_test` (`lab_test_id`, `test_code`, `test_name`, `specimen_type`, `code_system_id`, `standard_code`, `is_panel`, `parent_panel_id`, `description`, `is_active`) VALUES (7,'LAB-CRP','C-reactive protein','Blood',3,'1988-5',0,NULL,NULL,1);

-- lab_order
INSERT INTO `lab_order` (`lab_order_id`, `order_id`, `order_type`, `lab_test_id`, `requested_at`, `priority`) VALUES (1,1,'LAB',6,'2026-11-24 09:10:00','STAT');
INSERT INTO `lab_order` (`lab_order_id`, `order_id`, `order_type`, `lab_test_id`, `requested_at`, `priority`) VALUES (2,4,'LAB',1,'2026-11-28 06:00:00','URGENT');
INSERT INTO `lab_order` (`lab_order_id`, `order_id`, `order_type`, `lab_test_id`, `requested_at`, `priority`) VALUES (3,7,'LAB',7,'2026-12-03 14:20:00','URGENT');
INSERT INTO `lab_order` (`lab_order_id`, `order_id`, `order_type`, `lab_test_id`, `requested_at`, `priority`) VALUES (4,9,'LAB',5,'2026-11-28 02:25:00','STAT');
INSERT INTO `lab_order` (`lab_order_id`, `order_id`, `order_type`, `lab_test_id`, `requested_at`, `priority`) VALUES (5,11,'LAB',5,'2026-11-25 09:10:00','ROUTINE');

-- specimen
INSERT INTO `specimen` (`specimen_id`, `lab_order_id`, `specimen_number`, `specimen_type`, `collected_by`, `collected_at`, `received_at`, `specimen_status`) VALUES (1,1,'SP-2026-0001','Blood',4,'2026-11-24 09:18:00','2026-11-24 09:30:00','PROCESSED');
INSERT INTO `specimen` (`specimen_id`, `lab_order_id`, `specimen_number`, `specimen_type`, `collected_by`, `collected_at`, `received_at`, `specimen_status`) VALUES (2,2,'SP-2026-0002','Blood',4,'2026-11-28 06:15:00','2026-11-28 06:40:00','PROCESSED');
INSERT INTO `specimen` (`specimen_id`, `lab_order_id`, `specimen_number`, `specimen_type`, `collected_by`, `collected_at`, `received_at`, `specimen_status`) VALUES (3,3,'SP-2026-0003','Blood',4,'2026-12-03 14:45:00','2026-12-03 15:00:00','RECEIVED');
INSERT INTO `specimen` (`specimen_id`, `lab_order_id`, `specimen_number`, `specimen_type`, `collected_by`, `collected_at`, `received_at`, `specimen_status`) VALUES (4,4,'SP-2026-0004','Blood',5,'2026-11-28 02:30:00','2026-11-28 02:45:00','PROCESSED');

-- lab_reference_range
INSERT INTO `lab_reference_range` (`reference_range_id`, `lab_test_id`, `unit_id`, `age_min_years`, `age_max_years`, `sex`, `low_value`, `high_value`) VALUES (1,2,13,18.00,120.00,'FEMALE',12.0000,15.5000);
INSERT INTO `lab_reference_range` (`reference_range_id`, `lab_test_id`, `unit_id`, `age_min_years`, `age_max_years`, `sex`, `low_value`, `high_value`) VALUES (2,2,13,18.00,120.00,'MALE',13.5000,17.5000);
INSERT INTO `lab_reference_range` (`reference_range_id`, `lab_test_id`, `unit_id`, `age_min_years`, `age_max_years`, `sex`, `low_value`, `high_value`) VALUES (3,3,14,18.00,120.00,'ANY',4.0000,11.0000);
INSERT INTO `lab_reference_range` (`reference_range_id`, `lab_test_id`, `unit_id`, `age_min_years`, `age_max_years`, `sex`, `low_value`, `high_value`) VALUES (4,4,14,18.00,120.00,'ANY',150.0000,450.0000);
INSERT INTO `lab_reference_range` (`reference_range_id`, `lab_test_id`, `unit_id`, `age_min_years`, `age_max_years`, `sex`, `low_value`, `high_value`) VALUES (5,5,12,18.00,120.00,'ANY',3.9000,7.7000);


-- lab_result

INSERT INTO `lab_result` (`lab_result_id`, `specimen_id`, `lab_test_id`, `result_value`, `unit_id`, `abnormal_flag`, `reference_range_id`, `verified_by`, `result_datetime`, `verification_datetime`) VALUES (2,2,2,'12.4',13,'LOW',2,3,'2026-11-28 07:20:00','2026-11-28 07:30:00');
INSERT INTO `lab_result` (`lab_result_id`, `specimen_id`, `lab_test_id`, `result_value`, `unit_id`, `abnormal_flag`, `reference_range_id`, `verified_by`, `result_datetime`, `verification_datetime`) VALUES (3,2,3,'14.8',14,'HIGH',3,3,'2026-11-28 07:20:00','2026-11-28 07:30:00');
INSERT INTO `lab_result` (`lab_result_id`, `specimen_id`, `lab_test_id`, `result_value`, `unit_id`, `abnormal_flag`, `reference_range_id`, `verified_by`, `result_datetime`, `verification_datetime`) VALUES (4,2,4,'260',14,'NORMAL',4,3,'2026-11-28 07:20:00','2026-11-28 07:30:00');
INSERT INTO `lab_result` (`lab_result_id`, `specimen_id`, `lab_test_id`, `result_value`, `unit_id`, `abnormal_flag`, `reference_range_id`, `verified_by`, `result_datetime`, `verification_datetime`) VALUES (5,4,5,'11.2',12,'HIGH',5,2,'2026-11-28 03:10:00','2026-11-28 03:20:00');

-- imaging_catalogue
INSERT INTO `imaging_catalogue` (`imaging_catalogue_id`, `procedure_code`, `procedure_name`, `modality`, `description`, `code_system_id`, `standard_code`) VALUES (1,'IMG-CXR-PA','Chest X-ray PA','XRAY','Posterior-anterior chest radiograph',2,'399208008');
INSERT INTO `imaging_catalogue` (`imaging_catalogue_id`, `procedure_code`, `procedure_name`, `modality`, `description`, `code_system_id`, `standard_code`) VALUES (2,'IMG-US-ABD','Ultrasound abdomen','ULTRASOUND','Upper abdominal ultrasound',NULL,NULL);
INSERT INTO `imaging_catalogue` (`imaging_catalogue_id`, `procedure_code`, `procedure_name`, `modality`, `description`, `code_system_id`, `standard_code`) VALUES (3,'IMG-CT-ABD','CT abdomen with contrast','CT','Contrast enhanced CT abdomen',NULL,NULL);

-- imaging_order
INSERT INTO `imaging_order` (`imaging_order_id`, `order_id`, `order_type`, `imaging_catalogue_id`, `scheduled_at`, `report_text`, `report_uri`, `reported_at`, `reported_by`, `imaging_status`, `external_study_id`) VALUES (1,2,'IMAGING',1,'2026-11-24 09:45:00','Clear lung fields. Normal heart size. No acute findings.',NULL,'2026-11-24 11:00:00',4,'REPORTED','STUDY-2026-0001');
INSERT INTO `imaging_order` (`imaging_order_id`, `order_id`, `order_type`, `imaging_catalogue_id`, `scheduled_at`, `report_text`, `report_uri`, `reported_at`, `reported_by`, `imaging_status`, `external_study_id`) VALUES (2,5,'IMAGING',2,'2026-11-28 06:45:00','Gallbladder wall thickened with multiple stones. Findings consistent with acute cholecystitis.',NULL,'2026-11-28 07:30:00',4,'REPORTED','STUDY-2026-0002');

-- medication
INSERT INTO `medication` (`medication_id`, `medication_code`, `code_system_id`, `standard_code`, `generic_name`, `brand_name`, `strength`, `dosage_form`, `is_active`) VALUES (1,'MED-ASP75',4,'1191','Aspirin',NULL,'75 mg','Tablet',1);
INSERT INTO `medication` (`medication_id`, `medication_code`, `code_system_id`, `standard_code`, `generic_name`, `brand_name`, `strength`, `dosage_form`, `is_active`) VALUES (2,'MED-CEFTR',4,'2193','Ceftriaxone',NULL,'1 g','Injection',1);
INSERT INTO `medication` (`medication_id`, `medication_code`, `code_system_id`, `standard_code`, `generic_name`, `brand_name`, `strength`, `dosage_form`, `is_active`) VALUES (3,'MED-AMOX',4,'723','Amoxicillin',NULL,'500 mg','Capsule',1);
INSERT INTO `medication` (`medication_id`, `medication_code`, `code_system_id`, `standard_code`, `generic_name`, `brand_name`, `strength`, `dosage_form`, `is_active`) VALUES (4,'MED-PARA',4,'161','Paracetamol',NULL,'1 g/100 mL','Infusion',1);
INSERT INTO `medication` (`medication_id`, `medication_code`, `code_system_id`, `standard_code`, `generic_name`, `brand_name`, `strength`, `dosage_form`, `is_active`) VALUES (5,'MED-MET',4,'6809','Metformin',NULL,'500 mg','Tablet',1);

-- prescription
INSERT INTO `prescription` (`prescription_id`, `order_id`, `order_type`, `medication_id`, `dose_amount`, `dose_unit_id`, `route_id`, `frequency_id`, `duration_days`, `quantity`, `instructions`, `medication_status`, `started_at`, `stopped_at`) VALUES (1,3,'MEDICATION',1,75.000,9,18,24,30,30.00,'Take after breakfast','COMPLETED','2026-11-24 10:00:00','2026-12-24 00:00:00');
INSERT INTO `prescription` (`prescription_id`, `order_id`, `order_type`, `medication_id`, `dose_amount`, `dose_unit_id`, `route_id`, `frequency_id`, `duration_days`, `quantity`, `instructions`, `medication_status`, `started_at`, `stopped_at`) VALUES (2,6,'MEDICATION',2,1000.000,9,19,24,5,5.00,'Slow IV injection','COMPLETED','2026-11-28 07:00:00','2026-12-02 09:00:00');
INSERT INTO `prescription` (`prescription_id`, `order_id`, `order_type`, `medication_id`, `dose_amount`, `dose_unit_id`, `route_id`, `frequency_id`, `duration_days`, `quantity`, `instructions`, `medication_status`, `started_at`, `stopped_at`) VALUES (3,8,'MEDICATION',3,500.000,9,18,26,7,21.00,'Take with food','ACTIVE','2026-12-03 15:00:00',NULL);
INSERT INTO `prescription` (`prescription_id`, `order_id`, `order_type`, `medication_id`, `dose_amount`, `dose_unit_id`, `route_id`, `frequency_id`, `duration_days`, `quantity`, `instructions`, `medication_status`, `started_at`, `stopped_at`) VALUES (4,10,'MEDICATION',4,1000.000,9,19,29,1,1.00,'Infuse over 15 minutes','COMPLETED','2026-11-28 02:35:00','2026-11-28 02:50:00');

-- medication_administration
INSERT INTO `medication_administration` (`administration_id`, `prescription_id`, `administered_by`, `administered_at`, `dose_given`, `administration_status`, `notes`) VALUES (1,2,4,'2026-11-28 07:00:00','1000 mg','GIVEN',NULL);
INSERT INTO `medication_administration` (`administration_id`, `prescription_id`, `administered_by`, `administered_at`, `dose_given`, `administration_status`, `notes`) VALUES (2,2,4,'2026-11-29 07:00:00','1000 mg','GIVEN',NULL);
INSERT INTO `medication_administration` (`administration_id`, `prescription_id`, `administered_by`, `administered_at`, `dose_given`, `administration_status`, `notes`) VALUES (3,2,5,'2026-11-30 07:00:00','1000 mg','GIVEN',NULL);
INSERT INTO `medication_administration` (`administration_id`, `prescription_id`, `administered_by`, `administered_at`, `dose_given`, `administration_status`, `notes`) VALUES (4,2,4,'2026-12-01 07:00:00','0 mg','HELD','Patient nil by mouth - discussed with surgeon');
INSERT INTO `medication_administration` (`administration_id`, `prescription_id`, `administered_by`, `administered_at`, `dose_given`, `administration_status`, `notes`) VALUES (5,4,5,'2026-11-28 02:40:00','1000 mg','GIVEN',NULL);
INSERT INTO `medication_administration` (`administration_id`, `prescription_id`, `administered_by`, `administered_at`, `dose_given`, `administration_status`, `notes`) VALUES (6,3,4,'2026-12-03 15:30:00','500 mg','GIVEN',NULL);
INSERT INTO `medication_administration` (`administration_id`, `prescription_id`, `administered_by`, `administered_at`, `dose_given`, `administration_status`, `notes`) VALUES (7,3,4,'2026-12-03 22:00:00','500 mg','GIVEN',NULL);
INSERT INTO `medication_administration` (`administration_id`, `prescription_id`, `administered_by`, `administered_at`, `dose_given`, `administration_status`, `notes`) VALUES (8,3,5,'2026-12-04 06:00:00','500 mg','REFUSED','Nausea');

-- pharmacy_dispense
INSERT INTO `pharmacy_dispense` (`dispense_id`, `prescription_id`, `dispensed_by`, `dispensed_at`, `quantity_dispensed`, `dispense_status`, `notes`) VALUES (1,1,6,'2026-11-24 10:30:00',30.00,'DISPENSED',NULL);
INSERT INTO `pharmacy_dispense` (`dispense_id`, `prescription_id`, `dispensed_by`, `dispensed_at`, `quantity_dispensed`, `dispense_status`, `notes`) VALUES (2,2,6,'2026-11-28 06:50:00',5.00,'DISPENSED','Ward stock');
INSERT INTO `pharmacy_dispense` (`dispense_id`, `prescription_id`, `dispensed_by`, `dispensed_at`, `quantity_dispensed`, `dispense_status`, `notes`) VALUES (3,3,6,'2026-12-03 15:10:00',14.00,'PARTIAL','Remaining 7 on order');
INSERT INTO `pharmacy_dispense` (`dispense_id`, `prescription_id`, `dispensed_by`, `dispensed_at`, `quantity_dispensed`, `dispense_status`, `notes`) VALUES (4,4,6,'2026-11-28 02:32:00',1.00,'DISPENSED',NULL);

