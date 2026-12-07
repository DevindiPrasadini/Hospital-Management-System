
USE hospitaldb;

-- theatre_booking
INSERT INTO `theatre_booking` (`theatre_booking_id`, `service_location_id`, `encounter_id`, `clinical_code_id`, `scheduled_start`, `scheduled_end`, `actual_start`, `actual_end`, `booking_status`, `operative_notes`, `updated_at`) VALUES (1,4,4,10,'2026-11-29 08:00:00','2026-11-29 10:00:00','2026-11-29 08:15:00','2026-11-29 09:20:00','COMPLETED','Four-port laparoscopic cholecystectomy; gallbladder removed intact; no bile spillage.','2026-12-06 12:04:16');
INSERT INTO `theatre_booking` (`theatre_booking_id`, `service_location_id`, `encounter_id`, `clinical_code_id`, `scheduled_start`, `scheduled_end`, `actual_start`, `actual_end`, `booking_status`, `operative_notes`, `updated_at`) VALUES (2,4,7,NULL,'2026-12-10 09:00:00','2026-12-10 10:00:00',NULL,NULL,'BOOKED',NULL,'2026-12-06 12:04:16');

-- care_team_member
INSERT INTO `care_team_member` (`care_team_member_id`, `admission_id`, `theatre_booking_id`, `clinician_id`, `team_role`) VALUES (1,1,NULL,3,'Attending surgeon');
INSERT INTO `care_team_member` (`care_team_member_id`, `admission_id`, `theatre_booking_id`, `clinician_id`, `team_role`) VALUES (2,1,NULL,5,'Primary nurse');
INSERT INTO `care_team_member` (`care_team_member_id`, `admission_id`, `theatre_booking_id`, `clinician_id`, `team_role`) VALUES (3,2,NULL,1,'Attending physician');
INSERT INTO `care_team_member` (`care_team_member_id`, `admission_id`, `theatre_booking_id`, `clinician_id`, `team_role`) VALUES (4,NULL,1,3,'Lead surgeon');
INSERT INTO `care_team_member` (`care_team_member_id`, `admission_id`, `theatre_booking_id`, `clinician_id`, `team_role`) VALUES (5,NULL,1,2,'Anaesthetist');
INSERT INTO `care_team_member` (`care_team_member_id`, `admission_id`, `theatre_booking_id`, `clinician_id`, `team_role`) VALUES (6,NULL,1,5,'Scrub nurse');

-- referral
INSERT INTO `referral` (`referral_id`, `patient_id`, `encounter_id`, `referring_clinician_id`, `receiving_department_id`, `receiving_speciality_id`, `external_provider`, `priority_id`, `referral_reason`, `referred_at`, `referral_status`, `outcome`) VALUES (1,3,2,1,NULL,5,'City Diabetes Centre',10,'Specialist diabetes review','2026-11-25 09:30:00','ACCEPTED',NULL);
INSERT INTO `referral` (`referral_id`, `patient_id`, `encounter_id`, `referring_clinician_id`, `receiving_department_id`, `receiving_speciality_id`, `external_provider`, `priority_id`, `referral_reason`, `referred_at`, `referral_status`, `outcome`) VALUES (2,4,4,3,4,4,NULL,11,'Imaging follow-up','2026-11-30 10:00:00','COMPLETED','No residual collection seen');
INSERT INTO `referral` (`referral_id`, `patient_id`, `encounter_id`, `referring_clinician_id`, `receiving_department_id`, `receiving_speciality_id`, `external_provider`, `priority_id`, `referral_reason`, `referred_at`, `referral_status`, `outcome`) VALUES (3,1,1,1,1,1,NULL,10,'Stress test','2026-11-24 09:45:00','SENT',NULL);

-- payer
INSERT INTO `payer` (`payer_id`, `payer_name`, `payer_type`, `contact_phone`, `contact_email`) VALUES (1,'Government Health Scheme','GOVERNMENT','+94-11-3000000','claims@gov-health.example');
INSERT INTO `payer` (`payer_id`, `payer_name`, `payer_type`, `contact_phone`, `contact_email`) VALUES (2,'LankaCare Insurance','INSURANCE','+94-11-3000001','claims@lankacare.example');
INSERT INTO `payer` (`payer_id`, `payer_name`, `payer_type`, `contact_phone`, `contact_email`) VALUES (3,'Self Pay','SELF_PAY',NULL,NULL);

-- insurance_coverage
INSERT INTO `insurance_coverage` (`coverage_id`, `patient_id`, `payer_id`, `policy_number`, `valid_from`, `valid_to`, `coverage_limit`) VALUES (1,1,2,'LC-100001','2026-01-01','2026-12-31',500000.00);
INSERT INTO `insurance_coverage` (`coverage_id`, `patient_id`, `payer_id`, `policy_number`, `valid_from`, `valid_to`, `coverage_limit`) VALUES (2,4,2,'LC-100004','2026-01-01','2026-12-31',400000.00);
INSERT INTO `insurance_coverage` (`coverage_id`, `patient_id`, `payer_id`, `policy_number`, `valid_from`, `valid_to`, `coverage_limit`) VALUES (3,8,1,'GOV-100008','2020-01-01',NULL,NULL);

-- charge_item
INSERT INTO `charge_item` (`charge_item_id`, `item_code`, `item_name`, `item_category`, `unit_price`, `is_active`) VALUES (1,'CONS-NEW','New consultation','Consultation',2500.00,1);
INSERT INTO `charge_item` (`charge_item_id`, `item_code`, `item_name`, `item_category`, `unit_price`, `is_active`) VALUES (2,'PROC-ECG','ECG','Procedure',1800.00,1);
INSERT INTO `charge_item` (`charge_item_id`, `item_code`, `item_name`, `item_category`, `unit_price`, `is_active`) VALUES (3,'LAB-TROP','Troponin I','Laboratory',4500.00,1);
INSERT INTO `charge_item` (`charge_item_id`, `item_code`, `item_name`, `item_category`, `unit_price`, `is_active`) VALUES (4,'IMG-CXR','Chest X-ray','Imaging',3500.00,1);
INSERT INTO `charge_item` (`charge_item_id`, `item_code`, `item_name`, `item_category`, `unit_price`, `is_active`) VALUES (5,'LAB-CBC','Complete blood count','Laboratory',1500.00,1);
INSERT INTO `charge_item` (`charge_item_id`, `item_code`, `item_name`, `item_category`, `unit_price`, `is_active`) VALUES (6,'IMG-US','Ultrasound abdomen','Imaging',6000.00,1);
INSERT INTO `charge_item` (`charge_item_id`, `item_code`, `item_name`, `item_category`, `unit_price`, `is_active`) VALUES (7,'WARD-DAY','Ward bed per day','Accommodation',12000.00,1);
INSERT INTO `charge_item` (`charge_item_id`, `item_code`, `item_name`, `item_category`, `unit_price`, `is_active`) VALUES (8,'SURG-LAPCH','Laparoscopic cholecystectomy','Surgery',150000.00,1);
INSERT INTO `charge_item` (`charge_item_id`, `item_code`, `item_name`, `item_category`, `unit_price`, `is_active`) VALUES (9,'CONS-FU','Follow-up consultation','Consultation',1500.00,1);

-- invoice
INSERT INTO `invoice` (`invoice_id`, `public_id`, `patient_id`, `encounter_id`, `coverage_id`, `invoice_number`, `invoice_date`, `due_date`, `invoice_status`, `voided_at`, `created_at`, `updated_at`) VALUES (1,'0ee10840-f13f-11f1-84f7-02fc00000001',1,1,1,'INV-2026-0001','2026-11-24 11:00:00','2026-12-08','PAID',NULL,'2026-12-06 12:04:16','2026-12-06 12:04:16');
INSERT INTO `invoice` (`invoice_id`, `public_id`, `patient_id`, `encounter_id`, `coverage_id`, `invoice_number`, `invoice_date`, `due_date`, `invoice_status`, `voided_at`, `created_at`, `updated_at`) VALUES (2,'0ee10918-f13f-11f1-84f7-02fc00000001',4,4,2,'INV-2026-0002','2026-12-02 12:00:00','2026-12-16','PART_PAID',NULL,'2026-12-06 12:04:16','2026-12-06 12:04:16');
INSERT INTO `invoice` (`invoice_id`, `public_id`, `patient_id`, `encounter_id`, `coverage_id`, `invoice_number`, `invoice_date`, `due_date`, `invoice_status`, `voided_at`, `created_at`, `updated_at`) VALUES (3,'0ee109d4-f13f-11f1-84f7-02fc00000001',3,2,NULL,'INV-2026-0003','2026-11-25 10:00:00','2026-12-01','OVERDUE',NULL,'2026-12-06 12:04:16','2026-12-06 12:04:16');
INSERT INTO `invoice` (`invoice_id`, `public_id`, `patient_id`, `encounter_id`, `coverage_id`, `invoice_number`, `invoice_date`, `due_date`, `invoice_status`, `voided_at`, `created_at`, `updated_at`) VALUES (4,'0ee10a21-f13f-11f1-84f7-02fc00000001',8,5,3,'INV-2026-0004','2026-11-30 18:00:00','2026-12-14','DRAFT',NULL,'2026-12-06 12:04:16','2026-12-06 12:04:16');

-- invoice_line
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (1,1,1,'New consultation',1.00,2500.00,2500.00);
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (2,1,2,'ECG',1.00,1800.00,1800.00);
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (3,1,3,'Troponin I',1.00,4500.00,4500.00);
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (4,1,4,'Chest X-ray',1.00,3500.00,3500.00);
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (5,2,7,'Ward stay 4 nights',4.00,12000.00,48000.00);
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (6,2,8,'Laparoscopic cholecystectomy',1.00,150000.00,150000.00);
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (7,2,5,'Complete blood count',1.00,1500.00,1500.00);
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (8,2,6,'Ultrasound abdomen',1.00,6000.00,6000.00);
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (9,3,9,'Follow-up consultation',1.00,1500.00,1500.00);
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (10,3,5,'Complete blood count',1.00,1500.00,1500.00);
INSERT INTO `invoice_line` (`invoice_line_id`, `invoice_id`, `charge_item_id`, `description`, `quantity`, `unit_price`, `line_total`) VALUES (11,4,1,'Emergency consultation',1.00,2500.00,2500.00);

-- payment_transaction
INSERT INTO `payment_transaction` (`transaction_id`, `invoice_id`, `transaction_type`, `amount`, `payment_method_id`, `transaction_reference`, `transaction_datetime`, `transaction_status`) VALUES (1,1,'PAYMENT',12300.00,66,'CARD-REF-0001','2026-11-24 11:20:00','COMPLETED');
INSERT INTO `payment_transaction` (`transaction_id`, `invoice_id`, `transaction_type`, `amount`, `payment_method_id`, `transaction_reference`, `transaction_datetime`, `transaction_status`) VALUES (2,2,'PAYMENT',150000.00,68,'CLAIM-LC-0002','2026-12-04 10:00:00','COMPLETED');
INSERT INTO `payment_transaction` (`transaction_id`, `invoice_id`, `transaction_type`, `amount`, `payment_method_id`, `transaction_reference`, `transaction_datetime`, `transaction_status`) VALUES (3,2,'PAYMENT',20000.00,65,'RCPT-0002','2026-12-02 12:30:00','COMPLETED');
INSERT INTO `payment_transaction` (`transaction_id`, `invoice_id`, `transaction_type`, `amount`, `payment_method_id`, `transaction_reference`, `transaction_datetime`, `transaction_status`) VALUES (4,2,'PAYMENT',35500.00,66,'CARD-REF-FAIL','2026-12-02 12:45:00','FAILED');

-- supplier
INSERT INTO `supplier` (`supplier_id`, `supplier_name`, `contact_person`, `phone`, `email`, `address`) VALUES (1,'MediSupply Lanka','Ajith Gamage','+94-11-4000001','orders@medisupply.example',NULL);
INSERT INTO `supplier` (`supplier_id`, `supplier_name`, `contact_person`, `phone`, `email`, `address`) VALUES (2,'SurgiCare Distributors','Rani Peiris','+94-11-4000002','sales@surgicare.example',NULL);

-- inventory_item
INSERT INTO `inventory_item` (`item_id`, `category_id`, `item_code`, `item_name`, `unit_id`, `reorder_level`, `reorder_quantity`, `is_active`) VALUES (1,69,'INV-GLOVE','Examination gloves',16,20.00,100.00,1);
INSERT INTO `inventory_item` (`item_id`, `category_id`, `item_code`, `item_name`, `unit_id`, `reorder_level`, `reorder_quantity`, `is_active`) VALUES (2,69,'INV-SYR5','Syringe 5 mL',17,200.00,1000.00,1);
INSERT INTO `inventory_item` (`item_id`, `category_id`, `item_code`, `item_name`, `unit_id`, `reorder_level`, `reorder_quantity`, `is_active`) VALUES (3,71,'INV-PARA','Paracetamol 500 mg',15,1000.00,5000.00,1);
INSERT INTO `inventory_item` (`item_id`, `category_id`, `item_code`, `item_name`, `unit_id`, `reorder_level`, `reorder_quantity`, `is_active`) VALUES (4,69,'INV-NS1L','Normal saline 1 L bag',17,100.00,400.00,1);
INSERT INTO `inventory_item` (`item_id`, `category_id`, `item_code`, `item_name`, `unit_id`, `reorder_level`, `reorder_quantity`, `is_active`) VALUES (5,70,'INV-CANN','IV cannula 20G',17,150.00,500.00,1);

-- purchase_order
INSERT INTO `purchase_order` (`purchase_order_id`, `supplier_id`, `order_number`, `ordered_by`, `ordered_at`, `expected_date`, `po_status`) VALUES (1,1,'PO-2026-0001',11,'2026-11-10 09:00:00','2026-11-17','RECEIVED');
INSERT INTO `purchase_order` (`purchase_order_id`, `supplier_id`, `order_number`, `ordered_by`, `ordered_at`, `expected_date`, `po_status`) VALUES (2,2,'PO-2026-0002',11,'2026-12-01 09:00:00','2026-12-10','SUBMITTED');

-- purchase_order_line
INSERT INTO `purchase_order_line` (`po_line_id`, `purchase_order_id`, `item_id`, `quantity_ordered`, `unit_cost`, `quantity_received`) VALUES (1,1,1,200.00,850.00,200.00);
INSERT INTO `purchase_order_line` (`po_line_id`, `purchase_order_id`, `item_id`, `quantity_ordered`, `unit_cost`, `quantity_received`) VALUES (2,1,2,2000.00,12.00,2000.00);
INSERT INTO `purchase_order_line` (`po_line_id`, `purchase_order_id`, `item_id`, `quantity_ordered`, `unit_cost`, `quantity_received`) VALUES (3,1,4,600.00,95.00,600.00);
INSERT INTO `purchase_order_line` (`po_line_id`, `purchase_order_id`, `item_id`, `quantity_ordered`, `unit_cost`, `quantity_received`) VALUES (4,2,5,500.00,35.00,0.00);
INSERT INTO `purchase_order_line` (`po_line_id`, `purchase_order_id`, `item_id`, `quantity_ordered`, `unit_cost`, `quantity_received`) VALUES (5,2,3,5000.00,2.50,0.00);

-- stock_movement
INSERT INTO `stock_movement` (`movement_id`, `item_id`, `from_location_id`, `to_location_id`, `movement_type`, `quantity`, `moved_at`, `moved_by`, `purchase_order_id`, `reference_text`) VALUES (1,1,NULL,8,'RECEIPT',200.00,'2026-11-17 10:00:00',11,1,'PO-2026-0001');
INSERT INTO `stock_movement` (`movement_id`, `item_id`, `from_location_id`, `to_location_id`, `movement_type`, `quantity`, `moved_at`, `moved_by`, `purchase_order_id`, `reference_text`) VALUES (2,2,NULL,8,'RECEIPT',2000.00,'2026-11-17 10:00:00',11,1,'PO-2026-0001');
INSERT INTO `stock_movement` (`movement_id`, `item_id`, `from_location_id`, `to_location_id`, `movement_type`, `quantity`, `moved_at`, `moved_by`, `purchase_order_id`, `reference_text`) VALUES (3,4,NULL,8,'RECEIPT',600.00,'2026-11-17 10:00:00',11,1,'PO-2026-0001');
INSERT INTO `stock_movement` (`movement_id`, `item_id`, `from_location_id`, `to_location_id`, `movement_type`, `quantity`, `moved_at`, `moved_by`, `purchase_order_id`, `reference_text`) VALUES (4,1,8,3,'TRANSFER',20.00,'2026-11-20 09:00:00',11,NULL,'Ward 3A restock');
INSERT INTO `stock_movement` (`movement_id`, `item_id`, `from_location_id`, `to_location_id`, `movement_type`, `quantity`, `moved_at`, `moved_by`, `purchase_order_id`, `reference_text`) VALUES (5,2,8,3,'TRANSFER',150.00,'2026-11-20 09:00:00',11,NULL,'Ward 3A restock');
INSERT INTO `stock_movement` (`movement_id`, `item_id`, `from_location_id`, `to_location_id`, `movement_type`, `quantity`, `moved_at`, `moved_by`, `purchase_order_id`, `reference_text`) VALUES (6,4,8,3,'TRANSFER',50.00,'2026-11-20 09:00:00',11,NULL,'Ward 3A restock');
INSERT INTO `stock_movement` (`movement_id`, `item_id`, `from_location_id`, `to_location_id`, `movement_type`, `quantity`, `moved_at`, `moved_by`, `purchase_order_id`, `reference_text`) VALUES (7,4,3,NULL,'ISSUE',30.00,'2026-11-28 07:00:00',4,NULL,'Used on inpatient');
INSERT INTO `stock_movement` (`movement_id`, `item_id`, `from_location_id`, `to_location_id`, `movement_type`, `quantity`, `moved_at`, `moved_by`, `purchase_order_id`, `reference_text`) VALUES (8,2,3,NULL,'ISSUE',60.00,'2026-11-29 08:00:00',4,NULL,'Theatre use');
INSERT INTO `stock_movement` (`movement_id`, `item_id`, `from_location_id`, `to_location_id`, `movement_type`, `quantity`, `moved_at`, `moved_by`, `purchase_order_id`, `reference_text`) VALUES (9,2,3,NULL,'ISSUE',100.00,'2026-12-01 08:00:00',4,NULL,'Ward use');
INSERT INTO `stock_movement` (`movement_id`, `item_id`, `from_location_id`, `to_location_id`, `movement_type`, `quantity`, `moved_at`, `moved_by`, `purchase_order_id`, `reference_text`) VALUES (10,3,NULL,7,'RECEIPT',800.00,'2026-11-18 11:00:00',6,NULL,'Pharmacy opening stock');

-- document
INSERT INTO `document` (`document_id`, `public_id`, `patient_id`, `encounter_id`, `uploaded_by`, `document_type_id`, `file_name`, `storage_uri`, `mime_type`, `checksum_sha256`, `retention_until`, `voided_at`, `uploaded_at`, `updated_at`) VALUES (1,'0ee18a6f-f13f-11f1-84f7-02fc00000001',1,1,7,46,'troponin_mrn0001.pdf','s3://demo-bucket/lab/troponin_mrn0001.pdf','application/pdf','c63ebdcbe00c06b7d93143056be2bb37d7edc77c5076c1dd3b1c9931f36ddb8a','2036-11-24',NULL,'2026-12-06 12:04:16','2026-12-06 12:04:16');
INSERT INTO `document` (`document_id`, `public_id`, `patient_id`, `encounter_id`, `uploaded_by`, `document_type_id`, `file_name`, `storage_uri`, `mime_type`, `checksum_sha256`, `retention_until`, `voided_at`, `uploaded_at`, `updated_at`) VALUES (2,'0ee18bb5-f13f-11f1-84f7-02fc00000001',4,4,4,47,'us_abdomen_mrn0004.pdf','s3://demo-bucket/img/us_abdomen_mrn0004.pdf','application/pdf','7897a2d21d9787e908f88cbda8d72101023da9866859ec8827d80467188c143e','2036-11-28',NULL,'2026-12-06 12:04:16','2026-12-06 12:04:16');
INSERT INTO `document` (`document_id`, `public_id`, `patient_id`, `encounter_id`, `uploaded_by`, `document_type_id`, `file_name`, `storage_uri`, `mime_type`, `checksum_sha256`, `retention_until`, `voided_at`, `uploaded_at`, `updated_at`) VALUES (3,'0ee18c8a-f13f-11f1-84f7-02fc00000001',4,4,3,49,'surgery_consent_mrn0004.pdf','s3://demo-bucket/consent/surgery_consent_mrn0004.pdf','application/pdf','cc5ba48bd090a7f8d0af494d4779dc019ec8b3b23024c83671833b5e67113f3a','2036-11-29',NULL,'2026-12-06 12:04:16','2026-12-06 12:04:16');
INSERT INTO `document` (`document_id`, `public_id`, `patient_id`, `encounter_id`, `uploaded_by`, `document_type_id`, `file_name`, `storage_uri`, `mime_type`, `checksum_sha256`, `retention_until`, `voided_at`, `uploaded_at`, `updated_at`) VALUES (4,'0ee18ceb-f13f-11f1-84f7-02fc00000001',3,NULL,1,48,'diabetes_referral_mrn0003.pdf','s3://demo-bucket/referral/diabetes_referral_mrn0003.pdf','application/pdf','48eea1ea1f7e2e9b2cf82b90b1943aad1c87c11fe3146a03bc13e7cfb1e9ecc0','2033-11-25','2026-12-03 10:00:00','2026-12-06 12:04:16','2026-12-06 12:04:16');

-- notification_template
INSERT INTO `notification_template` (`template_id`, `template_name`, `notification_type_id`, `channel`, `subject`, `body_template`) VALUES (1,'Appointment reminder SMS',61,'SMS',NULL,'Reminder: appointment on {{date}} at {{time}}.');
INSERT INTO `notification_template` (`template_id`, `template_name`, `notification_type_id`, `channel`, `subject`, `body_template`) VALUES (2,'Result ready email',62,'EMAIL','Your results are ready','Your test results are available.');
INSERT INTO `notification_template` (`template_id`, `template_name`, `notification_type_id`, `channel`, `subject`, `body_template`) VALUES (3,'Invoice due SMS',63,'SMS',NULL,'Invoice {{number}} is due on {{date}}.');

-- notification
INSERT INTO `notification` (`notification_id`, `template_id`, `patient_id`, `user_id`, `channel`, `recipient`, `message_body`, `delivery_status`, `created_at`, `sent_at`) VALUES (1,1,5,NULL,'SMS','+94-77-5000005','Reminder: appointment on 2026-12-07 at 09:00.','DELIVERED','2026-12-05 08:00:00','2026-12-05 08:00:05');
INSERT INTO `notification` (`notification_id`, `template_id`, `patient_id`, `user_id`, `channel`, `recipient`, `message_body`, `delivery_status`, `created_at`, `sent_at`) VALUES (2,1,7,NULL,'EMAIL','nadeesha@example.org','Reminder: appointment on 2026-12-07 at 09:30.','FAILED','2026-12-05 08:00:00',NULL);
INSERT INTO `notification` (`notification_id`, `template_id`, `patient_id`, `user_id`, `channel`, `recipient`, `message_body`, `delivery_status`, `created_at`, `sent_at`) VALUES (3,3,3,NULL,'SMS','+94-77-5000003','Invoice INV-2026-0003 is overdue.','SENT','2026-12-02 09:00:00','2026-12-02 09:00:10');
INSERT INTO `notification` (`notification_id`, `template_id`, `patient_id`, `user_id`, `channel`, `recipient`, `message_body`, `delivery_status`, `created_at`, `sent_at`) VALUES (4,2,1,NULL,'EMAIL','kumari@example.org','Your test results are ready.','READ','2026-11-24 10:10:00','2026-11-24 10:10:05');

-- consent
INSERT INTO `consent` (`consent_id`, `patient_id`, `consent_type_id`, `consent_status`, `obtained_by`, `obtained_at`, `expires_at`, `consent_notes`) VALUES (1,1,51,'GRANTED',9,'2026-11-24 08:50:00',NULL,NULL);
INSERT INTO `consent` (`consent_id`, `patient_id`, `consent_type_id`, `consent_status`, `obtained_by`, `obtained_at`, `expires_at`, `consent_notes`) VALUES (2,4,52,'GRANTED',3,'2026-11-28 10:00:00',NULL,'Explained risks; daughter present');
INSERT INTO `consent` (`consent_id`, `patient_id`, `consent_type_id`, `consent_status`, `obtained_by`, `obtained_at`, `expires_at`, `consent_notes`) VALUES (3,4,53,'WITHDRAWN',9,'2026-11-28 09:00:00',NULL,'Withdrawn at patient request on 2026-12-01');
INSERT INTO `consent` (`consent_id`, `patient_id`, `consent_type_id`, `consent_status`, `obtained_by`, `obtained_at`, `expires_at`, `consent_notes`) VALUES (4,5,54,'REFUSED',9,'2026-12-01 14:10:00',NULL,NULL);
INSERT INTO `consent` (`consent_id`, `patient_id`, `consent_type_id`, `consent_status`, `obtained_by`, `obtained_at`, `expires_at`, `consent_notes`) VALUES (5,1,55,'GRANTED',9,'2026-11-24 08:55:00','2027-11-24 00:00:00',NULL);

-- audit_log
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (1,9,56,'patient','5','2026-11-18 09:12:00',NULL,'{\"mrn\":\"MRN-0005\"}','10.0.0.21');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (2,1,59,'user_account','1','2026-12-04 08:35:00',NULL,NULL,'10.0.0.11');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (3,NULL,60,'user_account','9','2026-12-04 08:10:00',NULL,'{\"reason\":\"bad password\"}','10.0.0.99');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (4,1,57,'clinical_note','1','2026-11-24 12:00:00','{\"note_text\":\"... for 2 weeks ...\"}','{\"note_text\":\"... for 3 weeks ...\"}','10.0.0.11');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (5,10,57,'invoice','2','2026-12-03 09:00:00','{\"invoice_status\":\"ISSUED\"}','{\"invoice_status\":\"PART_PAID\"}','10.0.0.31');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (6,10,57,'invoice','3','2026-12-02 09:00:00','{\"invoice_status\":\"ISSUED\"}','{\"invoice_status\":\"OVERDUE\"}','10.0.0.31');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (7,3,57,'admission','1','2026-12-02 11:00:00','{\"admission_status\":\"ADMITTED\"}','{\"admission_status\":\"DISCHARGED\"}','10.0.0.12');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (8,6,57,'prescription','3','2026-12-03 15:10:00','{\"medication_status\":\"ACTIVE\"}','{\"medication_status\":\"ACTIVE\",\"dispensed\":14}','10.0.0.41');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (9,7,56,'lab_result','2','2026-11-28 07:20:00',NULL,'{\"result_value\":\"12.4\"}','10.0.0.51');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (10,11,58,'document','4','2026-12-03 10:00:00','{\"voided_at\":null}','{\"voided_at\":\"2026-12-03 10:00:00\"}','10.0.0.60');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (11,9,57,'patient','7','2026-12-03 16:25:00','{\"contact_opt_out\":false}','{\"contact_opt_out\":true}','10.0.0.21');
INSERT INTO `audit_log` (`audit_id`, `user_id`, `audit_event_type_id`, `table_name`, `record_id`, `action_datetime`, `old_values`, `new_values`, `ip_address`) VALUES (12,2,57,'emergency_visit','1','2026-11-28 05:00:00','{\"disposition\":\"PENDING\"}','{\"disposition\":\"ADMITTED\"}','10.0.0.13');

-- access_event
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (1,1,1,'VIEW','2026-11-24 09:00:00','Consultation','10.0.0.11');
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (2,1,1,'UPDATE','2026-11-24 09:40:00','Consultation','10.0.0.11');
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (3,3,4,'VIEW','2026-11-28 05:05:00','Admission','10.0.0.12');
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (4,4,4,'VIEW','2026-11-29 07:55:00','Nursing care','10.0.0.14');
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (5,10,4,'EXPORT','2026-12-02 12:05:00','Insurance claim','10.0.0.31');
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (6,10,1,'PRINT','2026-11-24 11:05:00','Invoice','10.0.0.31');
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (7,9,10,'VIEW','2026-12-04 08:20:00',NULL,'10.0.0.21');
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (8,9,8,'VIEW','2026-12-04 08:21:00',NULL,'10.0.0.21');
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (9,9,4,'VIEW','2026-12-04 08:22:00',NULL,'10.0.0.21');
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (10,1,6,'VIEW','2026-12-04 08:40:00','Ward round','10.0.0.11');
INSERT INTO `access_event` (`access_event_id`, `user_id`, `patient_id`, `event_type`, `event_datetime`, `access_reason`, `ip_address`) VALUES (11,5,6,'UPDATE','2026-12-04 06:05:00','Observations','10.0.0.15');

-- user_session
INSERT INTO `user_session` (`session_id`, `user_id`, `session_token_hash`, `started_at`, `expires_at`, `ended_at`, `ip_address`) VALUES (1,1,'bbeb48c4f11f993d89b6802905bcc518fd4ebf3cc83d41b62a3a6fa7e7327310','2026-12-04 08:35:00','2026-12-04 16:35:00','2026-12-04 12:30:00','10.0.0.11');
INSERT INTO `user_session` (`session_id`, `user_id`, `session_token_hash`, `started_at`, `expires_at`, `ended_at`, `ip_address`) VALUES (2,4,'020f02a31251adc3de6306214a427bbf292bb427aaa4d573578872c0a7701b65','2026-12-04 07:00:00','2026-12-04 15:00:00',NULL,'10.0.0.14');
INSERT INTO `user_session` (`session_id`, `user_id`, `session_token_hash`, `started_at`, `expires_at`, `ended_at`, `ip_address`) VALUES (3,10,'d9c3407e45aa2d2c891269e848f408f1d5e7b4b8201bd8780e5a5ab78b4e2c36','2026-12-04 08:45:00','2026-12-04 16:45:00','2026-12-04 17:00:00','10.0.0.31');

